package com.personal.clock;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Insets;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.util.AttributeSet;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.KotlinVersion;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.io.encoding.Base64;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.math.MathKt;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ClockView.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000Ï\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0010\u0006\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0016\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010 \n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b+\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u001a*\u0001\u001d\u0018\u00002\u00020\u0001:\u0006Ç\u0001È\u0001É\u0001B\u001b\b\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u0006J \u0010j\u001a\u00020D2\u0006\u0010k\u001a\u00020l2\u0006\u0010m\u001a\u0002082\u0006\u0010n\u001a\u00020\u0010H\u0002J \u0010o\u001a\u00020D2\u0006\u0010p\u001a\u00020\u00172\u0006\u0010k\u001a\u00020l2\u0006\u0010m\u001a\u000208H\u0002J\u0012\u0010q\u001a\u00020D2\b\b\u0002\u0010r\u001a\u00020#H\u0002J\u0016\u0010s\u001a\b\u0012\u0004\u0012\u00020\u00170t2\u0006\u0010u\u001a\u00020\u0017H\u0002J'\u0010v\u001a\u0002082\b\u0010w\u001a\u0004\u0018\u0001082\u0006\u0010x\u001a\u0002082\u0006\u0010k\u001a\u00020lH\u0002¢\u0006\u0002\u0010yJ\b\u0010z\u001a\u00020DH\u0002J\u0010\u0010{\u001a\u00020\u00102\u0006\u0010|\u001a\u00020\u0010H\u0002J\u0010\u0010}\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J,\u0010\u0080\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0081\u0001\u001a\u00020\u00102\u0007\u0010\u0082\u0001\u001a\u00020\u00102\u0007\u0010\u0083\u0001\u001a\u00020\u0010H\u0002J\u0011\u0010\u0084\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J#\u0010\u0085\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0086\u0001\u001a\u00020\u00102\u0007\u0010\u0087\u0001\u001a\u00020\u0010H\u0002J5\u0010\u0088\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0089\u0001\u001a\u00020\u00102\u0007\u0010\u008a\u0001\u001a\u00020\u00102\u0007\u0010\u008b\u0001\u001a\u00020\u00102\u0007\u0010\u008c\u0001\u001a\u00020\bH\u0002J\u0011\u0010\u008d\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J\u0011\u0010\u008e\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J\u0011\u0010\u008f\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J\u0011\u0010\u0090\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J\u0011\u0010\u0091\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J5\u0010\u0092\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0089\u0001\u001a\u00020\u00102\u0007\u0010\u0093\u0001\u001a\u00020\u00102\u0007\u0010\u0094\u0001\u001a\u00020\u00102\u0007\u0010\u008c\u0001\u001a\u00020\bH\u0002J+\u0010\u0095\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0096\u0001\u001a\u00020\u00102\u0007\u0010\u0097\u0001\u001a\u00020\u00102\u0006\u0010S\u001a\u00020\u0010H\u0002J+\u0010\u0098\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0096\u0001\u001a\u00020\u00102\u0007\u0010\u0097\u0001\u001a\u00020\u00102\u0006\u0010S\u001a\u00020\u0010H\u0002J\u0011\u0010\u0099\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J#\u0010\u009a\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0086\u0001\u001a\u00020\u00102\u0007\u0010\u009b\u0001\u001a\u00020\u0010H\u0002J<\u0010\u009c\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\b\u0010u\u001a\u0004\u0018\u00010\u00172\u0007\u0010\u0081\u0001\u001a\u00020\u00102\u0007\u0010\u0082\u0001\u001a\u00020\u00102\u0007\u0010\u0083\u0001\u001a\u00020\u0010H\u0002¢\u0006\u0003\u0010\u009d\u0001J#\u0010\u009e\u0001\u001a\u00020\u00102\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u009f\u0001\u001a\u00020\u00102\u0007\u0010\u009b\u0001\u001a\u00020\u0010H\u0002J\u0019\u0010 \u0001\u001a\u00020G2\u0006\u0010=\u001a\u00020>2\u0006\u0010H\u001a\u00020>H\u0002J\t\u0010¡\u0001\u001a\u00020DH\u0014J\t\u0010¢\u0001\u001a\u00020DH\u0014J\u0011\u0010£\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0014J-\u0010¤\u0001\u001a\u00020D2\u0007\u0010¥\u0001\u001a\u00020\u00172\u0007\u0010¦\u0001\u001a\u00020\u00172\u0007\u0010§\u0001\u001a\u00020\u00172\u0007\u0010¨\u0001\u001a\u00020\u0017H\u0014J\u0013\u0010©\u0001\u001a\u00020#2\b\u0010ª\u0001\u001a\u00030«\u0001H\u0016J#\u0010¬\u0001\u001a\u00020\n2\u0006\u0010m\u001a\u0002082\u0007\u0010\u00ad\u0001\u001a\u0002082\u0007\u0010®\u0001\u001a\u000208H\u0002J(\u0010¯\u0001\u001a\u000f\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100°\u00012\u0007\u0010\u0089\u0001\u001a\u00020\u00102\u0007\u0010±\u0001\u001a\u00020\u0010H\u0002J\u0019\u0010²\u0001\u001a\u00020\u00102\u0006\u0010p\u001a\u00020\u00172\u0006\u0010m\u001a\u000208H\u0002J\u0012\u0010³\u0001\u001a\u00020D2\t\u0010´\u0001\u001a\u0004\u0018\u00010\u000eJ\"\u0010µ\u0001\u001a\u00020D2\u0006\u0010=\u001a\u00020>2\u0006\u0010H\u001a\u00020>2\t\u0010¶\u0001\u001a\u0004\u0018\u00010GJ\u0010\u0010·\u0001\u001a\u00020D2\u0007\u0010¸\u0001\u001a\u00020#J\u0007\u0010¹\u0001\u001a\u00020DJ\u0016\u0010º\u0001\u001a\u00020D2\r\u0010»\u0001\u001a\b\u0012\u0004\u0012\u00020D0CJ\u0016\u0010¼\u0001\u001a\u00020D2\r\u0010»\u0001\u001a\b\u0012\u0004\u0012\u00020D0CJ!\u0010½\u0001\u001a\u00020D2\b\u0010b\u001a\u0004\u0018\u00010\u00102\b\u0010g\u001a\u0004\u0018\u00010\u0017¢\u0006\u0003\u0010¾\u0001J\"\u0010¿\u0001\u001a\u00020#2\u0006\u0010w\u001a\u00020\u00102\u0006\u0010x\u001a\u00020\u00102\u0007\u0010À\u0001\u001a\u00020\u0010H\u0002J\t\u0010Á\u0001\u001a\u00020DH\u0002J\u0019\u0010Â\u0001\u001a\u00020G2\b\u0010u\u001a\u0004\u0018\u00010\u0017H\u0002¢\u0006\u0003\u0010Ã\u0001J\u001b\u0010Ä\u0001\u001a\u00020\u00172\u0007\u0010Å\u0001\u001a\u00020\u00172\u0007\u0010Æ\u0001\u001a\u00020\u0017H\u0002R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u00020\u001dX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u001eR\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0018\u0010%\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010'0&X\u0082\u0004¢\u0006\u0004\n\u0002\u0010(R\u000e\u0010)\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010*\u001a\b\u0012\u0004\u0012\u00020,0+X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020#X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u00107\u001a\u0004\u0018\u000108X\u0082\u000e¢\u0006\u0004\n\u0002\u00109R\u0012\u0010:\u001a\u0004\u0018\u000108X\u0082\u000e¢\u0006\u0004\n\u0002\u00109R\u000e\u0010;\u001a\u000208X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010<\u001a\u0004\u0018\u000108X\u0082\u000e¢\u0006\u0004\n\u0002\u00109R\u0012\u0010=\u001a\u0004\u0018\u00010>X\u0082\u000e¢\u0006\u0004\n\u0002\u0010?R\u000e\u0010@\u001a\u00020 X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020#X\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010B\u001a\n\u0012\u0004\u0012\u00020D\u0018\u00010CX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020#X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020GX\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010H\u001a\u0004\u0018\u00010>X\u0082\u000e¢\u0006\u0004\n\u0002\u0010?R\u000e\u0010I\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020#X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010O\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010P\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010Q\u001a\b\u0012\u0004\u0012\u00020R0+X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010S\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010T\u001a\u00020UX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010V\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010W\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010X\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010Y\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010Z\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010[\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\\\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010]\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010^\u001a\n\u0012\u0004\u0012\u00020D\u0018\u00010CX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010_\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010`\u001a\u00020GX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010a\u001a\u00020GX\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010b\u001a\u0004\u0018\u00010\u0010X\u0082\u000e¢\u0006\u0004\n\u0002\u0010cR\u000e\u0010d\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010e\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010f\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010g\u001a\u0004\u0018\u00010\u0017X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0018R\u000e\u0010h\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010i\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006Ê\u0001"}, d2 = {"Lcom/personal/clock/ClockView;", "Landroid/view/View;", "context", "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "accentTickPaint", "Landroid/graphics/Paint;", "appliedPalette", "Lcom/personal/clock/Palette;", "backgroundPaint", "beamPaint", "birthDate", "Ljava/time/LocalDate;", "centerX", "", "centerY", "choreographer", "Landroid/view/Choreographer;", "kotlin.jvm.PlatformType", "cornerPaint", "dayCode", "", "Ljava/lang/Integer;", "dayCodePaint", "density", "descriptionPaint", "frameCallback", "com/personal/clock/ClockView$frameCallback$1", "Lcom/personal/clock/ClockView$frameCallback$1;", "gearHitRect", "Landroid/graphics/RectF;", "gearPaint", "gearPressed", "", "glowPaint", "glowShaders", "", "Landroid/graphics/Shader;", "[Landroid/graphics/Shader;", "handGlowPaint", "handGlows", "", "Lcom/personal/clock/ClockView$HandGlow;", "hasSunTimes", "hourAngle", "hourHandPaint", "hourTickPaint", "hubInnerPaint", "hubOuterPaint", "hubRingPaint", "iconPaint", "innerRingPaint", "labelPaint", "lastHourIndex", "", "Ljava/lang/Long;", "lastMinuteIndex", "lastPaletteCheck", "lastSecondIndex", "latitude", "", "Ljava/lang/Double;", "locationHitRect", "locationPressed", "locationRefreshClickListener", "Lkotlin/Function0;", "", "locationRefreshing", "locationText", "", "longitude", "majorLabelPaint", "minuteAngle", "minuteHandPaint", "outerRingPaint", "palette", "previousAnglesReady", "previousMinuteAngle", "previousSecondAngle", "pulses", "Lcom/personal/clock/ClockView$Pulse;", "radius", "refreshArrow", "Landroid/graphics/Path;", "refreshPaint", "ringPaint", "safeBottom", "safeLeft", "safeRight", "safeTop", "secondAngle", "secondHandPaint", "settingsClickListener", "sparkPaint", "sunriseText", "sunsetText", "temperature", "Ljava/lang/Float;", "temperaturePaint", "tickPaint", "timePaint", "weatherCode", "widgetBorderPaint", "widgetFillPaint", "addHandGlow", "hand", "Lcom/personal/clock/ClockView$Hand;", "now", "power", "addPulse", "number", "applyPalette", "force", "dayCodeMatchedNumbers", "", "code", "detectCrossing", "previous", "current", "(Ljava/lang/Long;JLcom/personal/clock/ClockView$Hand;)J", "detectHandCrossings", "dp", "value", "drawBaseGlows", "canvas", "Landroid/graphics/Canvas;", "drawCloud", "x", "y", "size", "drawDayCode", "drawGearButton", "rightEdge", "bottomBaseline", "drawHand", "angleDeg", "length", "backLength", "paint", "drawHandGlows", "drawHub", "drawNumbers", "drawOverlays", "drawPulses", "drawRadialLine", "r1", "r2", "drawRefreshIcon", "cx", "cy", "drawSun", "drawTicks", "drawTimeWidget", "top", "drawWeatherIcon", "(Landroid/graphics/Canvas;Ljava/lang/Integer;FFF)V", "drawWeatherWidget", "left", "formatCoordinates", "onAttachedToWindow", "onDetachedFromWindow", "onDraw", "onSizeChanged", "w", "h", "oldw", "oldh", "onTouchEvent", "event", "Landroid/view/MotionEvent;", "paletteFromSunTimes", "sunrise", "sunset", "pointAt", "Lkotlin/Pair;", "distance", "pulseStrengthAt", "setBirthDate", "date", "setLocation", "name", "setLocationRefreshing", "refreshing", "setLocationUnavailable", "setOnLocationRefreshClickListener", "listener", "setOnSettingsClickListener", "setWeather", "(Ljava/lang/Float;Ljava/lang/Integer;)V", "sweptOver", "target", "update", "weatherDescription", "(Ljava/lang/Integer;)Ljava/lang/String;", "withAlpha", "color", "alpha", "Hand", "HandGlow", "Pulse", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class ClockView extends View {
    /* SharedPreferences (тот же файл, что и у SettingsActivity). */
    public static final String MIRROR_PREFS = "clock_prefs";
    public static final String MIRROR_KEY_ENABLED = "mirror_enabled";
    public static final String MIRROR_KEY_BRIGHTNESS = "mirror_brightness";
    public static final String MIRROR_KEY_SATURATION = "mirror_saturation";
    public static final String MIRROR_KEY_HUE = "mirror_hue";
    /* Тумблеры виджетов (настройки → «Виджеты»). */
    public static final String WIDGET_WIFI = "widget_wifi";
    public static final String WIDGET_BATTERY = "widget_battery";
    public static final String WIDGET_MOON = "widget_moon";
    public static final String WIDGET_FORECAST = "widget_forecast";
    public static final String WIDGET_SUN = "widget_sun";
    public static final String THEME_KEY_THEME = "theme";

    private final Paint accentTickPaint;
    private Palette appliedPalette;
    private final Paint backgroundPaint;
    private final Paint beamPaint;
    private LocalDate birthDate;
    private float centerX;
    private float centerY;
    private final Choreographer choreographer;
    private final Paint cornerPaint;
    private Integer dayCode;
    private final Paint dayCodePaint;
    private final float density;
    private final Paint descriptionPaint;
    private final Choreographer.FrameCallback frameCallback;
    private final RectF gearHitRect;
    private final Paint gearPaint;
    private boolean gearPressed;
    private final Paint glowPaint;
    private final Shader[] glowShaders;
    private final Paint handGlowPaint;
    private final List<HandGlow> handGlows;
    private boolean hasSunTimes;
    private float hourAngle;
    private final Paint hourHandPaint;
    private final Paint hourTickPaint;
    private final Paint hubInnerPaint;
    private final Paint hubOuterPaint;
    private final Paint hubRingPaint;
    private final Paint iconPaint;
    private final Paint innerRingPaint;
    private final Paint labelPaint;
    private Long lastHourIndex;
    private Long lastMinuteIndex;
    private long lastPaletteCheck;
    private Long lastSecondIndex;
    private Double latitude;
    private final RectF locationHitRect;
    private boolean locationPressed;
    /* Зеркальное отражение (HUD). */
    private boolean mirrorVisible;
    private final RectF timeHitRect;
    private boolean timePressed;
    private long lastMirrorConfigCheck;
    private int mirrorBrightness;
    private int mirrorSaturation;
    private int mirrorHue;
    private String themeName;
    private final Paint mirrorTintPaint;
    private Palette hudPalette;
    private Function0<Unit> locationRefreshClickListener;
    private boolean locationRefreshing;
    private String locationText;
    private Double longitude;
    private final Paint majorLabelPaint;
    private float minuteAngle;
    private final Paint minuteHandPaint;
    private final Paint outerRingPaint;
    private Palette palette;
    private boolean previousAnglesReady;
    private float previousHourAngle;
    private float previousMinuteAngle;
    private float previousSecondAngle;
    private final List<Pulse> pulses;
    private float radius;
    private final Path refreshArrow;
    private final Paint refreshPaint;
    private final Paint ringPaint;
    private int safeBottom;
    private int safeLeft;
    private int safeRight;
    private int safeTop;
    private float secondAngle;
    private final Paint secondHandPaint;
    private Function0<Unit> settingsClickListener;
    private final Paint sparkPaint;
    private String sunriseText;
    private String sunsetText;
    private Float temperature;
    private final Paint temperaturePaint;
    /* Новые данные оверлеев. */
    private WeatherData weather;
    private String cityName = "";
    private String wifiName = "Wi-Fi";
    private int batteryPercent = -1;
    private boolean batteryCharging;
    private final RectF cityHitRect;
    private final RectF moonHitRect;
    private boolean showWifi = true;
    private boolean showBattery = true;
    private boolean showMoon = true;
    private boolean showForecast = true;
    private boolean showSun = true;
    /* Кэш текстов и фазы Луны: onDraw вызывается каждый кадр (~60/с),
       а форматирование даты и расчёт фазы нужны раз в минуту/полчаса. */
    private long clockCacheMinute = -1L;
    private String cachedTimeText = "--:--";
    private String cachedWeekday = "";
    private String cachedDateText = "";
    private long moonCacheStamp = -1L;
    private Moon cachedMoon;
    private final Paint tickPaint;
    private final Paint timePaint;
    private Integer weatherCode;
    private final Paint widgetBorderPaint;
    private final Paint widgetFillPaint;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public ClockView(Context context) {
        this(context, (AttributeSet) null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    public /* synthetic */ ClockView(Context context, AttributeSet attributeSet, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i & 2) != 0 ? null : attributeSet);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r0v5, types: [com.personal.clock.ClockView$frameCallback$1] */
    public ClockView(Context context, AttributeSet attrs) {
        super(context, attrs);
        Intrinsics.checkNotNullParameter(context, "context");
        this.density = getResources().getDisplayMetrics().density;
        this.choreographer = Choreographer.getInstance();
        this.frameCallback = new Choreographer.FrameCallback() { // from class: com.personal.clock.ClockView$frameCallback$1
            @Override // android.view.Choreographer.FrameCallback
            public void doFrame(long frameTimeNanos) {
                ClockView.this.update();
                ClockView.this.invalidate();
                ClockView.this.choreographer.postFrameCallback(this);
            }
        };
        this.pulses = new ArrayList();
        this.handGlows = new ArrayList();
        this.gearHitRect = new RectF();
        this.locationHitRect = new RectF();
        this.locationText = "Определение местоположения…";
        this.sunriseText = "";
        this.sunsetText = "";
        this.palette = Palette.INSTANCE.fromHour(LocalTime.now().getHour());
        this.backgroundPaint = new Paint(1);
        this.birthDate = parseBirthDatePrefs(context);
        Paint $this$outerRingPaint_u24lambda_u240 = new Paint(1);
        $this$outerRingPaint_u24lambda_u240.setStyle(Paint.Style.STROKE);
        $this$outerRingPaint_u24lambda_u240.setStrokeWidth(dp(1.2f));
        this.outerRingPaint = $this$outerRingPaint_u24lambda_u240;
        Paint $this$innerRingPaint_u24lambda_u241 = new Paint(1);
        $this$innerRingPaint_u24lambda_u241.setStyle(Paint.Style.STROKE);
        $this$innerRingPaint_u24lambda_u241.setStrokeWidth(dp(1.0f));
        this.innerRingPaint = $this$innerRingPaint_u24lambda_u241;
        Paint $this$tickPaint_u24lambda_u242 = new Paint(1);
        $this$tickPaint_u24lambda_u242.setStyle(Paint.Style.STROKE);
        $this$tickPaint_u24lambda_u242.setStrokeWidth(dp(1.3f));
        this.tickPaint = $this$tickPaint_u24lambda_u242;
        Paint $this$hourTickPaint_u24lambda_u243 = new Paint(1);
        $this$hourTickPaint_u24lambda_u243.setStyle(Paint.Style.STROKE);
        $this$hourTickPaint_u24lambda_u243.setStrokeWidth(dp(2.4f));
        this.hourTickPaint = $this$hourTickPaint_u24lambda_u243;
        Paint $this$accentTickPaint_u24lambda_u244 = new Paint(1);
        $this$accentTickPaint_u24lambda_u244.setStyle(Paint.Style.STROKE);
        $this$accentTickPaint_u24lambda_u244.setStrokeCap(Paint.Cap.ROUND);
        $this$accentTickPaint_u24lambda_u244.setStrokeWidth(dp(5.0f));
        this.accentTickPaint = $this$accentTickPaint_u24lambda_u244;
        Paint $this$labelPaint_u24lambda_u245 = new Paint(1);
        $this$labelPaint_u24lambda_u245.setTextAlign(Paint.Align.CENTER);
        $this$labelPaint_u24lambda_u245.setTextSize(dp(26.0f));
        $this$labelPaint_u24lambda_u245.setTypeface(Typeface.DEFAULT);
        this.labelPaint = $this$labelPaint_u24lambda_u245;
        Paint $this$majorLabelPaint_u24lambda_u246 = new Paint(1);
        $this$majorLabelPaint_u24lambda_u246.setTextAlign(Paint.Align.CENTER);
        $this$majorLabelPaint_u24lambda_u246.setTextSize(dp(42.0f));
        $this$majorLabelPaint_u24lambda_u246.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
        this.majorLabelPaint = $this$majorLabelPaint_u24lambda_u246;
        Paint $this$hourHandPaint_u24lambda_u247 = new Paint(1);
        $this$hourHandPaint_u24lambda_u247.setStyle(Paint.Style.STROKE);
        $this$hourHandPaint_u24lambda_u247.setStrokeCap(Paint.Cap.ROUND);
        $this$hourHandPaint_u24lambda_u247.setStrokeWidth(dp(9.0f));
        this.hourHandPaint = $this$hourHandPaint_u24lambda_u247;
        Paint $this$minuteHandPaint_u24lambda_u248 = new Paint(1);
        $this$minuteHandPaint_u24lambda_u248.setStyle(Paint.Style.STROKE);
        $this$minuteHandPaint_u24lambda_u248.setStrokeCap(Paint.Cap.ROUND);
        $this$minuteHandPaint_u24lambda_u248.setStrokeWidth(dp(6.0f));
        this.minuteHandPaint = $this$minuteHandPaint_u24lambda_u248;
        Paint $this$secondHandPaint_u24lambda_u249 = new Paint(1);
        $this$secondHandPaint_u24lambda_u249.setStyle(Paint.Style.STROKE);
        $this$secondHandPaint_u24lambda_u249.setStrokeCap(Paint.Cap.ROUND);
        $this$secondHandPaint_u24lambda_u249.setStrokeWidth(dp(2.5f));
        this.secondHandPaint = $this$secondHandPaint_u24lambda_u249;
        this.hubOuterPaint = new Paint(1);
        Paint $this$hubRingPaint_u24lambda_u2410 = new Paint(1);
        $this$hubRingPaint_u24lambda_u2410.setStyle(Paint.Style.STROKE);
        $this$hubRingPaint_u24lambda_u2410.setStrokeWidth(dp(1.5f));
        this.hubRingPaint = $this$hubRingPaint_u24lambda_u2410;
        this.hubInnerPaint = new Paint(1);
        this.glowPaint = new Paint(1);
        Paint $this$beamPaint_u24lambda_u2411 = new Paint(1);
        $this$beamPaint_u24lambda_u2411.setStyle(Paint.Style.STROKE);
        $this$beamPaint_u24lambda_u2411.setStrokeCap(Paint.Cap.ROUND);
        this.beamPaint = $this$beamPaint_u24lambda_u2411;
        Paint $this$ringPaint_u24lambda_u2412 = new Paint(1);
        $this$ringPaint_u24lambda_u2412.setStyle(Paint.Style.STROKE);
        this.ringPaint = $this$ringPaint_u24lambda_u2412;
        this.sparkPaint = new Paint(1);
        Paint $this$cornerPaint_u24lambda_u2413 = new Paint(1);
        $this$cornerPaint_u24lambda_u2413.setTextSize(dp(20.0f));
        $this$cornerPaint_u24lambda_u2413.setTypeface(Typeface.DEFAULT);
        this.cornerPaint = $this$cornerPaint_u24lambda_u2413;
        Paint $this$temperaturePaint_u24lambda_u2414 = new Paint(1);
        $this$temperaturePaint_u24lambda_u2414.setTextSize(dp(52.0f));
        $this$temperaturePaint_u24lambda_u2414.setTextAlign(Paint.Align.LEFT);
        $this$temperaturePaint_u24lambda_u2414.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
        this.temperaturePaint = $this$temperaturePaint_u24lambda_u2414;
        Paint $this$descriptionPaint_u24lambda_u2415 = new Paint(1);
        $this$descriptionPaint_u24lambda_u2415.setTextSize(dp(15.0f));
        $this$descriptionPaint_u24lambda_u2415.setTextAlign(Paint.Align.LEFT);
        $this$descriptionPaint_u24lambda_u2415.setTypeface(Typeface.DEFAULT);
        this.descriptionPaint = $this$descriptionPaint_u24lambda_u2415;
        Paint $this$timePaint_u24lambda_u2416 = new Paint(1);
        $this$timePaint_u24lambda_u2416.setTextSize(dp(52.0f));
        $this$timePaint_u24lambda_u2416.setTextAlign(Paint.Align.CENTER);
        $this$timePaint_u24lambda_u2416.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
        this.timePaint = $this$timePaint_u24lambda_u2416;
        Paint $this$widgetFillPaint_u24lambda_u2417 = new Paint(1);
        $this$widgetFillPaint_u24lambda_u2417.setStyle(Paint.Style.FILL);
        this.widgetFillPaint = $this$widgetFillPaint_u24lambda_u2417;
        Paint $this$widgetBorderPaint_u24lambda_u2418 = new Paint(1);
        $this$widgetBorderPaint_u24lambda_u2418.setStyle(Paint.Style.STROKE);
        $this$widgetBorderPaint_u24lambda_u2418.setStrokeWidth(dp(1.2f));
        this.widgetBorderPaint = $this$widgetBorderPaint_u24lambda_u2418;
        Paint $this$handGlowPaint_u24lambda_u2419 = new Paint(1);
        $this$handGlowPaint_u24lambda_u2419.setStyle(Paint.Style.STROKE);
        $this$handGlowPaint_u24lambda_u2419.setStrokeCap(Paint.Cap.ROUND);
        this.handGlowPaint = $this$handGlowPaint_u24lambda_u2419;
        Paint $this$dayCodePaint_u24lambda_u2420 = new Paint(1);
        $this$dayCodePaint_u24lambda_u2420.setTextSize(dp(54.0f));
        $this$dayCodePaint_u24lambda_u2420.setTextAlign(Paint.Align.CENTER);
        $this$dayCodePaint_u24lambda_u2420.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
        this.dayCodePaint = $this$dayCodePaint_u24lambda_u2420;
        Paint $this$gearPaint_u24lambda_u2421 = new Paint(1);
        $this$gearPaint_u24lambda_u2421.setStyle(Paint.Style.STROKE);
        $this$gearPaint_u24lambda_u2421.setStrokeWidth(dp(2.0f));
        $this$gearPaint_u24lambda_u2421.setStrokeCap(Paint.Cap.ROUND);
        $this$gearPaint_u24lambda_u2421.setStrokeJoin(Paint.Join.ROUND);
        this.gearPaint = $this$gearPaint_u24lambda_u2421;
        Paint $this$refreshPaint_u24lambda_u2422 = new Paint(1);
        $this$refreshPaint_u24lambda_u2422.setStyle(Paint.Style.STROKE);
        $this$refreshPaint_u24lambda_u2422.setStrokeWidth(dp(2.0f));
        $this$refreshPaint_u24lambda_u2422.setStrokeCap(Paint.Cap.ROUND);
        $this$refreshPaint_u24lambda_u2422.setStrokeJoin(Paint.Join.ROUND);
        this.refreshPaint = $this$refreshPaint_u24lambda_u2422;
        this.refreshArrow = new Path();
        Paint $this$iconPaint_u24lambda_u2423 = new Paint(1);
        $this$iconPaint_u24lambda_u2423.setStyle(Paint.Style.STROKE);
        $this$iconPaint_u24lambda_u2423.setStrokeWidth(dp(2.2f));
        $this$iconPaint_u24lambda_u2423.setStrokeCap(Paint.Cap.ROUND);
        $this$iconPaint_u24lambda_u2423.setStrokeJoin(Paint.Join.ROUND);
        this.iconPaint = $this$iconPaint_u24lambda_u2423;
        this.timeHitRect = new RectF();
        this.cityHitRect = new RectF();
        this.moonHitRect = new RectF();
        Paint $this$mirrorTintPaint_u24lambda_u2425 = new Paint(1);
        $this$mirrorTintPaint_u24lambda_u2425.setStyle(Paint.Style.FILL);
        this.mirrorTintPaint = $this$mirrorTintPaint_u24lambda_u2425;
        this.mirrorBrightness = 100;
        this.mirrorSaturation = 100;
        this.mirrorHue = 0;
        this.themeName = "auto";
        this.glowShaders = new Shader[12];
        loadMirrorPrefs();
        this.mirrorVisible = getContext().getSharedPreferences(MIRROR_PREFS, 0).getBoolean(MIRROR_KEY_ENABLED, false);
        setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.personal.clock.ClockView$$ExternalSyntheticLambda0
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return ClockView._init_$lambda$25(ClockView.this, view, windowInsets);
            }
        });
    }

    /* JADX INFO: compiled from: ClockView.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u000b\b\u0082\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u001f\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0002\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bj\u0002\b\rj\u0002\b\u000ej\u0002\b\u000f¨\u0006\u0010"}, d2 = {"Lcom/personal/clock/ClockView$Hand;", "", "duration", "", "power", "", "widthFactor", "(Ljava/lang/String;IJFF)V", "getDuration", "()J", "getPower", "()F", "getWidthFactor", "HOUR", "MINUTE", "SECOND", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    private enum Hand {
        HOUR(1600, 1.0f, 1.45f),
        MINUTE(1100, 0.75f, 1.0f),
        SECOND(600, 0.45f, 0.55f);

        private final long duration;
        private final float power;
        private final float widthFactor;
        Hand(long duration, float power, float widthFactor) {
            this.duration = duration;
            this.power = power;
            this.widthFactor = widthFactor;
        }

        public final long getDuration() {
            return this.duration;
        }

        public final float getPower() {
            return this.power;
        }

        public final float getWidthFactor() {
            return this.widthFactor;
        }
    }

    /* JADX INFO: compiled from: ClockView.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000bJ\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0019\u001a\u00020\nHÆ\u0003J;\u0010\u001a\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\b\b\u0002\u0010\t\u001a\u00020\nHÆ\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001J\t\u0010\u001f\u001a\u00020 HÖ\u0001R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\r¨\u0006!"}, d2 = {"Lcom/personal/clock/ClockView$Pulse;", "", "number", "", "hand", "Lcom/personal/clock/ClockView$Hand;", "startedAt", "", "duration", "power", "", "(ILcom/personal/clock/ClockView$Hand;JJF)V", "getDuration", "()J", "getHand", "()Lcom/personal/clock/ClockView$Hand;", "getNumber", "()I", "getPower", "()F", "getStartedAt", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "toString", "", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    private static final /* data */ class Pulse {
        private final long duration;
        private final Hand hand;
        private final int number;
        private final float power;
        private final long startedAt;

        public static /* synthetic */ Pulse copy$default(Pulse pulse, int i, Hand hand, long j, long j2, float f, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = pulse.number;
            }
            if ((i2 & 2) != 0) {
                hand = pulse.hand;
            }
            Hand hand2 = hand;
            if ((i2 & 4) != 0) {
                j = pulse.startedAt;
            }
            long j3 = j;
            if ((i2 & 8) != 0) {
                j2 = pulse.duration;
            }
            long j4 = j2;
            if ((i2 & 16) != 0) {
                f = pulse.power;
            }
            return pulse.copy(i, hand2, j3, j4, f);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getNumber() {
            return this.number;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Hand getHand() {
            return this.hand;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getStartedAt() {
            return this.startedAt;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final long getDuration() {
            return this.duration;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final float getPower() {
            return this.power;
        }

        public final Pulse copy(int number, Hand hand, long startedAt, long duration, float power) {
            Intrinsics.checkNotNullParameter(hand, "hand");
            return new Pulse(number, hand, startedAt, duration, power);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Pulse)) {
                return false;
            }
            Pulse pulse = (Pulse) other;
            return this.number == pulse.number && this.hand == pulse.hand && this.startedAt == pulse.startedAt && this.duration == pulse.duration && Float.compare(this.power, pulse.power) == 0;
        }

        public int hashCode() {
            return (((((((Integer.hashCode(this.number) * 31) + this.hand.hashCode()) * 31) + Long.hashCode(this.startedAt)) * 31) + Long.hashCode(this.duration)) * 31) + Float.hashCode(this.power);
        }

        public String toString() {
            return "Pulse(number=" + this.number + ", hand=" + this.hand + ", startedAt=" + this.startedAt + ", duration=" + this.duration + ", power=" + this.power + ")";
        }

        public Pulse(int number, Hand hand, long startedAt, long duration, float power) {
            Intrinsics.checkNotNullParameter(hand, "hand");
            this.number = number;
            this.hand = hand;
            this.startedAt = startedAt;
            this.duration = duration;
            this.power = power;
        }
    }

    /* JADX INFO: compiled from: ClockView.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0002\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\bHÆ\u0003J1\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001R\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000b¨\u0006\u001d"}, d2 = {"Lcom/personal/clock/ClockView$HandGlow;", "", "hand", "Lcom/personal/clock/ClockView$Hand;", "startedAt", "", "duration", "power", "", "(Lcom/personal/clock/ClockView$Hand;JJF)V", "getDuration", "()J", "getHand", "()Lcom/personal/clock/ClockView$Hand;", "getPower", "()F", "getStartedAt", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    private static final /* data */ class HandGlow {
        private final long duration;
        private final Hand hand;
        private final float power;
        private final long startedAt;

        public static /* synthetic */ HandGlow copy$default(HandGlow handGlow, Hand hand, long j, long j2, float f, int i, Object obj) {
            if ((i & 1) != 0) {
                hand = handGlow.hand;
            }
            if ((i & 2) != 0) {
                j = handGlow.startedAt;
            }
            long j3 = j;
            if ((i & 4) != 0) {
                j2 = handGlow.duration;
            }
            long j4 = j2;
            if ((i & 8) != 0) {
                f = handGlow.power;
            }
            return handGlow.copy(hand, j3, j4, f);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Hand getHand() {
            return this.hand;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getStartedAt() {
            return this.startedAt;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getDuration() {
            return this.duration;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final float getPower() {
            return this.power;
        }

        public final HandGlow copy(Hand hand, long startedAt, long duration, float power) {
            Intrinsics.checkNotNullParameter(hand, "hand");
            return new HandGlow(hand, startedAt, duration, power);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof HandGlow)) {
                return false;
            }
            HandGlow handGlow = (HandGlow) other;
            return this.hand == handGlow.hand && this.startedAt == handGlow.startedAt && this.duration == handGlow.duration && Float.compare(this.power, handGlow.power) == 0;
        }

        public int hashCode() {
            return (((((this.hand.hashCode() * 31) + Long.hashCode(this.startedAt)) * 31) + Long.hashCode(this.duration)) * 31) + Float.hashCode(this.power);
        }

        public String toString() {
            return "HandGlow(hand=" + this.hand + ", startedAt=" + this.startedAt + ", duration=" + this.duration + ", power=" + this.power + ")";
        }

        public HandGlow(Hand hand, long startedAt, long duration, float power) {
            Intrinsics.checkNotNullParameter(hand, "hand");
            this.hand = hand;
            this.startedAt = startedAt;
            this.duration = duration;
            this.power = power;
        }
    }

    private final float dp(float value) {
        return this.density * value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsets _init_$lambda$25(ClockView this$0, View view, WindowInsets insets) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(view, "<anonymous parameter 0>");
        Intrinsics.checkNotNullParameter(insets, "insets");
        if (Build.VERSION.SDK_INT >= 30) {
            int types = WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout();
            Insets bars = insets.getInsets(types);
            Intrinsics.checkNotNullExpressionValue(bars, "getInsets(...)");
            this$0.safeLeft = bars.left;
            this$0.safeTop = bars.top;
            this$0.safeRight = bars.right;
            this$0.safeBottom = bars.bottom;
        } else {
            this$0.safeLeft = insets.getSystemWindowInsetLeft();
            this$0.safeTop = insets.getSystemWindowInsetTop();
            this$0.safeRight = insets.getSystemWindowInsetRight();
            this$0.safeBottom = insets.getSystemWindowInsetBottom();
        }
        return insets;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0020  */
    public final void setLocation(double latitude, double longitude, String name) {
        String coordinates;
        this.latitude = Double.valueOf(latitude);
        this.longitude = Double.valueOf(longitude);
        if (name == null) {
            coordinates = formatCoordinates(latitude, longitude);
        } else {
            coordinates = StringsKt.isBlank(name) ^ true ? name : null;
            if (coordinates == null) {
                coordinates = formatCoordinates(latitude, longitude);
            }
        }
        this.locationText = coordinates;
        this.cityName = name != null && !StringsKt.isBlank(name) ? name : "";
    }

    public final void setWeather(Float temperature, Integer weatherCode) {
        this.temperature = temperature;
        this.weatherCode = weatherCode;
    }

    /** Полные данные погоды (включая макс/мин, прогноз, восход/закат). */
    public final void setWeatherData(WeatherData data) {
        this.weather = data;
        if (data != null) {
            this.temperature = data.temperature;
            this.weatherCode = data.weatherCode;
        }
    }

    /** Название Wi-Fi-сети и заряд батареи для верхних пилюль. */
    public final void setSystemStatus(String wifiName, int batteryPercent, boolean charging) {
        this.wifiName = wifiName == null ? "Wi-Fi" : wifiName;
        this.batteryPercent = batteryPercent;
        this.batteryCharging = charging;
    }

    public final boolean isCityTapped(float x, float y) {
        return this.cityHitRect.contains(x, y);
    }

    public final void setLocationUnavailable() {
        this.locationText = "Местоположение недоступно";
    }

    public final void setBirthDate(LocalDate date) {
        this.birthDate = date;
        this.lastMirrorConfigCheck = 0L;
    }

    /* Дата рождения из SharedPreferences — чтобы не мигало «число дня»
       при старте, которий происходит до вызова setBirthDate(). */
    private static final LocalDate parseBirthDatePrefs(Context context) {
        try {
            SharedPreferences prefs = context.getSharedPreferences(MIRROR_PREFS, 0);
            String stored = prefs.getString(SettingsActivity.KEY_BIRTH_DATE, null);
            return stored != null ? LocalDate.parse(stored) : null;
        } catch (Throwable th) {
            return null;
        }
    }

    private final void loadMirrorPrefs() {
        SharedPreferences prefs = getContext().getSharedPreferences(MIRROR_PREFS, 0);
        this.mirrorBrightness = prefs.getInt(MIRROR_KEY_BRIGHTNESS, 100);
        this.mirrorSaturation = prefs.getInt(MIRROR_KEY_SATURATION, 100);
        this.mirrorHue = prefs.getInt(MIRROR_KEY_HUE, 0);
        this.themeName = prefs.getString(THEME_KEY_THEME, "auto");
        this.showWifi = prefs.getBoolean(WIDGET_WIFI, true);
        this.showBattery = prefs.getBoolean(WIDGET_BATTERY, true);
        this.showMoon = prefs.getBoolean(WIDGET_MOON, true);
        this.showForecast = prefs.getBoolean(WIDGET_FORECAST, true);
        this.showSun = prefs.getBoolean(WIDGET_SUN, true);
    }

    private final void maybeReloadMirrorPrefs() {
        long now = System.currentTimeMillis();
        if (now - this.lastMirrorConfigCheck < 800) {
            return;
        }
        this.lastMirrorConfigCheck = now;
        String previousTheme = this.themeName;
        int previousHue = this.mirrorHue;
        int previousBrightness = this.mirrorBrightness;
        int previousSaturation = this.mirrorSaturation;
        loadMirrorPrefs();
        if (previousHue != this.mirrorHue || previousBrightness != this.mirrorBrightness || previousSaturation != this.mirrorSaturation) {
            this.hudPalette = null;
        }
        if (!previousTheme.equals(this.themeName)) {
            /* тема сменилась — немедленно пересчитать палитру */
            this.lastPaletteCheck = 0L;
        }
    }

    public final void setMirrorVisible(boolean visible) {
        this.mirrorVisible = visible;
    }

    public final boolean isMirrorVisible() {
        return this.mirrorVisible;
    }

    /* Акцент ЦИФЕРБЛАТА — всегда из палитры, настройки отражения его не меняют. */
    private final int dialAccent() {
        return this.palette.getAccent();
    }

    private final int dialGlow() {
        return this.palette.getAccentGlow();
    }

    /* Цифра циферблата, которая вспыхивает для заданного номера (0=«12»). */
    private final boolean numberMatchesDayCode(int number) {
        Integer num = this.dayCode;
        return num != null && dayCodeMatchedNumbers(num.intValue()).contains(Integer.valueOf(number));
    }

    /* Объединённая «сила» вспышки цифры: от прохода стрелки; совпавшая с
       числом дня — усиленная (в 2× сильнее и с увеличенным потолком). */
    private final float dialFlashStrength(int number, long now) {
        float strength = pulseStrengthAt(number, now);
        if (numberMatchesDayCode(number)) {
            strength = Math.min(1.0f, strength * 2.0f);
        }
        return strength;
    }

    public final void setOnSettingsClickListener(Function0<Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.settingsClickListener = listener;
    }

    public final void setOnLocationRefreshClickListener(Function0<Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.locationRefreshClickListener = listener;
    }

    public final void setLocationRefreshing(boolean refreshing) {
        this.locationRefreshing = refreshing;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        /* В HUD-режиме сцена отражена: экранный X -> зеркальный. */
        float ex = hitX(event.getX());
        float ey = event.getY();
        switch (event.getActionMasked()) {
            case 0:
                if (this.gearHitRect.contains(ex, ey)) {
                    this.gearPressed = true;
                    return true;
                }
                if (this.timeHitRect.contains(ex, ey)) {
                    this.timePressed = true;
                    return true;
                }
                if (this.cityHitRect.contains(ex, ey)) {
                    this.locationPressed = true;
                    return true;
                }
                break;
            case 2:
                if (this.gearPressed && !this.gearHitRect.contains(ex, ey)) {
                    this.gearPressed = false;
                }
                if (this.timePressed && !this.timeHitRect.contains(ex, ey)) {
                    this.timePressed = false;
                }
                if (this.locationPressed && !this.cityHitRect.contains(ex, ey)) {
                    this.locationPressed = false;
                }
                break;
            case 1:
                if (this.gearPressed) {
                    this.gearPressed = false;
                    if (this.gearHitRect.contains(ex, ey)) {
                        Function0<Unit> function0 = this.settingsClickListener;
                        if (function0 != null) {
                            function0.invoke();
                        }
                        return true;
                    }
                }
                if (this.timePressed) {
                    this.timePressed = false;
                    if (this.timeHitRect.contains(ex, ey)) {
                        /* Тап по виджету времени переключает зеркальное отражение. */
                        this.mirrorVisible = !this.mirrorVisible;
                        invalidate();
                        return true;
                    }
                }
                if (this.locationPressed) {
                    this.locationPressed = false;
                    if (this.cityHitRect.contains(ex, ey)) {
                        Function0<Unit> function1 = this.locationRefreshClickListener;
                        if (function1 != null) {
                            function1.invoke();
                        }
                        return true;
                    }
                }
                break;
            case Base64.bytesPerGroup /* 3 */:
                this.gearPressed = false;
                this.timePressed = false;
                this.locationPressed = false;
                break;
        }
        return super.onTouchEvent(event);
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.choreographer.postFrameCallback(this.frameCallback);
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        this.choreographer.removeFrameCallback(this.frameCallback);
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        this.centerX = w / 2.0f;
        this.centerY = h / 2.0f;
        this.radius = dialRadius(w, h);
        applyPalette(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Failed to calculate best type for var: r9v5 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r9v5 ??, new type: int
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.calculateFromBounds(FixTypesVisitor.java:159)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.setBestType(FixTypesVisitor.java:136)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:241)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 6 more
     */
    /* JADX WARN: Failed to calculate best type for var: r9v5 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r9v5 ??, new type: int
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r9v6 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r9v6 ??, new type: int
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /*  JADX ERROR: Types fix failed
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r9v5 ??, new type: char
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryPossibleTypes(FixTypesVisitor.java:186)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:245)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
        Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
        	... 5 more
        */
    public final void update() {
        LocalTime time = LocalTime.now();
        long timeMs = (((((long) (time.getHour() % 12)) * 3600000) + (((long) time.getMinute()) * 60000)) + (((long) time.getSecond()) * 1000)) + (((long) time.getNano()) / 1000000);
        this.hourAngle = timeMs / 120000.0f;
        this.minuteAngle = (timeMs % 3600000) / 10000.0f;
        this.secondAngle = (timeMs % 60000) * 0.006f;
        this.lastSecondIndex = Long.valueOf(detectCrossing(this.lastSecondIndex, timeMs / 5000, Hand.SECOND));
        this.lastMinuteIndex = Long.valueOf(detectCrossing(this.lastMinuteIndex, timeMs / 300000, Hand.MINUTE));
        this.lastHourIndex = Long.valueOf(detectCrossing(this.lastHourIndex, timeMs / 3600000, Hand.HOUR));
        detectHandCrossings();
        LocalDate birthDate = this.birthDate;
        this.dayCode = birthDate != null ? Integer.valueOf(HamiliyaDayCode.dayCode$default(HamiliyaDayCode.INSTANCE, birthDate, (LocalDate) null, 2, (Object) null)) : null;
        if (this.pulses.size() > 40) {
            this.pulses.subList(0, this.pulses.size() - 40).clear();
        }
        long nowWall = System.currentTimeMillis();
        if (nowWall - this.lastPaletteCheck > 30000 || this.appliedPalette == null) {
            Double latitudeValue = this.latitude;
            Double longitudeValue = this.longitude;
            Solar.SunTimes sunTimes = (latitudeValue == null || longitudeValue == null) ? null : Solar.INSTANCE.sunTimes(latitudeValue.doubleValue(), longitudeValue.doubleValue(), nowWall);
            Long sunrise = sunTimes != null ? sunTimes.getSunriseUtcMillis() : null;
            Long sunset = sunTimes != null ? sunTimes.getSunsetUtcMillis() : null;
            if (sunrise != null && sunset != null) {
                this.palette = paletteFromSunTimes(nowWall, sunrise.longValue(), sunset.longValue());
            } else if (latitudeValue != null && longitudeValue != null) {
                this.palette = Palette.INSTANCE.fromSolarElevation(Solar.INSTANCE.elevationDegrees(latitudeValue.doubleValue(), longitudeValue.doubleValue(), nowWall));
            } else {
                this.palette = Palette.INSTANCE.fromSolarElevation(Math.sin((((double) (time.getHour() - 6)) / 12.0d) * 3.141592653589793d) * 60.0d);
            }
            if (sunrise != null && sunset != null) {
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm");
                java.time.ZoneId zone = java.time.ZoneId.systemDefault();
                this.sunriseText = formatter.format(java.time.Instant.ofEpochMilli(sunrise.longValue()).atZone(zone));
                this.sunsetText = formatter.format(java.time.Instant.ofEpochMilli(sunset.longValue()).atZone(zone));
                this.hasSunTimes = true;
            } else {
                this.hasSunTimes = false;
            }
            /* Выбранная статическая тема перекрывает рассчитанную по солнцу. */
            Palette themed = Palette.INSTANCE.byName(this.themeName);
            if (themed != null) {
                this.palette = themed;
            }
            this.lastPaletteCheck = nowWall;
        }
        applyPalette(false);
    }

    private final Palette paletteFromSunTimes(long now, long sunrise, long sunset) {
        if (now < sunrise - 2700000 || now > sunset + 2700000) {
            return Palette.INSTANCE.getNIGHT();
        }
        if (now < sunrise) {
            return Palette.INSTANCE.blend(Palette.INSTANCE.getNIGHT(), Palette.INSTANCE.getTWILIGHT(), (now - (sunrise - 2700000)) / 2700000);
        }
        if (now < sunrise + 3600000) {
            return Palette.INSTANCE.blend(Palette.INSTANCE.getTWILIGHT(), Palette.INSTANCE.getDAY(), (now - sunrise) / 3600000);
        }
        if (now < sunset - 3600000) {
            return Palette.INSTANCE.getDAY();
        }
        if (now < sunset) {
            return Palette.INSTANCE.blend(Palette.INSTANCE.getDAY(), Palette.INSTANCE.getTWILIGHT(), (now - (sunset - 3600000)) / 3600000);
        }
        return Palette.INSTANCE.blend(Palette.INSTANCE.getTWILIGHT(), Palette.INSTANCE.getNIGHT(), (now - sunset) / 2700000);
    }

    private final long detectCrossing(Long previous, long current, Hand hand) {
        if (previous == null) {
            return current;
        }
        long now = System.currentTimeMillis();
        if (current > previous.longValue()) {
            long steps = current - previous.longValue();
            if (steps <= 12) {
                long index = previous.longValue() + 1;
                if (index <= current) {
                    while (true) {
                        addPulse(pulseNumberFor(hand, index), hand, now);
                        if (index == current) {
                            break;
                        }
                        index++;
                    }
                }
            } else {
                addPulse(pulseNumberFor(hand, current), hand, now);
            }
        }
        return current;
    }

    /* Номер цифры циферблата (0 = «12») для импульса: индекс деления по модулю
       12. Для секундной стрелки деление идёт раз в 5 с (30° = одна цифра),
       минутной — раз в 5 мин, часовой — раз в час, поэтому index % 12 совпадает
       с цифрой, которую проходит стрелка. */
    private final int pulseNumberFor(Hand hand, long index) {
        return (int) (index % 12);
    }

    /* Вспышка привязана к номеру цифры (0 = «12»), а не к штриху-делению
      3/6/9. Держим импульс дольше и ярче, чтобы цифра была заметно ярче и
       крупнее: длительность не меньше 900 мс, мощность ~1.0. */
    private final void addPulse(int number, Hand hand, long now) {
        long duration = Math.max(hand.getDuration(), 900L);
        float power = Math.min(1.0f, (hand.getPower() * 1.6f) + 0.3f);
        this.pulses.add(new Pulse(number, hand, now, duration, power));
    }

    private final void detectHandCrossings() {
        if (this.previousAnglesReady) {
            long now = System.currentTimeMillis();
            if (sweptOver(this.previousSecondAngle, this.secondAngle, this.hourAngle)) {
                addHandGlow(Hand.HOUR, now, 1.0f);
            }
            if (sweptOver(this.previousSecondAngle, this.secondAngle, this.minuteAngle)) {
                addHandGlow(Hand.MINUTE, now, 0.85f);
            }
            if (sweptOver(this.previousMinuteAngle, this.minuteAngle, this.hourAngle)) {
                addHandGlow(Hand.HOUR, now, 1.25f);
            }
        }
        this.previousHourAngle = this.hourAngle;
        this.previousMinuteAngle = this.minuteAngle;
        this.previousSecondAngle = this.secondAngle;
        this.previousAnglesReady = true;
    }

    private final boolean sweptOver(float previous, float current, float target) {
        float sweep = (((current - previous) % 360.0f) + 360.0f) % 360.0f;
        if (sweep <= 1.0E-4f || sweep > 45.0f) {
            return false;
        }
        float offset = (((target - previous) % 360.0f) + 360.0f) % 360.0f;
        return offset > 0.0f && offset <= sweep;
    }

    private final void addHandGlow(Hand hand, long now, float power) {
        this.handGlows.add(new HandGlow(hand, now, 700L, power));
        if (this.handGlows.size() > 8) {
            this.handGlows.subList(0, this.handGlows.size() - 8).clear();
        }
    }

    static /* synthetic */ void applyPalette$default(ClockView clockView, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        clockView.applyPalette(z);
    }

    private final void applyPalette(boolean force) {
        if (force || this.palette != this.appliedPalette) {
            this.outerRingPaint.setColor(this.palette.getRing());
            this.innerRingPaint.setColor(this.palette.getInnerRing());
            this.tickPaint.setColor(this.palette.getTick());
            this.hourTickPaint.setColor(this.palette.getHourTick());
            this.accentTickPaint.setColor(this.palette.getAccent());
            this.hourHandPaint.setColor(this.palette.getHourHand());
            this.minuteHandPaint.setColor(this.palette.getMinuteHand());
            this.secondHandPaint.setColor(this.palette.getSecondHand());
            this.hubOuterPaint.setColor(this.palette.getBgEdge());
            this.hubRingPaint.setColor(this.palette.getSecondHand());
            this.hubInnerPaint.setColor(this.palette.getAccent());
            this.cornerPaint.setColor(this.palette.getText());
            this.temperaturePaint.setColor(withAlpha(this.palette.getHourHand(), 150));
            this.timePaint.setColor(withAlpha(this.palette.getHourHand(), 150));
            this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 95));
            this.iconPaint.setColor(withAlpha(this.palette.getHourHand(), 135));
            this.widgetFillPaint.setColor(withAlpha(-1, 10));
            this.widgetBorderPaint.setColor(withAlpha(this.palette.getAccent(), 34));
            if (getWidth() > 0 && getHeight() > 0) {
                this.backgroundPaint.setShader(new RadialGradient(this.centerX, this.centerY, 0.75f * Math.max(getWidth(), getHeight()), this.palette.getBgCenter(), this.palette.getBgEdge(), Shader.TileMode.CLAMP));
            }
            this.appliedPalette = this.palette;
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Intrinsics.checkNotNullParameter(canvas, "canvas");
        super.onDraw(canvas);
        maybeReloadMirrorPrefs();
        if (this.mirrorVisible) {
            drawMirroredHud(canvas);
        } else {
            drawScene(canvas);
        }
    }

    /* Рисует сцену целиком (обычный кадр) — используется и для обычного
       вида, и (в отражённой системе координат) для HUD. */
    private final void drawScene(Canvas canvas) {
        /* Радиус считаем ДО отрисовки кольца и цифр, чтобы диск и карточки
           в одном кадре были согласованы. */
        radiusForView();
        canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), this.backgroundPaint);
        canvas.drawCircle(this.centerX, this.centerY, this.radius, this.outerRingPaint);
        canvas.drawCircle(this.centerX, this.centerY, this.radius * 0.82f, this.innerRingPaint);
        drawTicks(canvas);
        drawNumbers(canvas);
        drawDayCode(canvas);
        drawHand(canvas, this.hourAngle, this.radius * 0.78f, this.radius * 0.16f, this.hourHandPaint);
        drawHand(canvas, this.minuteAngle, this.radius * 0.9f, this.radius * 0.14f, this.minuteHandPaint);
        drawHand(canvas, this.secondAngle, this.radius * 0.96f, this.radius * 0.22f, this.secondHandPaint);
        drawWowEffects(canvas);
        drawHandGlows(canvas);
        drawHub(canvas);
        drawOverlays(canvas);
    }

    /* HUD: ВЕСЬ тот же экран (все элементы), но отражённый по горизонтали и
       в HUD-цветах (оттенок + яркость/насыщенность). Обычный вид при этом не
       рисуется — наложение отсутствует. */
    private final void drawMirroredHud(Canvas canvas) {
        float w = getWidth();
        Palette savedPalette = this.palette;
        /* HUD-палитра из выбранного оттенка + яркости/насыщенности.
           Пересчитываем только при изменении настроек (без шейдер-чурна каждый кадр). */
        if (this.hudPalette == null) {
            this.hudPalette = Palette.INSTANCE.fromHue(this.mirrorHue, this.mirrorBrightness, this.mirrorSaturation);
        }
        this.palette = this.hudPalette;
        if (this.appliedPalette != this.palette) {
            applyPalette(true);
        }
        int save = canvas.save();
        /* Отражение по горизонтали относительно вертикальной оси экрана. */
        canvas.scale(-1.0f, 1.0f, w / 2.0f, 0.0f);
        drawScene(canvas);
        canvas.restoreToCount(save);
        this.palette = savedPalette;
        if (this.appliedPalette != this.palette) {
            applyPalette(true);
        }
    }

    /* Координата X для попадания с учётом отражения HUD. */
    private final float hitX(float x) {
        return this.mirrorVisible ? (getWidth() - x) : x;
    }

    private final void drawTicks(Canvas canvas) {
        Paint paint;
        float f;
        float f2;
        for (int i = 0; i < 60; i++) {
            float angle = i * 6.0f;
            boolean isHour = i % 5 == 0;
            int number = i / 5;
            boolean isMajor = number == 3 || number == 6 || number == 9;
            if (isMajor) {
                paint = this.accentTickPaint;
            } else {
                paint = isHour ? this.hourTickPaint : this.tickPaint;
            }
            if (isMajor) {
                f = this.radius;
                f2 = 0.84f;
            } else if (isHour) {
                f = this.radius;
                f2 = 0.88f;
            } else {
                f = this.radius;
                f2 = 0.94f;
            }
            float startRadius = f * f2;
            drawRadialLine(canvas, angle, startRadius, this.radius * 0.985f, paint);
        }
    }

    private final void drawNumbers(Canvas canvas) {
        long now = System.currentTimeMillis();
        for (int number = 0; number < 12; number++) {
            boolean isMajor = number == 3 || number == 6 || number == 9;
            boolean isMatched = numberMatchesDayCode(number);
            float angle = number * 30.0f;
            Pair<Float, Float> pairPointAt = pointAt(angle, this.radius * 1.13f);
            float x = pairPointAt.component1().floatValue();
            float y = pairPointAt.component2().floatValue();
            /* Сила вспышки: цифра, которую прошла стрелка (и усиленно —
               совпавшая с числом дня). Точка/ореол не рисуется — сила
               уходит в яркость и размер самой подписи. */
            float strength = dialFlashStrength(number, now);
            /* Рост до ×1.5 при максимальной вспышке. */
            float scale = 1.0f + (0.5f * strength);
            Paint paint = isMajor ? this.majorLabelPaint : this.labelPaint;
            int baseAlpha = isMajor ? 225 : Color.alpha(this.palette.getNumberBase());
            if (isMatched) {
                baseAlpha = 255;
            }
            int alpha = RangesKt.coerceAtMost((int) (baseAlpha + ((255 - baseAlpha) * strength)), KotlinVersion.MAX_COMPONENT_VALUE);
            int textColor = isMatched ? this.palette.getHourHand() : dialAccent();
            paint.setTextSize((isMajor ? dp(42.0f) : dp(26.0f)) * scale);
            paint.setColor(Color.argb(alpha, Color.red(textColor), Color.green(textColor), Color.blue(textColor)));
            Paint.FontMetrics metrics = paint.getFontMetrics();
            canvas.drawText(number == 0 ? "12" : String.valueOf(number), x, y - ((metrics.ascent + metrics.descent) / 2.0f), paint);
            /* Заметный ореол ВОКРУГ самой цифры (без центральной точки). */
            if (strength > 0.02f) {
                float glowRadius = dp(isMajor ? 40.0f : 28.0f) * (1.0f + (0.9f * strength));
                this.glowPaint.setShader(new RadialGradient(x, y, glowRadius, withAlpha(dialGlow(), RangesKt.coerceAtMost((int) (200 * strength), KotlinVersion.MAX_COMPONENT_VALUE)), 0, Shader.TileMode.CLAMP));
                canvas.drawCircle(x, y, glowRadius, this.glowPaint);
            }
        }
        /* Вернуть базовые размеры кистей после «раздувания» совпавших цифр. */
        this.labelPaint.setTextSize(dp(26.0f));
        this.majorLabelPaint.setTextSize(dp(42.0f));
    }

    private final float pulseStrengthAt(int number, long now) {
        float result = 0.0f;
        for (Pulse pulse : this.pulses) {
            if (pulse.getNumber() == number) {
                /* ВАЖНО: делим как float — иначе long/long даёт целочисленное
                   деление (дробная часть теряется), progress всегда 0 и
                   вспышки не видно. */
                float elapsed = (float) (now - pulse.getStartedAt());
                float duration = (float) pulse.getDuration();
                float progress = RangesKt.coerceIn(elapsed / duration, 0.0f, 1.0f);
                result = Math.max(result, ((float) Math.sin(((double) progress) * 3.141592653589793d)) * pulse.getPower());
            }
        }
        return RangesKt.coerceIn(result, 0.0f, 1.0f);
    }

    private final void drawHand(Canvas canvas, float angleDeg, float length, float backLength, Paint paint) {
        double radians = Math.toRadians(angleDeg - 90.0f);
        float dx = (float) Math.cos(radians);
        float dy = (float) Math.sin(radians);
        canvas.drawLine(this.centerX - (dx * backLength), this.centerY - (dy * backLength), this.centerX + (dx * length), this.centerY + (dy * length), paint);
    }

    /* Вау-эффект (п.2): при проходе цифры, совпавшей с числом дня —
       расходящиеся лучи от цифры, искры к центру и пульсация числа дня.
       Обычные цифры вспыхивают только яркостью/масштабом в drawNumbers.
       Стиль — акцентный цвет палитры (dialAccent/dialGlow), не настройки отражения. */
    private final void drawWowEffects(Canvas canvas) {
        final long now = System.currentTimeMillis();
        CollectionsKt.removeAll((List) this.pulses, (Function1) new Function1<Pulse, Boolean>() { // from class: com.personal.clock.ClockView.drawWowEffects.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */

            @Override // kotlin.jvm.functions.Function1
            public final Boolean invoke(Pulse it) {
                Intrinsics.checkNotNullParameter(it, "it");
                return Boolean.valueOf(now - it.getStartedAt() > it.getDuration() + 1800);
            }
        });
        Integer codeValue = this.dayCode;
        if (codeValue == null) {
            return;
        }
        List<Integer> matched = dayCodeMatchedNumbers(codeValue.intValue());
        if (matched.isEmpty()) {
            return;
        }
        /* Вау-эффект на циферблате — всегда включён и не зависит от настроек. */
        float intensity = 1.0f;
        for (Integer indexObj : matched) {
            int index = indexObj.intValue();
            float strength = dialFlashStrength(index, now);
            if (strength > 0.03f) {
                float angle = index * 30.0f;
                /* заметные расходящиеся лучи вокруг цифры */
                this.ringPaint.setColor(withAlpha(dialAccent(), RangesKt.coerceAtMost((int) (255 * strength * intensity), KotlinVersion.MAX_COMPONENT_VALUE)));
                this.ringPaint.setStrokeWidth(dp(2.6f));
                int rays = 10;
                for (int r = 0; r < rays; r++) {
                    float rayAngle = angle + ((r - (rays / 2)) * 6.0f);
                    drawRadialLine(canvas, rayAngle, this.radius * 1.06f, this.radius * 1.06f + (dp(26.0f) * strength * intensity), this.ringPaint);
                }
                /* искры от цифры к центру */
                for (int s = 0; s < 4; s++) {
                    float t = (((now - ((long) (s * 220))) % 1100) + 1100) % 1100 / 1100.0f;
                    float dist = (this.radius * 1.13f) * (1.0f - (t * 0.9f));
                    Pair<Float, Float> sparkPoint = pointAt(angle, dist);
                    float sx = sparkPoint.component1().floatValue();
                    float sy = sparkPoint.component2().floatValue();
                    float sparkFade = (1.0f - t) * strength * intensity;
                    this.sparkPaint.setColor(withAlpha(dialAccent(), RangesKt.coerceAtMost((int) (255 * sparkFade), KotlinVersion.MAX_COMPONENT_VALUE)));
                    canvas.drawCircle(sx, sy, dp(4.0f) * (0.5f + sparkFade), this.sparkPaint);
                }
            }
        }
    }

    private final void drawHandGlows(Canvas canvas) {
        float f;
        float f2;
        float f3;
        float f4;
        final long now = System.currentTimeMillis();
        CollectionsKt.removeAll((List) this.handGlows, (Function1) new Function1<HandGlow, Boolean>() { // from class: com.personal.clock.ClockView.drawHandGlows.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */

            @Override // kotlin.jvm.functions.Function1
            public final Boolean invoke(HandGlow it) {
                Intrinsics.checkNotNullParameter(it, "it");
                return Boolean.valueOf(now - it.getStartedAt() > it.getDuration());
            }
        });
        for (HandGlow glow : this.handGlows) {
            float glowElapsed = (float) (now - glow.getStartedAt());
            float glowDuration = (float) glow.getDuration();
            float progress = RangesKt.coerceIn(glowElapsed / glowDuration, 0.0f, 1.0f);
            float envelope = ((float) Math.sin(((double) progress) * 3.141592653589793d)) * glow.getPower();
            if (envelope > 0.01f) {
                float angle = glow.getHand() == Hand.HOUR ? this.hourAngle : this.minuteAngle;
                if (glow.getHand() == Hand.HOUR) {
                    f = this.radius;
                    f2 = 0.78f;
                } else {
                    f = this.radius;
                    f2 = 0.9f;
                }
                float length = f * f2;
                if (glow.getHand() == Hand.HOUR) {
                    f3 = this.radius;
                    f4 = 0.16f;
                } else {
                    f3 = this.radius;
                    f4 = 0.14f;
                }
                float back = f3 * f4;
                double radians = Math.toRadians(angle - 90.0f);
                float dx = (float) Math.cos(radians);
                float dy = (float) Math.sin(radians);
                this.handGlowPaint.setColor(withAlpha(-1, RangesKt.coerceAtMost((int) (200 * envelope), KotlinVersion.MAX_COMPONENT_VALUE)));
                this.handGlowPaint.setStrokeWidth(dp(glow.getHand() == Hand.HOUR ? 15.0f : 11.0f) * ((envelope * 0.6f) + 0.6f));
                canvas.drawLine(this.centerX - (dx * back), this.centerY - (dy * back), this.centerX + (dx * length), this.centerY + (dy * length), this.handGlowPaint);
                float sparkDistance = (this.radius * 0.12f) + ((length - (this.radius * 0.12f)) * progress);
                float sx = this.centerX + (dx * sparkDistance);
                float sy = this.centerY + (dy * sparkDistance);
                float glowRadius = dp(20.0f);
                this.glowPaint.setShader(new RadialGradient(sx, sy, glowRadius, withAlpha(this.palette.getAccentGlow(), RangesKt.coerceAtMost((int) (180 * envelope), KotlinVersion.MAX_COMPONENT_VALUE)), 0, Shader.TileMode.CLAMP));
                canvas.drawCircle(sx, sy, glowRadius, this.glowPaint);
                this.sparkPaint.setColor(Color.argb(RangesKt.coerceAtMost((int) (250 * envelope), KotlinVersion.MAX_COMPONENT_VALUE), KotlinVersion.MAX_COMPONENT_VALUE, 250, 235));
                canvas.drawCircle(sx, sy, dp(2.5f) + (dp(4.5f) * envelope), this.sparkPaint);
            }
        }
    }

    private final void drawDayCode(Canvas canvas) {
        Integer num = this.dayCode;
        if (num == null) {
            return;
        }
        int code = num.intValue();
        long now = System.currentTimeMillis();
        float strength = 0.0f;
        Iterator<Integer> it = dayCodeMatchedNumbers(code).iterator();
        while (it.hasNext()) {
            int index = it.next().intValue();
            strength = Math.max(strength, dialFlashStrength(index, now));
        }
        float digitCenterY = this.centerY - (this.radius * 0.44f);
        this.dayCodePaint.setTextSize(dp(54.0f) + (dp(28.0f) * strength));
        Paint.FontMetrics metrics = this.dayCodePaint.getFontMetrics();
        float baseline = digitCenterY - ((metrics.ascent + metrics.descent) / 2.0f);
        if (strength > 0.02f) {
            float glowRadius = dp(80.0f) + (dp(60.0f) * strength);
            this.glowPaint.setShader(new RadialGradient(this.centerX, digitCenterY, glowRadius, withAlpha(dialGlow(), RangesKt.coerceAtMost((int) (230 * strength), KotlinVersion.MAX_COMPONENT_VALUE)), 0, Shader.TileMode.CLAMP));
            canvas.drawCircle(this.centerX, digitCenterY, glowRadius, this.glowPaint);
            /* пульсирующее кольцо вокруг числа дня в момент вспышки */
            this.ringPaint.setColor(withAlpha(dialAccent(), RangesKt.coerceAtMost((int) (210 * strength), KotlinVersion.MAX_COMPONENT_VALUE)));
            this.ringPaint.setStrokeWidth(dp(2.4f));
            canvas.drawCircle(this.centerX, digitCenterY, dp(52.0f) + (dp(36.0f) * strength), this.ringPaint);
        }
        int base = this.palette.getHourHand();
        this.dayCodePaint.setColor(withAlpha(base, RangesKt.coerceAtMost((int) (165 + (90 * strength)), 255)));
        canvas.drawText(String.valueOf(code), this.centerX, baseline, this.dayCodePaint);
    }

    /* Цифры циферблата, совпадающие с числом дня. Двузначные 10, 11, 12
       сравниваем со сведённой к одной цифре (10->1, 11->2, 12->3). Убрано
       прежнее подстрочное совпадение (containsCode), которое «зажигало»
       лишние цифры, напр. 12 при числе дня 2; его заменяет сведение 1+2=3. */
    private final List<Integer> dayCodeMatchedNumbers(int code) {
        List<Integer> result = new ArrayList<>();
        for (int index = 0; index < 12; index++) {
            int value = index != 0 ? index : 12;
            int reduced = value >= 10 ? reduceDigit(value) : value;
            if (reduced == code) {
                result.add(Integer.valueOf(index));
            }
        }
        return result;
    }

    private final int reduceDigit(int value) {
        int current = value;
        while (current > 9) {
            current = (current / 10) + (current % 10);
        }
        return current;
    }

    private final void drawHub(Canvas canvas) {
        canvas.drawCircle(this.centerX, this.centerY, dp(11.0f), this.hubOuterPaint);
        canvas.drawCircle(this.centerX, this.centerY, dp(11.0f), this.hubRingPaint);
        canvas.drawCircle(this.centerX, this.centerY, dp(3.5f), this.hubInnerPaint);
    }
    // ================= оверлеи =================

    /* Единица типографики: от короткой стороны экрана, с полом на телефонах.
       На планшете с плотностью 1.0 dp-размеры выглядят мелкими, а «sp»
       без множителя даёт единицы пикселей — поэтому считаем от стороны. */
    private final float unit() {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return dp(20.0f);
        }
        return Math.max(dp(16.0f), Math.min(w, h) / 28.0f);
    }

    /* Радиус диска: максимальный, при котором цифры (стоят на radius*1.13)
       ещё не обрезаются краем короткой стороны И не наезжают на угловые
       карточки. Запас = половина высоты самой крупной подписи + дыхание. */
    private final void radiusForView() {
        this.radius = dialRadius(getWidth(), getHeight());
    }

    /* Ширина карточки погоды — узкая по обоим ориентациям. */
    private final float weatherCardWidth(int w, int h, float u) {
        if (w > h) {
            /* Альбом: узкая высокая колонка слева. */
            float margin = u * 0.55f;
            float left = this.safeLeft + margin;
            float ring = dialRadiusNoCard(w, h) * 1.13f;
            float gap = u * 0.5f;
            float strip = (w / 2.0f - ring - gap) - left;
            return Math.max(strip, Math.max(dp(200.0f), u * 6.4f));
        }
        /* Портрет: узкая колонка сверху слева (уже — чтобы диск остался большим). */
        return Math.min(w * 0.30f, u * 9.5f);
    }

    /* Максимальный радиус только по краю экрана (без учёта карточек). */
    private final float dialRadiusNoCard(int w, int h) {
        if (w <= 0 || h <= 0) {
            return dp(60.0f);
        }
        float maxExtent = Math.min(w, h) / 2.0f;
        float digitMargin = dp(30.0f);   /* ~половина высоты цифры + дыхание */
        return Math.max(dp(60.0f), (maxExtent - digitMargin) / 1.13f);
    }

    /* Итоговый радиус: не больше widthLimit и не задевает карточку погоды. */
    private final float dialRadius(int w, int h) {
        float base = dialRadiusNoCard(w, h);
        if (w <= 0 || h <= 0) {
            return base;
        }
        float u = Math.max(dp(16.0f), Math.min(w, h) / 28.0f);
        float margin = u * 0.55f;
        float left = this.safeLeft + margin;
        float top = this.safeTop + margin;
        float gap = u * 0.45f;

        float wc = weatherCardWidth(w, h, u);
        float hc = measureWeatherHeight(wc, u);
        float cx = w / 2.0f;
        float cy = h / 2.0f;
        /* Ближайшая к центру точка карточки — её правый нижний угол. */
        float dx = cx - (left + wc);
        float dy = cy - (top + hc);
        float corner = (float) Math.hypot(dx, dy);
        /* Цифры стоят на radius*1.13, поэтому делим запас на 1.13. */
        float clearLimit = (corner - gap) / 1.13f;
        if (clearLimit > dp(60.0f)) {
            base = Math.min(base, clearLimit);
        }
        return base;
    }

    /* Высота карточки погоды — та же формула, что и при рисовании. */
    private final float measureWeatherHeight(float width, float u) {
        float pad = u * 0.6f;
        float gap = u * 0.14f;
        this.temperaturePaint.setTextSize(u * 1.4f);
        this.descriptionPaint.setTextSize(u * 0.42f);
        Paint.FontMetrics tempMetrics = this.temperaturePaint.getFontMetrics();
        float tempHeight = tempMetrics.descent - tempMetrics.ascent;
        Paint.FontMetrics descMetrics = this.descriptionPaint.getFontMetrics();
        float lineHeight = descMetrics.descent - descMetrics.ascent;

        /* Город — жирнее и крупнее, у него своя строка. */
        this.descriptionPaint.setTextSize(u * 0.48f);
        this.descriptionPaint.setTypeface(Typeface.DEFAULT_BOLD);
        Paint.FontMetrics cityFm = this.descriptionPaint.getFontMetrics();
        float cityHeight = cityFm.descent - cityFm.ascent;
        this.descriptionPaint.setTypeface(Typeface.DEFAULT);
        this.descriptionPaint.setTextSize(u * 0.42f);

        /* Пространство позволяет — пиктограмма погоды крупнее. */
        float iconSize = u * 1.45f;
        float headHeight = Math.max(iconSize, tempHeight);
        boolean hasCity = this.cityName != null && !this.cityName.isEmpty();
        boolean hasRange = this.weather != null
                && this.weather.todayMax != null && this.weather.todayMin != null;
        boolean hasForecast = this.showForecast && this.weather != null
                && !this.weather.days.isEmpty();
        boolean hasSun = this.showSun && this.weather != null
                && (this.weather.sunrise != null || this.weather.sunset != null);
        int forecastRows = hasForecast ? Math.min(4, this.weather.days.size()) : 0;
        float forecastHeight = hasForecast ? forecastRows * (u * 1.05f) : 0.0f;
        float beforeSun = hasSun ? u * 0.5f : 0.0f;
        float sunHeight = hasSun ? u * 2.0f : 0.0f;

        float contentHeight = headHeight
                + gap + lineHeight
                + (hasCity ? gap + cityHeight : 0.0f)
                + (hasRange ? gap + lineHeight : 0.0f)
                + (hasForecast ? gap + forecastHeight : 0.0f)
                + beforeSun
                + sunHeight;
        return pad * 2.0f + contentHeight;
    }

    private final void drawOverlays(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        float u = unit();

        /* Радиус уже посчитан в radiusForView() с учётом карточки погоды. */
        float margin = u * 0.55f;
        float left = this.safeLeft + margin;
        float right = w - this.safeRight - margin;
        float top = this.safeTop + margin;
        float bottom = h - this.safeBottom - margin;

        /* Единый источник ширины погоды — та же, что в dialRadius(). */
        float weatherWidth = weatherCardWidth(w, h, u);

        float weatherBottom = top + drawWeatherCard(canvas, left, top, weatherWidth, u);

        float timeWidth = measureTimeCardWidth(u);
        drawTimeCard(canvas, right - timeWidth, top, timeWidth, u);

        /* Пилюлы под узкой погодной колонкой. */
        drawStatusPills(canvas, margin, weatherBottom + u * 0.35f, u);

        if (this.showMoon) {
            /* drawMoonCard сам считает размер по содержимому и рисует вверх
               от переданной нижней границы. */
            drawMoonCard(canvas, left, bottom, u);
        }
        drawGearButton(canvas, right, bottom);
    }

    private final float measureTimeCardWidth(float u) {
        this.timePaint.setTextSize(u * 1.6f);
        float w = this.timePaint.measureText("00:00");
        this.cornerPaint.setTextSize(u * 0.52f);
        w = Math.max(w, this.cornerPaint.measureText("Воскресенье"));
        this.descriptionPaint.setTextSize(u * 0.45f);
        w = Math.max(w, this.descriptionPaint.measureText("00.00.0000"));
        return w + u * 1.1f;
    }

    /* ---------- Пилюли Wi-Fi / батарея ---------- */
    private final void drawStatusPills(Canvas canvas, float margin, float topOverride, float u) {
        if (!this.showWifi && !this.showBattery) {
            return;
        }
        float pillHeight = u * 1.25f;
        float textSize = u * 0.46f;
        this.cornerPaint.setTextSize(textSize);
        this.cornerPaint.setTextAlign(Paint.Align.LEFT);
        Paint.FontMetrics fm = this.cornerPaint.getFontMetrics();
        float textHeight = fm.descent - fm.ascent;
        float textTop = topOverride + (pillHeight - textHeight) / 2.0f;

        float leftEdge = this.safeLeft + margin;
        float rightEdge = getWidth() - this.safeRight - margin;

        this.widgetFillPaint.setColor(withAlpha(-1, 18));
        this.widgetBorderPaint.setColor(withAlpha(this.palette.getAccent(), 46));

        if (this.showWifi) {
            String wifi = this.wifiName == null ? "Wi-Fi" : this.wifiName;
            float maxText = Math.min(this.cornerPaint.measureText(wifi), getWidth() * 0.30f);
            float pillWidth = u * 1.9f + maxText + u * 0.7f;
            RectF pill = new RectF(leftEdge, topOverride, leftEdge + pillWidth,
                    topOverride + pillHeight);
            canvas.drawRoundRect(pill, pillHeight / 2.0f, pillHeight / 2.0f, this.widgetFillPaint);
            canvas.drawRoundRect(pill, pillHeight / 2.0f, pillHeight / 2.0f, this.widgetBorderPaint);
            this.iconPaint.setColor(withAlpha(this.palette.getAccent(), 232));
            this.iconPaint.setStrokeWidth(u * 0.075f);
            float wifiR = u * 0.5f;
            float wifiCenterY = topOverride + pillHeight / 2.0f;
            /* Глиф растёт вверх от нижней точки; центрируем по высоте пилюли. */
            drawWifiIcon(canvas, pill.left + u * 0.85f, wifiCenterY + wifiR / 2.0f, wifiR);
            this.cornerPaint.setColor(withAlpha(this.palette.getText(), 230));
            canvas.drawText(ellipsize(wifi, this.cornerPaint, maxText),
                    pill.left + u * 1.55f, textTop - fm.ascent, this.cornerPaint);
        }

        if (!this.showBattery) {
            return;
        }
        String percent = this.batteryPercent >= 0 ? this.batteryPercent + "%" : "--";
        /* Шире — под иконку, пробел и проценты. */
        float iconW = u * 0.95f;
        float iconGap = u * 0.4f;        /* явный пробел между иконкой и цифрами */
        float pillWidth = u * 0.65f + iconW + iconGap
                + this.cornerPaint.measureText("100%") + u * 0.6f;
        RectF pill = new RectF(rightEdge - pillWidth, topOverride, rightEdge,
                topOverride + pillHeight);
        canvas.drawRoundRect(pill, pillHeight / 2.0f, pillHeight / 2.0f, this.widgetFillPaint);
        canvas.drawRoundRect(pill, pillHeight / 2.0f, pillHeight / 2.0f, this.widgetBorderPaint);
        drawBatteryIcon(canvas, pill.left + u * 0.65f, topOverride + pillHeight * 0.3f,
                iconW, u * 0.5f, batteryColor(this.batteryPercent));
        this.cornerPaint.setColor(withAlpha(this.palette.getText(), 230));
        canvas.drawText(percent, pill.left + u * 0.65f + iconW + iconGap,
                textTop - fm.ascent, this.cornerPaint);
    }

    private final int batteryColor(int percent) {
        if (this.batteryCharging) {
            return Color.rgb(126, 227, 139);
        }
        if (percent < 0) {
            return withAlpha(this.palette.getText(), 200);
        }
        if (percent <= 15) {
            return Color.rgb(255, 110, 110);
        }
        return withAlpha(this.palette.getText(), 235);
    }

    /* Классический значок Wi-Fi: точка внизу и три концентрические дуги,
       расходящиеся ВВЕРХ от одной точки. */
    private final void drawWifiIcon(Canvas canvas, float cx, float bottomC, float r) {
        Paint.Style old = this.iconPaint.getStyle();
        boolean oldAA = this.iconPaint.isAntiAlias();
        this.iconPaint.setAntiAlias(true);
        this.iconPaint.setStyle(Paint.Style.STROKE);
        this.iconPaint.setStrokeCap(Paint.Cap.ROUND);

        /* Точка-основание. */
        this.iconPaint.setStyle(Paint.Style.FILL);
        float dotR = Math.max(dp(1.5f), r * 0.14f);
        canvas.drawCircle(cx, bottomC - dotR, dotR, this.iconPaint);

        /* Три дуги радиусом r, 0.72r, 0.44r; углы от -45° до -135° (вверх). */
        this.iconPaint.setStyle(Paint.Style.STROKE);
        float dotY = bottomC - dotR;
        for (int i = 0; i < 3; i++) {
            float rr = r * (1.0f - 0.28f * i);
            RectF arc = new RectF(cx - rr, dotY - rr, cx + rr, dotY + rr);
            canvas.drawArc(arc, -135.0f, 90.0f, false, this.iconPaint);
        }

        this.iconPaint.setStyle(old);
        this.iconPaint.setAntiAlias(oldAA);
    }

    private final void drawBatteryIcon(Canvas canvas, float left, float top, float width,
                                       float height, int color) {
        float stroke = dp(1.2f);
        this.iconPaint.setColor(color);
        this.iconPaint.setStyle(Paint.Style.STROKE);
        this.iconPaint.setStrokeWidth(stroke);
        RectF body = new RectF(left, top, left + width, top + height);
        float radius = height * 0.32f;
        canvas.drawRoundRect(body, radius, radius, this.iconPaint);
        this.iconPaint.setStyle(Paint.Style.FILL);
        float nubW = dp(2.0f);
        canvas.drawRoundRect(new RectF(left + width + dp(1.2f), top + height * 0.28f,
                left + width + dp(1.2f) + nubW, top + height * 0.72f),
                nubW / 2.0f, nubW / 2.0f, this.iconPaint);
        if (this.batteryPercent >= 0) {
            float inset = stroke * 1.6f;
            float fillW = Math.max(0.0f, (width - 2 * inset) * (this.batteryPercent / 100.0f));
            if (fillW > 0.0f) {
                canvas.drawRoundRect(new RectF(left + inset, top + inset,
                                left + inset + fillW, top + height - inset),
                        radius * 0.6f, radius * 0.6f, this.iconPaint);
            }
        }
        this.iconPaint.setStyle(Paint.Style.STROKE);
    }

    /* Тексты времени обновляем раз в минуту, а не на каждом кадре. */
    private final void refreshClockCache() {
        long minute = System.currentTimeMillis() / 60_000L;
        if (minute == this.clockCacheMinute) {
            return;
        }
        this.clockCacheMinute = minute;
        LocalTime time = LocalTime.now();
        LocalDate date = LocalDate.now();
        this.cachedTimeText = String.format(Locale.getDefault(), "%02d:%02d",
                time.getHour(), time.getMinute());
        String weekday = DateTimeFormatter.ofPattern("EEEE", new Locale("ru")).format(date);
        if (!weekday.isEmpty()) {
            weekday = weekday.substring(0, 1).toUpperCase() + weekday.substring(1);
        }
        this.cachedWeekday = weekday;
        this.cachedDateText = DateTimeFormatter.ofPattern("dd.MM.yyyy", Locale.getDefault())
                .format(date);
    }

    /* ---------- Время: день недели и дата ---------- */
    private final float drawTimeCard(Canvas canvas, float left, float top, float width, float u) {
        refreshClockCache();
        float pad = u * 0.6f;

        this.timePaint.setTextSize(u * 1.6f);
        this.cornerPaint.setTextSize(u * 0.52f);
        /* Дата — жирная, поэтому и меряем её жирным шрифтом. */
        this.descriptionPaint.setTextSize(u * 0.45f);
        this.descriptionPaint.setTypeface(Typeface.DEFAULT_BOLD);
        Paint.FontMetrics timeMetrics = this.timePaint.getFontMetrics();
        float timeHeight = timeMetrics.descent - timeMetrics.ascent;
        Paint.FontMetrics dayMetrics = this.cornerPaint.getFontMetrics();
        float dayHeight = dayMetrics.descent - dayMetrics.ascent;
        Paint.FontMetrics dateMetrics = this.descriptionPaint.getFontMetrics();
        float dateHeight = dateMetrics.descent - dateMetrics.ascent;

        /* Равные промежутки между тремя строками. */
        float gap = u * 0.18f;
        float cardHeight = pad * 2.0f + timeHeight + gap + dayHeight + gap + dateHeight;
        RectF card = new RectF(left, top, left + width, top + cardHeight);
        this.widgetFillPaint.setColor(withAlpha(-1, 10));
        this.widgetBorderPaint.setColor(withAlpha(this.palette.getAccent(), 34));
        float r = u * 0.7f;
        canvas.drawRoundRect(card, r, r, this.widgetFillPaint);
        canvas.drawRoundRect(card, r, r, this.widgetBorderPaint);

        float textLeft = left + pad;
        float centerX = left + width / 2.0f;
        this.timePaint.setColor(withAlpha(this.palette.getHourHand(), 245));
        this.cornerPaint.setColor(withAlpha(this.palette.getHourHand(), 178));
        /* Дата жирная и чуть контрастнее (было 128). */
        this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 185));

        /* 1. Часы — сверху слева. */
        this.timePaint.setTextAlign(Paint.Align.LEFT);
        float lineTop = top + pad;
        canvas.drawText(this.cachedTimeText, textLeft, lineTop - timeMetrics.ascent,
                this.timePaint);

        /* 2. День недели — ниже, по центру с равными полями. */
        this.cornerPaint.setTextAlign(Paint.Align.CENTER);
        lineTop += timeHeight + gap;
        canvas.drawText(this.cachedWeekday, centerX, lineTop - dayMetrics.ascent,
                this.cornerPaint);

        /* 3. Дата — ещё ниже, по центру карточки. */
        this.descriptionPaint.setTextAlign(Paint.Align.CENTER);
        lineTop += dayHeight + gap;
        canvas.drawText(this.cachedDateText, centerX, lineTop - dateMetrics.ascent,
                this.descriptionPaint);
        /* Возвращаем обычный шрифт (paint общий). */
        this.descriptionPaint.setTypeface(Typeface.DEFAULT);

        this.timeHitRect.set(card);
        return cardHeight;
    }

    /* ---------- Погода ---------- */
    private final float drawWeatherCard(Canvas canvas, float left, float top, float width,
                                        float u) {
        float pad = u * 0.6f;
        float innerWidth = width - pad * 2.0f;
        float gap = u * 0.14f;

        this.temperaturePaint.setTextSize(u * 1.4f);
        this.descriptionPaint.setTextSize(u * 0.42f);
        Paint.FontMetrics tempMetrics = this.temperaturePaint.getFontMetrics();
        float tempHeight = tempMetrics.descent - tempMetrics.ascent;
        Paint.FontMetrics descMetrics = this.descriptionPaint.getFontMetrics();
        float lineHeight = descMetrics.descent - descMetrics.ascent;

        /* Пространство позволяет — пиктограмма погоды крупнее. */
        float iconSize = u * 1.45f;
        float headHeight = Math.max(iconSize, tempHeight);
        boolean hasCity = this.cityName != null && !this.cityName.isEmpty();
        boolean hasRange = this.weather != null
                && this.weather.todayMax != null && this.weather.todayMin != null;
        boolean hasForecast = this.showForecast && this.weather != null
                && !this.weather.days.isEmpty();
        boolean hasSun = this.showSun && this.weather != null
                && (this.weather.sunrise != null || this.weather.sunset != null);
        /* Прогноз вертикальный (строки), чтобы карточка была УЗКОЙ и ВЫСОКОЙ. */
        int forecastRows = hasForecast ? Math.min(4, this.weather.days.size()) : 0;
        float forecastRowH = u * 1.05f;
        float forecastHeight = hasForecast ? forecastRows * forecastRowH : 0.0f;
        float beforeSun = hasSun ? u * 0.5f : 0.0f;
        float sunHeight = hasSun ? u * 2.0f : 0.0f;

        /* Город — крупнее и жирнее; своя строка и своя метрика. */
        this.descriptionPaint.setTextSize(u * 0.48f);
        this.descriptionPaint.setTypeface(Typeface.DEFAULT_BOLD);
        Paint.FontMetrics cityFm = this.descriptionPaint.getFontMetrics();
        float cityHeight = cityFm.descent - cityFm.ascent;
        /* Возвращаем обычный шрифт, чтобы описание ниже рисовалось как раньше. */
        this.descriptionPaint.setTypeface(Typeface.DEFAULT);
        this.descriptionPaint.setTextSize(u * 0.42f);

        float contentHeight = headHeight
                + gap + lineHeight
                + (hasCity ? gap + cityHeight : 0.0f)
                + (hasRange ? gap + lineHeight : 0.0f)
                + (hasForecast ? gap + forecastHeight : 0.0f)
                + beforeSun
                + sunHeight;
        float cardHeight = pad * 2.0f + contentHeight;

        RectF card = new RectF(left, top, left + width, top + cardHeight);
        this.widgetFillPaint.setColor(withAlpha(-1, 10));
        this.widgetBorderPaint.setColor(withAlpha(this.palette.getAccent(), 34));
        float r = u * 0.7f;
        canvas.drawRoundRect(card, r, r, this.widgetFillPaint);
        canvas.drawRoundRect(card, r, r, this.widgetBorderPaint);

        float y = top + pad;

        drawWeatherIcon(canvas, this.weatherCode, left + pad,
                y + (headHeight - iconSize) / 2.0f, iconSize);
        this.temperaturePaint.setTextAlign(Paint.Align.LEFT);
        this.temperaturePaint.setColor(withAlpha(this.palette.getHourHand(), 238));
        canvas.drawText(formatTemperature(), left + pad + iconSize + u * 0.3f,
                y - tempMetrics.ascent + (headHeight - tempHeight) / 2.0f, this.temperaturePaint);
        y += headHeight + gap;

        this.descriptionPaint.setTextAlign(Paint.Align.LEFT);
        this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 200));
        canvas.drawText(weatherDescription(this.weatherCode), left + pad,
                y - descMetrics.ascent, this.descriptionPaint);
        y += lineHeight + gap;

        if (hasCity) {
            /* Более контрастный и жирный город — свой шрифт только для него. */
            this.descriptionPaint.setTextSize(u * 0.48f);
            this.descriptionPaint.setTypeface(Typeface.DEFAULT_BOLD);
            this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 205));
            String cityText = ellipsize(this.cityName, this.descriptionPaint, innerWidth - u * 0.6f);
            canvas.drawText(cityText, left + pad, y - cityFm.ascent, this.descriptionPaint);
            if (this.locationRefreshing) {
                float cityWidth = this.descriptionPaint.measureText(cityText);
                this.refreshPaint.setColor(withAlpha(this.palette.getAccent(), 200));
                drawRefreshIcon(canvas, left + pad + cityWidth + u * 0.35f,
                        y + cityHeight / 2.0f, u * 0.2f);
            }
            this.cityHitRect.set(left, y - cityFm.ascent, left + width,
                    y - cityFm.descent + gap);
            y += cityHeight + gap;
            /* Возвращаем обычный шрифт для строк ниже. */
            this.descriptionPaint.setTypeface(Typeface.DEFAULT);
            this.descriptionPaint.setTextSize(u * 0.42f);
        }

        if (hasRange) {
            this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 168));
            String range = "Макс " + Math.round(this.weather.todayMax)
                    + "°  Мин " + Math.round(this.weather.todayMin) + "°";
            canvas.drawText(range, left + pad, y - descMetrics.ascent, this.descriptionPaint);
            y += lineHeight + gap;
        }

        if (hasForecast) {
            drawForecast(canvas, left + pad, y, innerWidth, forecastHeight, u);
            y += forecastHeight + gap;
        }

        if (hasSun) {
            y += beforeSun;
            drawSunriseSunset(canvas, left + pad, y, innerWidth, u,
                    this.weather.sunrise, this.weather.sunset);
        }

        if (!hasCity) {
            this.cityHitRect.set(left, card.top, left + width, card.top + pad + headHeight);
        }
        return cardHeight;
    }

    private final String formatTemperature() {
        if (this.weather == null || this.weather.temperature == null) {
            return "—°";
        }
        return String.format(Locale.getDefault(), "%+d°",
                Math.round(this.weather.temperature.floatValue()));
    }

    /* Прогноз вертикальный: по строке на день — карточка узкая и высокая. */
    private final void drawForecast(Canvas canvas, float left, float top, float width,
                                    float height, float u) {
        List<WeatherData.Day> days = this.weather.days;
        int count = Math.min(4, days.size());
        if (count == 0) {
            return;
        }
        float rowH = height / count;
        float labelSize = u * 0.42f;
        float tempSize = u * 0.42f;
        float iconSize = Math.min(u * 0.62f, rowH * 0.72f);

        this.descriptionPaint.setTextSize(labelSize);
        Paint.FontMetrics fm = this.descriptionPaint.getFontMetrics();
        float textH = fm.descent - fm.ascent;

        for (int i = 0; i < count; i++) {
            WeatherData.Day day = days.get(i);
            float rowTop = top + rowH * i;
            float cy = rowTop + rowH / 2.0f;
            float textBaseline = cy - (fm.ascent + fm.descent) / 2.0f;

            /* Слева день недели. */
            this.descriptionPaint.setTextSize(labelSize);
            this.descriptionPaint.setTextAlign(Paint.Align.LEFT);
            this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 158));
            canvas.drawText(WeatherHelper.dayLabel(i), left, textBaseline,
                    this.descriptionPaint);

            /* Иконка справа. */
            drawWeatherIcon(canvas, day.weatherCode, left + width - iconSize, cy - iconSize / 2.0f,
                    iconSize);

            /* Температуры по центру справа, перед иконкой. */
            this.descriptionPaint.setTextAlign(Paint.Align.RIGHT);
            this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 205));
            String temps = Math.round(day.max) + "° " + Math.round(day.min) + "°";
            canvas.drawText(temps, left + width - iconSize - u * 0.25f, textBaseline,
                    this.descriptionPaint);
        }

        this.descriptionPaint.setTextAlign(Paint.Align.LEFT);
        this.descriptionPaint.setTextSize(u * 0.42f);
    }

    private final void drawSunriseSunset(Canvas canvas, float left, float top, float width,
                                         float u, String sunrise, String sunset) {
        if (sunrise == null && sunset == null) {
            return;
        }
        float labelSize = u * 0.38f;
        float valueSize = u * 0.55f;
        /* Замеряем каждую строку её собственным шрифтом — иначе baseline
           считается по чужой метрике и подпись липнет к времени. */
        this.descriptionPaint.setTextSize(labelSize);
        Paint.FontMetrics labelFm = this.descriptionPaint.getFontMetrics();
        float labelHeight = labelFm.descent - labelFm.ascent;
        this.descriptionPaint.setTextSize(valueSize);
        Paint.FontMetrics valueFm = this.descriptionPaint.getFontMetrics();
        float valueHeight = valueFm.descent - valueFm.ascent;
        float lineGap = u * 0.22f;          /* просвет между подписью и временем */

        String rise = sunrise == null ? "--:--" : sunrise;
        String set = sunset == null ? "--:--" : sunset;
        /* Солнце покрупнее — заметный разделитель между восходом и закатом. */
        float sunSize = u * 0.9f;
        float centerX = left + width / 2.0f;

        /* Подпись «Восход» на высоте labelHeight от верха. */
        float labelBaseline = top - labelFm.ascent;
        float valueBaseline = labelBaseline + labelFm.descent + lineGap - valueFm.ascent;

        this.descriptionPaint.setTextAlign(Paint.Align.LEFT);
        this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 158));
        this.descriptionPaint.setTextSize(labelSize);
        canvas.drawText("Восход", left, labelBaseline, this.descriptionPaint);
        this.descriptionPaint.setColor(withAlpha(this.palette.getAccent(), 242));
        this.descriptionPaint.setTextSize(valueSize);
        canvas.drawText(rise, left, valueBaseline, this.descriptionPaint);

        this.descriptionPaint.setTextAlign(Paint.Align.RIGHT);
        this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 158));
        this.descriptionPaint.setTextSize(labelSize);
        canvas.drawText("Закат", left + width, labelBaseline, this.descriptionPaint);
        this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 242));
        this.descriptionPaint.setTextSize(valueSize);
        canvas.drawText(set, left + width, valueBaseline, this.descriptionPaint);

        /* Солнце по вертикали между подписью и временем — по центру всего
           блока (верх подписи … низ значения), а не на строке подписи. */
        float blockBottom = valueBaseline + valueFm.descent;
        float sunCenterY = (top + blockBottom) / 2.0f;
        this.iconPaint.setColor(withAlpha(this.palette.getAccent(), 225));
        this.iconPaint.setStrokeWidth(u * 0.09f);
        drawSun(canvas, centerX, sunCenterY, sunSize * 0.20f);

        float barTop = valueBaseline + valueFm.descent + u * 0.35f;
        RectF bar = new RectF(left, barTop, left + width, barTop + u * 0.08f);
        this.glowPaint.setShader(new android.graphics.LinearGradient(
                left, barTop, left + width, barTop,
                new int[]{withAlpha(this.palette.getAccent(), 210),
                        withAlpha(this.palette.getAccentGlow(), 120),
                        Color.argb(215, 255, 196, 107)},
                null, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(bar, u * 0.04f, u * 0.04f, this.glowPaint);
        this.descriptionPaint.setTextAlign(Paint.Align.LEFT);
        this.descriptionPaint.setTextSize(u * 0.42f);
    }

    /* ---------- Луна: карточка ровно по содержимому ---------- */
    private final void drawMoonCard(Canvas canvas, float left, float top, float u) {
        Moon moon = moonCached();

        String detail;
        if (moon.daysToFull == 0) {
            detail = moon.illuminationPercent() + "% · полнолуние";
        } else if (moon.daysToFull == 1) {
            detail = moon.illuminationPercent() + "% · завтра полнолуние";
        } else {
            detail = moon.illuminationPercent() + "% · полнолуние " + moon.daysToFull + " дн.";
        }

        float pad = u * 0.55f;
        float iconR = u * 0.85f;          /* радиус иконки фазы */
        float iconBox = iconR * 2.0f;
        float gap = u * 0.35f;

        float nameSize = u * 0.46f;
        float detailSize = u * 0.36f;
        this.cornerPaint.setTextSize(nameSize);
        float nameW = this.cornerPaint.measureText(moon.name);
        this.descriptionPaint.setTextSize(detailSize);
        float detailW = this.descriptionPaint.measureText(detail);

        Paint.FontMetrics nameFm = this.cornerPaint.getFontMetrics();
        float nameH = nameFm.descent - nameFm.ascent;
        Paint.FontMetrics detailFm = this.descriptionPaint.getFontMetrics();
        float detailH = detailFm.descent - detailFm.ascent;
        float textBlockH = nameH + u * 0.08f + detailH;

        float textW = Math.max(nameW, detailW);
        /* Ширина = поля + иконка + зазор + текст. Высота = по большей из
           (иконка) и (две строки), плюс поля. */
        float width = pad * 2f + iconBox + gap + textW;
        float height = pad * 2f + Math.max(iconBox, textBlockH);

        float cardTop = top - height;
        RectF card = new RectF(left, cardTop, left + width, top);
        this.widgetFillPaint.setColor(withAlpha(-1, 10));
        this.widgetBorderPaint.setColor(withAlpha(this.palette.getAccent(), 34));
        float r = u * 0.7f;
        canvas.drawRoundRect(card, r, r, this.widgetFillPaint);
        canvas.drawRoundRect(card, r, r, this.widgetBorderPaint);

        /* Фаза слева, по вертикальному центру. */
        float moonCx = left + pad + iconR;
        float moonCy = cardTop + height / 2.0f;
        drawMoonPhase(canvas, moonCx, moonCy, iconR, moon);

        /* Текст справа: название сверху, подробности снизу. */
        float textLeft = left + pad + iconBox + gap;
        float blockTop = cardTop + (height - textBlockH) / 2.0f;
        this.cornerPaint.setTextAlign(Paint.Align.LEFT);
        this.cornerPaint.setColor(withAlpha(this.palette.getHourHand(), 232));
        canvas.drawText(moon.name, textLeft, blockTop - nameFm.ascent, this.cornerPaint);

        this.descriptionPaint.setTextAlign(Paint.Align.LEFT);
        this.descriptionPaint.setColor(withAlpha(this.palette.getHourHand(), 140));
        canvas.drawText(detail, textLeft,
                blockTop + nameH + u * 0.08f - detailFm.ascent, this.descriptionPaint);

        this.descriptionPaint.setTextSize(u * 0.42f);
        this.moonHitRect.set(card);
    }

    /* Фаза Луны меняется медленно — держим полчаса. */
    private final Moon moonCached() {
        long now = System.currentTimeMillis();
        if (this.cachedMoon == null || now - this.moonCacheStamp > 1_800_000L) {
            this.cachedMoon = Moon.now();
            this.moonCacheStamp = now;
        }
        return this.cachedMoon;
    }

    private final void drawMoonPhase(Canvas canvas, float cx, float cy, float r, Moon moon) {
        Paint.Style old = this.iconPaint.getStyle();
        this.iconPaint.setStyle(Paint.Style.FILL);

        // тёмный диск-основа
        this.iconPaint.setColor(withAlpha(this.palette.getHourHand(), 38));
        canvas.drawCircle(cx, cy, r, this.iconPaint);

        double cos = Math.cos(2 * Math.PI * moon.phase);
        float a = (float) (Math.abs(cos) * r);
        boolean waxing = moon.phase < 0.5;   // растущая — светлая правая сторона

        RectF circle = new RectF(cx - r, cy - r, cx + r, cy + r);
        Path disc = new Path();
        disc.addOval(circle, Path.Direction.CW);

        // половина диска со стороны света / тени
        float litLeft = waxing ? cx : cx - r;
        float litRight = waxing ? cx + r : cx;
        Path litHalf = new Path();
        litHalf.addRect(litLeft, cy - r, litRight, cy + r, Path.Direction.CW);
        Path darkHalf = new Path();
        darkHalf.addRect(waxing ? cx - r : cx, cy - r, waxing ? cx : cx + r, cy + r,
                Path.Direction.CW);

        Path oval = new Path();
        oval.addOval(new RectF(cx - a, cy - r, cx + a, cy + r), Path.Direction.CW);

        Path lit = new Path();
        if (cos >= 0.0d) {
            // серп: полудиск минус эллипс терминатора
            lit.set(disc);
            lit.op(litHalf, Path.Op.INTERSECT);
            lit.op(oval, Path.Op.DIFFERENCE);
        } else {
            // горб: весь диск минус серп на тёмной стороне
            Path shade = new Path(disc);
            shade.op(darkHalf, Path.Op.INTERSECT);
            shade.op(oval, Path.Op.DIFFERENCE);
            lit.set(disc);
            lit.op(shade, Path.Op.DIFFERENCE);
        }

        this.iconPaint.setColor(withAlpha(this.palette.getHourHand(), 238));
        canvas.drawPath(lit, this.iconPaint);
        this.iconPaint.setStyle(old);
    }

    /* Обрезка строки многоточием под заданную ширину. */
    private final String ellipsize(String text, Paint paint, float maxWidth) {
        if (text == null) {
            return "";
        }
        if (paint.measureText(text) <= maxWidth) {
            return text;
        }
        String ellipsis = "…";
        int lo = 0;
        int hi = text.length();
        while (lo < hi) {
            int mid = (lo + hi + 1) / 2;
            if (paint.measureText(text.substring(0, mid) + ellipsis) <= maxWidth) {
                lo = mid;
            } else {
                hi = mid - 1;
            }
        }
        return text.substring(0, lo) + ellipsis;
    }
    private final void drawGearButton(Canvas canvas, float rightEdge, float bottomBaseline) {
        float size = Math.max(dp(14.0f), Math.min(getWidth(), getHeight()) / 90.0f);
        float cx = rightEdge - size;
        float cy = bottomBaseline - dp(56.0f);
        this.gearHitRect.set(cx - (size * 1.9f), cy - (size * 1.9f), (size * 1.9f) + cx, (1.9f * size) + cy);
        this.gearPaint.setColor(withAlpha(this.palette.getHourHand(), this.gearPressed ? 150 : 70));
        for (int i = 0; i < 8; i++) {
            double angle = ((((double) i) * 2.0d) * 3.141592653589793d) / ((double) 8);
            float inner = size * 0.72f;
            canvas.drawLine(cx + (((float) Math.cos(angle)) * inner), cy + (((float) Math.sin(angle)) * inner), cx + (((float) Math.cos(angle)) * size), cy + (((float) Math.sin(angle)) * size), this.gearPaint);
        }
        canvas.drawCircle(cx, cy, 0.72f * size, this.gearPaint);
        canvas.drawCircle(cx, cy, 0.28f * size, this.gearPaint);
    }

    private final void drawRefreshIcon(Canvas canvas, float cx, float cy, float radius) {
        float rotation = ((System.currentTimeMillis() % 1000) / 1000.0f) * 360.0f;
        this.refreshPaint.setColor(withAlpha(this.palette.getAccent(), 200));
        RectF rect = new RectF(cx - radius, cy - radius, cx + radius, cy + radius);
        canvas.drawArc(rect, rotation, 285.0f, false, this.refreshPaint);
        float end = 285.0f + rotation;
        double endRad = Math.toRadians(end);
        float cosE = (float) Math.cos(endRad);
        float sinE = (float) Math.sin(endRad);
        float endX = cx + (cosE * radius);
        float endY = cy + (sinE * radius);
        float tanX = -sinE;
        float head = 0.95f * radius;
        this.refreshArrow.reset();
        this.refreshArrow.moveTo((tanX * head) + endX, (cosE * head) + endY);
        this.refreshArrow.lineTo((endX - ((tanX * head) * 0.35f)) + (cosE * head * 0.7f), (endY - ((cosE * head) * 0.35f)) + (sinE * head * 0.7f));
        this.refreshArrow.lineTo((endX - ((tanX * head) * 0.35f)) - ((cosE * head) * 0.7f), (endY - ((cosE * head) * 0.35f)) - ((sinE * head) * 0.7f));
        this.refreshArrow.close();
        this.refreshPaint.setStyle(Paint.Style.FILL);
        canvas.drawPath(this.refreshArrow, this.refreshPaint);
        this.refreshPaint.setStyle(Paint.Style.STROKE);
    }

    private final String weatherDescription(Integer code) {
        if (code == null) {
            return "нет данных";
        }
        if (code.intValue() == 0) {
            return "Ясно";
        }
        boolean z = true;
        if (code.intValue() == 1) {
            return "Малооблачно";
        }
        if (code.intValue() == 2) {
            return "Переменно";
        }
        if (code.intValue() == 3) {
            return "Облачно";
        }
        if (code.intValue() == 45 || code.intValue() == 48) {
            return "Туман";
        }
        if (new IntRange(51, 57).contains(code.intValue())) {
            return "Морось";
        }
        if (new IntRange(61, 67).contains(code.intValue())) {
            return "Дождь";
        }
        if (new IntRange(71, 77).contains(code.intValue())) {
            return "Снег";
        }
        if (new IntRange(80, 82).contains(code.intValue())) {
            return "Ливень";
        }
        if (code.intValue() != 85 && code.intValue() != 86) {
            z = false;
        }
        if (z) {
            return "Снег";
        }
        return new IntRange(95, 99).contains(code.intValue()) ? "Гроза" : "—";
    }

    private final void drawWeatherIcon(Canvas canvas, Integer code, float x, float y, float size) {
        float cx = x + (size / 2.0f);
        float cy = y + (size / 2.0f);
        if (code == null) {
            canvas.drawLine(x, cy, x + size, cy, this.iconPaint);
            return;
        }
        if (code.intValue() == 0) {
            drawSun(canvas, cx, cy, size * 0.2f);
            return;
        }
        if (code.intValue() == 1 || code.intValue() == 2) {
            drawSun(canvas, x + (size * 0.32f), y + (size * 0.32f), 0.14f * size);
            drawCloud(canvas, x + (0.3f * size), y + (0.42f * size), 0.62f * size);
            return;
        }
        if (code.intValue() == 3) {
            drawCloud(canvas, x + (size * 0.1f), y + (size * 0.34f), 0.8f * size);
            return;
        }
        if (new IntRange(45, 48).contains(code.intValue())) {
            drawCloud(canvas, x + (size * 0.1f), y + (0.28f * size), 0.8f * size);
            canvas.drawLine(x + (0.25f * size), y + (size * 0.78f), x + (0.75f * size), y + (0.78f * size), this.iconPaint);
            canvas.drawLine(x + (0.35f * size), y + (size * 0.9f), x + (0.85f * size), y + (0.9f * size), this.iconPaint);
            return;
        }
        if (new IntRange(51, 67).contains(code.intValue()) || new IntRange(80, 82).contains(code.intValue())) {
            drawCloud(canvas, x + (size * 0.1f), y + (size * 0.24f), 0.8f * size);
            for (int i = 0; i < 3; i++) {
                float dx = x + (((i * 0.2f) + 0.32f) * size);
                canvas.drawLine(dx, y + (0.72f * size), dx - dp(1.5f), y + (0.92f * size), this.iconPaint);
            }
            return;
        }
        if (new IntRange(71, 77).contains(code.intValue()) || new IntRange(85, 86).contains(code.intValue())) {
            drawCloud(canvas, x + (size * 0.1f), y + (size * 0.24f), 0.8f * size);
            for (int i2 = 0; i2 < 3; i2++) {
                float dx2 = x + (((i2 * 0.2f) + 0.34f) * size);
                float dy = y + (0.82f * size);
                canvas.drawLine(dx2 - dp(2.0f), dy, dx2 + dp(2.0f), dy, this.iconPaint);
                canvas.drawLine(dx2, dy - dp(2.0f), dx2, dy + dp(2.0f), this.iconPaint);
            }
            return;
        }
        if (new IntRange(95, 99).contains(code.intValue())) {
            drawCloud(canvas, x + (size * 0.1f), y + (size * 0.2f), 0.8f * size);
            Path bolt = new Path();
            bolt.moveTo(x + (0.55f * size), y + (0.62f * size));
            bolt.lineTo(x + (0.4f * size), y + (size * 0.84f));
            bolt.lineTo(x + (0.53f * size), y + (0.84f * size));
            bolt.lineTo(x + (0.44f * size), y + (1.02f * size));
            bolt.lineTo(x + (0.7f * size), y + (size * 0.76f));
            bolt.lineTo(x + (0.56f * size), y + (0.76f * size));
            bolt.close();
            Paint.Style oldStyle = this.iconPaint.getStyle();
            this.iconPaint.setStyle(Paint.Style.FILL);
            canvas.drawPath(bolt, this.iconPaint);
            this.iconPaint.setStyle(oldStyle);
            return;
        }
        drawCloud(canvas, x + (size * 0.1f), y + (size * 0.34f), 0.8f * size);
    }

    private final void drawSun(Canvas canvas, float cx, float cy, float radius) {
        canvas.drawCircle(cx, cy, radius, this.iconPaint);
        for (int i = 0; i < 8; i++) {
            double angle = (((double) i) * 3.141592653589793d) / 4.0d;
            float inner = radius * 1.5f;
            float outer = radius * 2.0f;
            canvas.drawLine(cx + (((float) Math.cos(angle)) * inner), cy + (((float) Math.sin(angle)) * inner), cx + (((float) Math.cos(angle)) * outer), cy + (((float) Math.sin(angle)) * outer), this.iconPaint);
        }
    }

    private final void drawCloud(Canvas canvas, float x, float y, float size) {
        Paint.Style oldStyle = this.iconPaint.getStyle();
        this.iconPaint.setStyle(Paint.Style.FILL);
        canvas.drawCircle((0.32f * size) + x, (size * 0.62f) + y, 0.3f * size, this.iconPaint);
        canvas.drawCircle((0.62f * size) + x, (0.48f * size) + y, 0.38f * size, this.iconPaint);
        canvas.drawCircle((0.9f * size) + x, (0.64f * size) + y, 0.28f * size, this.iconPaint);
        this.iconPaint.setStyle(oldStyle);
        canvas.drawLine(x + (0.24f * size), y + (size * 0.86f), x + (0.94f * size), y + (0.86f * size), this.iconPaint);
    }

    private final void drawRadialLine(Canvas canvas, float angleDeg, float r1, float r2, Paint paint) {
        double radians = Math.toRadians(angleDeg - 90.0f);
        float dx = (float) Math.cos(radians);
        float dy = (float) Math.sin(radians);
        canvas.drawLine(this.centerX + (dx * r1), this.centerY + (dy * r1), this.centerX + (dx * r2), this.centerY + (dy * r2), paint);
    }

    private final Pair<Float, Float> pointAt(float angleDeg, float distance) {
        double radians = Math.toRadians(angleDeg - 90.0f);
        return new Pair<>(Float.valueOf(this.centerX + (((float) Math.cos(radians)) * distance)), Float.valueOf(this.centerY + (((float) Math.sin(radians)) * distance)));
    }

    private final String formatCoordinates(double latitude, double longitude) {
        String latitudeHemisphere = latitude >= 0.0d ? "с.ш." : "ю.ш.";
        String longitudeHemisphere = longitude >= 0.0d ? "в.д." : "з.д.";
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.getDefault(), "%.2f° %s, %.2f° %s", Arrays.copyOf(new Object[]{Double.valueOf(Math.abs(latitude)), latitudeHemisphere, Double.valueOf(Math.abs(longitude)), longitudeHemisphere}, 4));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    private final int withAlpha(int color, int alpha) {
        return Color.argb(RangesKt.coerceIn(alpha, 0, KotlinVersion.MAX_COMPONENT_VALUE), Color.red(color), Color.green(color), Color.blue(color));
    }
}
