package com.personal.clock;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.TextView;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: SettingsActivity.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014¨\u0006\b"}, d2 = {"Lcom/personal/clock/SettingsActivity;", "Landroid/app/Activity;", "()V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "Companion", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class SettingsActivity extends Activity {
    private static final LocalDate DEFAULT_BIRTH_DATE;
    public static final String KEY_BIRTH_DATE = "birth_date";
    public static final String PREFS_NAME = "clock_prefs";

    /* ----- Тема экрана настроек ----- */
    public static final String KEY_SETTINGS_THEME = "settings_theme";

    /* ----- Блок «ИИ» ----- */
    public static final String KEY_AI_PROVIDER = "ai_provider";
    public static final String KEY_AI_BASE_URL = "ai_base_url";
    public static final String KEY_AI_API_KEY = "ai_api_key";
    public static final String KEY_AI_MODEL = "ai_model";
    public static final String KEY_AI_CONFIGURED = "ai_configured";

    /* ----- Автопроверка версии ----- */
    public static final String KEY_UPDATE_REPO = "update_repo";
    public static final String KEY_UPDATE_LAST_CHECK = "update_last_check";
    /* Репозиторий GitHub для проверки релизов по умолчанию. Легко
       переопределяется полем в настройках (ключ update_repo). */
    public static final String DEFAULT_UPDATE_REPO = "vladimirgorodok/Maha-Luxmia";

    private ExecutorService executor;
    private Handler mainHandler;

    /* Цвета текущей темы настроек (заполняются в onCreate). */
    private int bgColor;
    private int titleColor;
    private int sectionColor;
    private int labelColor;
    private int hintColor;
    private int fieldBgColor;
    private int fieldTextColor;

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        final SharedPreferences prefs = getSharedPreferences(PREFS_NAME, 0);
        this.executor = Executors.newSingleThreadExecutor();
        this.mainHandler = new Handler(Looper.getMainLooper());
        boolean light = "light".equals(prefs.getString(KEY_SETTINGS_THEME, "dark"));
        applyThemeColors(light);

        float density = getResources().getDisplayMetrics().density;
        LinearLayout layout = new LinearLayout(this);
        layout.setOrientation(1);
        layout.setPadding(onCreate$dp(density, 24), onCreate$dp(density, 32), onCreate$dp(density, 24), onCreate$dp(density, 24));
        layout.setBackgroundColor(this.bgColor);
        layout.addView(title("Настройки"));

        /* ===== Переключатель темы настроек ===== */
        CheckBox themeToggle = new CheckBox(this);
        themeToggle.setText("Светлое оформление настроек");
        themeToggle.setTextColor(this.labelColor);
        themeToggle.setChecked(light);
        themeToggle.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                prefs.edit().putString(KEY_SETTINGS_THEME, isChecked ? "light" : "dark").apply();
                recreate();
            }
        });
        layout.addView(themeToggle);

        /* ===== Дата рождения ===== */
        layout.addView(label("Дата рождения"));
        final DatePicker picker = new DatePicker(this);
        picker.setMaxDate(System.currentTimeMillis());
        LocalDate initialDate = readBirthDate(prefs);
        picker.updateDate(initialDate.getYear(), initialDate.getMonthValue() - 1, initialDate.getDayOfMonth());
        layout.addView(picker, new LinearLayout.LayoutParams(-1, -2));
        layout.addView(hint("Код дня = цифра сегодняшней даты (по Москве) + цифра даты рождения, сведённая к одной цифре. Он показывается крупно на циферблате и вспыхивает, когда стрелка проходит эту цифру."));
        Button saveButton = new Button(this);
        saveButton.setText("Сохранить дату рождения");
        saveButton.setOnClickListener(new View.OnClickListener() {
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LocalDate date = LocalDate.of(picker.getYear(), picker.getMonth() + 1, picker.getDayOfMonth());
                prefs.edit().putString(KEY_BIRTH_DATE, date.toString()).apply();
                setResult(-1);
                finish();
            }
        });
        LinearLayout.LayoutParams saveParams = new LinearLayout.LayoutParams(-1, -2);
        saveParams.topMargin = onCreate$dp(density, 24);
        layout.addView(saveButton, saveParams);

        /* ===== Раздел «Виджеты» ===== */
        layout.addView(sectionTitle("Виджеты на экране"));
        layout.addView(hint("Что показывать поверх циферблата. Изменения применяются сразу."));
        addWidgetToggle(layout, prefs, ClockView.WIDGET_WIFI, "Wi-Fi (имя сети)");
        addWidgetToggle(layout, prefs, ClockView.WIDGET_BATTERY, "Батарея");
        addWidgetToggle(layout, prefs, ClockView.WIDGET_MOON, "Луна");
        addWidgetToggle(layout, prefs, ClockView.WIDGET_FORECAST, "Прогноз на 4 дня");
        addWidgetToggle(layout, prefs, ClockView.WIDGET_SUN, "Восход и закат");

        /* ===== Раздел «HUD» (зеркальный экран) ===== */
        layout.addView(sectionTitle("HUD (зеркальный экран)"));
        layout.addView(hint("Тот же экран, но отражённый по горизонтали и в своём цвете. Включается и выключается тапом по виджету времени в правом верхнем углу. Настройки применяются сразу."));
        addPrefSeek(layout, density, prefs, ClockView.MIRROR_KEY_BRIGHTNESS, "Яркость", 100, 0, 200, "%");
        addPrefSeek(layout, density, prefs, ClockView.MIRROR_KEY_SATURATION, "Насыщенность", 100, 0, 150, "%");
        layout.addView(label("Оттенок (цвет HUD)"));
        addHueSpinner(layout, prefs);

        /* ===== Раздел «Тема экрана» ===== */
        layout.addView(sectionTitle("Тема главного экрана"));
        layout.addView(hint("По умолчанию палитра меняется по высоте Солнца (ночь/сумерки/день). Выбор темы применяет её статически, независимо от солнца."));
        layout.addView(label("Тема"));
        addThemeSpinner(layout, prefs);

        /* ===== Раздел «ИИ» (сворачиваемый) ===== */
        addAiBlock(layout, density, prefs);

        /* ===== Раздел «Обновление» ===== */
        layout.addView(sectionTitle("Обновление"));
        layout.addView(label("GitHub-репозиторий (owner/repo)"));
        EditText repoField = field();
        repoField.setText(prefs.getString(KEY_UPDATE_REPO, DEFAULT_UPDATE_REPO));
        repoField.setInputType(InputType.TYPE_CLASS_TEXT);
        repoField.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View v, boolean hasFocus) {
                if (!hasFocus) {
                    prefs.edit().putString(KEY_UPDATE_REPO, ((EditText) v).getText().toString().trim()).apply();
                }
            }
        });
        layout.addView(repoField);
        TextView updateStatus = statusText();
        layout.addView(updateStatus);
        addUpdateButton(layout, density, prefs, repoField, updateStatus);

        ScrollView scroll = new ScrollView(this);
        scroll.setBackgroundColor(this.bgColor);
        scroll.addView(layout, new ViewGroup.LayoutParams(-1, -2));
        setContentView(scroll);

        /* Ненавязчивая автопроверка версии при открытии настроек (не чаще раза в сутки). */
        autoCheckUpdate(prefs, updateStatus);
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        if (this.executor != null) {
            this.executor.shutdownNow();
        }
        super.onDestroy();
    }

    private void applyThemeColors(boolean light) {
        if (light) {
            this.bgColor = Color.parseColor("#F4F7FB");
            this.titleColor = Color.parseColor("#14202E");
            this.sectionColor = Color.parseColor("#1565C0");
            this.labelColor = Color.parseColor("#37474F");
            this.hintColor = Color.parseColor("#78909C");
            this.fieldBgColor = Color.parseColor("#FFFFFF");
            this.fieldTextColor = Color.parseColor("#14202E");
        } else {
            this.bgColor = Color.parseColor("#0B1222");
            this.titleColor = Color.parseColor("#E8F0FF");
            this.sectionColor = Color.parseColor("#7FB0FF");
            this.labelColor = Color.parseColor("#B9C6DA");
            this.hintColor = Color.parseColor("#7F92AC");
            this.fieldBgColor = Color.parseColor("#162138");
            this.fieldTextColor = Color.parseColor("#E8F0FF");
        }
    }

    private static LocalDate readBirthDate(SharedPreferences prefs) {
        String stored = prefs.getString(KEY_BIRTH_DATE, null);
        if (stored != null) {
            try {
                return LocalDate.parse(stored);
            } catch (Throwable th) {
                return DEFAULT_BIRTH_DATE;
            }
        }
        return DEFAULT_BIRTH_DATE;
    }

    /* ======================= Блок «ИИ» ======================= */

    private void addAiBlock(LinearLayout layout, float density, final SharedPreferences prefs) {
        final boolean[] expanded = {!prefs.getBoolean(KEY_AI_CONFIGURED, false)};
        final LinearLayout body = new LinearLayout(this);
        body.setOrientation(1);

        final TextView header = sectionTitle("ИИ  " + (expanded[0] ? "▾" : "▸") + (prefs.getBoolean(KEY_AI_CONFIGURED, false) ? "   (настроено)" : ""));
        header.setOnClickListener(new View.OnClickListener() {
            @Override // android.view.View.OnClickListener
            public final void onClick(View v) {
                expanded[0] = !expanded[0];
                header.setText("ИИ  " + (expanded[0] ? "▾" : "▸") + (prefs.getBoolean(KEY_AI_CONFIGURED, false) ? "   (настроено)" : ""));
                body.setVisibility(expanded[0] ? View.VISIBLE : View.GONE);
            }
        });
        layout.addView(header);
        layout.addView(body);
        body.setVisibility(expanded[0] ? View.VISIBLE : View.GONE);

        body.addView(label("Провайдер"));
        final Spinner provider = new Spinner(this);
        ArrayAdapter<String> providerAdapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, new String[]{"Custom (Base URL + ключ)"});
        providerAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        provider.setAdapter(providerAdapter);
        body.addView(provider, new LinearLayout.LayoutParams(-1, -2));

        body.addView(label("Base URL"));
        final EditText baseUrl = field();
        baseUrl.setText(prefs.getString(KEY_AI_BASE_URL, ""));
        baseUrl.setHint("https://api.example.com/v1");
        body.addView(baseUrl);

        body.addView(label("API-ключ"));
        final EditText apiKey = field();
        apiKey.setText(prefs.getString(KEY_AI_API_KEY, ""));
        apiKey.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        body.addView(apiKey);

        final TextView status = statusText();
        body.addView(status);

        body.addView(label("Модель"));
        final Spinner models = new Spinner(this);
        ArrayAdapter<String> modelsAdapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, new ArrayList<>(java.util.Collections.singletonList("—")));
        modelsAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        models.setAdapter(modelsAdapter);
        String storedModel = prefs.getString(KEY_AI_MODEL, "");
        body.addView(models, new LinearLayout.LayoutParams(-1, -2));

        final List<String> modelIds = new ArrayList<>();
        final boolean[] suppress = {false};
        if (storedModel != null && !storedModel.isEmpty()) {
            suppress[0] = true;
            modelIds.add(storedModel);
            modelsAdapter.clear();
            modelsAdapter.add(storedModel);
            modelsAdapter.notifyDataSetChanged();
            suppress[0] = false;
        }
        models.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public final void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                if (suppress[0] || position < 0 || position >= modelIds.size()) {
                    return;
                }
                String chosen = modelIds.get(position);
                if (chosen == null || chosen.equals(prefs.getString(KEY_AI_MODEL, ""))) {
                    return;
                }
                prefs.edit().putString(KEY_AI_MODEL, chosen).putBoolean(KEY_AI_CONFIGURED, true).apply();
                /* После успешной настройки блок сворачивается. */
                expanded[0] = false;
                body.setVisibility(View.GONE);
                header.setText("ИИ  ▸   (настроено)");
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public final void onNothingSelected(AdapterView<?> parent) {
            }
        });

        Button check = new Button(this);
        check.setText("Проверить");
        check.setOnClickListener(new View.OnClickListener() {
            @Override // android.view.View.OnClickListener
            public final void onClick(View v) {
                String url = baseUrl.getText().toString().trim();
                String key = apiKey.getText().toString().trim();
                prefs.edit().putString(KEY_AI_PROVIDER, "custom")
                        .putString(KEY_AI_BASE_URL, url)
                        .putString(KEY_AI_API_KEY, key).apply();
                status.setText("Проверяю…");
                checkModels(url, key, status, modelsAdapter, modelIds);
            }
        });
        body.addView(check);
    }

    /* GET {baseUrl}/models c Authorization: Bearer (OpenAI-совместимый). */
    private void checkModels(final String baseUrl, final String apiKey, final TextView status, final ArrayAdapter<String> modelsAdapter, final List<String> modelIds) {
        this.executor.execute(new Runnable() {
            @Override // java.lang.Runnable
            public final void run() {
                final String result = fetchModels(baseUrl, apiKey);
                SettingsActivity.this.mainHandler.post(new Runnable() {
                    @Override // java.lang.Runnable
                    public final void run() {
                        if (result == null) {
                            status.setText("Ошибка: пустой ответ");
                            return;
                        }
                        if (result.startsWith("!")) {
                            status.setText("Ошибка: " + result.substring(1));
                            return;
                        }
                        String[] ids = result.split("\n");
                        modelIds.clear();
                        modelsAdapter.clear();
                        for (String id : ids) {
                            if (!id.isEmpty()) {
                                modelIds.add(id);
                                modelsAdapter.add(id);
                            }
                        }
                        if (modelIds.isEmpty()) {
                            status.setText("Ошибка: список моделей пуст");
                        } else {
                            modelsAdapter.notifyDataSetChanged();
                            status.setText("ОК: загружено моделей — " + modelIds.size() + ". Выберите модель.");
                        }
                    }
                });
            }
        });
    }

    /* Возвращает список id через \n, либо строку с ведущим '!' при ошибке. */
    private static String fetchModels(String baseUrl, String apiKey) {
        if (baseUrl == null || baseUrl.isEmpty()) {
            return "!Base URL не задан";
        }
        String root = baseUrl.endsWith("/") ? baseUrl.substring(0, baseUrl.length() - 1) : baseUrl;
        HttpURLConnection connection = null;
        try {
            URL url = new URL(root + "/models");
            connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("GET");
            connection.setConnectTimeout(8000);
            connection.setReadTimeout(8000);
            connection.setRequestProperty("Authorization", "Bearer " + apiKey);
            connection.setRequestProperty("Accept", "application/json");
            int code = connection.getResponseCode();
            InputStream stream = code >= 200 && code < 300 ? connection.getInputStream() : connection.getErrorStream();
            String body = readStream(stream);
            if (code < 200 || code >= 300) {
                return "!HTTP " + code + ": " + trim(body, 200);
            }
            JSONArray array;
            JSONObject json = new JSONObject(body);
            if (json.has("data")) {
                array = json.getJSONArray("data");
            } else if (json.has("models")) {
                array = json.getJSONArray("models");
            } else {
                array = null;
            }
            StringBuilder sb = new StringBuilder();
            if (array != null) {
                for (int i = 0; i < array.length(); i++) {
                    Object item = array.get(i);
                    String id;
                    if (item instanceof JSONObject) {
                        id = ((JSONObject) item).optString("id", ((JSONObject) item).optString("name", ""));
                    } else {
                        id = String.valueOf(item);
                    }
                    if (!id.isEmpty()) {
                        if (sb.length() > 0) {
                            sb.append('\n');
                        }
                        sb.append(id);
                    }
                }
            }
            return sb.toString();
        } catch (Exception e) {
            return "!" + e.getClass().getSimpleName() + ": " + trim(e.getMessage(), 160);
        } finally {
            if (connection != null) {
                connection.disconnect();
            }
        }
    }

    private static String readStream(InputStream stream) throws Exception {
        if (stream == null) {
            return "";
        }
        BufferedReader reader = new BufferedReader(new InputStreamReader(stream, "UTF-8"));
        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) {
            sb.append(line);
        }
        reader.close();
        return sb.toString();
    }

    /* ======================= Автопроверка версии ======================= */

    private void autoCheckUpdate(final SharedPreferences prefs, final TextView status) {
        long last = prefs.getLong(KEY_UPDATE_LAST_CHECK, 0L);
        long dayMs = 24L * 60L * 60L * 1000L;
        if (System.currentTimeMillis() - last < dayMs) {
            return;
        }
        prefs.edit().putLong(KEY_UPDATE_LAST_CHECK, System.currentTimeMillis()).apply();
        checkUpdate(prefs, status);
    }

    private void addUpdateButton(LinearLayout layout, float density, final SharedPreferences prefs, final EditText repoField, final TextView status) {
        Button button = new Button(this);
        button.setText("Проверить обновление");
        button.setOnClickListener(new View.OnClickListener() {
            @Override // android.view.View.OnClickListener
            public final void onClick(View v) {
                prefs.edit().putString(KEY_UPDATE_REPO, repoField.getText().toString().trim()).apply();
                status.setText("Проверяю…");
                checkUpdate(prefs, status);
            }
        });
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.topMargin = onCreate$dp(density, 8);
        layout.addView(button, params);
    }

    private void checkUpdate(final SharedPreferences prefs, final TextView status) {
        final String repo = prefs.getString(KEY_UPDATE_REPO, DEFAULT_UPDATE_REPO);
        final String current = versionName();
        this.executor.execute(new Runnable() {
            @Override // java.lang.Runnable
            public final void run() {
                final String latest = fetchLatestTag(repo);
                SettingsActivity.this.mainHandler.post(new Runnable() {
                    @Override // java.lang.Runnable
                    public final void run() {
                        if (latest == null) {
                            status.setText("Не удалось проверить (repo: " + repo + ")");
                            return;
                        }
                        if (latest.startsWith("!")) {
                            status.setText("Ошибка проверки: " + latest.substring(1));
                            return;
                        }
                        String tag = latest.startsWith("v") ? latest.substring(1) : latest;
                        if (isNewer(tag, current)) {
                            final String releaseUrl = "https://github.com/" + repo + "/releases/latest";
                            status.setText("Доступна новая версия " + tag + " (у вас " + current + "). Открыть релиз");
                            status.setTextColor(Color.parseColor("#FFB300"));
                            status.setOnClickListener(new View.OnClickListener() {
                                @Override // android.view.View.OnClickListener
                                public final void onClick(View v) {
                                    try {
                                        startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(releaseUrl)));
                                    } catch (Throwable th) {
                                    }
                                }
                            });
                        } else {
                            status.setText("У вас последняя версия (" + current + ").");
                        }
                    }
                });
            }
        });
    }

    /* GET https://api.github.com/repos/{repo}/releases/latest -> tag_name. */
    private static String fetchLatestTag(String repo) {
        if (repo == null || repo.isEmpty() || !repo.contains("/")) {
            return "!укажите репозиторий (owner/repo)";
        }
        HttpURLConnection connection = null;
        try {
            URL url = new URL("https://api.github.com/repos/" + repo + "/releases/latest");
            connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("GET");
            connection.setConnectTimeout(8000);
            connection.setReadTimeout(8000);
            connection.setRequestProperty("Accept", "application/vnd.github+json");
            connection.setRequestProperty("User-Agent", "personal-clock");
            int code = connection.getResponseCode();
            String body = readStream(code >= 200 && code < 300 ? connection.getInputStream() : connection.getErrorStream());
            if (code < 200 || code >= 300) {
                return "!HTTP " + code;
            }
            JSONObject json = new JSONObject(body);
            String tag = json.optString("tag_name", "");
            return tag.isEmpty() ? "!нет tag_name" : tag;
        } catch (Exception e) {
            return "!" + e.getClass().getSimpleName() + ": " + trim(e.getMessage(), 160);
        } finally {
            if (connection != null) {
                connection.disconnect();
            }
        }
    }

    private String versionName() {
        try {
            return getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Throwable th) {
            return "1.0";
        }
    }

    /* Числовое сравнение версий по точкам: latest > current. */
    static boolean isNewer(String latest, String current) {
        if (latest == null || current == null) {
            return false;
        }
        String[] a = latest.split("[.\\-+]");
        String[] b = current.split("[.\\-+]");
        int n = Math.max(a.length, b.length);
        for (int i = 0; i < n; i++) {
            int x = i < a.length ? parseIntSafe(a[i]) : 0;
            int y = i < b.length ? parseIntSafe(b[i]) : 0;
            if (x != y) {
                return x > y;
            }
        }
        return false;
    }

    private static int parseIntSafe(String s) {
        try {
            return Integer.parseInt(s.trim());
        } catch (Throwable th) {
            return 0;
        }
    }

    private static String trim(String s, int max) {
        if (s == null) {
            return "";
        }
        return s.length() > max ? s.substring(0, max) : s;
    }

    /* ======================= Общие spinner/поля ======================= */

    private static final String[] THEME_NAMES = {"Аврора (по солнцу)", "Ночь", "Сумерки", "День", "Светлая", "Стекло", "Аврора (сияние)"};
    private static final String[] THEME_VALUES = {"auto", "night", "twilight", "day", "light", "glass", "aurora"};

    private void addThemeSpinner(LinearLayout layout, final SharedPreferences prefs) {
        Spinner spinner = new Spinner(this);
        ArrayAdapter<String> adapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, THEME_NAMES);
        adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        spinner.setAdapter(adapter);
        String stored = prefs.getString(ClockView.THEME_KEY_THEME, "auto");
        for (int i = 0; i < THEME_VALUES.length; i++) {
            if (THEME_VALUES[i].equals(stored)) {
                spinner.setSelection(i);
                break;
            }
        }
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public final void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                if (position >= 0 && position < THEME_VALUES.length) {
                    prefs.edit().putString(ClockView.THEME_KEY_THEME, THEME_VALUES[position]).apply();
                }
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public final void onNothingSelected(AdapterView<?> parent) {
            }
        });
        layout.addView(spinner, new LinearLayout.LayoutParams(-1, -2));
    }

    private static final String[] HUE_NAMES = {"Авто (синий)", "Янтарный", "Голубой", "Зелёный", "Розовый", "Фиолетовый", "Красный", "Белый"};
    private static final int[] HUE_VALUES = {0, -15196, -7277665, -8265317, -30311, -65425, -65536, -657408};

    private void addHueSpinner(LinearLayout layout, final SharedPreferences prefs) {
        Spinner spinner = new Spinner(this);
        ArrayAdapter<String> adapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, HUE_NAMES);
        adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        spinner.setAdapter(adapter);
        int stored = prefs.getInt(ClockView.MIRROR_KEY_HUE, 0);
        for (int i = 0; i < HUE_VALUES.length; i++) {
            if (HUE_VALUES[i] == stored) {
                spinner.setSelection(i);
                break;
            }
        }
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public final void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                if (position >= 0 && position < HUE_VALUES.length) {
                    prefs.edit().putInt(ClockView.MIRROR_KEY_HUE, HUE_VALUES[position]).apply();
                }
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public final void onNothingSelected(AdapterView<?> parent) {
            }
        });
        layout.addView(spinner, new LinearLayout.LayoutParams(-1, -2));
    }

    private TextView title(String text) {
        TextView view = new TextView(this);
        view.setText(text);
        view.setTextSize(22.0f);
        view.setTextColor(this.titleColor);
        return view;
    }

    private TextView sectionTitle(String text) {
        TextView view = new TextView(this);
        view.setText(text);
        view.setTextSize(20.0f);
        view.setTextColor(this.sectionColor);
        view.setPadding(0, onCreate$dp(getResources().getDisplayMetrics().density, 32), 0, onCreate$dp(getResources().getDisplayMetrics().density, 8));
        return view;
    }

    private TextView label(String text) {
        TextView view = new TextView(this);
        view.setText(text);
        view.setTextSize(16.0f);
        view.setTextColor(this.labelColor);
        view.setPadding(0, onCreate$dp(getResources().getDisplayMetrics().density, 16), 0, onCreate$dp(getResources().getDisplayMetrics().density, 6));
        return view;
    }

    private TextView hint(String text) {
        TextView view = new TextView(this);
        view.setText(text);
        view.setTextSize(13.0f);
        view.setTextColor(this.hintColor);
        view.setPadding(0, onCreate$dp(getResources().getDisplayMetrics().density, 10), 0, 0);
        return view;
    }

    private TextView statusText() {
        TextView view = new TextView(this);
        view.setTextSize(14.0f);
        view.setTextColor(this.hintColor);
        view.setPadding(0, onCreate$dp(getResources().getDisplayMetrics().density, 8), 0, 0);
        return view;
    }

    private EditText field() {
        EditText view = new EditText(this);
        view.setTextColor(this.fieldTextColor);
        view.setHintTextColor(this.hintColor);
        view.setBackgroundColor(this.fieldBgColor);
        view.setPadding(onCreate$dp(getResources().getDisplayMetrics().density, 10), onCreate$dp(getResources().getDisplayMetrics().density, 10), onCreate$dp(getResources().getDisplayMetrics().density, 10), onCreate$dp(getResources().getDisplayMetrics().density, 10));
        view.setInputType(InputType.TYPE_CLASS_TEXT);
        return view;
    }

    private void addWidgetToggle(LinearLayout layout, final SharedPreferences prefs,
                                 final String key, String name) {
        CheckBox box = new CheckBox(this);
        box.setText(name);
        box.setTextColor(this.labelColor);
        box.setChecked(prefs.getBoolean(key, true));
        box.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                prefs.edit().putBoolean(key, isChecked).apply();
            }
        });
        layout.addView(box);
    }

    private void addPrefSeek(LinearLayout layout, float density, final SharedPreferences prefs, final String key, String name, int defVal, int min, int max, String suffix) {
        final TextView valueLabel = new TextView(this);
        valueLabel.setTextColor(this.labelColor);
        valueLabel.setTextSize(14.0f);
        valueLabel.setPadding(0, onCreate$dp(density, 14), 0, 0);
        int stored = prefs.getInt(key, defVal);
        valueLabel.setText(name + ": " + stored + suffix);
        layout.addView(valueLabel);
        SeekBar bar = new SeekBar(this);
        bar.setMax(max - min);
        bar.setProgress(stored - min);
        bar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public final void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                int value = progress + min;
                valueLabel.setText(keyLabel(key) + ": " + value + keySuffix(key));
                prefs.edit().putInt(key, value).apply();
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public final void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public final void onStopTrackingTouch(SeekBar seekBar) {
            }
        });
        layout.addView(bar);
    }

    private static String keyLabel(String key) {
        if (ClockView.MIRROR_KEY_BRIGHTNESS.equals(key)) {
            return "Яркость";
        }
        if (ClockView.MIRROR_KEY_SATURATION.equals(key)) {
            return "Насыщенность";
        }
        return "Значение";
    }

    private static String keySuffix(String key) {
        return "%";
    }

    private static final int onCreate$dp(float density, int value) {
        return (int) (value * density);
    }

    static {
        LocalDate localDateOf = LocalDate.of(1990, 1, 1);
        Intrinsics.checkNotNullExpressionValue(localDateOf, "of(...)");
        DEFAULT_BIRTH_DATE = localDateOf;
    }
}
