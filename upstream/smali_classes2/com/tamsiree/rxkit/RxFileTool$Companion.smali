.class public final Lcom/tamsiree/rxkit/RxFileTool$Companion;
.super Ljava/lang/Object;
.source "RxFileTool.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/RxFileTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRxFileTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RxFileTool.kt\ncom/tamsiree/rxkit/RxFileTool$Companion\n+ 2 Strings.kt\nkotlin/text/StringsKt__StringsKt\n+ 3 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,2264:1\n45#2:2265\n17#2,22:2266\n37#3,2:2288\n37#3,2:2290\n*E\n*S KotlinDebug\n*F\n+ 1 RxFileTool.kt\ncom/tamsiree/rxkit/RxFileTool$Companion\n*L\n825#1:2265\n825#1,22:2266\n2112#1,2:2288\n2124#1,2:2290\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u008e\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u001a\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0012\n\u0002\u0008\u0017\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\"\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0006H\u0007J\u0018\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u00062\u0006\u0010!\u001a\u00020\u0006H\u0007J\u0012\u0010\"\u001a\u00020\r2\u0008\u0010#\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010\"\u001a\u00020\r2\u0008\u0010$\u001a\u0004\u0018\u00010\u0006H\u0007J\u0010\u0010%\u001a\u00020\r2\u0006\u0010&\u001a\u00020\'H\u0007J\u0010\u0010(\u001a\u00020\r2\u0006\u0010&\u001a\u00020\'H\u0007J\u001a\u0010)\u001a\u00020\r2\u0006\u0010&\u001a\u00020\'2\u0008\u0010*\u001a\u0004\u0018\u00010\u0006H\u0007J\u0010\u0010+\u001a\u00020\r2\u0006\u0010&\u001a\u00020\'H\u0007J\u0010\u0010,\u001a\u00020\r2\u0006\u0010&\u001a\u00020\'H\u0007J\u0010\u0010-\u001a\u00020\r2\u0006\u0010&\u001a\u00020\'H\u0007J%\u0010.\u001a\u00020\u001f2\u0016\u0010/\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010100\"\u0004\u0018\u000101H\u0007\u00a2\u0006\u0002\u00102J%\u00103\u001a\u00020\u001f2\u0016\u0010/\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010100\"\u0004\u0018\u000101H\u0007\u00a2\u0006\u0002\u00102J\u001c\u00104\u001a\u00020\r2\u0008\u00105\u001a\u0004\u0018\u00010\u00062\u0008\u00106\u001a\u0004\u0018\u00010\u0006H\u0007J\u001c\u00107\u001a\u00020\r2\u0008\u00108\u001a\u0004\u0018\u00010\u00102\u0008\u00109\u001a\u0004\u0018\u00010\u0010H\u0007J\u001c\u00107\u001a\u00020\r2\u0008\u0010:\u001a\u0004\u0018\u00010\u00062\u0008\u0010;\u001a\u0004\u0018\u00010\u0006H\u0007J\u001a\u0010<\u001a\u00020\u001f2\u0006\u0010=\u001a\u00020\u00102\u0008\u0010>\u001a\u0004\u0018\u00010\u0010H\u0007J$\u0010<\u001a\u00020\r2\u0008\u00105\u001a\u0004\u0018\u00010\u00102\u0008\u00106\u001a\u0004\u0018\u00010\u00102\u0006\u0010?\u001a\u00020\rH\u0007J\u001a\u0010<\u001a\u00020\u00152\u0006\u0010=\u001a\u00020@2\u0008\u0010>\u001a\u0004\u0018\u00010\u0010H\u0007J\u001c\u0010<\u001a\u00020\r2\u0008\u0010A\u001a\u0004\u0018\u00010\u00062\u0008\u0010B\u001a\u0004\u0018\u00010\u0006H\u0007J\u0018\u0010C\u001a\u00020\u001f2\u0006\u0010D\u001a\u00020\u00062\u0006\u0010E\u001a\u00020\u0006H\u0007J$\u0010F\u001a\u00020\r2\u0008\u00108\u001a\u0004\u0018\u00010\u00102\u0008\u00109\u001a\u0004\u0018\u00010\u00102\u0006\u0010G\u001a\u00020\rH\u0007J$\u0010F\u001a\u00020\r2\u0008\u0010:\u001a\u0004\u0018\u00010\u00062\u0008\u0010;\u001a\u0004\u0018\u00010\u00062\u0006\u0010G\u001a\u00020\rH\u0007J$\u0010H\u001a\u00020\r2\u0008\u00105\u001a\u0004\u0018\u00010\u00102\u0008\u00106\u001a\u0004\u0018\u00010\u00102\u0006\u0010G\u001a\u00020\rH\u0007J$\u0010H\u001a\u00020\r2\u0008\u0010A\u001a\u0004\u0018\u00010\u00062\u0008\u0010B\u001a\u0004\u0018\u00010\u00062\u0006\u0010G\u001a\u00020\rH\u0007J\u0012\u0010I\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010I\u001a\u00020\r2\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010L\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010L\u001a\u00020\r2\u0008\u0010$\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010M\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010M\u001a\u00020\r2\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010N\u001a\u00020\r2\u0008\u0010O\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010P\u001a\u00020\r2\u0008\u0010#\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010P\u001a\u00020\r2\u0008\u0010$\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010Q\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010Q\u001a\u00020\r2\u0008\u0010A\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010R\u001a\u00020\r2\u0008\u0010#\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010R\u001a\u00020\r2\u0008\u0010$\u001a\u0004\u0018\u00010\u0006H\u0007J*\u0010S\u001a\u00020\u001f2\u0006\u0010&\u001a\u00020\'2\u0006\u0010O\u001a\u00020\u00062\u0008\u0010T\u001a\u0004\u0018\u00010\u00062\u0006\u0010U\u001a\u00020\u0006H\u0007J\u0012\u0010V\u001a\u00020\u00062\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010W\u001a\u00020\r2\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0010\u0010X\u001a\u00020\u00102\u0006\u0010&\u001a\u00020\'H\u0007J;\u0010Y\u001a\u0004\u0018\u00010\u00062\u0006\u0010&\u001a\u00020\'2\u0008\u0010Z\u001a\u0004\u0018\u00010[2\u0008\u0010\\\u001a\u0004\u0018\u00010\u00062\u000e\u0010]\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u000100H\u0007\u00a2\u0006\u0002\u0010^J\u0014\u0010_\u001a\u0004\u0018\u00010\u00062\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0010\u0010_\u001a\u00020\u00062\u0006\u0010K\u001a\u00020\u0006H\u0007J\u0012\u0010`\u001a\u00020\u00152\u0008\u0010O\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010a\u001a\u0004\u0018\u00010\u00062\u0006\u0010&\u001a\u00020\'H\u0007J\u0012\u0010b\u001a\u0004\u0018\u00010\u00062\u0006\u0010&\u001a\u00020\'H\u0007J\u0012\u0010c\u001a\u00020\u00152\u0008\u0010O\u001a\u0004\u0018\u00010\u0006H\u0007J\u0014\u0010d\u001a\u0004\u0018\u00010\u00102\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010e\u001a\u00020\u00062\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010e\u001a\u00020\u00062\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0014\u0010f\u001a\u0004\u0018\u00010\u00062\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0010\u0010f\u001a\u00020\u00062\u0006\u0010K\u001a\u00020\u0006H\u0007J\u001c\u0010g\u001a\u00020h2\u0008\u0010O\u001a\u0004\u0018\u00010\u00062\u0008\u0010i\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010j\u001a\u00020\u00042\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010j\u001a\u00020\u00042\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010k\u001a\u00020\u00062\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010k\u001a\u00020\u00062\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0014\u0010l\u001a\u0004\u0018\u00010\u00062\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0010\u0010l\u001a\u00020\u00062\u0006\u0010K\u001a\u00020\u0006H\u0007J\u0014\u0010m\u001a\u0004\u0018\u00010\u00062\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0010\u0010m\u001a\u00020\u00062\u0006\u0010K\u001a\u00020\u0006H\u0007J\u001c\u0010n\u001a\u00020\u00102\u0008\u0010&\u001a\u0004\u0018\u00010o2\u0008\u0010Z\u001a\u0004\u0018\u00010[H\u0007J\u0012\u0010p\u001a\u00020\u00062\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010p\u001a\u00020\u00062\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010q\u001a\u00020\u00062\u0008\u0010O\u001a\u0004\u0018\u00010\u0006H\u0007J\u001e\u0010r\u001a\u0004\u0018\u00010[2\u0008\u0010&\u001a\u0004\u0018\u00010\'2\u0008\u0010s\u001a\u0004\u0018\u00010\u0010H\u0007J*\u0010t\u001a\u00020\u00062\u0008\u0010&\u001a\u0004\u0018\u00010\'2\u0008\u0010J\u001a\u0004\u0018\u00010\u00102\u000c\u0010u\u001a\u0008\u0012\u0004\u0012\u00020\u00100vH\u0007J\u001a\u0010w\u001a\u0004\u0018\u00010\u00062\u0006\u0010&\u001a\u00020\'2\u0006\u0010Z\u001a\u00020[H\u0007J\u001c\u0010x\u001a\u0004\u0018\u00010[2\u0006\u0010y\u001a\u00020\'2\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010z\u001a\u00020\r2\u0008\u0010O\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010{\u001a\u00020\r2\u0008\u0010O\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010|\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010|\u001a\u00020\r2\u0008\u0010$\u001a\u0004\u0018\u00010\u0006H\u0007J\u0010\u0010}\u001a\u00020\r2\u0006\u0010Z\u001a\u00020[H\u0007J\u0010\u0010~\u001a\u00020\r2\u0006\u0010Z\u001a\u00020[H\u0007J\u0012\u0010\u007f\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u0010\u007f\u001a\u00020\r2\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0013\u0010\u0080\u0001\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0013\u0010\u0080\u0001\u001a\u00020\r2\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J\u0011\u0010\u0081\u0001\u001a\u00020\r2\u0006\u0010Z\u001a\u00020[H\u0007J\u0011\u0010\u0082\u0001\u001a\u00020\r2\u0006\u0010Z\u001a\u00020[H\u0007J\u001b\u0010\u0083\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010#\u001a\u0004\u0018\u00010\u0010H\u0007J$\u0010\u0083\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010#\u001a\u0004\u0018\u00010\u00102\u0007\u0010\u0084\u0001\u001a\u00020\rH\u0007J\u001b\u0010\u0083\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010$\u001a\u0004\u0018\u00010\u0006H\u0007J$\u0010\u0083\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010$\u001a\u0004\u0018\u00010\u00062\u0007\u0010\u0084\u0001\u001a\u00020\rH\u0007J%\u0010\u0085\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010#\u001a\u0004\u0018\u00010\u00102\u0008\u0010\u0086\u0001\u001a\u00030\u0087\u0001H\u0007J.\u0010\u0085\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010#\u001a\u0004\u0018\u00010\u00102\u0008\u0010\u0086\u0001\u001a\u00030\u0087\u00012\u0007\u0010\u0084\u0001\u001a\u00020\rH\u0007J#\u0010\u0085\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010#\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u001d\u001a\u00020\u0006H\u0007J,\u0010\u0085\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010#\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u001d\u001a\u00020\u00062\u0007\u0010\u0084\u0001\u001a\u00020\rH\u0007J%\u0010\u0085\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010$\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0086\u0001\u001a\u00030\u0087\u0001H\u0007J.\u0010\u0085\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010$\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0086\u0001\u001a\u00030\u0087\u00012\u0007\u0010\u0084\u0001\u001a\u00020\rH\u0007J#\u0010\u0085\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010$\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u001d\u001a\u00020\u0006H\u0007J,\u0010\u0085\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010$\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u001d\u001a\u00020\u00062\u0007\u0010\u0084\u0001\u001a\u00020\rH\u0007J/\u0010\u0088\u0001\u001a\u00020\u001f2\u0008\u0010&\u001a\u0004\u0018\u00010\'2\t\u0010\u0089\u0001\u001a\u0004\u0018\u00010\u00102\u000f\u0010\u008a\u0001\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00100vH\u0007J\u001d\u0010\u008b\u0001\u001a\u00020\r2\u0008\u00108\u001a\u0004\u0018\u00010\u00102\u0008\u00109\u001a\u0004\u0018\u00010\u0010H\u0007J\u001d\u0010\u008b\u0001\u001a\u00020\r2\u0008\u0010:\u001a\u0004\u0018\u00010\u00062\u0008\u0010;\u001a\u0004\u0018\u00010\u0006H\u0007J\u001d\u0010\u008c\u0001\u001a\u00020\r2\u0008\u00105\u001a\u0004\u0018\u00010\u00102\u0008\u00106\u001a\u0004\u0018\u00010\u0010H\u0007J\u001d\u0010\u008c\u0001\u001a\u00020\r2\u0008\u0010A\u001a\u0004\u0018\u00010\u00062\u0008\u0010B\u001a\u0004\u0018\u00010\u0006H\u0007J\u0016\u0010\u008d\u0001\u001a\u0005\u0018\u00010\u008e\u00012\u0008\u0010J\u001a\u0004\u0018\u00010\u0010H\u0007J\u0016\u0010\u008d\u0001\u001a\u0005\u0018\u00010\u008e\u00012\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J8\u0010\u008f\u0001\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010v2\u0008\u0010J\u001a\u0004\u0018\u00010\u00102\u0007\u0010\u0090\u0001\u001a\u00020\u00042\u0007\u0010\u0091\u0001\u001a\u00020\u00042\t\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u0006H\u0007J&\u0010\u008f\u0001\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010v2\u0008\u0010J\u001a\u0004\u0018\u00010\u00102\t\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u0006H\u0007J8\u0010\u008f\u0001\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010v2\u0008\u0010K\u001a\u0004\u0018\u00010\u00062\u0007\u0010\u0090\u0001\u001a\u00020\u00042\u0007\u0010\u0091\u0001\u001a\u00020\u00042\t\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u0006H\u0007J&\u0010\u008f\u0001\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010v2\u0008\u0010K\u001a\u0004\u0018\u00010\u00062\t\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u0006H\u0007J \u0010\u0093\u0001\u001a\u0004\u0018\u00010\u00062\u0008\u0010J\u001a\u0004\u0018\u00010\u00102\t\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u0006H\u0007J \u0010\u0093\u0001\u001a\u0004\u0018\u00010\u00062\u0008\u0010K\u001a\u0004\u0018\u00010\u00062\t\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u0006H\u0007J\u0012\u0010\u0094\u0001\u001a\u00020\u001f2\u0007\u0010\u0095\u0001\u001a\u00020\u0006H\u0007J\u001f\u0010\u0096\u0001\u001a\u00020\r2\t\u0010\u0097\u0001\u001a\u0004\u0018\u00010\u00062\t\u0010\u0098\u0001\u001a\u0004\u0018\u00010\u0006H\u0007J\u001c\u0010\u0099\u0001\u001a\u00020\u001f2\u0007\u0010\u009a\u0001\u001a\u00020@2\u0008\u0010K\u001a\u0004\u0018\u00010\u0006H\u0007J/\u0010\u009b\u0001\u001a\u00020\u001f2\u0008\u0010O\u001a\u0004\u0018\u00010\u00062\t\u0010\u009c\u0001\u001a\u0004\u0018\u00010\u00062\t\u0010\u009d\u0001\u001a\u0004\u0018\u00010\rH\u0007\u00a2\u0006\u0003\u0010\u009e\u0001J\t\u0010\u009f\u0001\u001a\u00020\rH\u0007J$\u0010\u00a0\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010#\u001a\u0004\u0018\u00010\u00102\u0007\u0010\u0095\u0001\u001a\u00020\u0006H\u0007J$\u0010\u00a0\u0001\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010v2\u0008\u0010$\u001a\u0004\u0018\u00010\u00062\u0007\u0010\u0095\u0001\u001a\u00020\u0006H\u0007J\u001e\u0010\u00a1\u0001\u001a\u00020\u001f2\u0008\u0010K\u001a\u0004\u0018\u00010\u00062\t\u0010\u009c\u0001\u001a\u0004\u0018\u00010\u0006H\u0007J\'\u0010\u00a2\u0001\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u00102\t\u0010\u00a3\u0001\u001a\u0004\u0018\u00010@2\u0007\u0010\u009d\u0001\u001a\u00020\rH\u0007J\'\u0010\u00a2\u0001\u001a\u00020\r2\u0008\u0010K\u001a\u0004\u0018\u00010\u00062\t\u0010\u00a3\u0001\u001a\u0004\u0018\u00010@2\u0007\u0010\u009d\u0001\u001a\u00020\rH\u0007J\'\u0010\u00a4\u0001\u001a\u00020\r2\u0008\u0010J\u001a\u0004\u0018\u00010\u00102\t\u0010\u009c\u0001\u001a\u0004\u0018\u00010\u00062\u0007\u0010\u009d\u0001\u001a\u00020\rH\u0007J\'\u0010\u00a4\u0001\u001a\u00020\r2\u0008\u0010K\u001a\u0004\u0018\u00010\u00062\t\u0010\u009c\u0001\u001a\u0004\u0018\u00010\u00062\u0007\u0010\u009d\u0001\u001a\u00020\rH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0007\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u00068G\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u000c\u001a\u00020\r8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\u000eR\u001c\u0010\u000f\u001a\u0004\u0018\u00010\u00108FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0011\u0010\u0002\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0014\u001a\u00020\u00158G\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\u0018\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\t\u00a8\u0006\u00a5\u0001"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxFileTool$Companion;",
        "",
        "()V",
        "BUFSIZE",
        "",
        "TAG",
        "",
        "dataPath",
        "getDataPath",
        "()Ljava/lang/String;",
        "freeSpace",
        "getFreeSpace",
        "isSDCardEnable",
        "",
        "()Z",
        "rootPath",
        "Ljava/io/File;",
        "rootPath$annotations",
        "getRootPath",
        "()Ljava/io/File;",
        "sDCardAvailaleSize",
        "",
        "getSDCardAvailaleSize",
        "()J",
        "sDCardPath",
        "getSDCardPath",
        "GetAllFileName",
        "Ljava/util/Vector;",
        "fileAbsolutePath",
        "suffix",
        "Text2File",
        "",
        "strFilePath",
        "strBuffer",
        "cleanCustomCache",
        "dir",
        "dirPath",
        "cleanExternalCache",
        "context",
        "Landroid/content/Context;",
        "cleanInternalCache",
        "cleanInternalDbByName",
        "dbName",
        "cleanInternalDbs",
        "cleanInternalFiles",
        "cleanInternalSP",
        "closeIO",
        "closeables",
        "",
        "Ljava/io/Closeable;",
        "([Ljava/io/Closeable;)V",
        "closeIOQuietly",
        "copy",
        "srcFile",
        "destFile",
        "copyDir",
        "srcDir",
        "destDir",
        "srcDirPath",
        "destDirPath",
        "copyFile",
        "from",
        "to",
        "isCopy",
        "Ljava/io/InputStream;",
        "srcFilePath",
        "destFilePath",
        "copyFolder",
        "oldPath",
        "newPath",
        "copyOrMoveDir",
        "isMove",
        "copyOrMoveFile",
        "createFileByDeleteOldFile",
        "file",
        "filePath",
        "createOrExistsDir",
        "createOrExistsFile",
        "delAllFile",
        "path",
        "deleteDir",
        "deleteFile",
        "deleteFilesInDir",
        "exportDb2Sdcard",
        "realDBName",
        "exportDBName",
        "file2Base64",
        "fileExists",
        "getCacheFolder",
        "getDataColumn",
        "uri",
        "Landroid/net/Uri;",
        "selection",
        "selectionArgs",
        "(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;",
        "getDirName",
        "getDirSize",
        "getDiskCacheDir",
        "getDiskFileDir",
        "getFileAllSize",
        "getFileByPath",
        "getFileCharsetSimple",
        "getFileExtension",
        "getFileIntent",
        "Landroid/content/Intent;",
        "mimeType",
        "getFileLines",
        "getFileMD5",
        "getFileName",
        "getFileNameNoExtension",
        "getFilePhotoFromUri",
        "Landroid/app/Activity;",
        "getFileSize",
        "getFileUTF8",
        "getImageContentUri",
        "imageFile",
        "getNativeM3u",
        "pathList",
        "",
        "getPathFromUri",
        "getUriForFile",
        "mContext",
        "initDirectory",
        "initFile",
        "isDir",
        "isDownloadsDocument",
        "isExternalStorageDocument",
        "isFile",
        "isFileExists",
        "isGooglePhotosUri",
        "isMediaDocument",
        "listFilesInDir",
        "isRecursive",
        "listFilesInDirWithFilter",
        "filter",
        "Ljava/io/FilenameFilter;",
        "mergeFiles",
        "outFile",
        "files",
        "moveDir",
        "moveFile",
        "readFile2Bytes",
        "",
        "readFile2List",
        "st",
        "end",
        "charsetName",
        "readFile2String",
        "readFileByLines",
        "fileName",
        "renameFile",
        "resFilePath",
        "newFilePath",
        "saveFile",
        "inputStream",
        "saveFileUTF8",
        "content",
        "append",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V",
        "sdCardIsAvailable",
        "searchFileInDir",
        "write",
        "writeFileFromIS",
        "is",
        "writeFileFromString",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;-><init>()V

    return-void
