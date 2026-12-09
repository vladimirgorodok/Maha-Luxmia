package com.personal.clock;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.BatteryManager;
import android.os.Handler;
import android.os.Looper;

/**
 * Состояние системы для верхней строки: имя Wi-Fi-сети и заряд батареи.
 * Раз в 30 секунд перечитывает SSID; заряд обновляет broadcast.
 */
public final class SystemStatus {

    public interface Callback {
        void onStatus(String wifiName, int batteryPercent, boolean charging);
    }

    private static final long REFRESH_MS = 30_000L;

    private final Context context;
    private final Callback callback;
    private final Handler handler = new Handler(Looper.getMainLooper());

    private String wifiName = "Wi-Fi";
    private int batteryPercent = -1;
    private boolean charging;
    private boolean started;

    private final BroadcastReceiver batteryReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context ctx, Intent intent) {
            readBattery(intent);
            emit();
        }
    };

    private final Runnable tick = new Runnable() {
        @Override
        public void run() {
            readWifi();
            readBattery(null);
            emit();
            if (started) {
                handler.postDelayed(this, REFRESH_MS);
            }
        }
    };

    public SystemStatus(Context context, Callback callback) {
        this.context = context.getApplicationContext();
        this.callback = callback;
    }

    public void start() {
        if (started) {
            return;
        }
        started = true;
        IntentFilter filter = new IntentFilter(Intent.ACTION_BATTERY_CHANGED);
        try {
            context.registerReceiver(batteryReceiver, filter);
        } catch (Throwable ignored) {
            // некоторых прошивках регистрация недоступна — обновимся опросом
        }
        readWifi();
        readBattery(null);
        emit();
        handler.postDelayed(tick, REFRESH_MS);
    }

    public void stop() {
        started = false;
        handler.removeCallbacksAndMessages(null);
        try {
            context.unregisterReceiver(batteryReceiver);
        } catch (Throwable ignored) {
            // не был зарегистрирован
        }
    }

    public void refresh() {
        readWifi();
        readBattery(null);
        emit();
    }

    private void emit() {
        callback.onStatus(wifiName, batteryPercent, charging);
    }

    private void readBattery(Intent intent) {
        try {
            BatteryManager manager = (BatteryManager) context.getSystemService(Context.BATTERY_SERVICE);
            if (manager != null) {
                int level = manager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY);
                if (level >= 0) {
                    batteryPercent = Math.min(100, level);
                }
            }
            Intent state = intent != null ? intent : context.registerReceiver(null,
                    new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
            if (state != null) {
                int level = state.getIntExtra(BatteryManager.EXTRA_LEVEL, -1);
                int scale = state.getIntExtra(BatteryManager.EXTRA_SCALE, -1);
                if (level >= 0 && scale > 0) {
                    batteryPercent = Math.round(level * 100f / scale);
                }
                int status = state.getIntExtra(BatteryManager.EXTRA_STATUS, -1);
                charging = status == BatteryManager.BATTERY_STATUS_CHARGING
                        || status == BatteryManager.BATTERY_STATUS_FULL;
            }
        } catch (Throwable ignored) {
            // нет данных — оставляем прошлое значение
        }
    }

    private void readWifi() {
        try {
            ConnectivityManager cm = (ConnectivityManager)
                    context.getSystemService(Context.CONNECTIVITY_SERVICE);
            boolean connected = false;
            if (cm != null) {
                NetworkCapabilities caps = cm.getNetworkCapabilities(cm.getActiveNetwork());
                connected = caps != null && caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI);
            }
            if (!connected) {
                wifiName = "Нет Wi-Fi";
                return;
            }
            WifiManager wm = (WifiManager) context.getApplicationContext()
                    .getSystemService(Context.WIFI_SERVICE);
            if (wm == null) {
                wifiName = "Wi-Fi";
                return;
            }
            WifiInfo info = wm.getConnectionInfo();
            String ssid = info == null ? null : info.getSSID();
            if (ssid == null) {
                wifiName = "Wi-Fi";
                return;
            }
            // Android отдаёт имя в кавычках; без разрешения — <unknown ssid>.
            if (ssid.length() > 1 && ssid.startsWith("\"") && ssid.endsWith("\"")) {
                ssid = ssid.substring(1, ssid.length() - 1);
            }
            if (ssid.isEmpty() || ssid.startsWith("<")) {
                wifiName = "Wi-Fi";
            } else {
                wifiName = ssid;
            }
        } catch (Throwable th) {
            wifiName = "Wi-Fi";
        }
    }
}
