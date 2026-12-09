package com.personal.clock;

import java.util.ArrayList;
import java.util.List;

/**
 * Погода с Open-Meteo: текущие значения, макс/мин на сегодня и прогноз на 4 дня.
 * Обычный POJO — приходит из {@link WeatherHelper} на UI-поток.
 */
public final class WeatherData {

    /** Один день прогноза. */
    public static final class Day {
        public final int weatherCode;
        public final float max;
        public final float min;

        public Day(int weatherCode, float max, float min) {
            this.weatherCode = weatherCode;
            this.max = max;
            this.min = min;
        }
    }

    public final Float temperature;
    public final Integer weatherCode;
    public final Float humidity;
    public final Float windSpeed;
    public final Integer windDirection;
    public final Float todayMax;
    public final Float todayMin;
    public final String sunrise;
    public final String sunset;
    /** Сегодня первым, затем следующие 3 дня. */
    public final List<Day> days;

    public WeatherData(Float temperature, Integer weatherCode,
                       Float humidity, Float windSpeed, Integer windDirection,
                       Float todayMax, Float todayMin,
                       String sunrise, String sunset,
                       List<Day> days) {
        this.temperature = temperature;
        this.weatherCode = weatherCode;
        this.humidity = humidity;
        this.windSpeed = windSpeed;
        this.windDirection = windDirection;
        this.todayMax = todayMax;
        this.todayMin = todayMin;
        this.sunrise = sunrise;
        this.sunset = sunset;
        this.days = days == null ? new ArrayList<Day>() : days;
    }
}