.end method

.method public static synthetic rootPath$annotations()V
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method


# virtual methods
.method public final GetAllFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Vector;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 817
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 818
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 819
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 820
    const-string v1, "subFile"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_9

    .line 822
    aget-object v4, p1, v3

    const-string v5, "subFile[iFileLength]"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_8

    .line 823
    aget-object v4, p1, v3

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 825
    const-string v5, "filename"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2265
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    .line 2267
    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    move v8, v2

    move v9, v8

    :goto_1
    if-gt v8, v6, :cond_5

    if-nez v9, :cond_0

    move v10, v8

    goto :goto_2

    :cond_0
    move v10, v6

    .line 2272
    :goto_2
    invoke-interface {v5, v10}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    const/16 v11, 0x20

    if-gt v10, v11, :cond_1

    move v10, v7

    goto :goto_3

    :cond_1
    move v10, v2

    :goto_3
    if-nez v9, :cond_3

    if-nez v10, :cond_2

    move v9, v7

    goto :goto_1

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    if-nez v10, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    :cond_5
    :goto_4
    add-int/lit8 v6, v6, 0x1

    .line 2287
    invoke-interface {v5, v8, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    .line 2265
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 825
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, "(this as java.lang.String).toLowerCase()"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_6

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_6
    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v5, p2, v2, v6, v7}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 826
    invoke-virtual {v0, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 825
    :cond_7
    new-instance p1, Lkotlin/TypeCastException;

    const-string p2, "null cannot be cast to non-null type java.lang.String"

    invoke-direct {p1, p2}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_9
    return-object v0
.end method

.method public final Text2File(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "strFilePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "strBuffer"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 67
    move-object v1, v0

    check-cast v1, Ljava/io/FileWriter;

    .line 70
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 72
    new-instance p1, Ljava/io/FileWriter;

    invoke-direct {p1, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 74
    :try_start_1
    invoke-virtual {p1, p2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 80
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileWriter;->flush()V

    .line 81
    invoke-virtual {p1}, Ljava/io/FileWriter;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 83
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    :catchall_0
    move-exception p2

    move-object v0, p1

    goto :goto_2

    :catch_1
    move-exception p2

    move-object v0, p1

    goto :goto_0

    :catchall_1
    move-exception p2

    goto :goto_2

    :catch_2
    move-exception p2

    .line 77
    :goto_0
    :try_start_3
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v0, :cond_0

    .line 80
    :try_start_4
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0}, Ljava/io/FileWriter;->flush()V

    .line 81
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :goto_1
    return-void

    :goto_2
    if-nez v0, :cond_1

    .line 80
    :try_start_5
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    invoke-virtual {v0}, Ljava/io/FileWriter;->flush()V

    .line 81
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 83
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 84
    :goto_3
    throw p2
.end method

.method public final cleanCustomCache(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 388
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final cleanCustomCache(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 377
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final cleanExternalCache(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 366
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isSDCardEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final cleanInternalCache(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 305
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final cleanInternalDbByName(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 342
    invoke-virtual {p1, p2}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final cleanInternalDbs(Landroid/content/Context;)Z
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 329
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "context.filesDir"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "databases"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final cleanInternalFiles(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 317
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final cleanInternalSP(Landroid/content/Context;)Z
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 354
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "context.filesDir"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "shared_prefs"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final varargs closeIO([Ljava/io/Closeable;)V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "closeables"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1917
    :try_start_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    if-eqz v2, :cond_0

    .line 1918
    invoke-interface {v2}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 1921
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method public final varargs closeIOQuietly([Ljava/io/Closeable;)V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "closeables"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2214
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    if-eqz v2, :cond_0

    .line 2217
    :try_start_0
    invoke-interface {v2}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    .line 397
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 398
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 p2, 0x400

    .line 399
    new-array p2, p2, [B

    .line 400
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 401
    :goto_0
    invoke-virtual {v1, p2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    iput v3, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 402
    iget v3, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p1, p2, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 404
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 405
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 406
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    return v0
.end method

.method public final copyDir(Ljava/io/File;Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1134
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveDir(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p1

    return p1
.end method

.method public final copyDir(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1122
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyDir(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final copyFile(Ljava/io/InputStream;Ljava/io/File;)J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "from"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 588
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/16 p2, 0x400

    .line 590
    :try_start_0
    new-array p2, p2, [B

    .line 591
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const-wide/16 v3, 0x0

    .line 592
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    iput v5, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v6, -0x1

    if-le v5, v6, :cond_0

    .line 593
    iget v5, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v0, p2, v1, v5}, Ljava/io/FileOutputStream;->write([BII)V

    .line 594
    iget v5, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    int-to-long v5, v5

    add-long/2addr v3, v5

    goto :goto_0

    .line 596
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 598
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-wide v3

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    throw p1
.end method

.method public final copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "from"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 570
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 573
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 575
    :try_start_0
    move-object p1, p0

    check-cast p1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    move-object p1, v0

    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyFile(Ljava/io/InputStream;Ljava/io/File;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 577
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    throw p1

    .line 571
    :cond_0
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The source file not exist: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Throwable;

    throw p2
.end method

.method public final copyFile(Ljava/io/File;Ljava/io/File;Z)Z
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1158
    move-object p3, p0

    check-cast p3, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveFile(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p1

    return p1
.end method

.method public final copyFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1146
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyFile(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p1

    return p1
.end method

.method public final copyFolder(Ljava/lang/String;Ljava/lang/String;)V
    .locals 13
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "oldPath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "newPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 422
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 423
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 424
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 425
    move-object v2, v1

    check-cast v2, Ljava/io/File;

    .line 426
    const-string v2, "file"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_4

    .line 427
    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v6, "File.separator"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x2

    invoke-static {p1, v5, v3, v6, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 428
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v7, v0, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    .line 430
    :cond_0
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v7, v0, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 432
    :goto_1
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "/"

    if-eqz v6, :cond_2

    .line 433
    :try_start_1
    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 434
    new-instance v8, Ljava/io/FileOutputStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 v9, 0x1400

    .line 435
    new-array v9, v9, [B

    .line 436
    new-instance v10, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v10}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 437
    :goto_2
    invoke-virtual {v6, v9}, Ljava/io/FileInputStream;->read([B)I

    move-result v11

    iput v11, v10, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v12, -0x1

    if-eq v11, v12, :cond_1

    .line 438
    iget v11, v10, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v8, v9, v3, v11}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_2

    .line 440
    :cond_1
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->flush()V

    .line 441
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 442
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V

    .line 444
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 445
    move-object v5, p0

    check-cast v5, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v0, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v7, v0, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v5, v6}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyFolder(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :catch_0
    :cond_4
    return-void
.end method

.method public final copyOrMoveDir(Ljava/io/File;Ljava/io/File;Z)Z
    .locals 8
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_9

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 1036
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1037
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1038
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v3, v1, v0, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 1042
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    .line 1046
    :cond_2
    move-object v1, p0

    check-cast v1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsDir(Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_3

    return v0

    .line 1049
    :cond_3
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    .line 1050
    array-length v1, p2

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_6

    aget-object v4, p2, v3

    .line 1051
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "file"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1052
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 1054
    invoke-virtual {p0, v4, v5, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveFile(Ljava/io/File;Ljava/io/File;Z)Z

    move-result v4

    if-nez v4, :cond_5

    return v0

    .line 1057
    :cond_4
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 1059
    invoke-virtual {p0, v4, v5, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveDir(Ljava/io/File;Ljava/io/File;Z)Z

    move-result v4

    if-nez v4, :cond_5

    return v0

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    if-eqz p3, :cond_8

    .line 1064
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteDir(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_1

    :cond_7
    return v0

    :cond_8
    :goto_1
    const/4 p1, 0x1

    return p1

    :cond_9
    :goto_2
    return v0
.end method

.method public final copyOrMoveDir(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1016
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveDir(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p1

    return p1
.end method

.method public final copyOrMoveFile(Ljava/io/File;Ljava/io/File;Z)Z
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-nez p2, :cond_0

    goto :goto_0

    .line 1094
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 1098
    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    .line 1102
    :cond_2
    move-object v1, p0

    check-cast v1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsDir(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 1106
    :cond_3
    :try_start_0
    move-object v1, p0

    check-cast v1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    .line 1105
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/InputStream;

    invoke-virtual {p0, p2, v1, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;Z)Z

    move-result p2

    if-eqz p2, :cond_5

    if-eqz p3, :cond_4

    move-object p2, p0

    check-cast p2, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    .line 1106
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFile(Ljava/io/File;)Z

    move-result p1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_5

    :cond_4
    const/4 p1, 0x1

    move v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1108
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :cond_5
    :goto_0
    return v0
.end method

.method public final copyOrMoveFile(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1077
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveFile(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p1

    return p1
.end method

.method public final createFileByDeleteOldFile(Ljava/io/File;)Z
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 992
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 996
    :cond_1
    move-object v1, p0

    check-cast v1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsDir(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 999
    :cond_2
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1001
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public final createFileByDeleteOldFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 977
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createFileByDeleteOldFile(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final createOrExistsDir(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-eqz p1, :cond_1

    .line 930
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result p1

    :goto_0
    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final createOrExistsDir(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 918
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsDir(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final createOrExistsFile(Ljava/io/File;)Z
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 956
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 957
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    return p1

    .line 959
    :cond_1
    move-object v1, p0

    check-cast v1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsDir(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 962
    :cond_2
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 964
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public final createOrExistsFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 941
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsFile(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final delAllFile(Ljava/lang/String;)Z
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 227
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 228
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 231
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 232
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const/4 p1, 0x1

    return p1

    .line 235
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 236
    const-string v2, "files"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, p1

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_3

    .line 237
    aget-object v4, p1, v3

    .line 238
    const-string v5, "exeFile"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 239
    move-object v5, p0

    check-cast v5, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->delAllFile(Ljava/lang/String;)Z

    goto :goto_1

    .line 241
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 244
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return v1
.end method

.method public final deleteDir(Ljava/io/File;)Z
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1232
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 p1, 0x1

    return p1

    .line 1236
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 1240
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 1241
    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v4, v1, v3

    .line 1242
    const-string v5, "file"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1243
    move-object v5, p0

    check-cast v5, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFile(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_4

    return v0

    .line 1246
    :cond_3
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1247
    move-object v5, p0

    check-cast v5, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteDir(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_4

    return v0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1252
    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    return p1
.end method

.method public final deleteDir(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1217
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteDir(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final deleteFile(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-eqz p1, :cond_1

    .line 1274
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final deleteFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1263
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFile(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final deleteFilesInDir(Ljava/io/File;)Z
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 271
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    return v2

    .line 275
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 279
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 280
    array-length v1, p1

    if-eqz v1, :cond_5

    .line 281
    array-length v1, p1

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_5

    aget-object v4, p1, v3

    .line 282
    const-string v5, "file"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 283
    move-object v5, p0

    check-cast v5, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFile(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_4

    return v0

    .line 286
    :cond_3
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 287
    move-object v5, p0

    check-cast v5, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteDir(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_4

    return v0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return v2
.end method

.method public final deleteFilesInDir(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 256
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final exportDb2Sdcard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "TAG"

    const-string v1, "context"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "path"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "exportDBName"

    invoke-static {p4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2246
    invoke-virtual {p1, p3}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const-string p3, "context.getDatabasePath(realDBName)"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/16 p3, 0x400

    .line 2247
    new-array p3, p3, [B

    .line 2249
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 2250
    new-instance p1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 2251
    new-instance p2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {p2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 2252
    :goto_0
    invoke-virtual {v1, p3}, Ljava/io/FileInputStream;->read([B)I

    move-result p4

    iput p4, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-lez p4, :cond_0

    .line 2253
    iget p4, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v2, 0x0

    invoke-virtual {p1, p3, v2, p4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 2255
    :cond_0
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 2256
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 2257
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 2258
    const-string p1, "mv success!"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 2260
    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final file2Base64(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    .line 2226
    check-cast v0, Ljava/io/FileInputStream;

    .line 2228
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    .line 2230
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const p1, 0x19000

    .line 2231
    new-array p1, p1, [B

    .line 2233
    :goto_0
    invoke-virtual {v2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 2234
    invoke-virtual {v0, p1, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 2236
    :cond_0
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 2238
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 2240
    :goto_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-static {p1, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Base64.encodeToString(bo\u2026eArray(), Base64.DEFAULT)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final fileExists(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 217
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 218
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    return p1
.end method

.method public final getCacheFolder(Landroid/content/Context;)Ljava/io/File;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "IMAGECACHE"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 144
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 145
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    :cond_0
    return-object v0
.end method

.method public final getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 2189
    move-object v0, v1

    check-cast v0, Landroid/database/Cursor;

    const/4 v0, 0x1

    .line 2191
    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v8, "_data"

    aput-object v8, v4, v0

    .line 2193
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    if-nez p2, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    const/4 v7, 0x0

    move-object v3, p2

    move-object v5, p3

    move-object v6, p4

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_1

    .line 2194
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 2195
    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p2

    .line 2196
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2199
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object p2

    :catchall_0
    move-exception v0

    move-object p2, v0

    move-object v1, p1

    move-object p1, p2

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_2
    return-object v1

    :catchall_1
    move-exception v0

    move-object p1, v0

    :goto_0
    if-eqz v1, :cond_3

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_3
    throw p1
.end method

.method public final getDataPath()Ljava/lang/String;
    .locals 2

    .line 176
    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isSDCardEnable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 177
    const-string v0, "sdcard unable!"

    return-object v0

    .line 178
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "Environment.getDataDirectory()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Environment.getDataDirectory().path"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final getDirName(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1935
    :cond_0
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "file.path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDirName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getDirName(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "filePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1946
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->isNullString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 1949
    :cond_0
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v0, "File.separator"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 1950
    const-string p1, ""

    return-object p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "(this as java.lang.Strin\u2026ing(startIndex, endIndex)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getDirSize(Ljava/lang/String;)J
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 489
    new-instance v0, Landroid/os/StatFs;

    invoke-direct {v0, p1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 493
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v1

    .line 494
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocksLong()J

    move-result-wide v3

    mul-long/2addr v3, v1

    return-wide v3
.end method

.method public final getDiskCacheDir(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 674
    check-cast v0, Ljava/lang/String;

    .line 675
    const-string v0, "mounted"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/Environment;->isExternalStorageRemovable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 678
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v0, "context.cacheDir"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 676
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    const-string v0, "context.externalCacheDir!!"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getDiskFileDir(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 691
    check-cast v0, Ljava/lang/String;

    .line 692
    const-string v0, "mounted"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/Environment;->isExternalStorageRemovable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 695
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v0, "context.filesDir"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 693
    :cond_1
    :goto_0
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    const-string v0, "context.getExternalFiles\u2026nment.DIRECTORY_MOVIES)!!"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileAllSize(Ljava/lang/String;)J
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 507
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 508
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    const-wide/16 v1, 0x0

    if-eqz p1, :cond_2

    .line 509
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 510
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 512
    array-length v0, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    aget-object v4, p1, v3

    .line 513
    move-object v5, p0

    check-cast v5, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    const-string v5, "f"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileAllSize(Ljava/lang/String;)J

    move-result-wide v4

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-wide v1

    .line 517
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    :cond_2
    return-wide v1
.end method

.method public final getFileByPath(Ljava/lang/String;)Ljava/io/File;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 841
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->isNullString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public final getFileCharsetSimple(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    .line 1801
    move-object v1, v0

    check-cast v1, Ljava/io/InputStream;

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1803
    :try_start_0
    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v4, Ljava/io/InputStream;

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v3, Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1804
    :try_start_1
    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr p1, v0

    .line 1808
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array v0, v1, [Ljava/io/Closeable;

    check-cast v3, Ljava/io/Closeable;

    aput-object v3, v0, v2

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    move v2, p1

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v0, v3

    goto :goto_3

    :catch_0
    move-exception p1

    move-object v0, v3

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 1806
    :goto_0
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1808
    move-object p1, p0

    check-cast p1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array p1, v1, [Ljava/io/Closeable;

    check-cast v0, Ljava/io/Closeable;

    aput-object v0, p1, v2

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    :goto_1
    const p1, 0xefbb    # 8.5999E-41f

    if-eq v2, p1, :cond_2

    const p1, 0xfeff

    if-eq v2, p1, :cond_1

    const p1, 0xfffe

    if-eq v2, p1, :cond_0

    .line 1814
    const-string p1, "GBK"

    goto :goto_2

    .line 1812
    :cond_0
    const-string p1, "Unicode"

    goto :goto_2

    .line 1813
    :cond_1
    const-string p1, "UTF-16BE"

    goto :goto_2

    .line 1811
    :cond_2
    const-string p1, "UTF-8"

    :goto_2
    return-object p1

    .line 1808
    :goto_3
    move-object v3, p0

    check-cast v3, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array v1, v1, [Ljava/io/Closeable;

    check-cast v0, Ljava/io/Closeable;

    aput-object v0, v1, v2

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    throw p1
.end method

.method public final getFileCharsetSimple(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1789
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileCharsetSimple(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileExtension(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 2025
    :cond_0
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "file.path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "filePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2036
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->isNullString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 2039
    :cond_0
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/16 v2, 0x2e

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    .line 2040
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v3, "File.separator"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2

    if-lt v1, v0, :cond_1

    goto :goto_0

    .line 2043
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "(this as java.lang.String).substring(startIndex)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 2042
    :cond_2
    :goto_0
    const-string p1, ""

    return-object p1
.end method

.method public final getFileIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 661
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 662
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method public final getFileLines(Ljava/io/File;)I
    .locals 10
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    .line 1838
    move-object v1, v0

    check-cast v1, Ljava/io/InputStream;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1840
    :try_start_0
    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v4, Ljava/io/InputStream;

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v3, Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 p1, 0x400

    .line 1841
    :try_start_1
    new-array v0, p1, [B

    .line 1842
    new-instance v4, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v5, v2

    .line 1843
    :cond_0
    :try_start_2
    invoke-virtual {v3, v0, v1, p1}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    iput v6, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_2

    .line 1844
    iget v6, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    move v7, v1

    :goto_0
    if-ge v7, v6, :cond_0

    .line 1845
    aget-byte v8, v0, v7

    invoke-static {v8}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v8

    const/16 v9, 0xa

    invoke-static {v9}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/Byte;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v8, :cond_1

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1853
    :cond_2
    move-object p1, p0

    check-cast p1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array p1, v2, [Ljava/io/Closeable;

    check-cast v3, Ljava/io/Closeable;

    aput-object v3, p1, v1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return v5

    :catch_0
    move-exception p1

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v0, v3

    goto :goto_3

    :catch_1
    move-exception p1

    move v5, v2

    :goto_1
    move-object v0, v3

    goto :goto_2

    :catchall_1
    move-exception p1

    goto :goto_3

    :catch_2
    move-exception p1

    move v5, v2

    .line 1851
    :goto_2
    :try_start_3
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1853
    move-object p1, p0

    check-cast p1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array p1, v2, [Ljava/io/Closeable;

    check-cast v0, Ljava/io/Closeable;

    aput-object v0, p1, v1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return v5

    :goto_3
    move-object v3, p0

    check-cast v3, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array v2, v2, [Ljava/io/Closeable;

    check-cast v0, Ljava/io/Closeable;

    aput-object v0, v2, v1

    invoke-virtual {p0, v2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    throw p1
.end method

.method public final getFileLines(Ljava/lang/String;)I
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1826
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileLines(Ljava/io/File;)I

    move-result p1

    return p1
.end method

.method public final getFileMD5(Ljava/io/File;)Ljava/lang/String;
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-nez p1, :cond_0

    .line 1903
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5File2String(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileMD5(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1892
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileMD5(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileName(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1963
    :cond_0
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "file.path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "filePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1974
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->isNullString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1977
    :cond_0
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v0, "File.separator"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    :goto_0
    return-object p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 1978
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "(this as java.lang.String).substring(startIndex)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1991
    :cond_0
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "file.path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "filePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2002
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->isNullString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2005
    :cond_0
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/16 v2, 0x2e

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    .line 2006
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v3, "File.separator"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v1

    .line 2007
    const-string v2, "(this as java.lang.Strin\u2026ing(startIndex, endIndex)"

    const/4 v3, -0x1

    if-ne v1, v3, :cond_2

    if-ne v0, v3, :cond_1

    :goto_0
    return-object p1

    :cond_1
    const/4 v1, 0x0

    .line 2008
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_2
    if-eq v0, v3, :cond_4

    if-le v1, v0, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 2012
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 2011
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "(this as java.lang.String).substring(startIndex)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getFilePhotoFromUri(Landroid/app/Activity;Landroid/net/Uri;)Ljava/io/File;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 2099
    new-instance v0, Ljava/io/File;

    check-cast p1, Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/tamsiree/rxkit/RxPhotoTool;->getImageAbsolutePath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public final getFileSize(Ljava/io/File;)Ljava/lang/String;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1879
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFileExists(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1880
    const-string p1, ""

    return-object p1

    .line 1881
    :cond_0
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    if-nez p1, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->byte2FitSize(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileSize(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1866
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileSize(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFileUTF8(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    .line 643
    check-cast v0, Ljava/io/InputStream;

    .line 645
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/io/InputStream;

    .line 646
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result p1

    .line 647
    new-array p1, p1, [B

    .line 648
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    .line 649
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 650
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v1, "StandardCharsets.UTF_8"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 653
    :catch_0
    const-string p1, ""

    return-object p1
.end method

.method public final getFreeSpace()Ljava/lang/String;
    .locals 5

    .line 188
    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isSDCardEnable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 189
    const-string v0, "sdcard unable!"

    return-object v0

    .line 191
    :cond_0
    new-instance v0, Landroid/os/StatFs;

    sget-object v1, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getSDCardPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocksLong()J

    move-result-wide v1

    .line 195
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v3

    .line 196
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    mul-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->byte2FitSize(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getImageContentUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .locals 9
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 2073
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 2074
    :goto_0
    const-string v2, "_id"

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    if-eqz v3, :cond_1

    sget-object v4, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x1

    move v6, v5

    new-array v5, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v2, v5, v7

    new-array v6, v6, [Ljava/lang/String;

    aput-object v1, v6, v7

    const/4 v8, 0x0

    move-object v7, v6

    const-string v6, "_data=? "

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v0

    :goto_1
    if-eqz v3, :cond_2

    .line 2075
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2076
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v3, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    .line 2077
    const-string p2, "content://media/external/images/media"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 2078
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    :cond_2
    if-nez p2, :cond_3

    .line 2080
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_3
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 2081
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    .line 2082
    const-string v0, "_data"

    invoke-virtual {p2, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_4

    .line 2083
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    :cond_5
    return-object v0
.end method

.method public final getNativeM3u(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "+",
            "Ljava/io/File;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string p1, "pathList"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 742
    move-object v0, p1

    check-cast v0, Ljava/io/InputStream;

    .line 745
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    if-eqz p2, :cond_0

    .line 748
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/InputStream;

    goto :goto_0

    :cond_0
    move-object v1, p1

    .line 750
    :goto_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v3, Ljava/io/Reader;

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 v3, 0x0

    move v4, v3

    .line 752
    :goto_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    const-string v6, "it"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v5, :cond_2

    .line 753
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "\n\n    "

    if-lez v6, :cond_1

    :try_start_1
    const-string v6, "http://"

    const/4 v8, 0x2

    invoke-static {v5, v6, v3, v8, p1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 756
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\n    file:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 757
    invoke-interface {p3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 759
    invoke-static {v5}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 756
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 762
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\n    "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 763
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 765
    invoke-static {v5}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 762
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v6, "buf.append(\"\"\"\n    $line\n\n    \"\"\".trimIndent())"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    if-nez v1, :cond_3

    .line 768
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 769
    move-object p1, p0

    check-cast p1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    if-nez p2, :cond_4

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 770
    const-string p1, "ts\u66ff\u6362"

    const-string p2, "ts\u66ff\u6362\u5b8c\u6210"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 774
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    :catch_1
    move-exception p1

    .line 772
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 776
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "buf.toString()"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getPathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 13
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2108
    invoke-static {p1, p2}, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_7

    .line 2110
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isExternalStorageDocument(Landroid/net/Uri;)Z

    move-result v0

    const-string v3, "null cannot be cast to non-null type kotlin.Array<T>"

    const-string v4, ":"

    const-string v5, "docId"

    const/4 v6, 0x0

    if-eqz v0, :cond_1

    .line 2111
    invoke-static {p2}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 2112
    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, p1

    check-cast v7, Ljava/lang/CharSequence;

    new-array v8, v2, [Ljava/lang/String;

    aput-object v4, v8, v6

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    .line 2289
    new-array p2, v6, [Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2112
    check-cast p1, [Ljava/lang/String;

    .line 2113
    aget-object p2, p1, v6

    .line 2114
    const-string v0, "primary"

    invoke-static {v0, p2, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 2115
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    aget-object p1, p1, v2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2289
    :cond_0
    new-instance p1, Lkotlin/TypeCastException;

    invoke-direct {p1, v3}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2117
    :cond_1
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDownloadsDocument(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2118
    invoke-static {p2}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 2120
    const-string v0, "content://downloads/public_downloads"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p2

    const-string v2, "java.lang.Long.valueOf(id)"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 2119
    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p2

    .line 2121
    invoke-virtual {p0, p1, p2, v1, v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2122
    :cond_2
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isMediaDocument(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2123
    invoke-static {p2}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 2124
    invoke-static {p2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, p2

    check-cast v7, Ljava/lang/CharSequence;

    new-array v8, v2, [Ljava/lang/String;

    aput-object v4, v8, v6

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/util/Collection;

    .line 2291
    new-array v0, v6, [Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 2124
    check-cast p2, [Ljava/lang/String;

    .line 2125
    aget-object v0, p2, v6

    .line 2126
    move-object v3, v1

    check-cast v3, Landroid/net/Uri;

    .line 2127
    const-string v3, "image"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2128
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :goto_0

    .line 2129
    :cond_3
    const-string v3, "video"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2130
    sget-object v1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :goto_0

    .line 2131
    :cond_4
    const-string v3, "audio"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2132
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 2135
    :cond_5
    :goto_0
    new-array v0, v2, [Ljava/lang/String;

    .line 2136
    aget-object p2, p2, v2

    aput-object p2, v0, v6

    .line 2138
    const-string p2, "_id=?"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2291
    :cond_6
    new-instance p1, Lkotlin/TypeCastException;

    invoke-direct {p1, v3}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2140
    :cond_7
    const-string v0, "content"

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2142
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isGooglePhotosUri(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2143
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2144
    :cond_8
    invoke-virtual {p0, p1, p2, v1, v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2145
    :cond_9
    const-string p1, "file"

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 2146
    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2148
    :cond_a
    const-string p1, ""

    return-object p1
.end method

.method public final getRootPath()Ljava/io/File;
    .locals 1

    const/4 v0, 0x0

    .line 126
    check-cast v0, Ljava/io/File;

    .line 127
    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->sdCardIsAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 130
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public final getSDCardAvailaleSize()J
    .locals 4

    .line 469
    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getRootPath()Ljava/io/File;

    move-result-object v0

    .line 470
    new-instance v1, Landroid/os/StatFs;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 474
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v2

    .line 475
    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBlocksLong()J

    move-result-wide v0

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public final getSDCardPath()Ljava/lang/String;
    .locals 3

    .line 166
    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isSDCardEnable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 167
    const-string v0, "sdcard unable!"

    return-object v0

    .line 168
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "Environment.getExternalStorageDirectory()"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getUriForFile(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2055
    check-cast v0, Landroid/net/Uri;

    .line 2057
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".fileprovider"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {p1, v0, p2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public final initDirectory(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 552
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 553
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 554
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result p1

    return p1

    .line 555
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_1

    .line 556
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 557
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result p1

    return p1

    .line 558
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public final initFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 531
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 532
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 533
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result p1

    return p1

    .line 534
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 535
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 536
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result p1

    return p1

    .line 537
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 541
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public final isDir(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 885
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFileExists(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final isDir(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 874
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final isDownloadsDocument(Landroid/net/Uri;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "uri"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2166
    const-string v0, "com.android.providers.downloads.documents"

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isExternalStorageDocument(Landroid/net/Uri;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "uri"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2157
    const-string v0, "com.android.externalstorage.documents"

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isFile(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 907
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFileExists(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final isFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 896
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFile(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final isFileExists(Ljava/io/File;)Z
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-eqz p1, :cond_0

    .line 863
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final isFileExists(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 852
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFileExists(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final isGooglePhotosUri(Landroid/net/Uri;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "uri"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2184
    const-string v0, "com.google.android.apps.photos.content"

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isMediaDocument(Landroid/net/Uri;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "uri"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2175
    const-string v0, "com.android.providers.media.documents"

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isSDCardEnable()Z
    .locals 2

    .line 156
    const-string v0, "mounted"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final listFilesInDir(Ljava/io/File;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-eqz p1, :cond_4

    .line 1328
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1331
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 1332
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1333
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 1334
    const-string v4, "file"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1335
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1336
    invoke-virtual {p0, v3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDir(Ljava/io/File;)Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    check-cast v3, Ljava/util/Collection;

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0

    :cond_4
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public final listFilesInDir(Ljava/io/File;Z)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-eqz p2, :cond_0

    .line 1299
    move-object p2, p0

    check-cast p2, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDir(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_0
    if-eqz p1, :cond_2

    .line 1301
    move-object p2, p0

    check-cast p2, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 1304
    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/List;

    .line 1305
    move-object v0, p2

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    array-length v1, p1

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/io/File;

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-object p2

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final listFilesInDir(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1317
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDir(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final listFilesInDir(Ljava/lang/String;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1286
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDir(Ljava/io/File;Z)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/FilenameFilter;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "filter"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_5

    .line 1486
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1489
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 1490
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1491
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p1, v2

    .line 1492
    const-string v4, "file"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v4, v5}, Ljava/io/FilenameFilter;->accept(Ljava/io/File;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1493
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1495
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1496
    invoke-virtual {p0, v3, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;)Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    check-cast v3, Ljava/util/Collection;

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0

    :cond_5
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public final listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;Z)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/FilenameFilter;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "filter"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p3, :cond_0

    .line 1450
    move-object p3, p0

    check-cast p3, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_0
    if-eqz p1, :cond_4

    .line 1452
    move-object p3, p0

    check-cast p3, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result p3

    if-nez p3, :cond_1

    goto :goto_1

    .line 1455
    :cond_1
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    check-cast p3, Ljava/util/List;

    .line 1456
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1457
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p1, v1

    .line 1458
    const-string v3, "file"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v3, v4}, Ljava/io/FilenameFilter;->accept(Ljava/io/File;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1459
    invoke-interface {p3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object p3

    :cond_4
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public final listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "suffix"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    .line 1410
    move-object v1, p0

    check-cast v1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 1413
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 1414
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1415
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_5

    aget-object v5, p1, v4

    .line 1416
    const-string v6, "file"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "file.name"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "(this as java.lang.String).toUpperCase()"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x2

    invoke-static {v6, v8, v3, v7, v0}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1417
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1419
    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1420
    invoke-virtual {p0, v5, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    check-cast v5, Ljava/util/Collection;

    invoke-interface {v1, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1416
    :cond_4
    new-instance p1, Lkotlin/TypeCastException;

    const-string p2, "null cannot be cast to non-null type java.lang.String"

    invoke-direct {p1, p2}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    return-object v1

    :cond_6
    :goto_1
    return-object v0
.end method

.method public final listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;Z)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "suffix"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p3, :cond_0

    .line 1370
    move-object p3, p0

    check-cast p3, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p3, 0x0

    if-eqz p1, :cond_5

    .line 1372
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 1375
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 1376
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1377
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p1, v3

    .line 1378
    const-string v5, "file"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "file.name"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, "(this as java.lang.String).toUpperCase()"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x2

    invoke-static {v5, v7, v2, v6, p3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1379
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1378
    :cond_3
    new-instance p1, Lkotlin/TypeCastException;

    const-string p2, "null cannot be cast to non-null type java.lang.String"

    invoke-direct {p1, p2}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    return-object v0

    :cond_5
    :goto_1
    return-object p3
.end method

.method public final listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FilenameFilter;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/FilenameFilter;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "filter"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1474
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FilenameFilter;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/FilenameFilter;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "filter"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1436
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;Z)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final listFilesInDirWithFilter(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "suffix"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1396
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final listFilesInDirWithFilter(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "suffix"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1354
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final mergeFiles(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "+",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string p1, "files"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 708
    move-object v0, p1

    check-cast v0, Ljava/nio/channels/FileChannel;

    .line 710
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    .line 711
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/io/File;

    .line 712
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p3

    const/16 v0, 0x2000

    .line 713
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 714
    :goto_1
    invoke-virtual {p3, v0}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 715
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 716
    invoke-virtual {p1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 717
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    .line 719
    :cond_0
    invoke-virtual {p3}, Ljava/nio/channels/FileChannel;->close()V

    goto :goto_0

    .line 721
    :cond_1
    const-string p2, "RxFileTool"

    const-string p3, "\u62fc\u63a5\u5b8c\u6210"

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    .line 726
    :goto_2
    :try_start_1
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catchall_0
    move-exception p2

    goto :goto_4

    :catch_0
    move-exception p2

    .line 723
    :try_start_2
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    goto :goto_2

    :catch_1
    :cond_2
    :goto_3
    return-void

    :goto_4
    if-eqz p1, :cond_3

    .line 726
    :try_start_3
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 728
    :catch_2
    :cond_3
    throw p2
.end method

.method public final moveDir(Ljava/io/File;Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1182
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveDir(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p1

    return p1
.end method

.method public final moveDir(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1170
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->moveDir(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final moveFile(Ljava/io/File;Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1206
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveFile(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p1

    return p1
.end method

.method public final moveFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1194
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->moveFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final readFile2Bytes(Ljava/io/File;)[B
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1774
    :cond_0
    :try_start_0
    sget-object v1, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/InputStream;

    invoke-virtual {v1, v2}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->inputStream2Bytes(Ljava/io/InputStream;)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1776
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public final readFile2Bytes(Ljava/lang/String;)[B
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1760
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2Bytes(Ljava/io/File;)[B

    move-result-object p1

    return-object p1
.end method

.method public final readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "II",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    if-le p2, p3, :cond_1

    return-object v0

    .line 1678
    :cond_1
    move-object v1, v0

    check-cast v1, Ljava/io/BufferedReader;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1680
    :try_start_0
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 1682
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 1683
    sget-object v5, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-virtual {v5, p4}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->isNullString(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1684
    new-instance p4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    check-cast v5, Ljava/io/Reader;

    invoke-direct {p4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    goto :goto_0

    .line 1686
    :cond_2
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v7, Ljava/io/InputStream;

    invoke-direct {v6, v7, p4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    check-cast v6, Ljava/io/Reader;

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p4, v5

    :goto_0
    move p1, v2

    .line 1688
    :goto_1
    :try_start_1
    invoke-virtual {p4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    const-string v6, "it"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v5, :cond_5

    if-le p1, p3, :cond_3

    goto :goto_2

    :cond_3
    if-gt p2, p1, :cond_4

    if-gt p1, p3, :cond_4

    .line 1693
    iget-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 1702
    :cond_5
    :goto_2
    move-object p1, p0

    check-cast p1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array p1, v2, [Ljava/io/Closeable;

    check-cast p4, Ljava/io/Closeable;

    aput-object p4, p1, v1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return-object v4

    :catch_0
    move-exception p1

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    move-object p4, v0

    .line 1699
    :goto_3
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1702
    move-object p1, p0

    check-cast p1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array p1, v2, [Ljava/io/Closeable;

    check-cast p4, Ljava/io/Closeable;

    aput-object p4, p1, v1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return-object v0

    :catchall_1
    move-exception p1

    move-object v0, p4

    :goto_4
    move-object p2, p0

    check-cast p2, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array p2, v2, [Ljava/io/Closeable;

    check-cast v0, Ljava/io/Closeable;

    aput-object v0, p2, v1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    throw p1
.end method

.method public final readFile2List(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1644
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    const/4 v0, 0x0

    const v1, 0x7fffffff

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final readFile2List(Ljava/lang/String;IILjava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1658
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final readFile2List(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1632
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2List(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final readFile2String(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1730
    :cond_0
    move-object v1, v0

    check-cast v1, Ljava/io/BufferedReader;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1732
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1733
    sget-object v4, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-virtual {v4, p2}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->isNullString(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1734
    new-instance p2, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v5, Ljava/io/InputStream;

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v4, Ljava/io/Reader;

    invoke-direct {p2, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    goto :goto_0

    .line 1736
    :cond_1
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v6, Ljava/io/InputStream;

    invoke-direct {v5, v6, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    check-cast v5, Ljava/io/Reader;

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p2, v4

    .line 1738
    :goto_0
    :try_start_1
    new-instance p1, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {p1}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 1739
    :goto_1
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v4, :cond_2

    .line 1740
    iget-object v4, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\r\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1743
    :cond_2
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x2

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    invoke-virtual {v3, p1, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1748
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array v0, v2, [Ljava/io/Closeable;

    check-cast p2, Ljava/io/Closeable;

    aput-object p2, v0, v1

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    move-object p2, v0

    .line 1745
    :goto_2
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1748
    move-object p1, p0

    check-cast p1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array p1, v2, [Ljava/io/Closeable;

    check-cast p2, Ljava/io/Closeable;

    aput-object p2, p1, v1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return-object v0

    :catchall_1
    move-exception p1

    move-object v0, p2

    :goto_3
    move-object p2, p0

    check-cast p2, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array p2, v2, [Ljava/io/Closeable;

    check-cast v0, Ljava/io/Closeable;

    aput-object v0, p2, v1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    throw p1
.end method

.method public final readFile2String(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1715
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2String(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final readFileByLines(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "fileName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 94
    move-object v1, p1

    check-cast v1, Ljava/io/BufferedReader;

    .line 96
    :try_start_0
    const-string v1, "\u4ee5\u884c\u4e3a\u5355\u4f4d\u8bfb\u53d6\u6587\u4ef6\u5185\u5bb9\uff0c\u4e00\u6b21\u8bfb\u4e00\u6574\u884c\uff1a"

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 97
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/Reader;

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    :try_start_1
    check-cast p1, Ljava/lang/String;

    const/4 p1, 0x1

    .line 101
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 103
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "line?????????????????????????????????? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 107
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 113
    :goto_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_0
    move-exception p1

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, p1

    move-object p1, v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v1, p1

    move-object p1, v0

    .line 109
    :goto_2
    :try_start_3
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_1

    goto :goto_1

    :catch_2
    :cond_1
    :goto_3
    return-void

    :catchall_1
    move-exception p1

    :goto_4
    if-eqz v1, :cond_2

    .line 113
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 115
    :catch_3
    :cond_2
    throw p1
.end method

.method public final renameFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 458
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 459
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 460
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public final saveFile(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "inputStream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 609
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-direct {v0, v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    check-cast v0, Ljava/io/OutputStream;

    .line 610
    new-instance v1, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const/16 v2, 0x400

    .line 611
    new-array v2, v2, [B

    .line 612
    :goto_0
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    iput v3, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 613
    iget v3, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v0, v2, p2, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 615
    :cond_0
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 616
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 618
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method public final saveFileUTF8(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 628
    new-instance v0, Ljava/io/FileOutputStream;

    if-nez p3, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    invoke-direct {v0, p1, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    .line 629
    new-instance p1, Ljava/io/OutputStreamWriter;

    move-object p3, v0

    check-cast p3, Ljava/io/OutputStream;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p3, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    check-cast p1, Ljava/io/Writer;

    .line 630
    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 631
    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    .line 632
    invoke-virtual {p1}, Ljava/io/Writer;->close()V

    .line 633
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 634
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method

.method public final sdCardIsAvailable()Z
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 204
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 205
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "Environment.getExternalStorageDirectory()"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 206
    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final searchFileInDir(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "fileName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_6

    .line 1527
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1530
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 1531
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1532
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    aget-object v3, p1, v2

    .line 1533
    const-string v4, "file"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "file.name"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "(this as java.lang.String).toUpperCase()"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1534
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1536
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1537
    invoke-virtual {p0, v3, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    check-cast v3, Ljava/util/Collection;

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1533
    :cond_4
    new-instance p1, Lkotlin/TypeCastException;

    const-string p2, "null cannot be cast to non-null type java.lang.String"

    invoke-direct {p1, p2}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    return-object v0

    :cond_6
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public final searchFileInDir(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "fileName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1513
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->searchFileInDir(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final write(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    .line 787
    move-object v1, v0

    check-cast v1, Ljava/io/BufferedWriter;

    .line 790
    :try_start_0
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, p1}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    check-cast v2, Ljava/io/Writer;

    invoke-direct {v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 792
    :try_start_1
    invoke-virtual {v1, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 800
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 795
    :goto_0
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_0

    .line 800
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    :cond_0
    :goto_1
    return-void

    :goto_2
    if-eqz v0, :cond_1

    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    .line 803
    :catch_3
    :cond_1
    throw p1
.end method

.method public final writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;Z)Z
    .locals 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_3

    .line 1567
    :cond_0
    move-object v1, p0

    check-cast v1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsFile(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x0

    .line 1568
    move-object v2, v1

    check-cast v2, Ljava/io/OutputStream;

    const/4 v2, 0x2

    const/4 v3, 0x1

    .line 1570
    :try_start_0
    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, p1, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    check-cast v5, Ljava/io/OutputStream;

    invoke-direct {v4, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v4, Ljava/io/OutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 p1, 0x400

    .line 1571
    :try_start_1
    new-array p3, p1, [B

    .line 1572
    new-instance v1, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 1573
    :goto_0
    invoke-virtual {p2, p3, v0, p1}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    iput v5, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v6, -0x1

    if-eq v5, v6, :cond_2

    .line 1574
    iget v5, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v4, p3, v0, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1581
    :cond_2
    new-array p1, v2, [Ljava/io/Closeable;

    check-cast p2, Ljava/io/Closeable;

    aput-object p2, p1, v0

    check-cast v4, Ljava/io/Closeable;

    aput-object v4, p1, v3

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return v3

    :catchall_0
    move-exception p1

    move-object v1, v4

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v1, v4

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 1578
    :goto_1
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1581
    new-array p1, v2, [Ljava/io/Closeable;

    check-cast p2, Ljava/io/Closeable;

    aput-object p2, p1, v0

    check-cast v1, Ljava/io/Closeable;

    aput-object v1, p1, v3

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return v0

    :goto_2
    new-array p3, v2, [Ljava/io/Closeable;

    check-cast p2, Ljava/io/Closeable;

    aput-object p2, p3, v0

    check-cast v1, Ljava/io/Closeable;

    aput-object v1, p3, v3

    invoke-virtual {p0, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    throw p1

    :cond_3
    :goto_3
    return v0
.end method

.method public final writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1553
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;Z)Z

    move-result p1

    return p1
.end method

.method public final writeFileFromString(Ljava/io/File;Ljava/lang/String;Z)Z
    .locals 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_2

    .line 1609
    :cond_0
    move-object v1, p0

    check-cast v1, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsFile(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x0

    .line 1610
    move-object v2, v1

    check-cast v2, Ljava/io/FileWriter;

    const/4 v2, 0x1

    .line 1612
    :try_start_0
    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, p1, p3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1613
    :try_start_1
    invoke-virtual {v3, p2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1619
    new-array p1, v2, [Ljava/io/Closeable;

    check-cast v3, Ljava/io/Closeable;

    aput-object v3, p1, v0

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return v2

    :catchall_0
    move-exception p1

    move-object v1, v3

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v1, v3

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 1616
    :goto_0
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1619
    new-array p1, v2, [Ljava/io/Closeable;

    check-cast v1, Ljava/io/Closeable;

    aput-object v1, p1, v0

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return v0

    :goto_1
    new-array p2, v2, [Ljava/io/Closeable;

    check-cast v1, Ljava/io/Closeable;

    aput-object v1, p2, v0

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    throw p1

    :cond_2
    :goto_2
    return v0
.end method

.method public final writeFileFromString(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 1595
    move-object v0, p0

    check-cast v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->writeFileFromString(Ljava/io/File;Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method
