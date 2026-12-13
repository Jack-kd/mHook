.class public final Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;
.super Landroid/os/CountDownTimer;
.source "RxTool.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxkit/RxTool;->countDown(Landroid/widget/TextView;JJLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRxTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RxTool.kt\ncom/tamsiree/rxkit/RxTool$countDown$timer$1\n*L\n1#1,356:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0010\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0017\u00a8\u0006\u0007"
    }
    d2 = {
        "com/tamsiree/rxkit/RxTool$countDown$timer$1",
        "Landroid/os/CountDownTimer;",
        "onFinish",
        "",
        "onTick",
        "millisUntilFinished",
        "",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $hint:Ljava/lang/String;

.field final synthetic $interval:J

.field final synthetic $textView:Landroid/widget/TextView;

.field final synthetic $waitTime:J


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;JJJJ)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;->$textView:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;->$hint:Ljava/lang/String;

    iput-wide p3, p0, Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;->$waitTime:J

    iput-wide p5, p0, Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;->$interval:J

    invoke-direct {p0, p7, p8, p9, p10}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;->$textView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;->$textView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;->$hint:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onTick(J)V
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxTool$countDown$timer$1;->$textView:Landroid/widget/TextView;

    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    const/16 v1, 0x3e8

    int-to-long v1, v1

    div-long/2addr p1, v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "\u5269\u4e0b %d S"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "java.lang.String.format(format, *args)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
