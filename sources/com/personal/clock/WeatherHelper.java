package com.personal.clock;

import android.os.Handler;
import android.os.Looper;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.io.CloseableKt;
import kotlin.io.ConstantsKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import org.json.JSONObject;

/* JADX INFO: compiled from: WeatherHelper.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0010\b\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0003\u0018\u00002\u00020\u0001B#\u0012\u001c\u0010\u0002\u001a\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u0005\u0012\u0004\u0012\u00020\u00060\u0003¢\u0006\u0002\u0010\u0007J\u0016\u0010\f\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eJ\u0006\u0010\u0010\u001a\u00020\u0006R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R$\u0010\u0002\u001a\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u0005\u0012\u0004\u0012\u00020\u00060\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/personal/clock/WeatherHelper;", "", "onResult", "Lkotlin/Function2;", "", "", "", "(Lkotlin/jvm/functions/Function2;)V", "executor", "Ljava/util/concurrent/ExecutorService;", "mainHandler", "Landroid/os/Handler;", "fetch", "latitude", "", "longitude", "shutdown", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class WeatherHelper {
    private final ExecutorService executor;
    private final Handler mainHandler;
    private final Function2<Float, Integer, Unit> onResult;

    /* JADX WARN: Multi-variable type inference failed */
    public WeatherHelper(Function2<Float, Integer, Unit> onResult) {
        Intrinsics.checkNotNullParameter(onResult, "onResult");
        this.onResult = onResult;
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
        Intrinsics.checkNotNullExpressionValue(executorServiceNewSingleThreadExecutor, "newSingleThreadExecutor(...)");
        this.executor = executorServiceNewSingleThreadExecutor;
        this.mainHandler = new Handler(Looper.getMainLooper());
    }

    public final void fetch(final double latitude, final double longitude) {
        this.executor.execute(new Runnable() { // from class: com.personal.clock.WeatherHelper$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                WeatherHelper.fetch$lambda$2(latitude, longitude, WeatherHelper.this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r6v12, types: [T, java.lang.Integer] */
    /* JADX WARN: Type inference failed for: r6v9, types: [T, java.lang.Float] */
    public static final void fetch$lambda$2(double $latitude, double $longitude, final WeatherHelper this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        final Ref.ObjectRef<Float> temperature = new Ref.ObjectRef<>();
        final Ref.ObjectRef<Integer> code = new Ref.ObjectRef<>();
        try {
            URL url = new URL("https://api.open-meteo.com/v1/forecast?latitude=" + $latitude + "&longitude=" + $longitude + "&current=temperature_2m,weather_code&timezone=auto");
            URLConnection uRLConnectionOpenConnection = url.openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection connection = (HttpURLConnection) uRLConnectionOpenConnection;
            connection.setConnectTimeout(6000);
            connection.setReadTimeout(6000);
            InputStream inputStream = connection.getInputStream();
            Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
            Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, ConstantsKt.DEFAULT_BUFFER_SIZE);
            try {
                BufferedReader it = bufferedReader;
                String body = TextStreamsKt.readText(it);
                CloseableKt.closeFinally(bufferedReader, null);
                JSONObject current = new JSONObject(body).getJSONObject("current");
                temperature.element = Float.valueOf((float) current.getDouble("temperature_2m"));
                code.element = Integer.valueOf(current.getInt("weather_code"));
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(bufferedReader, th);
                    throw th2;
                }
            }
        } catch (Exception e) {
        }
        this$0.mainHandler.post(new Runnable() { // from class: com.personal.clock.WeatherHelper$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                WeatherHelper.fetch$lambda$2$lambda$1(this$0, temperature, code);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public static final void fetch$lambda$2$lambda$1(WeatherHelper this$0, Ref.ObjectRef<Float> temperature, Ref.ObjectRef<Integer> code) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(temperature, "$temperature");
        Intrinsics.checkNotNullParameter(code, "$code");
        this$0.onResult.invoke(temperature.element, code.element);
    }

    public final void shutdown() {
        this.executor.shutdownNow();
        this.mainHandler.removeCallbacksAndMessages(null);
    }
}
