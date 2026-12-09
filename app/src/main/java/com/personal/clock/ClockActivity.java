package com.personal.clock;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.location.Address;
import android.location.Geocoder;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import java.time.LocalDate;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ClockActivity.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\u0083\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0015\n\u0002\b\t*\u0001\u001f\u0018\u0000 <2\u00020\u0001:\u0001<B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010!\u001a\u00020\"H\u0002J\b\u0010#\u001a\u00020\"H\u0002J\b\u0010$\u001a\u00020\"H\u0002J\u0012\u0010%\u001a\u00020\"2\b\u0010&\u001a\u0004\u0018\u00010'H\u0014J\b\u0010(\u001a\u00020\"H\u0014J$\u0010)\u001a\u00020\"2\u0006\u0010*\u001a\u00020\u000f2\u0006\u0010+\u001a\u00020\u000f2\n\b\u0002\u0010,\u001a\u0004\u0018\u00010-H\u0002J-\u0010.\u001a\u00020\"2\u0006\u0010/\u001a\u0002002\u000e\u00101\u001a\n\u0012\u0006\b\u0001\u0012\u00020-022\u0006\u00103\u001a\u000204H\u0016¢\u0006\u0002\u00105J\b\u00106\u001a\u00020\"H\u0014J\u0010\u00107\u001a\u00020\"2\u0006\u00108\u001a\u00020\tH\u0016J\b\u00109\u001a\u00020\"H\u0002J\b\u0010:\u001a\u00020\"H\u0002J\u0018\u0010;\u001a\u00020\"2\u0006\u0010*\u001a\u00020\u000f2\u0006\u0010+\u001a\u00020\u000fH\u0002R\u0016\u0010\u0003\u001a\n \u0005*\u0004\u0018\u00010\u00040\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u0012\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0010R\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u000fX\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0010R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u00020\u001fX\u0082\u0004¢\u0006\u0004\n\u0002\u0010 ¨\u0006="}, d2 = {"Lcom/personal/clock/ClockActivity;", "Landroid/app/Activity;", "()V", "background", "Ljava/util/concurrent/ExecutorService;", "kotlin.jvm.PlatformType", "clockView", "Lcom/personal/clock/ClockView;", "forceWeatherRefresh", "", "ipLocationFallback", "Ljava/lang/Runnable;", "ipLocationHelper", "Lcom/personal/clock/IpLocationHelper;", "lastLatitude", "", "Ljava/lang/Double;", "lastLongitude", "lastWeatherRequest", "", "locationHelper", "Lcom/personal/clock/LocationHelper;", "locationResolved", "locationUnavailableTimeout", "mainHandler", "Landroid/os/Handler;", "refreshPending", "refreshTimeout", "weatherHelper", "Lcom/personal/clock/WeatherHelper;", "weatherRefresh", "com/personal/clock/ClockActivity$weatherRefresh$1", "Lcom/personal/clock/ClockActivity$weatherRefresh$1;", "applyBirthDate", "", "finishRefresh", "hideSystemBars", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onDestroy", "onNewLocation", "latitude", "longitude", "name", "", "onRequestPermissionsResult", "requestCode", "", "permissions", "", "grantResults", "", "(I[Ljava/lang/String;[I)V", "onResume", "onWindowFocusChanged", "hasFocus", "refreshLocation", "startLocation", "updateLocationName", "Companion", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class ClockActivity extends Activity {
    private static final long IP_FALLBACK_DELAY_MS = 2500;
    private static final int LOCATION_REQUEST_CODE = 1001;
    private static final long LOCATION_TIMEOUT_MS = 10000;
    private static final long REFRESH_TIMEOUT_MS = 12000;
    private static final long WEATHER_REFRESH_MS = 900000;
    ClockView clockView;
    private boolean forceWeatherRefresh;
    private IpLocationHelper ipLocationHelper;
    private Double lastLatitude;
    private Double lastLongitude;
    private long lastWeatherRequest;
    private LocationHelper locationHelper;
    private boolean locationResolved;
    private boolean refreshPending;
    private WeatherHelper weatherHelper;
    private SystemStatus systemStatus;
    final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final ExecutorService background = Executors.newSingleThreadExecutor();
    private final Runnable ipLocationFallback = new Runnable() { // from class: com.personal.clock.ClockActivity$$ExternalSyntheticLambda1
        @Override // java.lang.Runnable
        public final void run() {
            ClockActivity.ipLocationFallback$lambda$0(ClockActivity.this);
        }
    };
    private final Runnable locationUnavailableTimeout = new Runnable() { // from class: com.personal.clock.ClockActivity$$ExternalSyntheticLambda2
        @Override // java.lang.Runnable
        public final void run() {
            ClockActivity.locationUnavailableTimeout$lambda$1(ClockActivity.this);
        }
    };
    private final Runnable refreshTimeout = new Runnable() { // from class: com.personal.clock.ClockActivity$$ExternalSyntheticLambda3
        @Override // java.lang.Runnable
        public final void run() {
            ClockActivity.refreshTimeout$lambda$2(ClockActivity.this);
        }
    };
    private final Runnable weatherRefresh = new Runnable() { // from class: com.personal.clock.ClockActivity$weatherRefresh$1
        @Override // java.lang.Runnable
        public void run() {
            Double latitude = ClockActivity.this.lastLatitude;
            Double longitude = ClockActivity.this.lastLongitude;
            if (latitude != null && longitude != null) {
                WeatherHelper weatherHelper = ClockActivity.this.weatherHelper;
                if (weatherHelper == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("weatherHelper");
                    weatherHelper = null;
                }
                weatherHelper.fetch(latitude.doubleValue(), longitude.doubleValue());
                ClockActivity.this.lastWeatherRequest = System.currentTimeMillis();
            }
            ClockActivity.this.mainHandler.postDelayed(this, 900000L);
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ipLocationFallback$lambda$0(ClockActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (!this$0.locationResolved) {
            IpLocationHelper ipLocationHelper = this$0.ipLocationHelper;
            if (ipLocationHelper == null) {
                Intrinsics.throwUninitializedPropertyAccessException("ipLocationHelper");
                ipLocationHelper = null;
            }
            ipLocationHelper.fetch();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void locationUnavailableTimeout$lambda$1(ClockActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (!this$0.locationResolved) {
            ClockView clockView = this$0.clockView;
            if (clockView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("clockView");
                clockView = null;
            }
            clockView.setLocationUnavailable();
            this$0.finishRefresh();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void refreshTimeout$lambda$2(ClockActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.finishRefresh();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Window window = getWindow();
        window.addFlags(128);
        if (Build.VERSION.SDK_INT >= 27) {
            setShowWhenLocked(true);
            setTurnScreenOn(true);
        } else {
            window.addFlags(2621440);
        }
        ClockView clockView = null;
        this.clockView = new ClockView(this);
        ClockView clockView2 = this.clockView;
        if (clockView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("clockView");
            clockView2 = null;
        }
        setContentView(clockView2);
        ClockView clockView3 = this.clockView;
        if (clockView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("clockView");
            clockView3 = null;
        }
        clockView3.setOnSettingsClickListener(new Function0<Unit>() { // from class: com.personal.clock.ClockActivity.onCreate.2

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                ClockActivity.this.startActivity(new Intent(ClockActivity.this, (Class<?>) SettingsActivity.class));
            }
        });
        ClockView clockView4 = this.clockView;
        if (clockView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("clockView");
        } else {
            clockView = clockView4;
        }
        clockView.setOnLocationRefreshClickListener(new Function0<Unit>() { // from class: com.personal.clock.ClockActivity.onCreate.3

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                ClockActivity.this.refreshLocation();
            }
        });
        this.weatherHelper = new WeatherHelper(new WeatherHelper.Callback() {
            @Override
            public void onWeather(WeatherData data) {
                ClockView clockView5 = ClockActivity.this.clockView;
                if (clockView5 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("clockView");
                    clockView5 = null;
                }
                if (data != null) {
                    clockView5.setWeatherData(data);
                }
                if (ClockActivity.this.refreshPending) {
                    ClockActivity.this.finishRefresh();
                }
            }
        });
        this.systemStatus = new SystemStatus(this, new SystemStatus.Callback() {
            @Override
            public void onStatus(String wifiName, int batteryPercent, boolean charging) {
                ClockView clockView = ClockActivity.this.clockView;
                if (clockView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("clockView");
                    clockView = null;
                }
                clockView.setSystemStatus(wifiName, batteryPercent, charging);
            }
        });
        this.ipLocationHelper = new IpLocationHelper(new Function3<Double, Double, String, Unit>() { // from class: com.personal.clock.ClockActivity.onCreate.5

            @Override // kotlin.jvm.functions.Function3
            public /* bridge */ /* synthetic */ Unit invoke(Double d, Double d2, String str) {
                invoke(d.doubleValue(), d2.doubleValue(), str);
                return Unit.INSTANCE;
            }

            public final void invoke(double latitude, double longitude, String city) {
                String str;
                ClockActivity clockActivity = ClockActivity.this;
                if (city != null) {
                    String it = "≈ " + city;
                    str = it;
                } else {
                    str = null;
                }
                clockActivity.onNewLocation(latitude, longitude, str);
            }
        });
        this.mainHandler.postDelayed(this.ipLocationFallback, IP_FALLBACK_DELAY_MS);
        this.mainHandler.postDelayed(this.locationUnavailableTimeout, LOCATION_TIMEOUT_MS);
        if (LocationHelper.INSTANCE.hasPermission(this)) {
            startLocation();
        } else {
            requestPermissions(locationPermissions(), LOCATION_REQUEST_CODE);
        }
    }

    /* На Android 13+ имя Wi-Fi-сети требует NEARBY_WIFI_DEVICES —
       спрашиваем при первом запуске (пользователь не вводит ничего вручную). */
    private String[] locationPermissions() {
        if (Build.VERSION.SDK_INT >= 33) {
            return new String[]{
                    "android.permission.ACCESS_FINE_LOCATION",
                    "android.permission.ACCESS_COARSE_LOCATION",
                    "android.permission.NEARBY_WIFI_DEVICES"};
        }
        return new String[]{
                "android.permission.ACCESS_FINE_LOCATION",
                "android.permission.ACCESS_COARSE_LOCATION"};
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        Intrinsics.checkNotNullParameter(permissions, "permissions");
        Intrinsics.checkNotNullParameter(grantResults, "grantResults");
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == LOCATION_REQUEST_CODE && LocationHelper.INSTANCE.hasPermission(this)) {
            startLocation();
        }
    }

    private final void startLocation() {
        if (this.locationHelper != null) {
            return;
        }
        this.locationHelper = new LocationHelper(this, new Function2<Double, Double, Unit>() { // from class: com.personal.clock.ClockActivity.startLocation.1

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Unit invoke(Double d, Double d2) {
                invoke(d.doubleValue(), d2.doubleValue());
                return Unit.INSTANCE;
            }

            public final void invoke(double latitude, double longitude) {
                ClockActivity.onNewLocation$default(ClockActivity.this, latitude, longitude, null, 4, null);
            }
        });
        LocationHelper locationHelper = this.locationHelper;
        if (locationHelper != null) {
            locationHelper.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void refreshLocation() {
        if (this.refreshPending) {
            return;
        }
        this.refreshPending = true;
        this.forceWeatherRefresh = true;
        ClockView clockView = this.clockView;
        IpLocationHelper ipLocationHelper = null;
        if (clockView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("clockView");
            clockView = null;
        }
        clockView.setLocationRefreshing(true);
        this.locationResolved = false;
        LocationHelper locationHelper = this.locationHelper;
        if (locationHelper != null) {
            locationHelper.stop();
        }
        this.locationHelper = null;
        this.mainHandler.removeCallbacks(this.ipLocationFallback);
        this.mainHandler.removeCallbacks(this.locationUnavailableTimeout);
        this.mainHandler.removeCallbacks(this.refreshTimeout);
        this.mainHandler.postDelayed(this.refreshTimeout, REFRESH_TIMEOUT_MS);
        if (LocationHelper.INSTANCE.hasPermission(this)) {
            startLocation();
            this.mainHandler.postDelayed(this.ipLocationFallback, IP_FALLBACK_DELAY_MS);
            return;
        }
        IpLocationHelper ipLocationHelper2 = this.ipLocationHelper;
        if (ipLocationHelper2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("ipLocationHelper");
        } else {
            ipLocationHelper = ipLocationHelper2;
        }
        ipLocationHelper.fetch();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void finishRefresh() {
        this.refreshPending = false;
        this.forceWeatherRefresh = false;
        this.mainHandler.removeCallbacks(this.refreshTimeout);
        ClockView clockView = this.clockView;
        if (clockView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("clockView");
            clockView = null;
        }
        clockView.setLocationRefreshing(false);
    }

    static /* synthetic */ void onNewLocation$default(ClockActivity clockActivity, double d, double d2, String str, int i, Object obj) {
        if ((i & 4) != 0) {
            str = null;
        }
        clockActivity.onNewLocation(d, d2, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onNewLocation(double latitude, double longitude, String name) {
        ClockView clockView;
        ClockView clockView2;
        long now = System.currentTimeMillis();
        Double previousLatitude = this.lastLatitude;
        Double previousLongitude = this.lastLongitude;
        boolean force = this.forceWeatherRefresh;
        boolean z = false;
        this.forceWeatherRefresh = false;
        if (previousLatitude != null && previousLongitude != null && Math.abs(latitude - previousLatitude.doubleValue()) < 0.01d && Math.abs(longitude - previousLongitude.doubleValue()) < 0.01d) {
            z = true;
        }
        boolean nearby = z;
        if (force || !nearby || now - this.lastWeatherRequest >= 600000) {
            this.locationResolved = true;
            this.mainHandler.removeCallbacks(this.ipLocationFallback);
            this.mainHandler.removeCallbacks(this.locationUnavailableTimeout);
            this.lastLatitude = Double.valueOf(latitude);
            this.lastLongitude = Double.valueOf(longitude);
            if (name != null) {
                ClockView clockView3 = this.clockView;
                if (clockView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("clockView");
                    clockView2 = null;
                } else {
                    clockView2 = clockView3;
                }
                clockView2.setLocation(latitude, longitude, name);
            } else {
                ClockView clockView4 = this.clockView;
                if (clockView4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("clockView");
                    clockView = null;
                } else {
                    clockView = clockView4;
                }
                clockView.setLocation(latitude, longitude, null);
                updateLocationName(latitude, longitude);
            }
            WeatherHelper weatherHelper = this.weatherHelper;
            if (weatherHelper == null) {
                Intrinsics.throwUninitializedPropertyAccessException("weatherHelper");
                weatherHelper = null;
            }
            weatherHelper.fetch(latitude, longitude);
            this.lastWeatherRequest = now;
            this.mainHandler.removeCallbacks(this.weatherRefresh);
            this.mainHandler.postDelayed(this.weatherRefresh, WEATHER_REFRESH_MS);
        }
    }

    private final void updateLocationName(final double latitude, final double longitude) {
        this.background.execute(new Runnable() { // from class: com.personal.clock.ClockActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                ClockActivity.updateLocationName$lambda$6(ClockActivity.this, latitude, longitude);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateLocationName$lambda$6(final ClockActivity this$0, final double $latitude, final double $longitude) {
        String locality;
        Address it;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            Geocoder geocoder = new Geocoder(this$0, Locale.getDefault());
            if (Build.VERSION.SDK_INT >= 33) {
                geocoder.getFromLocation($latitude, $longitude, 1, new ClockActivity$updateLocationName$1$1(this$0, $latitude, $longitude));
                return;
            }
            List<Address> fromLocation = geocoder.getFromLocation($latitude, $longitude, 1);
            if (fromLocation == null || (it = (Address) CollectionsKt.firstOrNull((List) fromLocation)) == null) {
                locality = null;
            } else {
                locality = it.getLocality();
                if (locality == null && (locality = it.getSubAdminArea()) == null) {
                    locality = it.getAdminArea();
                }
            }
            final String name = locality;
            String str = name;
            if (!(str == null || StringsKt.isBlank(str))) {
                this$0.mainHandler.post(new Runnable() { // from class: com.personal.clock.ClockActivity$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        ClockActivity.updateLocationName$lambda$6$lambda$5(this$0, $latitude, $longitude, name);
                    }
                });
            }
        } catch (Exception e) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateLocationName$lambda$6$lambda$5(ClockActivity this$0, double $latitude, double $longitude, String $name) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        ClockView clockView = this$0.clockView;
        if (clockView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("clockView");
            clockView = null;
        }
        clockView.setLocation($latitude, $longitude, $name);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) {
            hideSystemBars();
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        applyBirthDate();
        SystemStatus status = this.systemStatus;
        if (status != null) {
            status.start();
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        SystemStatus status = this.systemStatus;
        if (status != null) {
            status.stop();
        }
        super.onPause();
    }

    private final void applyBirthDate() {
        LocalDate localDate;
        SharedPreferences prefs = getSharedPreferences(SettingsActivity.PREFS_NAME, 0);
        ClockView clockView = null;
        String stored = prefs.getString(SettingsActivity.KEY_BIRTH_DATE, null);
        try {
            localDate = stored != null ? LocalDate.parse(stored) : null;
        } catch (Throwable th) {
            localDate = null;
        }
        LocalDate birthDate = localDate;
        ClockView clockView2 = this.clockView;
        if (clockView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("clockView");
        } else {
            clockView = clockView2;
        }
        clockView.setBirthDate(birthDate);
    }

    private final void hideSystemBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            WindowInsetsController controller = getWindow().getInsetsController();
            if (controller != null) {
                controller.hide(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars());
                controller.setSystemBarsBehavior(2);
                return;
            }
            return;
        }
        getWindow().getDecorView().setSystemUiVisibility(5894);
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        SystemStatus status = this.systemStatus;
        if (status != null) {
            status.stop();
        }
        LocationHelper locationHelper = this.locationHelper;
        if (locationHelper != null) {
            locationHelper.stop();
        }
        WeatherHelper weatherHelper = this.weatherHelper;
        IpLocationHelper ipLocationHelper = null;
        if (weatherHelper == null) {
            Intrinsics.throwUninitializedPropertyAccessException("weatherHelper");
            weatherHelper = null;
        }
        weatherHelper.shutdown();
        IpLocationHelper ipLocationHelper2 = this.ipLocationHelper;
        if (ipLocationHelper2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("ipLocationHelper");
        } else {
            ipLocationHelper = ipLocationHelper2;
        }
        ipLocationHelper.shutdown();
        this.mainHandler.removeCallbacks(this.weatherRefresh);
        this.mainHandler.removeCallbacks(this.ipLocationFallback);
        this.mainHandler.removeCallbacks(this.locationUnavailableTimeout);
        this.mainHandler.removeCallbacks(this.refreshTimeout);
        this.background.shutdownNow();
        super.onDestroy();
    }
}
