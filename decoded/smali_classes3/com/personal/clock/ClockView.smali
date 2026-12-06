.class public final Lcom/personal/clock/ClockView;
.super Landroid/view/View;
.source "ClockView.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/personal/clock/ClockView$Hand;,
        Lcom/personal/clock/ClockView$HandGlow;,
        Lcom/personal/clock/ClockView$Pulse;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nClockView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ClockView.kt\ncom/personal/clock/ClockView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1181:1\n1#2:1182\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00cf\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u0006\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0016\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010 \n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008+\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u001a*\u0001\u001d\u0018\u00002\u00020\u0001:\u0006\u00c7\u0001\u00c8\u0001\u00c9\u0001B\u001b\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J \u0010j\u001a\u00020D2\u0006\u0010k\u001a\u00020l2\u0006\u0010m\u001a\u0002082\u0006\u0010n\u001a\u00020\u0010H\u0002J \u0010o\u001a\u00020D2\u0006\u0010p\u001a\u00020\u00172\u0006\u0010k\u001a\u00020l2\u0006\u0010m\u001a\u000208H\u0002J\u0012\u0010q\u001a\u00020D2\u0008\u0008\u0002\u0010r\u001a\u00020#H\u0002J\u0016\u0010s\u001a\u0008\u0012\u0004\u0012\u00020\u00170t2\u0006\u0010u\u001a\u00020\u0017H\u0002J\'\u0010v\u001a\u0002082\u0008\u0010w\u001a\u0004\u0018\u0001082\u0006\u0010x\u001a\u0002082\u0006\u0010k\u001a\u00020lH\u0002\u00a2\u0006\u0002\u0010yJ\u0008\u0010z\u001a\u00020DH\u0002J\u0010\u0010{\u001a\u00020\u00102\u0006\u0010|\u001a\u00020\u0010H\u0002J\u0010\u0010}\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J,\u0010\u0080\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0081\u0001\u001a\u00020\u00102\u0007\u0010\u0082\u0001\u001a\u00020\u00102\u0007\u0010\u0083\u0001\u001a\u00020\u0010H\u0002J\u0011\u0010\u0084\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J#\u0010\u0085\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0086\u0001\u001a\u00020\u00102\u0007\u0010\u0087\u0001\u001a\u00020\u0010H\u0002J5\u0010\u0088\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0089\u0001\u001a\u00020\u00102\u0007\u0010\u008a\u0001\u001a\u00020\u00102\u0007\u0010\u008b\u0001\u001a\u00020\u00102\u0007\u0010\u008c\u0001\u001a\u00020\u0008H\u0002J\u0011\u0010\u008d\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J\u0011\u0010\u008e\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J\u0011\u0010\u008f\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J\u0011\u0010\u0090\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J\u0011\u0010\u0091\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J5\u0010\u0092\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0089\u0001\u001a\u00020\u00102\u0007\u0010\u0093\u0001\u001a\u00020\u00102\u0007\u0010\u0094\u0001\u001a\u00020\u00102\u0007\u0010\u008c\u0001\u001a\u00020\u0008H\u0002J+\u0010\u0095\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0096\u0001\u001a\u00020\u00102\u0007\u0010\u0097\u0001\u001a\u00020\u00102\u0006\u0010S\u001a\u00020\u0010H\u0002J+\u0010\u0098\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0096\u0001\u001a\u00020\u00102\u0007\u0010\u0097\u0001\u001a\u00020\u00102\u0006\u0010S\u001a\u00020\u0010H\u0002J\u0011\u0010\u0099\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0002J#\u0010\u009a\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u0086\u0001\u001a\u00020\u00102\u0007\u0010\u009b\u0001\u001a\u00020\u0010H\u0002J<\u0010\u009c\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007f2\u0008\u0010u\u001a\u0004\u0018\u00010\u00172\u0007\u0010\u0081\u0001\u001a\u00020\u00102\u0007\u0010\u0082\u0001\u001a\u00020\u00102\u0007\u0010\u0083\u0001\u001a\u00020\u0010H\u0002\u00a2\u0006\u0003\u0010\u009d\u0001J#\u0010\u009e\u0001\u001a\u00020\u00102\u0006\u0010~\u001a\u00020\u007f2\u0007\u0010\u009f\u0001\u001a\u00020\u00102\u0007\u0010\u009b\u0001\u001a\u00020\u0010H\u0002J\u0019\u0010\u00a0\u0001\u001a\u00020G2\u0006\u0010=\u001a\u00020>2\u0006\u0010H\u001a\u00020>H\u0002J\t\u0010\u00a1\u0001\u001a\u00020DH\u0014J\t\u0010\u00a2\u0001\u001a\u00020DH\u0014J\u0011\u0010\u00a3\u0001\u001a\u00020D2\u0006\u0010~\u001a\u00020\u007fH\u0014J-\u0010\u00a4\u0001\u001a\u00020D2\u0007\u0010\u00a5\u0001\u001a\u00020\u00172\u0007\u0010\u00a6\u0001\u001a\u00020\u00172\u0007\u0010\u00a7\u0001\u001a\u00020\u00172\u0007\u0010\u00a8\u0001\u001a\u00020\u0017H\u0014J\u0013\u0010\u00a9\u0001\u001a\u00020#2\u0008\u0010\u00aa\u0001\u001a\u00030\u00ab\u0001H\u0016J#\u0010\u00ac\u0001\u001a\u00020\n2\u0006\u0010m\u001a\u0002082\u0007\u0010\u00ad\u0001\u001a\u0002082\u0007\u0010\u00ae\u0001\u001a\u000208H\u0002J(\u0010\u00af\u0001\u001a\u000f\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u00b0\u00012\u0007\u0010\u0089\u0001\u001a\u00020\u00102\u0007\u0010\u00b1\u0001\u001a\u00020\u0010H\u0002J\u0019\u0010\u00b2\u0001\u001a\u00020\u00102\u0006\u0010p\u001a\u00020\u00172\u0006\u0010m\u001a\u000208H\u0002J\u0012\u0010\u00b3\u0001\u001a\u00020D2\t\u0010\u00b4\u0001\u001a\u0004\u0018\u00010\u000eJ\"\u0010\u00b5\u0001\u001a\u00020D2\u0006\u0010=\u001a\u00020>2\u0006\u0010H\u001a\u00020>2\t\u0010\u00b6\u0001\u001a\u0004\u0018\u00010GJ\u0010\u0010\u00b7\u0001\u001a\u00020D2\u0007\u0010\u00b8\u0001\u001a\u00020#J\u0007\u0010\u00b9\u0001\u001a\u00020DJ\u0016\u0010\u00ba\u0001\u001a\u00020D2\r\u0010\u00bb\u0001\u001a\u0008\u0012\u0004\u0012\u00020D0CJ\u0016\u0010\u00bc\u0001\u001a\u00020D2\r\u0010\u00bb\u0001\u001a\u0008\u0012\u0004\u0012\u00020D0CJ!\u0010\u00bd\u0001\u001a\u00020D2\u0008\u0010b\u001a\u0004\u0018\u00010\u00102\u0008\u0010g\u001a\u0004\u0018\u00010\u0017\u00a2\u0006\u0003\u0010\u00be\u0001J\"\u0010\u00bf\u0001\u001a\u00020#2\u0006\u0010w\u001a\u00020\u00102\u0006\u0010x\u001a\u00020\u00102\u0007\u0010\u00c0\u0001\u001a\u00020\u0010H\u0002J\t\u0010\u00c1\u0001\u001a\u00020DH\u0002J\u0019\u0010\u00c2\u0001\u001a\u00020G2\u0008\u0010u\u001a\u0004\u0018\u00010\u0017H\u0002\u00a2\u0006\u0003\u0010\u00c3\u0001J\u001b\u0010\u00c4\u0001\u001a\u00020\u00172\u0007\u0010\u00c5\u0001\u001a\u00020\u00172\u0007\u0010\u00c6\u0001\u001a\u00020\u0017H\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u00020\u001dX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001eR\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010%\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\'0&X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010(R\u000e\u0010)\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010*\u001a\u0008\u0012\u0004\u0012\u00020,0+X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u00107\u001a\u0004\u0018\u000108X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u00109R\u0012\u0010:\u001a\u0004\u0018\u000108X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u00109R\u000e\u0010;\u001a\u000208X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010<\u001a\u0004\u0018\u000108X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u00109R\u0012\u0010=\u001a\u0004\u0018\u00010>X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010?R\u000e\u0010@\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010B\u001a\n\u0012\u0004\u0012\u00020D\u0018\u00010CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020GX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010H\u001a\u0004\u0018\u00010>X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010?R\u000e\u0010I\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010O\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010P\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020R0+X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010S\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010T\u001a\u00020UX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010V\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010W\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010X\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010Y\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010Z\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010[\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\\\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010]\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010^\u001a\n\u0012\u0004\u0012\u00020D\u0018\u00010CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010_\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010`\u001a\u00020GX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010a\u001a\u00020GX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010b\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010cR\u000e\u0010d\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010e\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010f\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010g\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0018R\u000e\u0010h\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010i\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00ca\u0001"
    }
    d2 = {
        "Lcom/personal/clock/ClockView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "accentTickPaint",
        "Landroid/graphics/Paint;",
        "appliedPalette",
        "Lcom/personal/clock/Palette;",
        "backgroundPaint",
        "beamPaint",
        "birthDate",
        "Ljava/time/LocalDate;",
        "centerX",
        "",
        "centerY",
        "choreographer",
        "Landroid/view/Choreographer;",
        "kotlin.jvm.PlatformType",
        "cornerPaint",
        "dayCode",
        "",
        "Ljava/lang/Integer;",
        "dayCodePaint",
        "density",
        "descriptionPaint",
        "frameCallback",
        "com/personal/clock/ClockView$frameCallback$1",
        "Lcom/personal/clock/ClockView$frameCallback$1;",
        "gearHitRect",
        "Landroid/graphics/RectF;",
        "gearPaint",
        "gearPressed",
        "",
        "glowPaint",
        "glowShaders",
        "",
        "Landroid/graphics/Shader;",
        "[Landroid/graphics/Shader;",
        "handGlowPaint",
        "handGlows",
        "",
        "Lcom/personal/clock/ClockView$HandGlow;",
        "hasSunTimes",
        "hourAngle",
        "hourHandPaint",
        "hourTickPaint",
        "hubInnerPaint",
        "hubOuterPaint",
        "hubRingPaint",
        "iconPaint",
        "innerRingPaint",
        "labelPaint",
        "lastHourIndex",
        "",
        "Ljava/lang/Long;",
        "lastMinuteIndex",
        "lastPaletteCheck",
        "lastSecondIndex",
        "latitude",
        "",
        "Ljava/lang/Double;",
        "locationHitRect",
        "locationPressed",
        "locationRefreshClickListener",
        "Lkotlin/Function0;",
        "",
        "locationRefreshing",
        "locationText",
        "",
        "longitude",
        "majorLabelPaint",
        "minuteAngle",
        "minuteHandPaint",
        "outerRingPaint",
        "palette",
        "previousAnglesReady",
        "previousMinuteAngle",
        "previousSecondAngle",
        "pulses",
        "Lcom/personal/clock/ClockView$Pulse;",
        "radius",
        "refreshArrow",
        "Landroid/graphics/Path;",
        "refreshPaint",
        "ringPaint",
        "safeBottom",
        "safeLeft",
        "safeRight",
        "safeTop",
        "secondAngle",
        "secondHandPaint",
        "settingsClickListener",
        "sparkPaint",
        "sunriseText",
        "sunsetText",
        "temperature",
        "Ljava/lang/Float;",
        "temperaturePaint",
        "tickPaint",
        "timePaint",
        "weatherCode",
        "widgetBorderPaint",
        "widgetFillPaint",
        "addHandGlow",
        "hand",
        "Lcom/personal/clock/ClockView$Hand;",
        "now",
        "power",
        "addPulse",
        "number",
        "applyPalette",
        "force",
        "dayCodeMatchedNumbers",
        "",
        "code",
        "detectCrossing",
        "previous",
        "current",
        "(Ljava/lang/Long;JLcom/personal/clock/ClockView$Hand;)J",
        "detectHandCrossings",
        "dp",
        "value",
        "drawBaseGlows",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawCloud",
        "x",
        "y",
        "size",
        "drawDayCode",
        "drawGearButton",
        "rightEdge",
        "bottomBaseline",
        "drawHand",
        "angleDeg",
        "length",
        "backLength",
        "paint",
        "drawHandGlows",
        "drawHub",
        "drawNumbers",
        "drawOverlays",
        "drawPulses",
        "drawRadialLine",
        "r1",
        "r2",
        "drawRefreshIcon",
        "cx",
        "cy",
        "drawSun",
        "drawTicks",
        "drawTimeWidget",
        "top",
        "drawWeatherIcon",
        "(Landroid/graphics/Canvas;Ljava/lang/Integer;FFF)V",
        "drawWeatherWidget",
        "left",
        "formatCoordinates",
        "onAttachedToWindow",
        "onDetachedFromWindow",
        "onDraw",
        "onSizeChanged",
        "w",
        "h",
        "oldw",
        "oldh",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "paletteFromSunTimes",
        "sunrise",
        "sunset",
        "pointAt",
        "Lkotlin/Pair;",
        "distance",
        "pulseStrengthAt",
        "setBirthDate",
        "date",
        "setLocation",
        "name",
        "setLocationRefreshing",
        "refreshing",
        "setLocationUnavailable",
        "setOnLocationRefreshClickListener",
        "listener",
        "setOnSettingsClickListener",
        "setWeather",
        "(Ljava/lang/Float;Ljava/lang/Integer;)V",
        "sweptOver",
        "target",
        "update",
        "weatherDescription",
        "(Ljava/lang/Integer;)Ljava/lang/String;",
        "withAlpha",
        "color",
        "alpha",
        "Hand",
        "HandGlow",
        "Pulse",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final accentTickPaint:Landroid/graphics/Paint;

.field private appliedPalette:Lcom/personal/clock/Palette;

.field private final backgroundPaint:Landroid/graphics/Paint;

.field private final beamPaint:Landroid/graphics/Paint;

.field private birthDate:Ljava/time/LocalDate;

.field private centerX:F

.field private centerY:F

.field private final choreographer:Landroid/view/Choreographer;

.field private final cornerPaint:Landroid/graphics/Paint;

.field private dayCode:Ljava/lang/Integer;

.field private final dayCodePaint:Landroid/graphics/Paint;

.field private final density:F

.field private final descriptionPaint:Landroid/graphics/Paint;

.field private final frameCallback:Lcom/personal/clock/ClockView$frameCallback$1;

.field private final gearHitRect:Landroid/graphics/RectF;

.field private final gearPaint:Landroid/graphics/Paint;

.field private gearPressed:Z

.field private final glowPaint:Landroid/graphics/Paint;

.field private final glowShaders:[Landroid/graphics/Shader;

.field private final handGlowPaint:Landroid/graphics/Paint;

.field private final handGlows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/personal/clock/ClockView$HandGlow;",
            ">;"
        }
    .end annotation
.end field

.field private hasSunTimes:Z

.field private hourAngle:F

.field private final hourHandPaint:Landroid/graphics/Paint;

.field private final hourTickPaint:Landroid/graphics/Paint;

.field private final hubInnerPaint:Landroid/graphics/Paint;

.field private final hubOuterPaint:Landroid/graphics/Paint;

.field private final hubRingPaint:Landroid/graphics/Paint;

.field private final iconPaint:Landroid/graphics/Paint;

.field private final innerRingPaint:Landroid/graphics/Paint;

.field private final labelPaint:Landroid/graphics/Paint;

.field private lastHourIndex:Ljava/lang/Long;

.field private lastMinuteIndex:Ljava/lang/Long;

.field private lastPaletteCheck:J

.field private lastSecondIndex:Ljava/lang/Long;

.field private latitude:Ljava/lang/Double;

.field private final locationHitRect:Landroid/graphics/RectF;

.field private locationPressed:Z

.field private locationRefreshClickListener:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private locationRefreshing:Z

.field private locationText:Ljava/lang/String;

.field private longitude:Ljava/lang/Double;

.field private final majorLabelPaint:Landroid/graphics/Paint;

.field private minuteAngle:F

.field private final minuteHandPaint:Landroid/graphics/Paint;

.field private final outerRingPaint:Landroid/graphics/Paint;

.field private palette:Lcom/personal/clock/Palette;

.field private previousAnglesReady:Z

.field private previousMinuteAngle:F

.field private previousSecondAngle:F

.field private final pulses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/personal/clock/ClockView$Pulse;",
            ">;"
        }
    .end annotation
.end field

.field private radius:F

.field private final refreshArrow:Landroid/graphics/Path;

.field private final refreshPaint:Landroid/graphics/Paint;

.field private final ringPaint:Landroid/graphics/Paint;

.field private safeBottom:I

.field private safeLeft:I

.field private safeRight:I

.field private safeTop:I

.field private secondAngle:F

.field private final secondHandPaint:Landroid/graphics/Paint;

.field private settingsClickListener:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final sparkPaint:Landroid/graphics/Paint;

.field private sunriseText:Ljava/lang/String;

.field private sunsetText:Ljava/lang/String;

.field private temperature:Ljava/lang/Float;

.field private final temperaturePaint:Landroid/graphics/Paint;

.field private final tickPaint:Landroid/graphics/Paint;

.field private final timePaint:Landroid/graphics/Paint;

.field private weatherCode:Ljava/lang/Integer;

.field private final widgetBorderPaint:Landroid/graphics/Paint;

.field private final widgetFillPaint:Landroid/graphics/Paint;


