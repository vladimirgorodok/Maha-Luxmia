package com.personal.clock;

import android.location.Address;
import android.location.Geocoder;
import android.os.Handler;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ClockActivity.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0016\u0010\u0006\u001a\u00020\u00032\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bH\u0016¨\u0006\n"}, d2 = {"com/personal/clock/ClockActivity$updateLocationName$1$1", "Landroid/location/Geocoder$GeocodeListener;", "onError", "", "errorMessage", "", "onGeocode", "addresses", "", "Landroid/location/Address;", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class ClockActivity$updateLocationName$1$1 implements Geocoder.GeocodeListener {
    final /* synthetic */ double $latitude;
    final /* synthetic */ double $longitude;
    final /* synthetic */ ClockActivity this$0;

    ClockActivity$updateLocationName$1$1(ClockActivity $receiver, double $latitude, double $longitude) {
        this.this$0 = $receiver;
        this.$latitude = $latitude;
        this.$longitude = $longitude;
    }

    @Override // android.location.Geocoder.GeocodeListener
    public void onGeocode(List<Address> addresses) {
        String locality;
        Intrinsics.checkNotNullParameter(addresses, "addresses");
        Address it = (Address) CollectionsKt.firstOrNull((List) addresses);
        if (it != null) {
            locality = it.getLocality();
            if (locality == null && (locality = it.getSubAdminArea()) == null) {
                locality = it.getAdminArea();
            }
        } else {
            locality = null;
        }
        final String name = locality;
        String str = name;
        if (!(str == null || StringsKt.isBlank(str))) {
            Handler handler = this.this$0.mainHandler;
            final ClockActivity clockActivity = this.this$0;
            final double d = this.$latitude;
            final double d2 = this.$longitude;
            handler.post(new Runnable() { // from class: com.personal.clock.ClockActivity$updateLocationName$1$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ClockActivity$updateLocationName$1$1.onGeocode$lambda$1(clockActivity, d, d2, name);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onGeocode$lambda$1(ClockActivity this$0, double $latitude, double $longitude, String $name) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        ClockView clockView = this$0.clockView;
        if (clockView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("clockView");
            clockView = null;
        }
        clockView.setLocation($latitude, $longitude, $name);
    }

    @Override // android.location.Geocoder.GeocodeListener
    public void onError(String errorMessage) {
    }
}
