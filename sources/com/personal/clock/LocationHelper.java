package com.personal.clock;

import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import kotlin.Deprecated;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LocationHelper.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\u0018\u0000 \u00112\u00020\u0001:\u0001\u0011B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0018\u0010\u0004\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005¢\u0006\u0002\u0010\bJ\u0006\u0010\u000f\u001a\u00020\u0007J\u0006\u0010\u0010\u001a\u00020\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u0004\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"Lcom/personal/clock/LocationHelper;", "", "context", "Landroid/content/Context;", "onLocation", "Lkotlin/Function2;", "", "", "(Landroid/content/Context;Lkotlin/jvm/functions/Function2;)V", "listener", "Landroid/location/LocationListener;", "mainHandler", "Landroid/os/Handler;", "manager", "Landroid/location/LocationManager;", "start", "stop", "Companion", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class LocationHelper {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final Context context;
    private LocationListener listener;
    private final Handler mainHandler;
    private final LocationManager manager;
    private final Function2<Double, Double, Unit> onLocation;

    /* JADX WARN: Multi-variable type inference failed */
    public LocationHelper(Context context, Function2<Double, Double, Unit> onLocation) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(onLocation, "onLocation");
        this.context = context;
        this.onLocation = onLocation;
        Object systemService = this.context.getSystemService("location");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.location.LocationManager");
        this.manager = (LocationManager) systemService;
        this.mainHandler = new Handler(Looper.getMainLooper());
    }

    /* JADX INFO: compiled from: LocationHelper.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006¨\u0006\u0007"}, d2 = {"Lcom/personal/clock/LocationHelper$Companion;", "", "()V", "hasPermission", "", "context", "Landroid/content/Context;", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean hasPermission(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            return context.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0 || context.checkSelfPermission("android.permission.ACCESS_COARSE_LOCATION") == 0;
        }
    }

    public final void start() {
        Location lastKnownLocation;
        Iterable iterableListOf;
        if (INSTANCE.hasPermission(this.context)) {
            try {
                lastKnownLocation = this.manager.getLastKnownLocation("network");
                if (lastKnownLocation == null) {
                    lastKnownLocation = this.manager.getLastKnownLocation("gps");
                }
            } catch (SecurityException e) {
                lastKnownLocation = null;
            }
            Location last = lastKnownLocation;
            if (last != null) {
                this.onLocation.invoke(Double.valueOf(last.getLatitude()), Double.valueOf(last.getLongitude()));
            }
            LocationListener locationListener = new LocationListener() { // from class: com.personal.clock.LocationHelper$start$callback$1
                @Override // android.location.LocationListener
                public void onLocationChanged(Location location) {
                    Intrinsics.checkNotNullParameter(location, "location");
                    LocationHelper.this.onLocation.invoke(Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()));
                }

                @Override // android.location.LocationListener
                @Deprecated(message = "Deprecated by the platform")
                public void onStatusChanged(String provider, int status, Bundle extras) {
                }

                @Override // android.location.LocationListener
                public void onProviderEnabled(String provider) {
                    Intrinsics.checkNotNullParameter(provider, "provider");
                }

                @Override // android.location.LocationListener
                public void onProviderDisabled(String provider) {
                    Intrinsics.checkNotNullParameter(provider, "provider");
                }
            };
            this.listener = locationListener;
            boolean fine = this.context.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0;
            if (fine) {
                iterableListOf = CollectionsKt.listOf((Object[]) new String[]{"network", "gps"});
            } else {
                iterableListOf = CollectionsKt.listOf("network");
            }
            Iterable providers = iterableListOf;
            Iterable $this$forEach$iv = providers;
            for (Object element$iv : $this$forEach$iv) {
                String provider = (String) element$iv;
                try {
                    this.manager.requestLocationUpdates(provider, 600000L, 1000.0f, locationListener);
                } catch (IllegalArgumentException e2) {
                } catch (SecurityException e3) {
                }
            }
        }
    }

    public final void stop() {
        LocationListener current = this.listener;
        if (current != null) {
            try {
                this.manager.removeUpdates(current);
            } catch (SecurityException e) {
            }
        }
        this.listener = null;
        this.mainHandler.removeCallbacksAndMessages(null);
    }
}