# direct methods
.method public static synthetic $r8$lambda$jh_KHFcXHVy6f4PQRwIRSK7o33U(Lcom/personal/clock/ClockView;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/personal/clock/ClockView;->_init_$lambda$25(Lcom/personal/clock/ClockView;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/personal/clock/ClockView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 64
    invoke-virtual {p0}, Lcom/personal/clock/ClockView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/personal/clock/ClockView;->density:F

    .line 67
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, Lcom/personal/clock/ClockView;->choreographer:Landroid/view/Choreographer;

    .line 68
    new-instance v0, Lcom/personal/clock/ClockView$frameCallback$1;

    invoke-direct {v0, p0}, Lcom/personal/clock/ClockView$frameCallback$1;-><init>(Lcom/personal/clock/ClockView;)V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->frameCallback:Lcom/personal/clock/ClockView$frameCallback$1;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/personal/clock/ClockView;->pulses:Ljava/util/List;

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/personal/clock/ClockView;->handGlows:Ljava/util/List;

    .line 95
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->gearHitRect:Landroid/graphics/RectF;

    .line 100
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->locationHitRect:Landroid/graphics/RectF;

    .line 109
    const-string v0, "\u041e\u043f\u0440\u0435\u0434\u0435\u043b\u0435\u043d\u0438\u0435 \u043c\u0435\u0441\u0442\u043e\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u2026"

    iput-object v0, p0, Lcom/personal/clock/ClockView;->locationText:Ljava/lang/String;

    .line 112
    const-string v0, ""

    iput-object v0, p0, Lcom/personal/clock/ClockView;->sunriseText:Ljava/lang/String;

    .line 113
    iput-object v0, p0, Lcom/personal/clock/ClockView;->sunsetText:Ljava/lang/String;

    .line 116
    sget-object v0, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-static {}, Ljava/time/LocalTime;->now()Ljava/time/LocalTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/LocalTime;->getHour()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/personal/clock/Palette$Companion;->fromHour(I)Lcom/personal/clock/Palette;

    move-result-object v0

    iput-object v0, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    .line 125
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->backgroundPaint:Landroid/graphics/Paint;

    .line 126
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$outerRingPaint_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 127
    .local v3, "$i$a$-apply-ClockView$outerRingPaint$1":I
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 128
    const v4, 0x3f99999a    # 1.2f

    invoke-direct {p0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 129
    nop

    .line 126
    .end local v2    # "$this$outerRingPaint_u24lambda_u240":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$outerRingPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->outerRingPaint:Landroid/graphics/Paint;

    .line 130
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$innerRingPaint_u24lambda_u241":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 131
    .local v3, "$i$a$-apply-ClockView$innerRingPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 132
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 133
    nop

    .line 130
    .end local v2    # "$this$innerRingPaint_u24lambda_u241":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$innerRingPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->innerRingPaint:Landroid/graphics/Paint;

    .line 134
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$tickPaint_u24lambda_u242":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 135
    .local v3, "$i$a$-apply-ClockView$tickPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 136
    const v5, 0x3fa66666    # 1.3f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 137
    nop

    .line 134
    .end local v2    # "$this$tickPaint_u24lambda_u242":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$tickPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->tickPaint:Landroid/graphics/Paint;

    .line 138
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$hourTickPaint_u24lambda_u243":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 139
    .local v3, "$i$a$-apply-ClockView$hourTickPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 140
    const v5, 0x4019999a    # 2.4f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 141
    nop

    .line 138
    .end local v2    # "$this$hourTickPaint_u24lambda_u243":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$hourTickPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->hourTickPaint:Landroid/graphics/Paint;

    .line 142
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$accentTickPaint_u24lambda_u244":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 143
    .local v3, "$i$a$-apply-ClockView$accentTickPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 144
    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 145
    const/high16 v5, 0x40a00000    # 5.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 146
    nop

    .line 142
    .end local v2    # "$this$accentTickPaint_u24lambda_u244":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$accentTickPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->accentTickPaint:Landroid/graphics/Paint;

    .line 147
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$labelPaint_u24lambda_u245":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 148
    .local v3, "$i$a$-apply-ClockView$labelPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 149
    const/high16 v5, 0x41d00000    # 26.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 150
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 151
    nop

    .line 147
    .end local v2    # "$this$labelPaint_u24lambda_u245":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$labelPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->labelPaint:Landroid/graphics/Paint;

    .line 152
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$majorLabelPaint_u24lambda_u246":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 153
    .local v3, "$i$a$-apply-ClockView$majorLabelPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 154
    const/high16 v5, 0x42280000    # 42.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 155
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v5, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 156
    nop

    .line 152
    .end local v2    # "$this$majorLabelPaint_u24lambda_u246":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$majorLabelPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->majorLabelPaint:Landroid/graphics/Paint;

    .line 157
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$hourHandPaint_u24lambda_u247":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 158
    .local v3, "$i$a$-apply-ClockView$hourHandPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 159
    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 160
    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 161
    nop

    .line 157
    .end local v2    # "$this$hourHandPaint_u24lambda_u247":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$hourHandPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->hourHandPaint:Landroid/graphics/Paint;

    .line 162
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$minuteHandPaint_u24lambda_u248":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 163
    .local v3, "$i$a$-apply-ClockView$minuteHandPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 164
    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 165
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 166
    nop

    .line 162
    .end local v2    # "$this$minuteHandPaint_u24lambda_u248":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$minuteHandPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->minuteHandPaint:Landroid/graphics/Paint;

    .line 167
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$secondHandPaint_u24lambda_u249":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 168
    .local v3, "$i$a$-apply-ClockView$secondHandPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 169
    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 170
    const/high16 v5, 0x40200000    # 2.5f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 171
    nop

    .line 167
    .end local v2    # "$this$secondHandPaint_u24lambda_u249":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$secondHandPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->secondHandPaint:Landroid/graphics/Paint;

    .line 172
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->hubOuterPaint:Landroid/graphics/Paint;

    .line 173
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$hubRingPaint_u24lambda_u2410":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 174
    .local v3, "$i$a$-apply-ClockView$hubRingPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 175
    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 176
    nop

    .line 173
    .end local v2    # "$this$hubRingPaint_u24lambda_u2410":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$hubRingPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->hubRingPaint:Landroid/graphics/Paint;

    .line 177
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->hubInnerPaint:Landroid/graphics/Paint;

    .line 178
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    .line 179
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$beamPaint_u24lambda_u2411":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 180
    .local v3, "$i$a$-apply-ClockView$beamPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 181
    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 182
    nop

    .line 179
    .end local v2    # "$this$beamPaint_u24lambda_u2411":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$beamPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->beamPaint:Landroid/graphics/Paint;

    .line 183
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$ringPaint_u24lambda_u2412":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 184
    .local v3, "$i$a$-apply-ClockView$ringPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 185
    nop

    .line 183
    .end local v2    # "$this$ringPaint_u24lambda_u2412":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$ringPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->ringPaint:Landroid/graphics/Paint;

    .line 186
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->sparkPaint:Landroid/graphics/Paint;

    .line 187
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$cornerPaint_u24lambda_u2413":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 188
    .local v3, "$i$a$-apply-ClockView$cornerPaint$1":I
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 189
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 190
    nop

    .line 187
    .end local v2    # "$this$cornerPaint_u24lambda_u2413":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$cornerPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    .line 191
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$temperaturePaint_u24lambda_u2414":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 192
    .local v3, "$i$a$-apply-ClockView$temperaturePaint$1":I
    const/high16 v5, 0x42500000    # 52.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 193
    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 194
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v6, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 195
    nop

    .line 191
    .end local v2    # "$this$temperaturePaint_u24lambda_u2414":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$temperaturePaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->temperaturePaint:Landroid/graphics/Paint;

    .line 196
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$descriptionPaint_u24lambda_u2415":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 197
    .local v3, "$i$a$-apply-ClockView$descriptionPaint$1":I
    const/high16 v6, 0x41700000    # 15.0f

    invoke-direct {p0, v6}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 198
    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 199
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 200
    nop

    .line 196
    .end local v2    # "$this$descriptionPaint_u24lambda_u2415":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$descriptionPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->descriptionPaint:Landroid/graphics/Paint;

    .line 201
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$timePaint_u24lambda_u2416":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 202
    .local v3, "$i$a$-apply-ClockView$timePaint$1":I
    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 203
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 204
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v5, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 205
    nop

    .line 201
    .end local v2    # "$this$timePaint_u24lambda_u2416":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$timePaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->timePaint:Landroid/graphics/Paint;

    .line 206
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$widgetFillPaint_u24lambda_u2417":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 207
    .local v3, "$i$a$-apply-ClockView$widgetFillPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 208
    nop

    .line 206
    .end local v2    # "$this$widgetFillPaint_u24lambda_u2417":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$widgetFillPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->widgetFillPaint:Landroid/graphics/Paint;

    .line 209
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$widgetBorderPaint_u24lambda_u2418":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 210
    .local v3, "$i$a$-apply-ClockView$widgetBorderPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 211
    invoke-direct {p0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 212
    nop

    .line 209
    .end local v2    # "$this$widgetBorderPaint_u24lambda_u2418":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$widgetBorderPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->widgetBorderPaint:Landroid/graphics/Paint;

    .line 213
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$handGlowPaint_u24lambda_u2419":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 214
    .local v3, "$i$a$-apply-ClockView$handGlowPaint$1":I
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 215
    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 216
    nop

    .line 213
    .end local v2    # "$this$handGlowPaint_u24lambda_u2419":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$handGlowPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->handGlowPaint:Landroid/graphics/Paint;

    .line 217
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$dayCodePaint_u24lambda_u2420":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 218
    .local v3, "$i$a$-apply-ClockView$dayCodePaint$1":I
    const/high16 v4, 0x42580000    # 54.0f

    invoke-direct {p0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 219
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 220
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v4, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 221
    nop

    .line 217
    .end local v2    # "$this$dayCodePaint_u24lambda_u2420":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$dayCodePaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->dayCodePaint:Landroid/graphics/Paint;

    .line 222
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$gearPaint_u24lambda_u2421":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 223
    .local v3, "$i$a$-apply-ClockView$gearPaint$1":I
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 224
    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 225
    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 226
    sget-object v5, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 227
    nop

    .line 222
    .end local v2    # "$this$gearPaint_u24lambda_u2421":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$gearPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->gearPaint:Landroid/graphics/Paint;

    .line 228
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v2, v0

    .local v2, "$this$refreshPaint_u24lambda_u2422":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 229
    .local v3, "$i$a$-apply-ClockView$refreshPaint$1":I
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 230
    invoke-direct {p0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 231
    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 232
    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 233
    nop

    .line 228
    .end local v2    # "$this$refreshPaint_u24lambda_u2422":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-ClockView$refreshPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->refreshPaint:Landroid/graphics/Paint;

    .line 234
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/personal/clock/ClockView;->refreshArrow:Landroid/graphics/Path;

    .line 235
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v1, v0

    .local v1, "$this$iconPaint_u24lambda_u2423":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 236
    .local v2, "$i$a$-apply-ClockView$iconPaint$1":I
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 237
    const v3, 0x400ccccd    # 2.2f

    invoke-direct {p0, v3}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 238
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 239
    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 240
    nop

    .line 235
    .end local v1    # "$this$iconPaint_u24lambda_u2423":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-ClockView$iconPaint$1":I
    iput-object v0, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    .line 242
    const/16 v0, 0xc

    new-array v0, v0, [Landroid/graphics/Shader;

    iput-object v0, p0, Lcom/personal/clock/ClockView;->glowShaders:[Landroid/graphics/Shader;

    .line 244
    nop

    .line 245
    new-instance v0, Lcom/personal/clock/ClockView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/personal/clock/ClockView$$ExternalSyntheticLambda0;-><init>(Lcom/personal/clock/ClockView;)V

    invoke-virtual {p0, v0}, Lcom/personal/clock/ClockView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 264
    nop

    .line 37
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 37
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 39
    const/4 p2, 0x0

    .line 37
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/personal/clock/ClockView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 1180
    return-void
.end method

.method private static final _init_$lambda$25(Lcom/personal/clock/ClockView;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2
    .param p0, "this$0"    # Lcom/personal/clock/ClockView;
    .param p2, "insets"    # Landroid/view/WindowInsets;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "<anonymous parameter 0>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "insets"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 246
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_0

    .line 247
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    or-int/2addr p1, v0

    .line 248
    .local p1, "types":I
    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    const-string v1, "getInsets(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 249
    .local v0, "bars":Landroid/graphics/Insets;
    iget v1, v0, Landroid/graphics/Insets;->left:I

    iput v1, p0, Lcom/personal/clock/ClockView;->safeLeft:I

    .line 250
    iget v1, v0, Landroid/graphics/Insets;->top:I

    iput v1, p0, Lcom/personal/clock/ClockView;->safeTop:I

    .line 251
    iget v1, v0, Landroid/graphics/Insets;->right:I

    iput v1, p0, Lcom/personal/clock/ClockView;->safeRight:I

    .line 252
    iget v1, v0, Landroid/graphics/Insets;->bottom:I

    iput v1, p0, Lcom/personal/clock/ClockView;->safeBottom:I

    .end local v0    # "bars":Landroid/graphics/Insets;
    .end local p1    # "types":I
    goto :goto_0

    .line 255
    :cond_0
    move-object p1, p0

    .local p1, "$this$lambda_u2425_u24lambda_u2424":Lcom/personal/clock/ClockView;
    const/4 v0, 0x0

    .line 256
    .local v0, "$i$a$-run-ClockView$1$1":I
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v1

    iput v1, p1, Lcom/personal/clock/ClockView;->safeLeft:I

    .line 257
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    iput v1, p1, Lcom/personal/clock/ClockView;->safeTop:I

    .line 258
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v1

    iput v1, p1, Lcom/personal/clock/ClockView;->safeRight:I

    .line 259
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v1

    iput v1, p1, Lcom/personal/clock/ClockView;->safeBottom:I

    .line 260
    nop

    .line 255
    .end local v0    # "$i$a$-run-ClockView$1$1":I
    .end local p1    # "$this$lambda_u2425_u24lambda_u2424":Lcom/personal/clock/ClockView;
    nop

    .line 262
    :goto_0
    return-object p2
.end method

.method public static final synthetic access$getChoreographer$p(Lcom/personal/clock/ClockView;)Landroid/view/Choreographer;
    .locals 1
    .param p0, "$this"    # Lcom/personal/clock/ClockView;

    .line 37
    iget-object v0, p0, Lcom/personal/clock/ClockView;->choreographer:Landroid/view/Choreographer;

    return-object v0
.end method

.method public static final synthetic access$update(Lcom/personal/clock/ClockView;)V
    .locals 0
    .param p0, "$this"    # Lcom/personal/clock/ClockView;

    .line 37
    invoke-direct {p0}, Lcom/personal/clock/ClockView;->update()V

    return-void
.end method

.method private final addHandGlow(Lcom/personal/clock/ClockView$Hand;JF)V
    .locals 9
    .param p1, "hand"    # Lcom/personal/clock/ClockView$Hand;
    .param p2, "now"    # J
    .param p4, "power"    # F

    .line 502
    iget-object v0, p0, Lcom/personal/clock/ClockView;->handGlows:Ljava/util/List;

    new-instance v8, Lcom/personal/clock/ClockView$HandGlow;

    const-wide/16 v5, 0x2bc

    move-object v1, v8

    move-object v2, p1

    move-wide v3, p2

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/personal/clock/ClockView$HandGlow;-><init>(Lcom/personal/clock/ClockView$Hand;JJF)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 503
    iget-object v0, p0, Lcom/personal/clock/ClockView;->handGlows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/personal/clock/ClockView;->handGlows:Ljava/util/List;

    iget-object v2, p0, Lcom/personal/clock/ClockView;->handGlows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    const/4 v1, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 504
    :cond_0
    return-void
.end method

.method private final addPulse(ILcom/personal/clock/ClockView$Hand;J)V
    .locals 16
    .param p1, "number"    # I
    .param p2, "hand"    # Lcom/personal/clock/ClockView$Hand;
    .param p3, "now"    # J

    .line 465
    move/from16 v8, p1

    const/4 v0, 0x3

    if-eq v8, v0, :cond_1

    const/4 v0, 0x6

    if-eq v8, v0, :cond_1

    const/16 v0, 0x9

    if-ne v8, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    move v9, v0

    .line 466
    .local v9, "major":Z
    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/ClockView$Hand;->getDuration()J

    move-result-wide v0

    long-to-float v0, v0

    const v1, 0x3fb33333    # 1.4f

    if-eqz v9, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_2
    mul-float/2addr v0, v2

    float-to-long v10, v0

    .line 467
    .local v10, "duration":J
    invoke-virtual/range {p2 .. p2}, Lcom/personal/clock/ClockView$Hand;->getPower()F

    move-result v0

    if-eqz v9, :cond_3

    goto :goto_3

    :cond_3
    const v1, 0x3f666666    # 0.9f

    :goto_3
    mul-float v12, v0, v1

    .line 468
    .local v12, "power":F
    move-object/from16 v13, p0

    iget-object v14, v13, Lcom/personal/clock/ClockView;->pulses:Ljava/util/List;

    new-instance v15, Lcom/personal/clock/ClockView$Pulse;

    move-object v0, v15

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move-wide v5, v10

    move v7, v12

    invoke-direct/range {v0 .. v7}, Lcom/personal/clock/ClockView$Pulse;-><init>(ILcom/personal/clock/ClockView$Hand;JJF)V

    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 469
    return-void
.end method

.method private final applyPalette(Z)V
    .locals 13
    .param p1, "force"    # Z

    .line 507
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->appliedPalette:Lcom/personal/clock/Palette;

    if-ne v0, v1, :cond_0

    return-void

    .line 509
    :cond_0
    iget-object v0, p0, Lcom/personal/clock/ClockView;->outerRingPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getRing()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 510
    iget-object v0, p0, Lcom/personal/clock/ClockView;->innerRingPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getInnerRing()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 511
    iget-object v0, p0, Lcom/personal/clock/ClockView;->tickPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getTick()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 512
    iget-object v0, p0, Lcom/personal/clock/ClockView;->hourTickPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getHourTick()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 513
    iget-object v0, p0, Lcom/personal/clock/ClockView;->accentTickPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 514
    iget-object v0, p0, Lcom/personal/clock/ClockView;->hourHandPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 515
    iget-object v0, p0, Lcom/personal/clock/ClockView;->minuteHandPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getMinuteHand()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 516
    iget-object v0, p0, Lcom/personal/clock/ClockView;->secondHandPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getSecondHand()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 517
    iget-object v0, p0, Lcom/personal/clock/ClockView;->hubOuterPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getBgEdge()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 518
    iget-object v0, p0, Lcom/personal/clock/ClockView;->hubRingPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getSecondHand()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 519
    iget-object v0, p0, Lcom/personal/clock/ClockView;->hubInnerPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 520
    iget-object v0, p0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getText()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 521
    iget-object v0, p0, Lcom/personal/clock/ClockView;->temperaturePaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v1

    const/16 v2, 0x96

    invoke-direct {p0, v1, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 522
    iget-object v0, p0, Lcom/personal/clock/ClockView;->timePaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v1

    invoke-direct {p0, v1, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 523
    iget-object v0, p0, Lcom/personal/clock/ClockView;->descriptionPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v1

    const/16 v2, 0x5f

    invoke-direct {p0, v1, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 524
    iget-object v0, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v1

    const/16 v2, 0x87

    invoke-direct {p0, v1, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 525
    iget-object v0, p0, Lcom/personal/clock/ClockView;->widgetFillPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    const/16 v2, 0xa

    invoke-direct {p0, v1, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 526
    iget-object v0, p0, Lcom/personal/clock/ClockView;->widgetBorderPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v1

    const/16 v2, 0x22

    invoke-direct {p0, v1, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 528
    invoke-virtual {p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcom/personal/clock/ClockView;->getHeight()I

    move-result v0

    if-lez v0, :cond_1

    .line 529
    iget-object v0, p0, Lcom/personal/clock/ClockView;->backgroundPaint:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    .line 530
    iget v2, p0, Lcom/personal/clock/ClockView;->centerX:F

    iget v3, p0, Lcom/personal/clock/ClockView;->centerY:F

    invoke-virtual {p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/personal/clock/ClockView;->getHeight()I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v4, v1

    .line 531
    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getBgCenter()I

    move-result v5

    iget-object v1, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getBgEdge()I

    move-result v6

    .line 532
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 529
    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    check-cast v8, Landroid/graphics/Shader;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 534
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Integer;

    const/4 v2, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v2

    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const/16 v0, 0x9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 535
    .local v1, "number":I
    int-to-float v2, v1

    const/high16 v3, 0x41f00000    # 30.0f

    mul-float/2addr v2, v3

    iget v3, p0, Lcom/personal/clock/ClockView;->radius:F

    const v4, 0x3f70a3d7    # 0.94f

    mul-float/2addr v3, v4

    invoke-direct {p0, v2, v3}, Lcom/personal/clock/ClockView;->pointAt(FF)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    .local v3, "x":F
    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .line 536
    .local v2, "y":F
    iget-object v11, p0, Lcom/personal/clock/ClockView;->glowShaders:[Landroid/graphics/Shader;

    new-instance v12, Landroid/graphics/RadialGradient;

    .line 537
    const/high16 v4, 0x42380000    # 46.0f

    invoke-direct {p0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v7

    .line 538
    iget-object v4, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v4}, Lcom/personal/clock/Palette;->getAccentGlow()I

    move-result v4

    const/16 v5, 0x2d

    invoke-direct {p0, v4, v5}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v8

    const/4 v9, 0x0

    .line 539
    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 536
    move-object v4, v12

    move v5, v3

    move v6, v2

    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    aput-object v12, v11, v1

    .end local v1    # "number":I
    .end local v2    # "y":F
    .end local v3    # "x":F
    goto :goto_0

    .line 543
    :cond_1
    iget-object v0, p0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    iput-object v0, p0, Lcom/personal/clock/ClockView;->appliedPalette:Lcom/personal/clock/Palette;

    .line 544
    return-void
.end method

.method static synthetic applyPalette$default(Lcom/personal/clock/ClockView;ZILjava/lang/Object;)V
    .locals 0

    .line 506
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->applyPalette(Z)V

    return-void
.end method

.method private final dayCodeMatchedNumbers(I)Ljava/util/List;
    .locals 9
    .param p1, "code"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 797
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 798
    .local v0, "result":Ljava/util/List;
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_0
    const/16 v2, 0xc

    if-ge v1, v2, :cond_4

    .line 799
    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    move v2, v1

    .line 800
    .local v2, "value":I
    :goto_1
    if-ne v2, p1, :cond_1

    .line 801
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 802
    goto :goto_2

    .line 804
    :cond_1
    const/16 v3, 0xa

    if-lt v2, v3, :cond_3

    .line 805
    div-int/lit8 v3, v2, 0xa

    rem-int/lit8 v4, v2, 0xa

    add-int/2addr v3, v4

    .line 806
    .local v3, "digitSum":I
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static {v4, v5, v8, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    .line 807
    .local v4, "containsCode":Z
    if-eq v3, p1, :cond_2

    if-eqz v4, :cond_3

    :cond_2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 798
    .end local v2    # "value":I
    .end local v3    # "digitSum":I
    .end local v4    # "containsCode":Z
    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 810
    .end local v1    # "index":I
    :cond_4
    return-object v0
.end method

.method private final detectCrossing(Ljava/lang/Long;JLcom/personal/clock/ClockView$Hand;)J
    .locals 14
    .param p1, "previous"    # Ljava/lang/Long;
    .param p2, "current"    # J
    .param p4, "hand"    # Lcom/personal/clock/ClockView$Hand;

    .line 449
    move-object v0, p0

    move-object/from16 v1, p4

    if-nez p1, :cond_0

    return-wide p2

    .line 450
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 451
    .local v2, "now":J
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v4, p2, v4

    if-lez v4, :cond_2

    .line 452
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, p2, v4

    .line 453
    .local v4, "steps":J
    const-wide/16 v6, 0xc

    cmp-long v8, v4, v6

    if-gtz v8, :cond_1

    .line 454
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    .local v8, "index":J
    cmp-long v12, v8, p2

    if-gtz v12, :cond_2

    .line 455
    :goto_0
    rem-long v12, v8, v6

    long-to-int v12, v12

    invoke-direct {p0, v12, v1, v2, v3}, Lcom/personal/clock/ClockView;->addPulse(ILcom/personal/clock/ClockView$Hand;J)V

    .line 454
    cmp-long v12, v8, p2

    if-eqz v12, :cond_2

    add-long/2addr v8, v10

    goto :goto_0

    .line 458
    .end local v8    # "index":J
    :cond_1
    rem-long v6, p2, v6

    long-to-int v6, v6

    invoke-direct {p0, v6, v1, v2, v3}, Lcom/personal/clock/ClockView;->addPulse(ILcom/personal/clock/ClockView$Hand;J)V

    .line 461
    .end local v4    # "steps":J
    :cond_2
    return-wide p2
.end method

.method private final detectHandCrossings()V
    .locals 5

    .line 476
    iget-boolean v0, p0, Lcom/personal/clock/ClockView;->previousAnglesReady:Z

    if-eqz v0, :cond_2

    .line 477
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 478
    .local v0, "now":J
    iget v2, p0, Lcom/personal/clock/ClockView;->previousSecondAngle:F

    iget v3, p0, Lcom/personal/clock/ClockView;->secondAngle:F

    iget v4, p0, Lcom/personal/clock/ClockView;->hourAngle:F

    invoke-direct {p0, v2, v3, v4}, Lcom/personal/clock/ClockView;->sweptOver(FFF)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 479
    sget-object v2, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v2, v0, v1, v3}, Lcom/personal/clock/ClockView;->addHandGlow(Lcom/personal/clock/ClockView$Hand;JF)V

    .line 481
    :cond_0
    iget v2, p0, Lcom/personal/clock/ClockView;->previousSecondAngle:F

    iget v3, p0, Lcom/personal/clock/ClockView;->secondAngle:F

    iget v4, p0, Lcom/personal/clock/ClockView;->minuteAngle:F

    invoke-direct {p0, v2, v3, v4}, Lcom/personal/clock/ClockView;->sweptOver(FFF)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 482
    sget-object v2, Lcom/personal/clock/ClockView$Hand;->MINUTE:Lcom/personal/clock/ClockView$Hand;

    const v3, 0x3f59999a    # 0.85f

    invoke-direct {p0, v2, v0, v1, v3}, Lcom/personal/clock/ClockView;->addHandGlow(Lcom/personal/clock/ClockView$Hand;JF)V

    .line 484
    :cond_1
    iget v2, p0, Lcom/personal/clock/ClockView;->previousMinuteAngle:F

    iget v3, p0, Lcom/personal/clock/ClockView;->minuteAngle:F

    iget v4, p0, Lcom/personal/clock/ClockView;->hourAngle:F

    invoke-direct {p0, v2, v3, v4}, Lcom/personal/clock/ClockView;->sweptOver(FFF)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 485
    sget-object v2, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    const/high16 v3, 0x3fa00000    # 1.25f

    invoke-direct {p0, v2, v0, v1, v3}, Lcom/personal/clock/ClockView;->addHandGlow(Lcom/personal/clock/ClockView$Hand;JF)V

    .line 488
    .end local v0    # "now":J
    :cond_2
    iget v0, p0, Lcom/personal/clock/ClockView;->minuteAngle:F

    iput v0, p0, Lcom/personal/clock/ClockView;->previousMinuteAngle:F

    .line 489
    iget v0, p0, Lcom/personal/clock/ClockView;->secondAngle:F

    iput v0, p0, Lcom/personal/clock/ClockView;->previousSecondAngle:F

    .line 490
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/personal/clock/ClockView;->previousAnglesReady:Z

    .line 491
    return-void
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 65
    iget v0, p0, Lcom/personal/clock/ClockView;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawBaseGlows(Landroid/graphics/Canvas;)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 589
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Integer;

    const/4 v2, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v2

    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const/16 v0, 0x9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 590
    .local v1, "number":I
    iget-object v2, p0, Lcom/personal/clock/ClockView;->glowShaders:[Landroid/graphics/Shader;

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    goto :goto_0

    .line 591
    .local v2, "shader":Landroid/graphics/Shader;
    :cond_0
    int-to-float v3, v1

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/personal/clock/ClockView;->radius:F

    const v5, 0x3f70a3d7    # 0.94f

    mul-float/2addr v4, v5

    invoke-direct {p0, v3, v4}, Lcom/personal/clock/ClockView;->pointAt(FF)Lkotlin/Pair;

    move-result-object v3

    invoke-virtual {v3}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .local v4, "x":F
    invoke-virtual {v3}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    .line 592
    .local v3, "y":F
    iget-object v5, p0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 593
    const/high16 v5, 0x42380000    # 46.0f

    invoke-direct {p0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    iget-object v6, p0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v3, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .end local v1    # "number":I
    .end local v2    # "shader":Landroid/graphics/Shader;
    .end local v3    # "y":F
    .end local v4    # "x":F
    goto :goto_0

    .line 595
    :cond_1
    return-void
.end method

.method private final drawCloud(Landroid/graphics/Canvas;FFF)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "size"    # F

    .line 1133
    iget-object v0, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    .line 1134
    .local v0, "oldStyle":Landroid/graphics/Paint$Style;
    iget-object v1, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1135
    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    const v2, 0x3f1eb852    # 0.62f

    mul-float v3, p4, v2

    add-float/2addr v3, p3

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, p4

    iget-object v5, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1136
    mul-float/2addr v2, p4

    add-float/2addr v2, p2

    const v1, 0x3ef5c28f    # 0.48f

    mul-float/2addr v1, p4

    add-float/2addr v1, p3

    const v3, 0x3ec28f5c    # 0.38f

    mul-float/2addr v3, p4

    iget-object v4, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1137
    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    const v2, 0x3f23d70a    # 0.64f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, p4

    iget-object v4, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1138
    iget-object v1, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1139
    nop

    .line 1140
    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, p4

    add-float v3, p2, v1

    const v1, 0x3f5c28f6    # 0.86f

    mul-float v2, p4, v1

    add-float v4, p3, v2

    .line 1141
    const v2, 0x3f70a3d7    # 0.94f

    mul-float/2addr v2, p4

    add-float v5, p2, v2

    mul-float/2addr v1, p4

    add-float v6, p3, v1

    .line 1142
    iget-object v7, p0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    .line 1139
    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1144
    return-void
.end method

.method private final drawDayCode(Landroid/graphics/Canvas;)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 761
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/personal/clock/ClockView;->dayCode:Ljava/lang/Integer;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 762
    .local v2, "code":I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 764
    .local v3, "now":J
    rem-int/lit8 v5, v2, 0xc

    invoke-direct {v0, v5, v3, v4}, Lcom/personal/clock/ClockView;->pulseStrengthAt(IJ)F

    move-result v5

    .line 765
    .local v5, "strength":F
    invoke-direct {v0, v2}, Lcom/personal/clock/ClockView;->dayCodeMatchedNumbers(I)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 766
    .local v7, "index":I
    invoke-direct {v0, v7, v3, v4}, Lcom/personal/clock/ClockView;->pulseStrengthAt(IJ)F

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .end local v7    # "index":I
    goto :goto_0

    .line 769
    :cond_0
    iget v6, v0, Lcom/personal/clock/ClockView;->centerY:F

    iget v7, v0, Lcom/personal/clock/ClockView;->radius:F

    const v8, 0x3ee147ae    # 0.44f

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    .line 770
    .local v6, "digitCenterY":F
    iget-object v7, v0, Lcom/personal/clock/ClockView;->dayCodePaint:Landroid/graphics/Paint;

    const/high16 v8, 0x42580000    # 54.0f

    invoke-direct {v0, v8}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v8

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {v0, v9}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v9

    mul-float/2addr v9, v5

    add-float/2addr v8, v9

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 771
    iget-object v7, v0, Lcom/personal/clock/ClockView;->dayCodePaint:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v7

    .line 772
    .local v7, "metrics":Landroid/graphics/Paint$FontMetrics;
    iget v8, v7, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v9, v7, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v8, v9

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    sub-float v15, v6, v8

    .line 774
    .local v15, "baseline":F
    const v8, 0x3ca3d70a    # 0.02f

    cmpl-float v8, v5, v8

    const/16 v14, 0xff

    if-lez v8, :cond_1

    .line 775
    const/high16 v8, 0x42880000    # 68.0f

    invoke-direct {v0, v8}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v8

    const/high16 v9, 0x42080000    # 34.0f

    invoke-direct {v0, v9}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v9

    mul-float/2addr v9, v5

    add-float v13, v8, v9

    .line 776
    .local v13, "glowRadius":F
    iget-object v12, v0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    new-instance v16, Landroid/graphics/RadialGradient;

    .line 777
    iget v9, v0, Lcom/personal/clock/ClockView;->centerX:F

    .line 778
    iget-object v8, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v8}, Lcom/personal/clock/Palette;->getAccentGlow()I

    move-result v8

    const/16 v10, 0xaa

    int-to-float v10, v10

    mul-float/2addr v10, v5

    float-to-int v10, v10

    invoke-static {v10, v14}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v10

    invoke-direct {v0, v8, v10}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v17

    .line 779
    const/16 v18, 0x0

    .line 780
    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 776
    move-object/from16 v8, v16

    move v10, v6

    move v11, v13

    move-wide/from16 v20, v3

    move-object v3, v12

    .end local v3    # "now":J
    .local v20, "now":J
    move/from16 v12, v17

    move v4, v13

    .end local v13    # "glowRadius":F
    .local v4, "glowRadius":F
    move/from16 v13, v18

    move-object/from16 v17, v7

    move v7, v14

    .end local v7    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .local v17, "metrics":Landroid/graphics/Paint$FontMetrics;
    move-object/from16 v14, v19

    invoke-direct/range {v8 .. v14}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v8, v16

    check-cast v8, Landroid/graphics/Shader;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 782
    iget v3, v0, Lcom/personal/clock/ClockView;->centerX:F

    iget-object v8, v0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v4, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 774
    .end local v4    # "glowRadius":F
    .end local v17    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .end local v20    # "now":J
    .restart local v3    # "now":J
    .restart local v7    # "metrics":Landroid/graphics/Paint$FontMetrics;
    :cond_1
    move-wide/from16 v20, v3

    move-object/from16 v17, v7

    move v7, v14

    .line 785
    .end local v3    # "now":J
    .end local v7    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .restart local v17    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .restart local v20    # "now":J
    :goto_1
    iget-object v3, v0, Lcom/personal/clock/ClockView;->dayCodePaint:Landroid/graphics/Paint;

    .line 786
    iget-object v4, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v4}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v4

    .line 787
    const/16 v8, 0xa5

    int-to-float v8, v8

    const/16 v9, 0x5a

    int-to-float v9, v9

    mul-float/2addr v9, v5

    add-float/2addr v8, v9

    float-to-int v8, v8

    invoke-static {v8, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v7

    .line 785
    invoke-direct {v0, v4, v7}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 789
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lcom/personal/clock/ClockView;->centerX:F

    iget-object v7, v0, Lcom/personal/clock/ClockView;->dayCodePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v15, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 790
    return-void

    .line 761
    .end local v2    # "code":I
    .end local v5    # "strength":F
    .end local v6    # "digitCenterY":F
    .end local v15    # "baseline":F
    .end local v17    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .end local v20    # "now":J
    :cond_2
    return-void
.end method

.method private final drawGearButton(Landroid/graphics/Canvas;FF)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "rightEdge"    # F
    .param p3, "bottomBaseline"    # F

    .line 880
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {v0, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v8

    .line 881
    .local v8, "size":F
    sub-float v9, p2, v8

    .line 882
    .local v9, "cx":F
    const/high16 v1, 0x42600000    # 56.0f

    invoke-direct {v0, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    sub-float v10, p3, v1

    .line 883
    .local v10, "cy":F
    iget-object v1, v0, Lcom/personal/clock/ClockView;->gearHitRect:Landroid/graphics/RectF;

    .line 884
    const v2, 0x3ff33333    # 1.9f

    mul-float v3, v8, v2

    sub-float v3, v9, v3

    mul-float v4, v8, v2

    sub-float v4, v10, v4

    .line 885
    mul-float v5, v8, v2

    add-float/2addr v5, v9

    mul-float/2addr v2, v8

    add-float/2addr v2, v10

    .line 883
    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 888
    iget-object v1, v0, Lcom/personal/clock/ClockView;->gearPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v2}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v2

    iget-boolean v3, v0, Lcom/personal/clock/ClockView;->gearPressed:Z

    if-eqz v3, :cond_0

    const/16 v3, 0x96

    goto :goto_0

    :cond_0
    const/16 v3, 0x46

    :goto_0
    invoke-direct {v0, v2, v3}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 889
    const/16 v11, 0x8

    .line 890
    .local v11, "teeth":I
    const/4 v1, 0x0

    move v12, v1

    .local v12, "i":I
    :goto_1
    const v1, 0x3f3851ec    # 0.72f

    if-ge v12, v11, :cond_1

    .line 891
    int-to-double v2, v12

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    int-to-double v4, v11

    div-double v13, v2, v4

    .line 892
    .local v13, "angle":D
    mul-float v15, v8, v1

    .line 893
    .local v15, "inner":F
    nop

    .line 894
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v15

    add-float v2, v9, v1

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v1, v3

    mul-float/2addr v1, v15

    add-float v3, v10, v1

    .line 895
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v1, v4

    mul-float/2addr v1, v8

    add-float v4, v9, v1

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v1, v5

    mul-float/2addr v1, v8

    add-float v5, v10, v1

    .line 896
    iget-object v6, v0, Lcom/personal/clock/ClockView;->gearPaint:Landroid/graphics/Paint;

    .line 893
    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 890
    .end local v13    # "angle":D
    .end local v15    # "inner":F
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 899
    .end local v12    # "i":I
    :cond_1
    mul-float/2addr v1, v8

    iget-object v2, v0, Lcom/personal/clock/ClockView;->gearPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 900
    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, v8

    iget-object v2, v0, Lcom/personal/clock/ClockView;->gearPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 901
    return-void
.end method

.method private final drawHand(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .locals 13
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "angleDeg"    # F
    .param p3, "length"    # F
    .param p4, "backLength"    # F
    .param p5, "paint"    # Landroid/graphics/Paint;

    .line 651
    move-object v0, p0

    const/high16 v1, 0x42b40000    # 90.0f

    sub-float v1, p2, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    .line 652
    .local v1, "radians":D
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 653
    .local v3, "dx":F
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 654
    .local v4, "dy":F
    nop

    .line 655
    iget v5, v0, Lcom/personal/clock/ClockView;->centerX:F

    mul-float v6, v3, p4

    sub-float v8, v5, v6

    iget v5, v0, Lcom/personal/clock/ClockView;->centerY:F

    mul-float v6, v4, p4

    sub-float v9, v5, v6

    .line 656
    iget v5, v0, Lcom/personal/clock/ClockView;->centerX:F

    mul-float v6, v3, p3

    add-float v10, v5, v6

    iget v5, v0, Lcom/personal/clock/ClockView;->centerY:F

    mul-float v6, v4, p3

    add-float v11, v5, v6

    .line 657
    nop

    .line 654
    move-object v7, p1

    move-object/from16 v12, p5

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 659
    return-void
.end method

.method private final drawHandGlows(Landroid/graphics/Canvas;)V
    .locals 32
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 711
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 712
    .local v8, "now":J
    iget-object v1, v0, Lcom/personal/clock/ClockView;->handGlows:Ljava/util/List;

    new-instance v2, Lcom/personal/clock/ClockView$drawHandGlows$1;

    invoke-direct {v2, v8, v9}, Lcom/personal/clock/ClockView$drawHandGlows$1;-><init>(J)V

    check-cast v2, Lkotlin/jvm/functions/Function1;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 713
    iget-object v1, v0, Lcom/personal/clock/ClockView;->handGlows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/personal/clock/ClockView$HandGlow;

    .line 714
    .local v11, "glow":Lcom/personal/clock/ClockView$HandGlow;
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$HandGlow;->getStartedAt()J

    move-result-wide v1

    sub-long v1, v8, v1

    long-to-float v1, v1

    invoke-virtual {v11}, Lcom/personal/clock/ClockView$HandGlow;->getDuration()J

    move-result-wide v2

    long-to-float v2, v2

    div-float/2addr v1, v2

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v12

    .line 715
    .local v12, "progress":F
    float-to-double v1, v12

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v11}, Lcom/personal/clock/ClockView$HandGlow;->getPower()F

    move-result v2

    mul-float v13, v1, v2

    .line 716
    .local v13, "envelope":F
    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, v13, v1

    if-lez v1, :cond_4

    .line 718
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$HandGlow;->getHand()Lcom/personal/clock/ClockView$Hand;

    move-result-object v1

    sget-object v2, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    if-ne v1, v2, :cond_0

    iget v1, v0, Lcom/personal/clock/ClockView;->hourAngle:F

    goto :goto_1

    :cond_0
    iget v1, v0, Lcom/personal/clock/ClockView;->minuteAngle:F

    :goto_1
    move v14, v1

    .line 719
    .local v14, "angle":F
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$HandGlow;->getHand()Lcom/personal/clock/ClockView$Hand;

    move-result-object v1

    sget-object v2, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    if-ne v1, v2, :cond_1

    iget v1, v0, Lcom/personal/clock/ClockView;->radius:F

    const v2, 0x3f47ae14    # 0.78f

    goto :goto_2

    :cond_1
    iget v1, v0, Lcom/personal/clock/ClockView;->radius:F

    const v2, 0x3f666666    # 0.9f

    :goto_2
    mul-float/2addr v1, v2

    move v15, v1

    .line 720
    .local v15, "length":F
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$HandGlow;->getHand()Lcom/personal/clock/ClockView$Hand;

    move-result-object v1

    sget-object v2, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    if-ne v1, v2, :cond_2

    iget v1, v0, Lcom/personal/clock/ClockView;->radius:F

    const v2, 0x3e23d70a    # 0.16f

    goto :goto_3

    :cond_2
    iget v1, v0, Lcom/personal/clock/ClockView;->radius:F

    const v2, 0x3e0f5c29    # 0.14f

    :goto_3
    mul-float/2addr v1, v2

    move/from16 v16, v1

    .line 721
    .local v16, "back":F
    const/high16 v1, 0x42b40000    # 90.0f

    sub-float v1, v14, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v17

    .line 722
    .local v17, "radians":D
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v6, v1

    .line 723
    .local v6, "dx":F
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v5, v1

    .line 725
    .local v5, "dy":F
    iget-object v1, v0, Lcom/personal/clock/ClockView;->handGlowPaint:Landroid/graphics/Paint;

    const/16 v2, 0xc8

    int-to-float v2, v2

    mul-float/2addr v2, v13

    float-to-int v2, v2

    const/16 v4, 0xff

    invoke-static {v2, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v0, v3, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 726
    iget-object v1, v0, Lcom/personal/clock/ClockView;->handGlowPaint:Landroid/graphics/Paint;

    .line 727
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$HandGlow;->getHand()Lcom/personal/clock/ClockView$Hand;

    move-result-object v2

    sget-object v3, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    if-ne v2, v3, :cond_3

    const/high16 v2, 0x41700000    # 15.0f

    goto :goto_4

    :cond_3
    const/high16 v2, 0x41300000    # 11.0f

    :goto_4
    invoke-direct {v0, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    const v3, 0x3f19999a    # 0.6f

    mul-float v19, v13, v3

    add-float v19, v19, v3

    mul-float v2, v2, v19

    .line 726
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 728
    nop

    .line 729
    iget v1, v0, Lcom/personal/clock/ClockView;->centerX:F

    mul-float v2, v6, v16

    sub-float v2, v1, v2

    iget v1, v0, Lcom/personal/clock/ClockView;->centerY:F

    mul-float v3, v5, v16

    sub-float v3, v1, v3

    .line 730
    iget v1, v0, Lcom/personal/clock/ClockView;->centerX:F

    mul-float v19, v6, v15

    add-float v19, v1, v19

    iget v1, v0, Lcom/personal/clock/ClockView;->centerY:F

    mul-float v20, v5, v15

    add-float v20, v1, v20

    .line 731
    iget-object v1, v0, Lcom/personal/clock/ClockView;->handGlowPaint:Landroid/graphics/Paint;

    .line 728
    move-object/from16 v21, v1

    move-object/from16 v1, p1

    move-wide/from16 v22, v8

    move v8, v4

    .end local v8    # "now":J
    .local v22, "now":J
    move/from16 v4, v19

    move v9, v5

    .end local v5    # "dy":F
    .local v9, "dy":F
    move/from16 v5, v20

    move/from16 v19, v6

    .end local v6    # "dx":F
    .local v19, "dx":F
    move-object/from16 v6, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 735
    iget v1, v0, Lcom/personal/clock/ClockView;->radius:F

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, v2

    iget v3, v0, Lcom/personal/clock/ClockView;->radius:F

    mul-float/2addr v3, v2

    sub-float v2, v15, v3

    mul-float/2addr v2, v12

    add-float/2addr v1, v2

    .line 736
    .local v1, "sparkDistance":F
    iget v2, v0, Lcom/personal/clock/ClockView;->centerX:F

    mul-float v6, v19, v1

    add-float/2addr v2, v6

    .line 737
    .local v2, "sx":F
    iget v3, v0, Lcom/personal/clock/ClockView;->centerY:F

    mul-float v5, v9, v1

    add-float/2addr v3, v5

    .line 738
    .local v3, "sy":F
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v4

    .line 739
    .local v4, "glowRadius":F
    iget-object v5, v0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/RadialGradient;

    .line 740
    nop

    .line 741
    iget-object v8, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v8}, Lcom/personal/clock/Palette;->getAccentGlow()I

    move-result v8

    move/from16 v21, v1

    .end local v1    # "sparkDistance":F
    .local v21, "sparkDistance":F
    const/16 v1, 0xb4

    int-to-float v1, v1

    mul-float/2addr v1, v13

    float-to-int v1, v1

    move/from16 v31, v9

    const/16 v9, 0xff

    .end local v9    # "dy":F
    .local v31, "dy":F
    invoke-static {v1, v9}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v1

    invoke-direct {v0, v8, v1}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v28

    .line 742
    const/16 v29, 0x0

    .line 743
    sget-object v30, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 739
    move-object/from16 v24, v6

    move/from16 v25, v2

    move/from16 v26, v3

    move/from16 v27, v4

    invoke-direct/range {v24 .. v30}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    check-cast v6, Landroid/graphics/Shader;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 745
    iget-object v1, v0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 747
    iget-object v1, v0, Lcom/personal/clock/ClockView;->sparkPaint:Landroid/graphics/Paint;

    .line 748
    const/16 v5, 0xfa

    int-to-float v6, v5

    mul-float/2addr v6, v13

    float-to-int v6, v6

    const/16 v8, 0xff

    invoke-static {v6, v8}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v6

    .line 749
    nop

    .line 747
    const/16 v9, 0xeb

    invoke-static {v6, v8, v5, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 751
    const/high16 v1, 0x40200000    # 2.5f

    invoke-direct {v0, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    const/high16 v5, 0x40900000    # 4.5f

    invoke-direct {v0, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    mul-float/2addr v5, v13

    add-float/2addr v1, v5

    iget-object v5, v0, Lcom/personal/clock/ClockView;->sparkPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move-wide/from16 v8, v22

    .end local v2    # "sx":F
    .end local v3    # "sy":F
    .end local v4    # "glowRadius":F
    .end local v11    # "glow":Lcom/personal/clock/ClockView$HandGlow;
    .end local v12    # "progress":F
    .end local v13    # "envelope":F
    .end local v14    # "angle":F
    .end local v15    # "length":F
    .end local v16    # "back":F
    .end local v17    # "radians":D
    .end local v19    # "dx":F
    .end local v21    # "sparkDistance":F
    .end local v31    # "dy":F
    goto/16 :goto_0

    .line 716
    .end local v22    # "now":J
    .restart local v8    # "now":J
    .restart local v11    # "glow":Lcom/personal/clock/ClockView$HandGlow;
    .restart local v12    # "progress":F
    .restart local v13    # "envelope":F
    :cond_4
    move-wide/from16 v22, v8

    .end local v8    # "now":J
    .restart local v22    # "now":J
    goto/16 :goto_0

    .line 753
    .end local v11    # "glow":Lcom/personal/clock/ClockView$HandGlow;
    .end local v12    # "progress":F
    .end local v13    # "envelope":F
    .end local v22    # "now":J
    .restart local v8    # "now":J
    :cond_5
    return-void
.end method

.method private final drawHub(Landroid/graphics/Canvas;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 814
    iget v0, p0, Lcom/personal/clock/ClockView;->centerX:F

    iget v1, p0, Lcom/personal/clock/ClockView;->centerY:F

    const/high16 v2, 0x41300000    # 11.0f

    invoke-direct {p0, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v3

    iget-object v4, p0, Lcom/personal/clock/ClockView;->hubOuterPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 815
    iget v0, p0, Lcom/personal/clock/ClockView;->centerX:F

    iget v1, p0, Lcom/personal/clock/ClockView;->centerY:F

    invoke-direct {p0, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/personal/clock/ClockView;->hubRingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 816
    iget v0, p0, Lcom/personal/clock/ClockView;->centerX:F

    iget v1, p0, Lcom/personal/clock/ClockView;->centerY:F

    const/high16 v2, 0x40600000    # 3.5f

    invoke-direct {p0, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/personal/clock/ClockView;->hubInnerPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 817
    return-void
.end method

.method private final drawNumbers(Landroid/graphics/Canvas;)V
    .locals 25
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 598
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 599
    .local v2, "now":J
    const/4 v4, 0x0

    .local v4, "number":I
    :goto_0
    const/16 v5, 0xc

    if-ge v4, v5, :cond_7

    .line 600
    const/4 v5, 0x3

    if-eq v4, v5, :cond_1

    const/4 v5, 0x6

    if-eq v4, v5, :cond_1

    const/16 v5, 0x9

    if-ne v4, v5, :cond_0

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v5, 0x1

    .line 601
    .local v5, "isMajor":Z
    :goto_2
    int-to-float v6, v4

    const/high16 v7, 0x41f00000    # 30.0f

    mul-float/2addr v6, v7

    .line 602
    .local v6, "angle":F
    iget v7, v0, Lcom/personal/clock/ClockView;->radius:F

    const v8, 0x3f90a3d7    # 1.13f

    mul-float/2addr v7, v8

    invoke-direct {v0, v6, v7}, Lcom/personal/clock/ClockView;->pointAt(FF)Lkotlin/Pair;

    move-result-object v7

    invoke-virtual {v7}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    .local v8, "x":F
    invoke-virtual {v7}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    .line 603
    .local v7, "y":F
    invoke-direct {v0, v4, v2, v3}, Lcom/personal/clock/ClockView;->pulseStrengthAt(IJ)F

    move-result v16

    .line 605
    .local v16, "strength":F
    if-eqz v5, :cond_2

    iget-object v9, v0, Lcom/personal/clock/ClockView;->majorLabelPaint:Landroid/graphics/Paint;

    goto :goto_3

    :cond_2
    iget-object v9, v0, Lcom/personal/clock/ClockView;->labelPaint:Landroid/graphics/Paint;

    :goto_3
    move-object v15, v9

    .line 606
    .local v15, "paint":Landroid/graphics/Paint;
    if-eqz v5, :cond_3

    const/16 v9, 0xe1

    goto :goto_4

    :cond_3
    iget-object v9, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v9}, Lcom/personal/clock/Palette;->getNumberBase()I

    move-result v9

    invoke-static {v9}, Landroid/graphics/Color;->alpha(I)I

    move-result v9

    :goto_4
    move v14, v9

    .line 607
    .local v14, "baseAlpha":I
    int-to-float v9, v14

    rsub-int v10, v14, 0xff

    int-to-float v10, v10

    mul-float v10, v10, v16

    add-float/2addr v9, v10

    float-to-int v9, v9

    const/16 v10, 0xff

    invoke-static {v9, v10}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v13

    .line 608
    .local v13, "alpha":I
    nop

    .line 609
    nop

    .line 610
    iget-object v9, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v9}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v9

    invoke-static {v9}, Landroid/graphics/Color;->red(I)I

    move-result v9

    .line 611
    iget-object v11, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v11}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v11

    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v11

    .line 612
    iget-object v12, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v12}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v12

    invoke-static {v12}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    .line 608
    invoke-static {v13, v9, v11, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    invoke-virtual {v15, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 614
    invoke-virtual {v15}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v12

    .line 615
    .local v12, "metrics":Landroid/graphics/Paint$FontMetrics;
    nop

    .line 616
    if-nez v4, :cond_4

    const-string v9, "12"

    goto :goto_5

    :cond_4
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    .line 617
    :goto_5
    iget v11, v12, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v10, v12, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v11, v10

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v11, v10

    sub-float v10, v7, v11

    .line 618
    nop

    .line 615
    invoke-virtual {v1, v9, v8, v10, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 621
    const v9, 0x3ca3d70a    # 0.02f

    cmpl-float v9, v16, v9

    if-lez v9, :cond_6

    .line 622
    if-eqz v5, :cond_5

    const/high16 v9, 0x41d00000    # 26.0f

    goto :goto_6

    :cond_5
    const/high16 v9, 0x41800000    # 16.0f

    :goto_6
    invoke-direct {v0, v9}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v9

    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {v0, v10}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v10

    mul-float v10, v10, v16

    add-float v11, v9, v10

    .line 623
    .local v11, "glowRadius":F
    iget-object v10, v0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/RadialGradient;

    .line 624
    nop

    .line 625
    iget-object v9, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v9}, Lcom/personal/clock/Palette;->getAccentGlow()I

    move-result v9

    move-wide/from16 v19, v2

    .end local v2    # "now":J
    .local v19, "now":J
    const/16 v2, 0x78

    int-to-float v2, v2

    mul-float v2, v2, v16

    float-to-int v2, v2

    const/16 v3, 0xff

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v2

    invoke-direct {v0, v9, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v2

    .line 626
    const/4 v3, 0x0

    .line 627
    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 623
    move-object/from16 v9, v18

    move-object/from16 v21, v10

    move v10, v8

    move/from16 v22, v11

    .end local v11    # "glowRadius":F
    .local v22, "glowRadius":F
    move v11, v7

    move-object/from16 v23, v12

    .end local v12    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .local v23, "metrics":Landroid/graphics/Paint$FontMetrics;
    move/from16 v12, v22

    move/from16 v24, v13

    .end local v13    # "alpha":I
    .local v24, "alpha":I
    move v13, v2

    move v2, v14

    .end local v14    # "baseAlpha":I
    .local v2, "baseAlpha":I
    move v14, v3

    move-object v3, v15

    .end local v15    # "paint":Landroid/graphics/Paint;
    .local v3, "paint":Landroid/graphics/Paint;
    move-object/from16 v15, v17

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v9, v18

    check-cast v9, Landroid/graphics/Shader;

    move-object/from16 v10, v21

    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 629
    iget-object v9, v0, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    move/from16 v10, v22

    .end local v22    # "glowRadius":F
    .local v10, "glowRadius":F
    invoke-virtual {v1, v8, v7, v10, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_7

    .line 621
    .end local v3    # "paint":Landroid/graphics/Paint;
    .end local v10    # "glowRadius":F
    .end local v19    # "now":J
    .end local v23    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .end local v24    # "alpha":I
    .local v2, "now":J
    .restart local v12    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .restart local v13    # "alpha":I
    .restart local v14    # "baseAlpha":I
    .restart local v15    # "paint":Landroid/graphics/Paint;
    :cond_6
    move-wide/from16 v19, v2

    move-object/from16 v23, v12

    move/from16 v24, v13

    move v2, v14

    move-object v3, v15

    .line 599
    .end local v2    # "now":J
    .end local v5    # "isMajor":Z
    .end local v6    # "angle":F
    .end local v7    # "y":F
    .end local v8    # "x":F
    .end local v12    # "metrics":Landroid/graphics/Paint$FontMetrics;
    .end local v13    # "alpha":I
    .end local v14    # "baseAlpha":I
    .end local v15    # "paint":Landroid/graphics/Paint;
    .end local v16    # "strength":F
    .restart local v19    # "now":J
    :goto_7
    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v2, v19

    goto/16 :goto_0

    .line 632
    .end local v4    # "number":I
    .end local v19    # "now":J
    .restart local v2    # "now":J
    :cond_7
    return-void
.end method

.method private final drawOverlays(Landroid/graphics/Canvas;)V
    .locals 17
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 820
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {v0, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    .line 821
    .local v2, "margin":F
    iget v3, v0, Lcom/personal/clock/ClockView;->safeLeft:I

    int-to-float v3, v3

    add-float/2addr v3, v2

    .line 822
    .local v3, "left":F
    iget v4, v0, Lcom/personal/clock/ClockView;->safeTop:I

    int-to-float v4, v4

    add-float/2addr v4, v2

    .line 823
    .local v4, "top":F
    iget v5, v0, Lcom/personal/clock/ClockView;->safeRight:I

    int-to-float v5, v5

    add-float/2addr v5, v2

    .line 824
    .local v5, "right":F
    iget v6, v0, Lcom/personal/clock/ClockView;->safeBottom:I

    int-to-float v6, v6

    add-float/2addr v6, v2

    .line 826
    .local v6, "bottom":F
    iget-object v7, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    iget-object v8, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v8}, Lcom/personal/clock/Palette;->getText()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 827
    iget-object v7, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {v0, v8}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 830
    invoke-direct {v0, v1, v3, v4}, Lcom/personal/clock/ClockView;->drawWeatherWidget(Landroid/graphics/Canvas;FF)F

    .line 833
    invoke-virtual/range {p0 .. p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v5

    invoke-direct {v0, v1, v7, v4}, Lcom/personal/clock/ClockView;->drawTimeWidget(Landroid/graphics/Canvas;FF)V

    .line 837
    invoke-virtual/range {p0 .. p0}, Lcom/personal/clock/ClockView;->getHeight()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v6

    .line 838
    .local v7, "bottomBaseline":F
    iget-object v8, v0, Lcom/personal/clock/ClockView;->sunriseText:Ljava/lang/String;

    iget-object v9, v0, Lcom/personal/clock/ClockView;->sunsetText:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0412\u043e\u0441\u0445\u043e\u0434 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " \u00b7 \u0417\u0430\u043a\u0430\u0442 "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 840
    .local v8, "sunText":Ljava/lang/String;
    iget-object v9, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 841
    iget-object v9, v0, Lcom/personal/clock/ClockView;->locationText:Ljava/lang/String;

    iget-object v10, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v3, v7, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 844
    iget-object v9, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    iget-object v10, v0, Lcom/personal/clock/ClockView;->locationText:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    .line 845
    .local v9, "locationWidth":F
    iget-object v10, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v10

    .line 846
    .local v10, "locationMetrics":Landroid/graphics/Paint$FontMetrics;
    iget-object v11, v0, Lcom/personal/clock/ClockView;->locationHitRect:Landroid/graphics/RectF;

    .line 847
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v13

    sub-float v13, v3, v13

    .line 848
    iget v14, v10, Landroid/graphics/Paint$FontMetrics;->ascent:F

    add-float/2addr v14, v7

    invoke-direct {v0, v12}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v15

    sub-float/2addr v14, v15

    .line 849
    add-float v15, v3, v9

    invoke-direct {v0, v12}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v16

    add-float v15, v15, v16

    .line 850
    move/from16 v16, v4

    .end local v4    # "top":F
    .local v16, "top":F
    iget v4, v10, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v7

    invoke-direct {v0, v12}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v12

    add-float/2addr v4, v12

    .line 846
    invoke-virtual {v11, v13, v14, v15, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 852
    iget-boolean v4, v0, Lcom/personal/clock/ClockView;->locationRefreshing:Z

    if-eqz v4, :cond_1

    .line 853
    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {v0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v4

    .line 854
    .local v4, "iconRadius":F
    iget v11, v10, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v12, v10, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v11, v12

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v11, v12

    sub-float v11, v7, v11

    .line 855
    .local v11, "iconCy":F
    add-float v12, v3, v9

    const/high16 v13, 0x41b00000    # 22.0f

    invoke-direct {v0, v13}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v13

    add-float/2addr v12, v13

    .line 856
    .local v12, "iconCx":F
    invoke-virtual/range {p0 .. p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v13

    iget v14, v0, Lcom/personal/clock/ClockView;->safeRight:I

    sub-int/2addr v13, v14

    int-to-float v13, v13

    sub-float/2addr v13, v2

    sub-float/2addr v13, v4

    .line 857
    .local v13, "maxCx":F
    cmpl-float v14, v12, v13

    if-lez v14, :cond_0

    move v12, v13

    .line 858
    :cond_0
    invoke-direct {v0, v1, v12, v11, v4}, Lcom/personal/clock/ClockView;->drawRefreshIcon(Landroid/graphics/Canvas;FFF)V

    .line 861
    .end local v4    # "iconRadius":F
    .end local v11    # "iconCy":F
    .end local v12    # "iconCx":F
    .end local v13    # "maxCx":F
    :cond_1
    iget-boolean v4, v0, Lcom/personal/clock/ClockView;->hasSunTimes:Z

    if-eqz v4, :cond_3

    .line 862
    iget-object v4, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    .line 863
    iget-object v11, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v11}, Lcom/personal/clock/Palette;->getText()I

    move-result v11

    iget-object v12, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v12}, Lcom/personal/clock/Palette;->getText()I

    move-result v12

    invoke-static {v12}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    int-to-float v12, v12

    const v13, 0x3f4ccccd    # 0.8f

    mul-float/2addr v12, v13

    float-to-int v12, v12

    .line 862
    invoke-direct {v0, v11, v12}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v11

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 865
    iget-object v4, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    const/high16 v11, 0x41800000    # 16.0f

    invoke-direct {v0, v11}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v11

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 866
    invoke-virtual/range {p0 .. p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v11, 0x44160000    # 600.0f

    invoke-direct {v0, v11}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v11

    cmpl-float v4, v4, v11

    if-ltz v4, :cond_2

    .line 867
    iget-object v4, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 868
    invoke-virtual/range {p0 .. p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v5

    iget-object v11, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v4, v7, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 870
    :cond_2
    const/high16 v4, 0x41d00000    # 26.0f

    invoke-direct {v0, v4}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v4

    sub-float v4, v7, v4

    iget-object v11, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v3, v4, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 875
    :cond_3
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v5

    invoke-direct {v0, v1, v4, v7}, Lcom/personal/clock/ClockView;->drawGearButton(Landroid/graphics/Canvas;FF)V

    .line 876
    return-void
.end method

.method private final drawPulses(Landroid/graphics/Canvas;)V
    .locals 27
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 662
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 663
    .local v8, "now":J
    iget-object v0, v6, Lcom/personal/clock/ClockView;->pulses:Ljava/util/List;

    new-instance v1, Lcom/personal/clock/ClockView$drawPulses$1;

    invoke-direct {v1, v8, v9}, Lcom/personal/clock/ClockView$drawPulses$1;-><init>(J)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 665
    iget-object v0, v6, Lcom/personal/clock/ClockView;->pulses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/personal/clock/ClockView$Pulse;

    .line 666
    .local v11, "pulse":Lcom/personal/clock/ClockView$Pulse;
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getStartedAt()J

    move-result-wide v0

    sub-long v0, v8, v0

    long-to-float v0, v0

    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getDuration()J

    move-result-wide v1

    long-to-float v1, v1

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v13

    .line 667
    .local v13, "progress":F
    float-to-double v0, v13

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getPower()F

    move-result v1

    mul-float v14, v0, v1

    .line 668
    .local v14, "envelope":F
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getNumber()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getNumber()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getNumber()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v0, 0x1

    :goto_2
    move v15, v0

    .line 669
    .local v15, "isMajor":Z
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getNumber()I

    move-result v0

    int-to-float v0, v0

    const/high16 v16, 0x41f00000    # 30.0f

    mul-float v5, v0, v16

    .line 670
    .local v5, "angle":F
    iget v0, v6, Lcom/personal/clock/ClockView;->radius:F

    const v1, 0x3f70a3d7    # 0.94f

    mul-float/2addr v0, v1

    invoke-direct {v6, v5, v0}, Lcom/personal/clock/ClockView;->pointAt(FF)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .local v4, "x":F
    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v3

    .line 672
    .local v3, "y":F
    iget-object v0, v6, Lcom/personal/clock/ClockView;->beamPaint:Landroid/graphics/Paint;

    iget-object v1, v6, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v1}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v1

    const/16 v2, 0x6e

    int-to-float v2, v2

    mul-float/2addr v2, v14

    float-to-int v2, v2

    const/16 v12, 0xff

    invoke-static {v2, v12}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v2

    invoke-direct {v6, v1, v2}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 673
    iget-object v0, v6, Lcom/personal/clock/ClockView;->beamPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    if-eqz v15, :cond_2

    const/high16 v1, 0x41100000    # 9.0f

    goto :goto_3

    :cond_2
    move v1, v2

    :goto_3
    invoke-direct {v6, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    .line 674
    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getHand()Lcom/personal/clock/ClockView$Hand;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/personal/clock/ClockView$Hand;->getWidthFactor()F

    move-result v17

    .line 673
    mul-float v1, v1, v17

    .line 674
    const/high16 v17, 0x3f000000    # 0.5f

    mul-float v17, v17, v13

    const/high16 v18, 0x3f800000    # 1.0f

    sub-float v17, v18, v17

    .line 673
    mul-float v1, v1, v17

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 675
    nop

    .line 676
    nop

    .line 677
    iget v0, v6, Lcom/personal/clock/ClockView;->radius:F

    if-eqz v15, :cond_3

    const v1, 0x3ea3d70a    # 0.32f

    goto :goto_4

    :cond_3
    const v1, 0x3f0ccccd    # 0.55f

    :goto_4
    mul-float v17, v0, v1

    iget v0, v6, Lcom/personal/clock/ClockView;->radius:F

    const v1, 0x3f7ae148    # 0.98f

    mul-float v18, v0, v1

    .line 678
    iget-object v1, v6, Lcom/personal/clock/ClockView;->beamPaint:Landroid/graphics/Paint;

    .line 675
    move-object/from16 v0, p0

    move-object/from16 v19, v1

    move-object/from16 v1, p1

    move v2, v5

    move/from16 v24, v3

    .end local v3    # "y":F
    .local v24, "y":F
    move/from16 v3, v17

    move/from16 v25, v4

    .end local v4    # "x":F
    .local v25, "x":F
    move/from16 v4, v18

    move/from16 v26, v5

    .end local v5    # "angle":F
    .local v26, "angle":F
    move-object/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Lcom/personal/clock/ClockView;->drawRadialLine(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 681
    if-eqz v15, :cond_4

    goto :goto_5

    :cond_4
    const/high16 v16, 0x41800000    # 16.0f

    :goto_5
    move/from16 v0, v16

    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v0

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-direct {v6, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    mul-float/2addr v1, v13

    add-float/2addr v0, v1

    .line 682
    .local v0, "glowRadius":F
    iget-object v1, v6, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    .line 683
    nop

    .line 684
    iget-object v3, v6, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v3}, Lcom/personal/clock/Palette;->getAccentGlow()I

    move-result v3

    const/16 v4, 0xaa

    int-to-float v4, v4

    mul-float/2addr v4, v14

    float-to-int v4, v4

    invoke-static {v4, v12}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v4

    invoke-direct {v6, v3, v4}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v21

    .line 685
    const/16 v22, 0x0

    .line 686
    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 682
    move-object/from16 v17, v2

    move/from16 v18, v25

    move/from16 v19, v24

    move/from16 v20, v0

    invoke-direct/range {v17 .. v23}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    check-cast v2, Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 688
    iget-object v1, v6, Lcom/personal/clock/ClockView;->glowPaint:Landroid/graphics/Paint;

    move/from16 v3, v24

    move/from16 v2, v25

    .end local v24    # "y":F
    .end local v25    # "x":F
    .local v2, "x":F
    .restart local v3    # "y":F
    invoke-virtual {v7, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 690
    iget-object v1, v6, Lcom/personal/clock/ClockView;->ringPaint:Landroid/graphics/Paint;

    .line 691
    iget-object v4, v6, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v4}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v4

    .line 692
    const/16 v5, 0xc8

    int-to-float v5, v5

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v17, v16, v13

    mul-float v5, v5, v17

    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getPower()F

    move-result v16

    mul-float v5, v5, v16

    float-to-int v5, v5

    invoke-static {v5, v12}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v5

    .line 690
    invoke-direct {v6, v4, v5}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 694
    iget-object v1, v6, Lcom/personal/clock/ClockView;->ringPaint:Landroid/graphics/Paint;

    if-eqz v15, :cond_5

    const/high16 v5, 0x40000000    # 2.0f

    goto :goto_6

    :cond_5
    const v5, 0x3f99999a    # 1.2f

    :goto_6
    invoke-direct {v6, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 695
    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {v6, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    if-eqz v15, :cond_6

    const/high16 v5, 0x41d00000    # 26.0f

    goto :goto_7

    :cond_6
    const/high16 v5, 0x41600000    # 14.0f

    :goto_7
    invoke-direct {v6, v5}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v5

    mul-float/2addr v5, v13

    add-float/2addr v1, v5

    iget-object v5, v6, Lcom/personal/clock/ClockView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 697
    iget-object v1, v6, Lcom/personal/clock/ClockView;->sparkPaint:Landroid/graphics/Paint;

    .line 698
    const/16 v5, 0xf5

    int-to-float v5, v5

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v17, v16, v13

    mul-float v5, v5, v17

    float-to-int v5, v5

    invoke-static {v5, v12}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v5

    .line 699
    nop

    .line 697
    const/16 v4, 0xfa

    move/from16 v17, v0

    .end local v0    # "glowRadius":F
    .local v17, "glowRadius":F
    const/16 v0, 0xeb

    invoke-static {v5, v12, v4, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 701
    nop

    .line 702
    nop

    .line 703
    const/high16 v0, 0x40000000    # 2.0f

    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v0

    if-eqz v15, :cond_7

    const/high16 v1, 0x40c00000    # 6.0f

    goto :goto_8

    :cond_7
    const/high16 v1, 0x40400000    # 3.0f

    :goto_8
    invoke-direct {v6, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    invoke-virtual {v11}, Lcom/personal/clock/ClockView$Pulse;->getPower()F

    move-result v4

    mul-float/2addr v1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v12, v4, v13

    mul-float/2addr v1, v12

    add-float/2addr v0, v1

    .line 704
    iget-object v1, v6, Lcom/personal/clock/ClockView;->sparkPaint:Landroid/graphics/Paint;

    .line 701
    invoke-virtual {v7, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .end local v2    # "x":F
    .end local v3    # "y":F
    .end local v11    # "pulse":Lcom/personal/clock/ClockView$Pulse;
    .end local v13    # "progress":F
    .end local v14    # "envelope":F
    .end local v15    # "isMajor":Z
    .end local v17    # "glowRadius":F
    .end local v26    # "angle":F
    goto/16 :goto_0

    .line 707
    :cond_8
    return-void
.end method

.method private final drawRadialLine(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .locals 13
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "angleDeg"    # F
    .param p3, "r1"    # F
    .param p4, "r2"    # F
    .param p5, "paint"    # Landroid/graphics/Paint;

    .line 1147
    move-object v0, p0

    const/high16 v1, 0x42b40000    # 90.0f

    sub-float v1, p2, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    .line 1148
    .local v1, "radians":D
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 1149
    .local v3, "dx":F
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 1150
    .local v4, "dy":F
    nop

    .line 1151
    iget v5, v0, Lcom/personal/clock/ClockView;->centerX:F

    mul-float v6, v3, p3

    add-float v8, v5, v6

    iget v5, v0, Lcom/personal/clock/ClockView;->centerY:F

    mul-float v6, v4, p3

    add-float v9, v5, v6

    .line 1152
    iget v5, v0, Lcom/personal/clock/ClockView;->centerX:F

    mul-float v6, v3, p4

    add-float v10, v5, v6

    iget v5, v0, Lcom/personal/clock/ClockView;->centerY:F

    mul-float v6, v4, p4

    add-float v11, v5, v6

    .line 1153
    nop

    .line 1150
    move-object v7, p1

    move-object/from16 v12, p5

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1155
    return-void
.end method

.method private final drawRefreshIcon(Landroid/graphics/Canvas;FFF)V
    .locals 19
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "cx"    # F
    .param p3, "cy"    # F
    .param p4, "radius"    # F

    .line 905
    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    rem-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x43b40000    # 360.0f

    mul-float/2addr v1, v2

    .line 906
    .local v1, "rotation":F
    iget-object v2, v0, Lcom/personal/clock/ClockView;->refreshPaint:Landroid/graphics/Paint;

    iget-object v3, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v3}, Lcom/personal/clock/Palette;->getAccent()I

    move-result v3

    const/16 v4, 0xc8

    invoke-direct {v0, v3, v4}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 908
    new-instance v4, Landroid/graphics/RectF;

    sub-float v2, p2, p4

    sub-float v3, p3, p4

    add-float v5, p2, p4

    add-float v6, p3, p4

    invoke-direct {v4, v2, v3, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 909
    .local v4, "rect":Landroid/graphics/RectF;
    const v6, 0x438e8000    # 285.0f

    const/4 v7, 0x0

    iget-object v8, v0, Lcom/personal/clock/ClockView;->refreshPaint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    move v5, v1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 911
    const v2, 0x438e8000    # 285.0f

    add-float/2addr v2, v1

    .line 912
    .local v2, "end":F
    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    .line 913
    .local v5, "endRad":D
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v3, v7

    .line 914
    .local v3, "cosE":F
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    .line 915
    .local v7, "sinE":F
    mul-float v8, v3, p4

    add-float v8, p2, v8

    .line 916
    .local v8, "endX":F
    mul-float v9, v7, p4

    add-float v9, p3, v9

    .line 917
    .local v9, "endY":F
    neg-float v10, v7

    .line 918
    .local v10, "tanX":F
    move v11, v3

    .line 919
    .local v11, "tanY":F
    const v12, 0x3f733333    # 0.95f

    mul-float v12, v12, p4

    .line 921
    .local v12, "head":F
    iget-object v13, v0, Lcom/personal/clock/ClockView;->refreshArrow:Landroid/graphics/Path;

    invoke-virtual {v13}, Landroid/graphics/Path;->reset()V

    .line 922
    iget-object v13, v0, Lcom/personal/clock/ClockView;->refreshArrow:Landroid/graphics/Path;

    mul-float v14, v10, v12

    add-float/2addr v14, v8

    mul-float v15, v11, v12

    add-float/2addr v15, v9

    invoke-virtual {v13, v14, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 923
    iget-object v13, v0, Lcom/personal/clock/ClockView;->refreshArrow:Landroid/graphics/Path;

    .line 924
    mul-float v14, v10, v12

    const v15, 0x3eb33333    # 0.35f

    mul-float/2addr v14, v15

    sub-float v14, v8, v14

    mul-float v16, v3, v12

    const v17, 0x3f333333    # 0.7f

    mul-float v16, v16, v17

    add-float v14, v14, v16

    .line 925
    mul-float v16, v11, v12

    mul-float v16, v16, v15

    sub-float v16, v9, v16

    mul-float v18, v7, v12

    mul-float v18, v18, v17

    add-float v15, v16, v18

    .line 923
    invoke-virtual {v13, v14, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 927
    iget-object v13, v0, Lcom/personal/clock/ClockView;->refreshArrow:Landroid/graphics/Path;

    .line 928
    mul-float v14, v10, v12

    const v15, 0x3eb33333    # 0.35f

    mul-float/2addr v14, v15

    sub-float v14, v8, v14

    mul-float v16, v3, v12

    mul-float v16, v16, v17

    sub-float v14, v14, v16

    .line 929
    mul-float v16, v11, v12

    mul-float v16, v16, v15

    sub-float v15, v9, v16

    mul-float v16, v7, v12

    mul-float v16, v16, v17

    sub-float v15, v15, v16

    .line 927
    invoke-virtual {v13, v14, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 931
    iget-object v13, v0, Lcom/personal/clock/ClockView;->refreshArrow:Landroid/graphics/Path;

    invoke-virtual {v13}, Landroid/graphics/Path;->close()V

    .line 933
    iget-object v13, v0, Lcom/personal/clock/ClockView;->refreshPaint:Landroid/graphics/Paint;

    sget-object v14, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 934
    iget-object v13, v0, Lcom/personal/clock/ClockView;->refreshArrow:Landroid/graphics/Path;

    iget-object v14, v0, Lcom/personal/clock/ClockView;->refreshPaint:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    invoke-virtual {v15, v13, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 935
    iget-object v13, v0, Lcom/personal/clock/ClockView;->refreshPaint:Landroid/graphics/Paint;

    sget-object v14, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 936
    return-void
.end method

.method private final drawSun(Landroid/graphics/Canvas;FFF)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "cx"    # F
    .param p3, "cy"    # F
    .param p4, "radius"    # F

    .line 1119
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    iget-object v4, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    invoke-virtual {v11, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1120
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    const/16 v5, 0x8

    if-ge v4, v5, :cond_0

    .line 1121
    int-to-double v5, v4

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4010000000000000L    # 4.0

    div-double v12, v5, v7

    .line 1122
    .local v12, "angle":D
    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v14, v3, v5

    .line 1123
    .local v14, "inner":F
    const/high16 v5, 0x40000000    # 2.0f

    mul-float v15, v3, v5

    .line 1124
    .local v15, "outer":F
    nop

    .line 1125
    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v14

    add-float v6, v1, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v5, v7

    mul-float/2addr v5, v14

    add-float v7, v2, v5

    .line 1126
    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float/2addr v5, v15

    add-float v8, v1, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v5, v9

    mul-float/2addr v5, v15

    add-float v9, v2, v5

    .line 1127
    iget-object v10, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    .line 1124
    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1120
    .end local v12    # "angle":D
    .end local v14    # "inner":F
    .end local v15    # "outer":F
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1130
    .end local v4    # "i":I
    :cond_0
    return-void
.end method

.method private final drawTicks(Landroid/graphics/Canvas;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 569
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x3c

    if-ge v0, v1, :cond_7

    .line 570
    int-to-float v1, v0

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v1, v2

    .line 571
    .local v1, "angle":F
    rem-int/lit8 v2, v0, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    move v2, v4

    goto :goto_1

    :cond_0
    move v2, v3

    .line 572
    .local v2, "isHour":Z
    :goto_1
    div-int/lit8 v9, v0, 0x5

    .line 573
    .local v9, "number":I
    const/4 v5, 0x3

    if-eq v9, v5, :cond_1

    const/4 v5, 0x6

    if-eq v9, v5, :cond_1

    const/16 v5, 0x9

    if-ne v9, v5, :cond_2

    :cond_1
    move v3, v4

    :cond_2
    move v10, v3

    .line 574
    .local v10, "isMajor":Z
    nop

    .line 575
    if-eqz v10, :cond_3

    iget-object v3, p0, Lcom/personal/clock/ClockView;->accentTickPaint:Landroid/graphics/Paint;

    move-object v8, v3

    goto :goto_2

    .line 576
    :cond_3
    if-eqz v2, :cond_4

    iget-object v3, p0, Lcom/personal/clock/ClockView;->hourTickPaint:Landroid/graphics/Paint;

    move-object v8, v3

    goto :goto_2

    .line 577
    :cond_4
    iget-object v3, p0, Lcom/personal/clock/ClockView;->tickPaint:Landroid/graphics/Paint;

    move-object v8, v3

    .line 574
    :goto_2
    nop

    .line 579
    .local v8, "paint":Landroid/graphics/Paint;
    nop

    .line 580
    if-eqz v10, :cond_5

    iget v3, p0, Lcom/personal/clock/ClockView;->radius:F

    const v4, 0x3f570a3d    # 0.84f

    mul-float/2addr v3, v4

    move v6, v3

    goto :goto_3

    .line 581
    :cond_5
    if-eqz v2, :cond_6

    iget v3, p0, Lcom/personal/clock/ClockView;->radius:F

    const v4, 0x3f6147ae    # 0.88f

    mul-float/2addr v3, v4

    move v6, v3

    goto :goto_3

    .line 582
    :cond_6
    iget v3, p0, Lcom/personal/clock/ClockView;->radius:F

    const v4, 0x3f70a3d7    # 0.94f

    mul-float/2addr v3, v4

    move v6, v3

    .line 579
    :goto_3
    nop

    .line 584
    .local v6, "startRadius":F
    iget v3, p0, Lcom/personal/clock/ClockView;->radius:F

    const v4, 0x3f7c28f6    # 0.985f

    mul-float v7, v3, v4

    move-object v3, p0

    move-object v4, p1

    move v5, v1

    invoke-direct/range {v3 .. v8}, Lcom/personal/clock/ClockView;->drawRadialLine(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 569
    .end local v1    # "angle":F
    .end local v2    # "isHour":Z
    .end local v6    # "startRadius":F
    .end local v8    # "paint":Landroid/graphics/Paint;
    .end local v9    # "number":I
    .end local v10    # "isMajor":Z
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 586
    .end local v0    # "i":I
    :cond_7
    return-void
.end method

.method private final drawTimeWidget(Landroid/graphics/Canvas;FF)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "rightEdge"    # F
    .param p3, "top"    # F

    .line 940
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const-string v4, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;

    move-result-object v4

    .line 941
    invoke-static {}, Ljava/time/LocalTime;->now()Ljava/time/LocalTime;

    move-result-object v5

    check-cast v5, Ljava/time/temporal/TemporalAccessor;

    invoke-virtual {v4, v5}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v4

    .line 940
    nop

    .line 942
    .local v4, "timeText":Ljava/lang/String;
    const-string v5, "dd. MM. yyyy"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;

    move-result-object v5

    .line 943
    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v6

    check-cast v6, Ljava/time/temporal/TemporalAccessor;

    invoke-virtual {v5, v6}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v5

    .line 942
    nop

    .line 945
    .local v5, "dateText":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x43d20000    # 420.0f

    invoke-direct {v0, v7}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v7

    cmpl-float v6, v6, v7

    if-ltz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 946
    .local v6, "wide":Z
    :goto_0
    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v0, v7}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v8

    .line 947
    .local v8, "pad":F
    iget-object v9, v0, Lcom/personal/clock/ClockView;->timePaint:Landroid/graphics/Paint;

    if-eqz v6, :cond_1

    const/high16 v10, 0x42680000    # 58.0f

    goto :goto_1

    :cond_1
    const/high16 v10, 0x42300000    # 44.0f

    :goto_1
    invoke-direct {v0, v10}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 948
    iget-object v9, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    const/high16 v10, 0x41900000    # 18.0f

    if-eqz v6, :cond_2

    invoke-direct {v0, v10}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v7

    goto :goto_2

    :cond_2
    invoke-direct {v0, v7}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v7

    :goto_2
    invoke-virtual {v9, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 950
    iget-object v7, v0, Lcom/personal/clock/ClockView;->timePaint:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v7

    .line 951
    .local v7, "timeMetrics":Landroid/graphics/Paint$FontMetrics;
    iget v9, v7, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v11, v7, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v9, v11

    .line 952
    .local v9, "timeHeight":F
    iget-object v11, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    invoke-virtual {v11}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v11

    .line 953
    .local v11, "dateMetrics":Landroid/graphics/Paint$FontMetrics;
    iget v12, v11, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v13, v11, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v12, v13

    .line 954
    .local v12, "dateHeight":F
    iget-object v13, v0, Lcom/personal/clock/ClockView;->timePaint:Landroid/graphics/Paint;

    invoke-virtual {v13, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v13

    iget-object v14, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 956
    .local v13, "textWidth":F
    const/high16 v14, 0x40000000    # 2.0f

    mul-float v15, v8, v14

    add-float/2addr v15, v13

    .line 957
    .local v15, "cardWidth":F
    mul-float v16, v8, v14

    add-float v16, v16, v9

    const/high16 v14, 0x40800000    # 4.0f

    invoke-direct {v0, v14}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v18

    add-float v16, v16, v18

    add-float v16, v16, v12

    .line 958
    .local v16, "cardHeight":F
    sub-float v14, v2, v15

    .line 959
    .local v14, "left":F
    new-instance v10, Landroid/graphics/RectF;

    move/from16 v20, v6

    .end local v6    # "wide":Z
    .local v20, "wide":Z
    add-float v6, v3, v16

    invoke-direct {v10, v14, v3, v2, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v6, v10

    .line 961
    .local v6, "card":Landroid/graphics/RectF;
    const/high16 v10, 0x41900000    # 18.0f

    invoke-direct {v0, v10}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    move/from16 v19, v12

    .end local v12    # "dateHeight":F
    .local v19, "dateHeight":F
    invoke-direct {v0, v10}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v12

    iget-object v10, v0, Lcom/personal/clock/ClockView;->widgetFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v2, v12, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 962
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {v0, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v10

    invoke-direct {v0, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    iget-object v12, v0, Lcom/personal/clock/ClockView;->widgetBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v10, v2, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 964
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v15, v2

    add-float/2addr v2, v14

    .line 965
    .local v2, "centerX":F
    iget-object v10, v0, Lcom/personal/clock/ClockView;->timePaint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 966
    add-float v10, v3, v8

    iget v12, v7, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v10, v12

    iget-object v12, v0, Lcom/personal/clock/ClockView;->timePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2, v10, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 968
    iget-object v10, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    iget-object v12, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v12}, Lcom/personal/clock/Palette;->getHourHand()I

    move-result v12

    move-object/from16 v17, v4

    .end local v4    # "timeText":Ljava/lang/String;
    .local v17, "timeText":Ljava/lang/String;
    const/16 v4, 0x5f

    invoke-direct {v0, v12, v4}, Lcom/personal/clock/ClockView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 969
    iget-object v4, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 970
    nop

    .line 971
    nop

    .line 972
    nop

    .line 973
    add-float v4, v3, v8

    add-float/2addr v4, v9

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v10

    add-float/2addr v4, v10

    iget v10, v11, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v4, v10

    .line 974
    iget-object v10, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    .line 970
    invoke-virtual {v1, v5, v2, v4, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 976
    iget-object v4, v0, Lcom/personal/clock/ClockView;->cornerPaint:Landroid/graphics/Paint;

    iget-object v10, v0, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    invoke-virtual {v10}, Lcom/personal/clock/Palette;->getText()I

    move-result v10

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 977
    return-void
.end method

.method private final drawWeatherIcon(Landroid/graphics/Canvas;Ljava/lang/Integer;FFF)V
    .locals 17
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "code"    # Ljava/lang/Integer;
    .param p3, "x"    # F
    .param p4, "y"    # F
    .param p5, "size"    # F

    .line 1059
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const/high16 v8, 0x40000000    # 2.0f

    div-float v1, p5, v8

    add-float v9, p3, v1

    .line 1060
    .local v9, "cx":F
    div-float v1, p5, v8

    add-float v10, p4, v1

    .line 1061
    .local v10, "cy":F
    nop

    .line 1062
    if-nez p2, :cond_0

    .line 1063
    add-float v4, p3, p5

    iget-object v6, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, p3

    move v3, v10

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    .line 1065
    :cond_0
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v11, 0x3e4ccccd    # 0.2f

    if-nez v1, :cond_1

    .line 1066
    mul-float v1, p5, v11

    invoke-direct {v0, v7, v9, v10, v1}, Lcom/personal/clock/ClockView;->drawSun(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_5

    .line 1068
    :cond_1
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v2, 0x3f1eb852    # 0.62f

    const v12, 0x3ea3d70a    # 0.32f

    const/4 v3, 0x1

    if-eq v1, v3, :cond_a

    const/4 v1, 0x2

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v1, :cond_2

    goto/16 :goto_4

    .line 1072
    :cond_2
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v13, 0x3eae147b    # 0.34f

    const/4 v14, 0x3

    const v3, 0x3f4ccccd    # 0.8f

    const v4, 0x3dcccccd    # 0.1f

    if-ne v1, v14, :cond_3

    .line 1073
    mul-float v1, p5, v4

    add-float v1, p3, v1

    mul-float v2, p5, v13

    add-float v2, p4, v2

    mul-float v3, v3, p5

    invoke-direct {v0, v7, v1, v2, v3}, Lcom/personal/clock/ClockView;->drawCloud(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_5

    .line 1075
    :cond_3
    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v5, 0x2d

    const/16 v6, 0x30

    invoke-direct {v1, v5, v6}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v1, v5}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1076
    mul-float v1, p5, v4

    add-float v1, p3, v1

    const v2, 0x3e8f5c29    # 0.28f

    mul-float v2, v2, p5

    add-float v2, p4, v2

    mul-float v3, v3, p5

    invoke-direct {v0, v7, v1, v2, v3}, Lcom/personal/clock/ClockView;->drawCloud(Landroid/graphics/Canvas;FFF)V

    .line 1077
    const/high16 v1, 0x3e800000    # 0.25f

    mul-float v1, v1, p5

    add-float v2, p3, v1

    const v1, 0x3f47ae14    # 0.78f

    mul-float v3, p5, v1

    add-float v3, p4, v3

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float v4, v4, p5

    add-float v4, p3, v4

    mul-float v1, v1, p5

    add-float v5, p4, v1

    iget-object v6, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1078
    const v1, 0x3eb33333    # 0.35f

    mul-float v1, v1, p5

    add-float v2, p3, v1

    const v1, 0x3f666666    # 0.9f

    mul-float v3, p5, v1

    add-float v3, p4, v3

    const v4, 0x3f59999a    # 0.85f

    mul-float v4, v4, p5

    add-float v4, p3, v4

    mul-float v1, v1, p5

    add-float v5, p4, v1

    iget-object v6, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    .line 1080
    :cond_4
    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v5, 0x33

    const/16 v6, 0x43

    invoke-direct {v1, v5, v6}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v1, v5}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v1

    const v5, 0x3e75c28f    # 0.24f

    if-nez v1, :cond_9

    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v6, 0x50

    const/16 v15, 0x52

    invoke-direct {v1, v6, v15}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v1, v6}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_2

    .line 1087
    :cond_5
    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v6, 0x47

    const/16 v12, 0x4d

    invoke-direct {v1, v6, v12}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v1, v6}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v1

    if-nez v1, :cond_8

    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v6, 0x55

    const/16 v12, 0x56

    invoke-direct {v1, v6, v12}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v1, v6}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_6

    goto/16 :goto_0

    .line 1096
    :cond_6
    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v5, 0x5f

    const/16 v6, 0x63

    invoke-direct {v1, v5, v6}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v1, v5}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1097
    mul-float v1, p5, v4

    add-float v1, p3, v1

    mul-float v4, p5, v11

    add-float v4, p4, v4

    mul-float v3, v3, p5

    invoke-direct {v0, v7, v1, v4, v3}, Lcom/personal/clock/ClockView;->drawCloud(Landroid/graphics/Canvas;FFF)V

    .line 1098
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    move-object v3, v1

    .local v3, "$this$drawWeatherIcon_u24lambda_u2429":Landroid/graphics/Path;
    const/4 v4, 0x0

    .line 1099
    .local v4, "$i$a$-apply-ClockView$drawWeatherIcon$bolt$1":I
    const v5, 0x3f0ccccd    # 0.55f

    mul-float v5, v5, p5

    add-float v5, p3, v5

    mul-float v2, v2, p5

    add-float v2, p4, v2

    invoke-virtual {v3, v5, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1100
    const v2, 0x3ecccccd    # 0.4f

    mul-float v2, v2, p5

    add-float v2, p3, v2

    const v5, 0x3f570a3d    # 0.84f

    mul-float v6, p5, v5

    add-float v6, p4, v6

    invoke-virtual {v3, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1101
    const v2, 0x3f07ae14    # 0.53f

    mul-float v2, v2, p5

    add-float v2, p3, v2

    mul-float v5, v5, p5

    add-float v5, p4, v5

    invoke-virtual {v3, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1102
    const v2, 0x3ee147ae    # 0.44f

    mul-float v2, v2, p5

    add-float v2, p3, v2

    const v5, 0x3f828f5c    # 1.02f

    mul-float v5, v5, p5

    add-float v5, p4, v5

    invoke-virtual {v3, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1103
    const v2, 0x3f333333    # 0.7f

    mul-float v2, v2, p5

    add-float v2, p3, v2

    const v5, 0x3f428f5c    # 0.76f

    mul-float v6, p5, v5

    add-float v6, p4, v6

    invoke-virtual {v3, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1104
    const v2, 0x3f0f5c29    # 0.56f

    mul-float v2, v2, p5

    add-float v2, p3, v2

    mul-float v5, v5, p5

    add-float v5, p4, v5

    invoke-virtual {v3, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1105
    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 1106
    nop

    .line 1098
    .end local v3    # "$this$drawWeatherIcon_u24lambda_u2429":Landroid/graphics/Path;
    .end local v4    # "$i$a$-apply-ClockView$drawWeatherIcon$bolt$1":I
    nop

    .line 1107
    .local v1, "bolt":Landroid/graphics/Path;
    iget-object v2, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v2

    .line 1108
    .local v2, "oldStyle":Landroid/graphics/Paint$Style;
    iget-object v3, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1109
    iget-object v3, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1110
    iget-object v3, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .end local v1    # "bolt":Landroid/graphics/Path;
    .end local v2    # "oldStyle":Landroid/graphics/Paint$Style;
    goto/16 :goto_5

    .line 1113
    :cond_7
    mul-float v1, p5, v4

    add-float v1, p3, v1

    mul-float v2, p5, v13

    add-float v2, p4, v2

    mul-float v3, v3, p5

    invoke-direct {v0, v7, v1, v2, v3}, Lcom/personal/clock/ClockView;->drawCloud(Landroid/graphics/Canvas;FFF)V

    goto/16 :goto_5

    .line 1088
    :cond_8
    :goto_0
    mul-float v1, p5, v4

    add-float v1, p3, v1

    mul-float v2, p5, v5

    add-float v2, p4, v2

    mul-float v3, v3, p5

    invoke-direct {v0, v7, v1, v2, v3}, Lcom/personal/clock/ClockView;->drawCloud(Landroid/graphics/Canvas;FFF)V

    .line 1089
    const/4 v1, 0x0

    move v12, v1

    .local v12, "i":I
    :goto_1
    if-ge v12, v14, :cond_b

    .line 1090
    int-to-float v1, v12

    mul-float/2addr v1, v11

    add-float/2addr v1, v13

    mul-float v1, v1, p5

    add-float v15, p3, v1

    .line 1091
    .local v15, "dx":F
    const v1, 0x3f51eb85    # 0.82f

    mul-float v1, v1, p5

    add-float v16, p4, v1

    .line 1092
    .local v16, "dy":F
    invoke-direct {v0, v8}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    sub-float v2, v15, v1

    invoke-direct {v0, v8}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    add-float v4, v15, v1

    iget-object v6, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v3, v16

    move/from16 v5, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1093
    invoke-direct {v0, v8}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    sub-float v3, v16, v1

    invoke-direct {v0, v8}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    add-float v5, v16, v1

    iget-object v6, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v15

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1089
    .end local v15    # "dx":F
    .end local v16    # "dy":F
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 1081
    .end local v12    # "i":I
    :cond_9
    :goto_2
    mul-float v1, p5, v4

    add-float v1, p3, v1

    mul-float v2, p5, v5

    add-float v2, p4, v2

    mul-float v3, v3, p5

    invoke-direct {v0, v7, v1, v2, v3}, Lcom/personal/clock/ClockView;->drawCloud(Landroid/graphics/Canvas;FFF)V

    .line 1082
    const/4 v1, 0x0

    move v8, v1

    .local v8, "i":I
    :goto_3
    if-ge v8, v14, :cond_b

    .line 1083
    int-to-float v1, v8

    mul-float/2addr v1, v11

    add-float/2addr v1, v12

    mul-float v1, v1, p5

    add-float v13, p3, v1

    .line 1084
    .local v13, "dx":F
    const v1, 0x3f3851ec    # 0.72f

    mul-float v1, v1, p5

    add-float v3, p4, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    sub-float v4, v13, v1

    const v1, 0x3f6b851f    # 0.92f

    mul-float v1, v1, p5

    add-float v5, p4, v1

    iget-object v6, v0, Lcom/personal/clock/ClockView;->iconPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1082
    .end local v13    # "dx":F
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 1069
    .end local v8    # "i":I
    :cond_a
    :goto_4
    mul-float v1, p5, v12

    add-float v1, p3, v1

    mul-float v3, p5, v12

    add-float v3, p4, v3

    const v4, 0x3e0f5c29    # 0.14f

    mul-float v4, v4, p5

    invoke-direct {v0, v7, v1, v3, v4}, Lcom/personal/clock/ClockView;->drawSun(Landroid/graphics/Canvas;FFF)V

    .line 1070
    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, p5

    add-float v1, p3, v1

    const v3, 0x3ed70a3d    # 0.42f

    mul-float v3, v3, p5

    add-float v3, p4, v3

    mul-float v2, v2, p5

    invoke-direct {v0, v7, v1, v3, v2}, Lcom/personal/clock/ClockView;->drawCloud(Landroid/graphics/Canvas;FFF)V

    .line 1116
    :cond_b
    :goto_5
    return-void
.end method

.method private final drawWeatherWidget(Landroid/graphics/Canvas;FF)F
    .locals 28
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "left"    # F
    .param p3, "top"    # F

    .line 981
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    move/from16 v9, p3

    iget-object v0, v6, Lcom/personal/clock/ClockView;->temperature:Ljava/lang/Float;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .local v0, "it":F
    const/4 v2, 0x0

    .line 982
    .local v2, "$i$a$-let-ClockView$drawWeatherWidget$temperatureText$1":I
    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%+d\u00b0"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "format(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 981
    .end local v0    # "it":F
    .end local v2    # "$i$a$-let-ClockView$drawWeatherWidget$temperatureText$1":I
    if-nez v3, :cond_1

    .line 983
    :cond_0
    const-string v3, "\u2014\u00b0"

    .line 981
    :cond_1
    move-object v10, v3

    .line 984
    .local v10, "temperatureText":Ljava/lang/String;
    iget-object v0, v6, Lcom/personal/clock/ClockView;->weatherCode:Ljava/lang/Integer;

    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->weatherDescription(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v11

    .line 986
    .local v11, "description":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x43d20000    # 420.0f

    invoke-direct {v6, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    move v12, v1

    .line 987
    .local v12, "horizontal":Z
    const/high16 v0, 0x41600000    # 14.0f

    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v13

    .line 988
    .local v13, "pad":F
    const/high16 v0, 0x42680000    # 58.0f

    if-eqz v12, :cond_3

    const/high16 v1, 0x42900000    # 72.0f

    invoke-direct {v6, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    goto :goto_1

    :cond_3
    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    :goto_1
    move v14, v1

    .line 989
    .local v14, "iconSize":F
    iget-object v1, v6, Lcom/personal/clock/ClockView;->temperaturePaint:Landroid/graphics/Paint;

    if-eqz v12, :cond_4

    goto :goto_2

    :cond_4
    const/high16 v0, 0x42400000    # 48.0f

    :goto_2
    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 990
    iget-object v0, v6, Lcom/personal/clock/ClockView;->descriptionPaint:Landroid/graphics/Paint;

    if-eqz v12, :cond_5

    const/high16 v1, 0x41800000    # 16.0f

    goto :goto_3

    :cond_5
    const/high16 v1, 0x41700000    # 15.0f

    :goto_3
    invoke-direct {v6, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 992
    iget-object v0, v6, Lcom/personal/clock/ClockView;->temperaturePaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v15

    .line 993
    .local v15, "tempMetrics":Landroid/graphics/Paint$FontMetrics;
    iget v0, v15, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v1, v15, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v16, v0, v1

    .line 994
    .local v16, "tempHeight":F
    iget-object v0, v6, Lcom/personal/clock/ClockView;->descriptionPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v5

    .line 995
    .local v5, "descMetrics":Landroid/graphics/Paint$FontMetrics;
    iget v0, v5, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v1, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v17, v0, v1

    .line 996
    .local v17, "descHeight":F
    nop

    .line 997
    iget-object v0, v6, Lcom/personal/clock/ClockView;->temperaturePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 998
    iget-object v1, v6, Lcom/personal/clock/ClockView;->descriptionPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 996
    move v4, v0

    .line 1000
    .local v4, "textWidth":F
    add-float v0, v16, v17

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v6, v3}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    add-float v2, v0, v1

    .line 1002
    .local v2, "textBlockHeight":F
    const/4 v0, 0x0

    .line 1003
    .local v0, "cardWidth":F
    const/4 v1, 0x0

    .line 1004
    .local v1, "cardHeight":F
    if-eqz v12, :cond_6

    .line 1005
    const/high16 v18, 0x40000000    # 2.0f

    mul-float v20, v13, v18

    add-float v20, v20, v14

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v6, v3}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v19

    add-float v20, v20, v19

    add-float v20, v20, v4

    .line 1006
    .end local v0    # "cardWidth":F
    .local v20, "cardWidth":F
    mul-float v0, v13, v18

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v19

    add-float v0, v0, v19

    move/from16 v21, v20

    const/high16 v3, 0x41200000    # 10.0f

    move/from16 v20, v0

    .end local v1    # "cardHeight":F
    .local v0, "cardHeight":F
    goto :goto_4

    .line 1008
    .end local v20    # "cardWidth":F
    .local v0, "cardWidth":F
    .restart local v1    # "cardHeight":F
    :cond_6
    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v18, 0x40000000    # 2.0f

    mul-float v19, v13, v18

    invoke-static {v14, v4}, Ljava/lang/Math;->max(FF)F

    move-result v20

    add-float v20, v19, v20

    .line 1009
    .end local v0    # "cardWidth":F
    .restart local v20    # "cardWidth":F
    mul-float v0, v13, v18

    add-float/2addr v0, v14

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v6, v3}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v21

    add-float v0, v0, v21

    add-float/2addr v0, v2

    move/from16 v21, v20

    move/from16 v20, v0

    .line 1012
    .end local v1    # "cardHeight":F
    .local v20, "cardHeight":F
    .local v21, "cardWidth":F
    :goto_4
    new-instance v0, Landroid/graphics/RectF;

    add-float v1, v8, v21

    add-float v3, v9, v20

    invoke-direct {v0, v8, v9, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v3, v0

    .line 1013
    .local v3, "card":Landroid/graphics/RectF;
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    move/from16 v23, v2

    .end local v2    # "textBlockHeight":F
    .local v23, "textBlockHeight":F
    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    iget-object v0, v6, Lcom/personal/clock/ClockView;->widgetFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v1, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1014
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    invoke-direct {v6, v0}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v0

    iget-object v2, v6, Lcom/personal/clock/ClockView;->widgetBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v1, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1016
    if-eqz v12, :cond_7

    .line 1017
    iget-object v2, v6, Lcom/personal/clock/ClockView;->weatherCode:Ljava/lang/Integer;

    add-float v22, v8, v13

    sub-float v0, v20, v14

    const/high16 v18, 0x40000000    # 2.0f

    div-float v0, v0, v18

    add-float v24, v9, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v18, v3

    move/from16 v19, v12

    const/high16 v12, 0x41400000    # 12.0f

    .end local v3    # "card":Landroid/graphics/RectF;
    .end local v12    # "horizontal":Z
    .local v18, "card":Landroid/graphics/RectF;
    .local v19, "horizontal":Z
    move/from16 v3, v22

    move/from16 v25, v4

    .end local v4    # "textWidth":F
    .local v25, "textWidth":F
    move/from16 v4, v24

    move-object/from16 v26, v5

    .end local v5    # "descMetrics":Landroid/graphics/Paint$FontMetrics;
    .local v26, "descMetrics":Landroid/graphics/Paint$FontMetrics;
    move v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/personal/clock/ClockView;->drawWeatherIcon(Landroid/graphics/Canvas;Ljava/lang/Integer;FFF)V

    .line 1018
    add-float v0, v8, v13

    add-float/2addr v0, v14

    invoke-direct {v6, v12}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    .line 1019
    .local v0, "textLeft":F
    sub-float v1, v20, v23

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v1, v12

    add-float/2addr v1, v9

    .line 1020
    .local v1, "textTop":F
    iget v2, v15, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v2, v1, v2

    iget-object v3, v6, Lcom/personal/clock/ClockView;->temperaturePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1021
    nop

    .line 1022
    nop

    .line 1023
    nop

    .line 1024
    add-float v2, v1, v16

    invoke-direct {v6, v12}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    move-object/from16 v5, v26

    .end local v26    # "descMetrics":Landroid/graphics/Paint$FontMetrics;
    .restart local v5    # "descMetrics":Landroid/graphics/Paint$FontMetrics;
    iget v3, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v2, v3

    .line 1025
    iget-object v3, v6, Lcom/personal/clock/ClockView;->descriptionPaint:Landroid/graphics/Paint;

    .line 1021
    invoke-virtual {v7, v11, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move-object v2, v5

    .end local v0    # "textLeft":F
    .end local v1    # "textTop":F
    goto :goto_5

    .line 1028
    .end local v18    # "card":Landroid/graphics/RectF;
    .end local v19    # "horizontal":Z
    .end local v25    # "textWidth":F
    .restart local v3    # "card":Landroid/graphics/RectF;
    .restart local v4    # "textWidth":F
    .restart local v12    # "horizontal":Z
    :cond_7
    move-object/from16 v18, v3

    move/from16 v25, v4

    move/from16 v19, v12

    const/high16 v12, 0x40000000    # 2.0f

    .line 1029
    .end local v3    # "card":Landroid/graphics/RectF;
    .end local v4    # "textWidth":F
    .end local v12    # "horizontal":Z
    .restart local v18    # "card":Landroid/graphics/RectF;
    .restart local v19    # "horizontal":Z
    .restart local v25    # "textWidth":F
    iget-object v2, v6, Lcom/personal/clock/ClockView;->weatherCode:Ljava/lang/Integer;

    .line 1030
    sub-float v0, v21, v14

    div-float/2addr v0, v12

    add-float v3, v8, v0

    add-float v4, v9, v13

    .line 1031
    nop

    .line 1028
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v27, v5

    .end local v5    # "descMetrics":Landroid/graphics/Paint$FontMetrics;
    .local v27, "descMetrics":Landroid/graphics/Paint$FontMetrics;
    move v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/personal/clock/ClockView;->drawWeatherIcon(Landroid/graphics/Canvas;Ljava/lang/Integer;FFF)V

    .line 1033
    sub-float v0, v21, v25

    div-float/2addr v0, v12

    add-float/2addr v0, v8

    .line 1034
    .restart local v0    # "textLeft":F
    add-float v1, v9, v13

    add-float/2addr v1, v14

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v6, v2}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    add-float/2addr v1, v2

    .line 1035
    .local v1, "baseline":F
    iget v2, v15, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v2, v1, v2

    iget-object v3, v6, Lcom/personal/clock/ClockView;->temperaturePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1036
    invoke-direct {v6, v12}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v2

    add-float v2, v16, v2

    add-float/2addr v1, v2

    .line 1037
    move-object/from16 v2, v27

    .end local v27    # "descMetrics":Landroid/graphics/Paint$FontMetrics;
    .local v2, "descMetrics":Landroid/graphics/Paint$FontMetrics;
    iget v3, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v3, v1, v3

    iget-object v4, v6, Lcom/personal/clock/ClockView;->descriptionPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1039
    .end local v0    # "textLeft":F
    .end local v1    # "baseline":F
    :goto_5
    return v20
.end method

.method private final formatCoordinates(DD)Ljava/lang/String;
    .locals 6
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D

    .line 1166
    const-wide/16 v0, 0x0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_0

    const-string v2, "\u0441.\u0448."

    goto :goto_0

    :cond_0
    const-string v2, "\u044e.\u0448."

    .line 1167
    .local v2, "latitudeHemisphere":Ljava/lang/String;
    :goto_0
    cmpl-double v0, p3, v0

    if-ltz v0, :cond_1

    const-string v0, "\u0432.\u0434."

    goto :goto_1

    :cond_1
    const-string v0, "\u0437.\u0434."

    .line 1168
    .local v0, "longitudeHemisphere":Ljava/lang/String;
    :goto_1
    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 1169
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 1170
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-static {p3, p4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v3, v2, v4, v0}, [Ljava/lang/Object;

    move-result-object v3

    .line 1168
    const/4 v4, 0x4

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.2f\u00b0 %s, %.2f\u00b0 %s"

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "format(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method private final paletteFromSunTimes(JJJ)Lcom/personal/clock/Palette;
    .locals 13
    .param p1, "now"    # J
    .param p3, "sunrise"    # J
    .param p5, "sunset"    # J

    .line 421
    const-wide/32 v0, 0x2932e0

    .line 422
    .local v0, "preDawn":J
    const-wide/32 v2, 0x36ee80

    .line 423
    .local v2, "morning":J
    const-wide/32 v4, 0x36ee80

    .line 424
    .local v4, "evening":J
    const-wide/32 v6, 0x2932e0

    .line 426
    .local v6, "afterDusk":J
    nop

    .line 427
    sub-long v8, p3, v0

    cmp-long v8, p1, v8

    if-ltz v8, :cond_5

    add-long v8, p5, v6

    cmp-long v8, p1, v8

    if-lez v8, :cond_0

    goto/16 :goto_0

    .line 428
    :cond_0
    cmp-long v8, p1, p3

    if-gez v8, :cond_1

    sget-object v8, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    .line 429
    sget-object v9, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v9}, Lcom/personal/clock/Palette$Companion;->getNIGHT()Lcom/personal/clock/Palette;

    move-result-object v9

    sget-object v10, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v10}, Lcom/personal/clock/Palette$Companion;->getTWILIGHT()Lcom/personal/clock/Palette;

    move-result-object v10

    .line 430
    sub-long v11, p3, v0

    sub-long v11, p1, v11

    long-to-float v11, v11

    long-to-float v12, v0

    div-float/2addr v11, v12

    .line 428
    invoke-virtual {v8, v9, v10, v11}, Lcom/personal/clock/Palette$Companion;->blend(Lcom/personal/clock/Palette;Lcom/personal/clock/Palette;F)Lcom/personal/clock/Palette;

    move-result-object v8

    goto :goto_1

    .line 432
    :cond_1
    add-long v8, p3, v2

    cmp-long v8, p1, v8

    if-gez v8, :cond_2

    sget-object v8, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    .line 433
    sget-object v9, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v9}, Lcom/personal/clock/Palette$Companion;->getTWILIGHT()Lcom/personal/clock/Palette;

    move-result-object v9

    sget-object v10, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v10}, Lcom/personal/clock/Palette$Companion;->getDAY()Lcom/personal/clock/Palette;

    move-result-object v10

    .line 434
    sub-long v11, p1, p3

    long-to-float v11, v11

    long-to-float v12, v2

    div-float/2addr v11, v12

    .line 432
    invoke-virtual {v8, v9, v10, v11}, Lcom/personal/clock/Palette$Companion;->blend(Lcom/personal/clock/Palette;Lcom/personal/clock/Palette;F)Lcom/personal/clock/Palette;

    move-result-object v8

    goto :goto_1

    .line 436
    :cond_2
    sub-long v8, p5, v4

    cmp-long v8, p1, v8

    if-gez v8, :cond_3

    sget-object v8, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v8}, Lcom/personal/clock/Palette$Companion;->getDAY()Lcom/personal/clock/Palette;

    move-result-object v8

    goto :goto_1

    .line 437
    :cond_3
    cmp-long v8, p1, p5

    if-gez v8, :cond_4

    sget-object v8, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    .line 438
    sget-object v9, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v9}, Lcom/personal/clock/Palette$Companion;->getDAY()Lcom/personal/clock/Palette;

    move-result-object v9

    sget-object v10, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v10}, Lcom/personal/clock/Palette$Companion;->getTWILIGHT()Lcom/personal/clock/Palette;

    move-result-object v10

    .line 439
    sub-long v11, p5, v4

    sub-long v11, p1, v11

    long-to-float v11, v11

    long-to-float v12, v4

    div-float/2addr v11, v12

    .line 437
    invoke-virtual {v8, v9, v10, v11}, Lcom/personal/clock/Palette$Companion;->blend(Lcom/personal/clock/Palette;Lcom/personal/clock/Palette;F)Lcom/personal/clock/Palette;

    move-result-object v8

    goto :goto_1

    .line 441
    :cond_4
    sget-object v8, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    .line 442
    sget-object v9, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v9}, Lcom/personal/clock/Palette$Companion;->getTWILIGHT()Lcom/personal/clock/Palette;

    move-result-object v9

    sget-object v10, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v10}, Lcom/personal/clock/Palette$Companion;->getNIGHT()Lcom/personal/clock/Palette;

    move-result-object v10

    .line 443
    sub-long v11, p1, p5

    long-to-float v11, v11

    long-to-float v12, v6

    div-float/2addr v11, v12

    .line 441
    invoke-virtual {v8, v9, v10, v11}, Lcom/personal/clock/Palette$Companion;->blend(Lcom/personal/clock/Palette;Lcom/personal/clock/Palette;F)Lcom/personal/clock/Palette;

    move-result-object v8

    goto :goto_1

    .line 427
    :cond_5
    :goto_0
    sget-object v8, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v8}, Lcom/personal/clock/Palette$Companion;->getNIGHT()Lcom/personal/clock/Palette;

    move-result-object v8

    .line 426
    :goto_1
    return-object v8
.end method

.method private final pointAt(FF)Lkotlin/Pair;
    .locals 7
    .param p1, "angleDeg"    # F
    .param p2, "distance"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 1158
    const/high16 v0, 0x42b40000    # 90.0f

    sub-float v0, p1, v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 1159
    .local v0, "radians":D
    new-instance v2, Lkotlin/Pair;

    .line 1160
    iget v3, p0, Lcom/personal/clock/ClockView;->centerX:F

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    .line 1161
    iget v4, p0, Lcom/personal/clock/ClockView;->centerY:F

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, p2

    add-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    .line 1159
    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method private final pulseStrengthAt(IJ)F
    .locals 8
    .param p1, "number"    # I
    .param p2, "now"    # J

    .line 635
    const/4 v0, 0x0

    .line 636
    .local v0, "result":F
    iget-object v1, p0, Lcom/personal/clock/ClockView;->pulses:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/personal/clock/ClockView$Pulse;

    .line 637
    .local v2, "pulse":Lcom/personal/clock/ClockView$Pulse;
    invoke-virtual {v2}, Lcom/personal/clock/ClockView$Pulse;->getNumber()I

    move-result v5

    if-ne v5, p1, :cond_0

    .line 638
    invoke-virtual {v2}, Lcom/personal/clock/ClockView$Pulse;->getStartedAt()J

    move-result-wide v5

    sub-long v5, p2, v5

    long-to-float v5, v5

    invoke-virtual {v2}, Lcom/personal/clock/ClockView$Pulse;->getDuration()J

    move-result-wide v6

    long-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v5, v4, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    .line 639
    .local v3, "progress":F
    float-to-double v4, v3

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v2}, Lcom/personal/clock/ClockView$Pulse;->getPower()F

    move-result v5

    mul-float/2addr v4, v5

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .end local v2    # "pulse":Lcom/personal/clock/ClockView$Pulse;
    .end local v3    # "progress":F
    goto :goto_0

    .line 641
    :cond_1
    invoke-static {v0, v4, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    return v1
.end method

.method private final sweptOver(FFF)Z
    .locals 4
    .param p1, "previous"    # F
    .param p2, "current"    # F
    .param p3, "target"    # F

    .line 495
    sub-float v0, p2, p1

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr v0, v1

    add-float/2addr v0, v1

    rem-float/2addr v0, v1

    .line 496
    .local v0, "sweep":F
    const v2, 0x38d1b717    # 1.0E-4f

    cmpg-float v2, v0, v2

    const/4 v3, 0x0

    if-lez v2, :cond_2

    const/high16 v2, 0x42340000    # 45.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_0

    goto :goto_0

    .line 497
    :cond_0
    sub-float v2, p3, p1

    rem-float/2addr v2, v1

    add-float/2addr v2, v1

    rem-float/2addr v2, v1

    .line 498
    .local v2, "offset":F
    const/4 v1, 0x0

    cmpl-float v1, v2, v1

    if-lez v1, :cond_1

    cmpg-float v1, v2, v0

    if-gtz v1, :cond_1

    const/4 v3, 0x1

    :cond_1
    return v3

    .line 496
    .end local v2    # "offset":F
    :cond_2
    :goto_0
    return v3
.end method

.method private final update()V
    .locals 25

    .line 360
    move-object/from16 v7, p0

    invoke-static {}, Ljava/time/LocalTime;->now()Ljava/time/LocalTime;

    move-result-object v8

    .line 361
    .local v8, "time":Ljava/time/LocalTime;
    invoke-virtual {v8}, Ljava/time/LocalTime;->getHour()I

    move-result v0

    rem-int/lit8 v0, v0, 0xc

    int-to-long v0, v0

    const-wide/32 v2, 0x36ee80

    mul-long/2addr v0, v2

    .line 362
    invoke-virtual {v8}, Ljava/time/LocalTime;->getMinute()I

    move-result v4

    int-to-long v4, v4

    const-wide/32 v9, 0xea60

    mul-long/2addr v4, v9

    .line 361
    add-long/2addr v0, v4

    .line 363
    invoke-virtual {v8}, Ljava/time/LocalTime;->getSecond()I

    move-result v4

    int-to-long v4, v4

    const-wide/16 v11, 0x3e8

    mul-long/2addr v4, v11

    .line 361
    add-long/2addr v0, v4

    .line 364
    invoke-virtual {v8}, Ljava/time/LocalTime;->getNano()I

    move-result v4

    int-to-long v4, v4

    const-wide/32 v11, 0xf4240

    div-long/2addr v4, v11

    .line 361
    add-long v11, v0, v4

    .line 366
    .local v11, "timeMs":J
    long-to-float v0, v11

    const v1, 0x47ea6000    # 120000.0f

    div-float/2addr v0, v1

    iput v0, v7, Lcom/personal/clock/ClockView;->hourAngle:F

    .line 367
    rem-long v0, v11, v2

    long-to-float v0, v0

    const v1, 0x461c4000    # 10000.0f

    div-float/2addr v0, v1

    iput v0, v7, Lcom/personal/clock/ClockView;->minuteAngle:F

    .line 368
    rem-long v0, v11, v9

    long-to-float v0, v0

    const v1, 0x3bc49ba6    # 0.006f

    mul-float/2addr v0, v1

    iput v0, v7, Lcom/personal/clock/ClockView;->secondAngle:F

    .line 371
    iget-object v0, v7, Lcom/personal/clock/ClockView;->lastSecondIndex:Ljava/lang/Long;

    const-wide/16 v4, 0x1388

    div-long v4, v11, v4

    sget-object v1, Lcom/personal/clock/ClockView$Hand;->SECOND:Lcom/personal/clock/ClockView$Hand;

    invoke-direct {v7, v0, v4, v5, v1}, Lcom/personal/clock/ClockView;->detectCrossing(Ljava/lang/Long;JLcom/personal/clock/ClockView$Hand;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, v7, Lcom/personal/clock/ClockView;->lastSecondIndex:Ljava/lang/Long;

    .line 372
    iget-object v0, v7, Lcom/personal/clock/ClockView;->lastMinuteIndex:Ljava/lang/Long;

    const-wide/32 v4, 0x493e0

    div-long v4, v11, v4

    sget-object v1, Lcom/personal/clock/ClockView$Hand;->MINUTE:Lcom/personal/clock/ClockView$Hand;

    invoke-direct {v7, v0, v4, v5, v1}, Lcom/personal/clock/ClockView;->detectCrossing(Ljava/lang/Long;JLcom/personal/clock/ClockView$Hand;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, v7, Lcom/personal/clock/ClockView;->lastMinuteIndex:Ljava/lang/Long;

    .line 373
    iget-object v0, v7, Lcom/personal/clock/ClockView;->lastHourIndex:Ljava/lang/Long;

    div-long v1, v11, v2

    sget-object v3, Lcom/personal/clock/ClockView$Hand;->HOUR:Lcom/personal/clock/ClockView$Hand;

    invoke-direct {v7, v0, v1, v2, v3}, Lcom/personal/clock/ClockView;->detectCrossing(Ljava/lang/Long;JLcom/personal/clock/ClockView$Hand;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, v7, Lcom/personal/clock/ClockView;->lastHourIndex:Ljava/lang/Long;

    .line 375
    invoke-direct/range {p0 .. p0}, Lcom/personal/clock/ClockView;->detectHandCrossings()V

    .line 377
    iget-object v0, v7, Lcom/personal/clock/ClockView;->birthDate:Ljava/time/LocalDate;

    const/4 v9, 0x0

    if-eqz v0, :cond_0

    .line 1182
    nop

    .local v0, "it":Ljava/time/LocalDate;
    const/4 v1, 0x0

    .line 377
    .local v1, "$i$a$-let-ClockView$update$1":I
    sget-object v2, Lcom/personal/clock/HamiliyaDayCode;->INSTANCE:Lcom/personal/clock/HamiliyaDayCode;

    const/4 v3, 0x2

    invoke-static {v2, v0, v9, v3, v9}, Lcom/personal/clock/HamiliyaDayCode;->dayCode$default(Lcom/personal/clock/HamiliyaDayCode;Ljava/time/LocalDate;Ljava/time/LocalDate;ILjava/lang/Object;)I

    move-result v0

    .end local v0    # "it":Ljava/time/LocalDate;
    .end local v1    # "$i$a$-let-ClockView$update$1":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v9

    :goto_0
    iput-object v0, v7, Lcom/personal/clock/ClockView;->dayCode:Ljava/lang/Integer;

    .line 379
    iget-object v0, v7, Lcom/personal/clock/ClockView;->pulses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x28

    const/4 v10, 0x0

    if-le v0, v1, :cond_1

    iget-object v0, v7, Lcom/personal/clock/ClockView;->pulses:Ljava/util/List;

    iget-object v2, v7, Lcom/personal/clock/ClockView;->pulses:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v10, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 381
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 382
    .local v5, "nowWall":J
    iget-wide v0, v7, Lcom/personal/clock/ClockView;->lastPaletteCheck:J

    sub-long v0, v5, v0

    const-wide/16 v2, 0x7530

    cmp-long v0, v0, v2

    const/4 v3, 0x1

    if-gtz v0, :cond_3

    iget-object v0, v7, Lcom/personal/clock/ClockView;->appliedPalette:Lcom/personal/clock/Palette;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move v9, v3

    move-wide v3, v5

    goto/16 :goto_8

    .line 383
    :cond_3
    :goto_1
    iget-object v4, v7, Lcom/personal/clock/ClockView;->latitude:Ljava/lang/Double;

    .line 384
    .local v4, "latitudeValue":Ljava/lang/Double;
    iget-object v1, v7, Lcom/personal/clock/ClockView;->longitude:Ljava/lang/Double;

    .line 385
    .local v1, "longitudeValue":Ljava/lang/Double;
    if-eqz v4, :cond_4

    if-eqz v1, :cond_4

    .line 386
    sget-object v13, Lcom/personal/clock/Solar;->INSTANCE:Lcom/personal/clock/Solar;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v14

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    move-wide/from16 v18, v5

    invoke-virtual/range {v13 .. v19}, Lcom/personal/clock/Solar;->sunTimes(DDJ)Lcom/personal/clock/Solar$SunTimes;

    move-result-object v0

    goto :goto_2

    .line 388
    :cond_4
    move-object v0, v9

    .line 385
    :goto_2
    move-object/from16 v20, v0

    .line 390
    .local v20, "sunTimes":Lcom/personal/clock/Solar$SunTimes;
    if-eqz v20, :cond_5

    invoke-virtual/range {v20 .. v20}, Lcom/personal/clock/Solar$SunTimes;->getSunriseUtcMillis()Ljava/lang/Long;

    move-result-object v0

    goto :goto_3

    :cond_5
    move-object v0, v9

    :goto_3
    move-object/from16 v21, v0

    .line 391
    .local v21, "sunrise":Ljava/lang/Long;
    if-eqz v20, :cond_6

    invoke-virtual/range {v20 .. v20}, Lcom/personal/clock/Solar$SunTimes;->getSunsetUtcMillis()Ljava/lang/Long;

    move-result-object v0

    goto :goto_4

    :cond_6
    move-object v0, v9

    :goto_4
    move-object/from16 v22, v0

    .line 393
    .local v22, "sunset":Ljava/lang/Long;
    if-eqz v21, :cond_7

    if-eqz v22, :cond_7

    .line 394
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    move-object/from16 v0, p0

    move-object/from16 v23, v1

    .end local v1    # "longitudeValue":Ljava/lang/Double;
    .local v23, "longitudeValue":Ljava/lang/Double;
    move-wide v1, v5

    move v9, v3

    move-object/from16 v24, v4

    .end local v4    # "latitudeValue":Ljava/lang/Double;
    .local v24, "latitudeValue":Ljava/lang/Double;
    move-wide v3, v13

    move-wide v13, v5

    .end local v5    # "nowWall":J
    .local v13, "nowWall":J
    move-wide v5, v15

    invoke-direct/range {v0 .. v6}, Lcom/personal/clock/ClockView;->paletteFromSunTimes(JJJ)Lcom/personal/clock/Palette;

    move-result-object v0

    move-wide v3, v13

    goto :goto_6

    .line 393
    .end local v13    # "nowWall":J
    .end local v23    # "longitudeValue":Ljava/lang/Double;
    .end local v24    # "latitudeValue":Ljava/lang/Double;
    .restart local v1    # "longitudeValue":Ljava/lang/Double;
    .restart local v4    # "latitudeValue":Ljava/lang/Double;
    .restart local v5    # "nowWall":J
    :cond_7
    move-object/from16 v23, v1

    move v9, v3

    move-object/from16 v24, v4

    move-wide v13, v5

    .line 396
    .end local v1    # "longitudeValue":Ljava/lang/Double;
    .end local v4    # "latitudeValue":Ljava/lang/Double;
    .end local v5    # "nowWall":J
    .restart local v13    # "nowWall":J
    .restart local v23    # "longitudeValue":Ljava/lang/Double;
    .restart local v24    # "latitudeValue":Ljava/lang/Double;
    if-eqz v24, :cond_8

    if-eqz v23, :cond_8

    .line 397
    sget-object v0, Lcom/personal/clock/Solar;->INSTANCE:Lcom/personal/clock/Solar;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    move-wide v3, v13

    .end local v13    # "nowWall":J
    .local v3, "nowWall":J
    move-object v13, v0

    move-wide v14, v1

    move-wide/from16 v18, v3

    invoke-virtual/range {v13 .. v19}, Lcom/personal/clock/Solar;->elevationDegrees(DDJ)D

    move-result-wide v0

    goto :goto_5

    .line 396
    .end local v3    # "nowWall":J
    .restart local v13    # "nowWall":J
    :cond_8
    move-wide v3, v13

    .line 399
    .end local v13    # "nowWall":J
    .restart local v3    # "nowWall":J
    invoke-virtual {v8}, Ljava/time/LocalTime;->getHour()I

    move-result v0

    add-int/lit8 v0, v0, -0x6

    int-to-double v0, v0

    const-wide/high16 v5, 0x4028000000000000L    # 12.0

    div-double/2addr v0, v5

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v5, 0x404e000000000000L    # 60.0

    mul-double/2addr v0, v5

    .line 396
    :goto_5
    nop

    .line 401
    .local v0, "elevation":D
    sget-object v2, Lcom/personal/clock/Palette;->Companion:Lcom/personal/clock/Palette$Companion;

    invoke-virtual {v2, v0, v1}, Lcom/personal/clock/Palette$Companion;->fromSolarElevation(D)Lcom/personal/clock/Palette;

    move-result-object v2

    move-object v0, v2

    .line 393
    .end local v0    # "elevation":D
    :goto_6
    iput-object v0, v7, Lcom/personal/clock/ClockView;->palette:Lcom/personal/clock/Palette;

    .line 404
    if-eqz v21, :cond_9

    if-eqz v22, :cond_9

    .line 405
    const-string v0, "HH:mm"

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    .line 406
    .local v0, "formatter":Ljava/time/format/DateTimeFormatter;
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    .line 407
    .local v1, "zone":Ljava/time/ZoneId;
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v2

    check-cast v2, Ljava/time/temporal/TemporalAccessor;

    invoke-virtual {v0, v2}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "format(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v7, Lcom/personal/clock/ClockView;->sunriseText:Ljava/lang/String;

    .line 408
    invoke-virtual/range {v22 .. v22}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v2

    check-cast v2, Ljava/time/temporal/TemporalAccessor;

    invoke-virtual {v0, v2}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v7, Lcom/personal/clock/ClockView;->sunsetText:Ljava/lang/String;

    .line 409
    iput-boolean v9, v7, Lcom/personal/clock/ClockView;->hasSunTimes:Z

    .end local v0    # "formatter":Ljava/time/format/DateTimeFormatter;
    .end local v1    # "zone":Ljava/time/ZoneId;
    goto :goto_7

    .line 411
    :cond_9
    iput-boolean v10, v7, Lcom/personal/clock/ClockView;->hasSunTimes:Z

    .line 414
    :goto_7
    iput-wide v3, v7, Lcom/personal/clock/ClockView;->lastPaletteCheck:J

    .line 416
    .end local v20    # "sunTimes":Lcom/personal/clock/Solar$SunTimes;
    .end local v21    # "sunrise":Ljava/lang/Long;
    .end local v22    # "sunset":Ljava/lang/Long;
    .end local v23    # "longitudeValue":Ljava/lang/Double;
    .end local v24    # "latitudeValue":Ljava/lang/Double;
    :goto_8
    const/4 v0, 0x0

    invoke-static {v7, v10, v9, v0}, Lcom/personal/clock/ClockView;->applyPalette$default(Lcom/personal/clock/ClockView;ZILjava/lang/Object;)V

    .line 417
    return-void
.end method

.method private final weatherDescription(Ljava/lang/Integer;)Ljava/lang/String;
    .locals 6
    .param p1, "code"    # Ljava/lang/Integer;

    .line 1042
    nop

    .line 1043
    if-nez p1, :cond_0

    const-string v0, "\u043d\u0435\u0442 \u0434\u0430\u043d\u043d\u044b\u0445"

    goto/16 :goto_4

    .line 1044
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u042f\u0441\u043d\u043e"

    goto/16 :goto_4

    .line 1045
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    const-string v0, "\u041c\u0430\u043b\u043e\u043e\u0431\u043b\u0430\u0447\u043d\u043e"

    goto/16 :goto_4

    .line 1046
    :cond_2
    const/4 v0, 0x2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v0, :cond_3

    const-string v0, "\u041f\u0435\u0440\u0435\u043c\u0435\u043d\u043d\u043e"

    goto/16 :goto_4

    .line 1047
    :cond_3
    const/4 v0, 0x3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v0, :cond_4

    const-string v0, "\u041e\u0431\u043b\u0430\u0447\u043d\u043e"

    goto/16 :goto_4

    .line 1048
    :cond_4
    const/16 v0, 0x2d

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x0

    if-ne v2, v0, :cond_5

    :goto_0
    move v0, v1

    goto :goto_1

    :cond_5
    const/16 v0, 0x30

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v0, :cond_6

    goto :goto_0

    :cond_6
    move v0, v3

    :goto_1
    if-eqz v0, :cond_7

    const-string v0, "\u0422\u0443\u043c\u0430\u043d"

    goto/16 :goto_4

    .line 1049
    :cond_7
    new-instance v0, Lkotlin/ranges/IntRange;

    const/16 v2, 0x33

    const/16 v4, 0x39

    invoke-direct {v0, v2, v4}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "\u041c\u043e\u0440\u043e\u0441\u044c"

    goto/16 :goto_4

    .line 1050
    :cond_8
    new-instance v0, Lkotlin/ranges/IntRange;

    const/16 v2, 0x3d

    const/16 v4, 0x43

    invoke-direct {v0, v2, v4}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "\u0414\u043e\u0436\u0434\u044c"

    goto :goto_4

    .line 1051
    :cond_9
    new-instance v0, Lkotlin/ranges/IntRange;

    const/16 v2, 0x47

    const/16 v4, 0x4d

    invoke-direct {v0, v2, v4}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v0

    const-string v2, "\u0421\u043d\u0435\u0433"

    if-eqz v0, :cond_a

    move-object v0, v2

    goto :goto_4

    .line 1052
    :cond_a
    new-instance v0, Lkotlin/ranges/IntRange;

    const/16 v4, 0x50

    const/16 v5, 0x52

    invoke-direct {v0, v4, v5}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "\u041b\u0438\u0432\u0435\u043d\u044c"

    goto :goto_4

    .line 1053
    :cond_b
    const/16 v0, 0x55

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v0, :cond_c

    :goto_2
    goto :goto_3

    :cond_c
    const/16 v0, 0x56

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v0, :cond_d

    goto :goto_2

    :cond_d
    move v1, v3

    :goto_3
    if-eqz v1, :cond_e

    move-object v0, v2

    goto :goto_4

    .line 1054
    :cond_e
    new-instance v0, Lkotlin/ranges/IntRange;

    const/16 v1, 0x5f

    const/16 v2, 0x63

    invoke-direct {v0, v1, v2}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "\u0413\u0440\u043e\u0437\u0430"

    goto :goto_4

    .line 1055
    :cond_f
    const-string v0, "\u2014"

    .line 1056
    :goto_4
    return-object v0
.end method

.method private final withAlpha(II)I
    .locals 4
    .param p1, "color"    # I
    .param p2, "alpha"    # I

    .line 1175
    const/4 v0, 0x0

    const/16 v1, 0xff

    invoke-static {p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 1176
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    .line 1177
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    .line 1178
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    .line 1174
    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    .line 1179
    return v0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 2

    .line 340
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 341
    iget-object v0, p0, Lcom/personal/clock/ClockView;->choreographer:Landroid/view/Choreographer;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->frameCallback:Lcom/personal/clock/ClockView$frameCallback$1;

    check-cast v1, Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 342
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 345
    iget-object v0, p0, Lcom/personal/clock/ClockView;->choreographer:Landroid/view/Choreographer;

    iget-object v1, p0, Lcom/personal/clock/ClockView;->frameCallback:Lcom/personal/clock/ClockView$frameCallback$1;

    check-cast v1, Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 346
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 347
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 547
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 549
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/personal/clock/ClockView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/personal/clock/ClockView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/personal/clock/ClockView;->backgroundPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 550
    iget v0, p0, Lcom/personal/clock/ClockView;->centerX:F

    iget v1, p0, Lcom/personal/clock/ClockView;->centerY:F

    iget v2, p0, Lcom/personal/clock/ClockView;->radius:F

    iget-object v3, p0, Lcom/personal/clock/ClockView;->outerRingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 551
    iget v0, p0, Lcom/personal/clock/ClockView;->centerX:F

    iget v1, p0, Lcom/personal/clock/ClockView;->centerY:F

    iget v2, p0, Lcom/personal/clock/ClockView;->radius:F

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/personal/clock/ClockView;->innerRingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 553
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->drawTicks(Landroid/graphics/Canvas;)V

    .line 554
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->drawBaseGlows(Landroid/graphics/Canvas;)V

    .line 555
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->drawNumbers(Landroid/graphics/Canvas;)V

    .line 556
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->drawDayCode(Landroid/graphics/Canvas;)V

    .line 558
    iget v6, p0, Lcom/personal/clock/ClockView;->hourAngle:F

    iget v0, p0, Lcom/personal/clock/ClockView;->radius:F

    const v1, 0x3f47ae14    # 0.78f

    mul-float v7, v0, v1

    iget v0, p0, Lcom/personal/clock/ClockView;->radius:F

    const v1, 0x3e23d70a    # 0.16f

    mul-float v8, v0, v1

    iget-object v9, p0, Lcom/personal/clock/ClockView;->hourHandPaint:Landroid/graphics/Paint;

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v9}, Lcom/personal/clock/ClockView;->drawHand(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 559
    iget v2, p0, Lcom/personal/clock/ClockView;->minuteAngle:F

    iget v0, p0, Lcom/personal/clock/ClockView;->radius:F

    const v1, 0x3f666666    # 0.9f

    mul-float v3, v0, v1

    iget v0, p0, Lcom/personal/clock/ClockView;->radius:F

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v4, v0, v1

    iget-object v5, p0, Lcom/personal/clock/ClockView;->minuteHandPaint:Landroid/graphics/Paint;

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/personal/clock/ClockView;->drawHand(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 560
    iget v8, p0, Lcom/personal/clock/ClockView;->secondAngle:F

    iget v0, p0, Lcom/personal/clock/ClockView;->radius:F

    const v1, 0x3f75c28f    # 0.96f

    mul-float v9, v0, v1

    iget v0, p0, Lcom/personal/clock/ClockView;->radius:F

    const v1, 0x3e6147ae    # 0.22f

    mul-float v10, v0, v1

    iget-object v11, p0, Lcom/personal/clock/ClockView;->secondHandPaint:Landroid/graphics/Paint;

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v11}, Lcom/personal/clock/ClockView;->drawHand(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 562
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->drawPulses(Landroid/graphics/Canvas;)V

    .line 563
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->drawHandGlows(Landroid/graphics/Canvas;)V

    .line 564
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->drawHub(Landroid/graphics/Canvas;)V

    .line 565
    invoke-direct {p0, p1}, Lcom/personal/clock/ClockView;->drawOverlays(Landroid/graphics/Canvas;)V

    .line 566
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 350
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 351
    int-to-float v0, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/personal/clock/ClockView;->centerX:F

    .line 352
    int-to-float v0, p2

    div-float/2addr v0, v1

    iput v0, p0, Lcom/personal/clock/ClockView;->centerY:F

    .line 354
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    const/high16 v1, 0x429c0000    # 78.0f

    invoke-direct {p0, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/personal/clock/ClockView;->radius:F

    .line 355
    iget v0, p0, Lcom/personal/clock/ClockView;->radius:F

    const/high16 v1, 0x42700000    # 60.0f

    invoke-direct {p0, v1}, Lcom/personal/clock/ClockView;->dp(F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/personal/clock/ClockView;->radius:F

    .line 356
    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/personal/clock/ClockView;->applyPalette(Z)V

    .line 357
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 300
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 332
    :pswitch_0
    iput-boolean v2, p0, Lcom/personal/clock/ClockView;->gearPressed:Z

    .line 333
    iput-boolean v2, p0, Lcom/personal/clock/ClockView;->locationPressed:Z

    goto/16 :goto_0

    .line 312
    :pswitch_1
    iget-boolean v0, p0, Lcom/personal/clock/ClockView;->gearPressed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/personal/clock/ClockView;->gearHitRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_0

    iput-boolean v2, p0, Lcom/personal/clock/ClockView;->gearPressed:Z

    .line 313
    :cond_0
    iget-boolean v0, p0, Lcom/personal/clock/ClockView;->locationPressed:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/personal/clock/ClockView;->locationHitRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_5

    iput-boolean v2, p0, Lcom/personal/clock/ClockView;->locationPressed:Z

    goto :goto_0

    .line 316
    :pswitch_2
    iget-boolean v0, p0, Lcom/personal/clock/ClockView;->gearPressed:Z

    if-eqz v0, :cond_2

    .line 317
    iput-boolean v2, p0, Lcom/personal/clock/ClockView;->gearPressed:Z

    .line 318
    iget-object v0, p0, Lcom/personal/clock/ClockView;->gearHitRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 319
    iget-object v0, p0, Lcom/personal/clock/ClockView;->settingsClickListener:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 320
    :cond_1
    return v1

    .line 323
    :cond_2
    iget-boolean v0, p0, Lcom/personal/clock/ClockView;->locationPressed:Z

    if-eqz v0, :cond_5

    .line 324
    iput-boolean v2, p0, Lcom/personal/clock/ClockView;->locationPressed:Z

    .line 325
    iget-object v0, p0, Lcom/personal/clock/ClockView;->locationHitRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 326
    iget-object v0, p0, Lcom/personal/clock/ClockView;->locationRefreshClickListener:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 327
    :cond_3
    return v1

    .line 302
    :pswitch_3
    iget-object v0, p0, Lcom/personal/clock/ClockView;->gearHitRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 303
    iput-boolean v1, p0, Lcom/personal/clock/ClockView;->gearPressed:Z

    .line 304
    return v1

    .line 306
    :cond_4
    iget-object v0, p0, Lcom/personal/clock/ClockView;->locationHitRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 307
    iput-boolean v1, p0, Lcom/personal/clock/ClockView;->locationPressed:Z

    .line 308
    return v1

    .line 336
    :cond_5
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final setBirthDate(Ljava/time/LocalDate;)V
    .locals 0
    .param p1, "date"    # Ljava/time/LocalDate;

    .line 283
    iput-object p1, p0, Lcom/personal/clock/ClockView;->birthDate:Ljava/time/LocalDate;

    .line 284
    return-void
.end method

.method public final setLocation(DDLjava/lang/String;)V
    .locals 3
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D
    .param p5, "name"    # Ljava/lang/String;

    .line 267
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Lcom/personal/clock/ClockView;->latitude:Ljava/lang/Double;

    .line 268
    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Lcom/personal/clock/ClockView;->longitude:Ljava/lang/Double;

    .line 269
    if-eqz p5, :cond_1

    .line 1182
    move-object v0, p5

    .local v0, "it":Ljava/lang/String;
    const/4 v1, 0x0

    .line 269
    .local v1, "$i$a$-takeIf-ClockView$setLocation$1":I
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    .end local v0    # "it":Ljava/lang/String;
    .end local v1    # "$i$a$-takeIf-ClockView$setLocation$1":I
    if-eqz v2, :cond_0

    move-object v0, p5

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/personal/clock/ClockView;->formatCoordinates(DD)Ljava/lang/String;

    move-result-object v0

    :cond_2
    iput-object v0, p0, Lcom/personal/clock/ClockView;->locationText:Ljava/lang/String;

    .line 270
    return-void
.end method

.method public final setLocationRefreshing(Z)V
    .locals 0
    .param p1, "refreshing"    # Z

    .line 296
    iput-boolean p1, p0, Lcom/personal/clock/ClockView;->locationRefreshing:Z

    .line 297
    return-void
.end method

.method public final setLocationUnavailable()V
    .locals 1

    .line 278
    const-string v0, "\u041c\u0435\u0441\u0442\u043e\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    iput-object v0, p0, Lcom/personal/clock/ClockView;->locationText:Ljava/lang/String;

    .line 279
    return-void
.end method

.method public final setOnLocationRefreshClickListener(Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .param p1, "listener"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 291
    iput-object p1, p0, Lcom/personal/clock/ClockView;->locationRefreshClickListener:Lkotlin/jvm/functions/Function0;

    .line 292
    return-void
.end method

.method public final setOnSettingsClickListener(Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .param p1, "listener"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 287
    iput-object p1, p0, Lcom/personal/clock/ClockView;->settingsClickListener:Lkotlin/jvm/functions/Function0;

    .line 288
    return-void
.end method

.method public final setWeather(Ljava/lang/Float;Ljava/lang/Integer;)V
    .locals 0
    .param p1, "temperature"    # Ljava/lang/Float;
    .param p2, "weatherCode"    # Ljava/lang/Integer;

    .line 273
    iput-object p1, p0, Lcom/personal/clock/ClockView;->temperature:Ljava/lang/Float;

    .line 274
    iput-object p2, p0, Lcom/personal/clock/ClockView;->weatherCode:Ljava/lang/Integer;

    .line 275
    return-void
.end method
