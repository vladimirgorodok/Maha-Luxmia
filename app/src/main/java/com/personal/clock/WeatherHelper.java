package com.personal.clock;

import android.os.Handler;
import android.os.Looper;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Погода Open-Meteo: текущие условия, макс/мин сегодня, восход/закат
 * и прогноз на 4 дня (сегодня первым). Результат приходит на UI-поток.
 */
public final class WeatherHelper {

    /** Колбэк: null при ошибке сети. */
    public interface Callback {
        void onWeather(WeatherData data);
    }

    private final ExecutorService executor = Executors.newSingleThreadExecutor();
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final Callback callback;

    public WeatherHelper(Callback callback) {
        this.callback = callback;
    }

    public void fetch(final double latitude, final double longitude) {
        executor.execute(new Runnable() {
            @Override
            public void run() {
                final WeatherData data = request(latitude, longitude);
                mainHandler.post(new Runnable() {
                    @Override
                    public void run() {
                        callback.onWeather(data);
                    }
                });
            }
        });
    }

    public void shutdown() {
        executor.shutdownNow();
        mainHandler.removeCallbacksAndMessages(null);
    }

    private static WeatherData request(double latitude, double longitude) {
        HttpURLConnection connection = null;
        try {
            String url = "https://api.open-meteo.com/v1/forecast"
                    + "?latitude=" + latitude
                    + "&longitude=" + longitude
                    + "&current=temperature_2m,weather_code,relative_humidity_2m,"
                    + "wind_speed_10m,wind_direction_10m"
                    + "&daily=weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset"
                    + "&forecast_days=5&timezone=auto";
            connection = (HttpURLConnection) new URL(url).openConnection();
            connection.setConnectTimeout(8000);
            connection.setReadTimeout(8000);
            connection.setRequestProperty("Accept", "application/json");
            connection.setRequestProperty("User-Agent", "personal-clock");
            if (connection.getResponseCode() != 200) {
                return null;
            }
            StringBuilder body = new StringBuilder();
            BufferedReader reader = new BufferedReader(
                    new InputStreamReader(connection.getInputStream(), StandardCharsets.UTF_8));
            try {
                String line;
                while ((line = reader.readLine()) != null) {
                    body.append(line);
                }
            } finally {
                reader.close();
            }
            return parse(new JSONObject(body.toString()));
        } catch (Exception e) {
            return null;
        } finally {
            if (connection != null) {
                connection.disconnect();
            }
        }
    }

    private static WeatherData parse(JSONObject root) {
        JSONObject current = root.optJSONObject("current");
        JSONObject daily = root.optJSONObject("daily");
        if (current == null) {
            return null;
        }

        Float temperature = nullableFloat(current, "temperature_2m");
        Integer weatherCode = nullableInt(current, "weather_code");
        Float humidity = nullableFloat(current, "relative_humidity_2m");
        Float windSpeed = nullableFloat(current, "wind_speed_10m");
        Integer windDirection = nullableInt(current, "wind_direction_10m");

        Float todayMax = null;
        Float todayMin = null;
        String sunrise = null;
        String sunset = null;
        List<WeatherData.Day> days = new ArrayList<>();

        if (daily != null) {
            JSONArray maxArr = daily.optJSONArray("temperature_2m_max");
            JSONArray minArr = daily.optJSONArray("temperature_2m_min");
            JSONArray codeArr = daily.optJSONArray("weather_code");
            JSONArray sunriseArr = daily.optJSONArray("sunrise");
            JSONArray sunsetArr = daily.optJSONArray("sunset");

            todayMax = arrayFloat(maxArr, 0);
            todayMin = arrayFloat(minArr, 0);
            sunrise = arrayTime(sunriseArr, 0);
            sunset = arrayTime(sunsetArr, 0);

            int count = maxArr == null ? 0 : maxArr.length();
            // Сегодня первым: мини-прогноз начинается с текущего дня.
            for (int i = 0; i < count && days.size() < 4; i++) {
                Float max = arrayFloat(maxArr, i);
                Float min = arrayFloat(minArr, i);
                Integer code = arrayInt(codeArr, i);
                if (max == null || min == null) {
                    continue;
                }
                days.add(new WeatherData.Day(code == null ? 0 : code, max, min));
            }
        }

        return new WeatherData(temperature, weatherCode, humidity, windSpeed,
                windDirection, todayMax, todayMin, sunrise, sunset, days);
    }

    private static Float nullableFloat(JSONObject o, String key) {
        if (!o.has(key) || o.isNull(key)) {
            return null;
        }
        return Float.valueOf((float) o.optDouble(key));
    }

    private static Integer nullableInt(JSONObject o, String key) {
        if (!o.has(key) || o.isNull(key)) {
            return null;
        }
        return Integer.valueOf(o.optInt(key));
    }

    private static Float arrayFloat(JSONArray a, int i) {
        if (a == null || i >= a.length() || a.isNull(i)) {
            return null;
        }
        return Float.valueOf((float) a.optDouble(i));
    }

    private static Integer arrayInt(JSONArray a, int i) {
        if (a == null || i >= a.length() || a.isNull(i)) {
            return null;
        }
        return Integer.valueOf(a.optInt(i));
    }

    /** Open-Meteo отдаёт «2026-12-09T08:34»; показываем «08:34». */
    private static String arrayTime(JSONArray a, int i) {
        if (a == null || i >= a.length() || a.isNull(i)) {
            return null;
        }
        String raw = a.optString(i, "");
        int t = raw.indexOf('T');
        if (t >= 0 && raw.length() >= t + 6) {
            return raw.substring(t + 1, t + 6);
        }
        return raw.isEmpty() ? null : raw;
    }

    /** День недели для i-го дня прогноза (0 — сегодня). */
    static String dayLabel(int offset) {
        String[] short_ = {"Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Вс"};
        LocalDate date = LocalDate.now().plusDays(offset);
        return short_[date.getDayOfWeek().getValue() - 1];
    }
}
