.class public abstract Lcom/tamsiree/rxkit/interfaces/OnRepeatClickListener;
.super Ljava/lang/Object;
.source "OnRepeatClickListener.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008&\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0012\u0010\t\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H&R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/interfaces/OnRepeatClickListener;",
        "Landroid/view/View$OnClickListener;",
        "()V",
        "MIN_CLICK_DELAY_TIME",
        "",
        "onClick",
        "",
        "v",
        "Landroid/view/View;",
        "onRepeatClick",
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
.field private final MIN_CLICK_DELAY_TIME:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3e8

    .line 15
    iput v0, p0, Lcom/tamsiree/rxkit/interfaces/OnRepeatClickListener;->MIN_CLICK_DELAY_TIME:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const-string v0, "v"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    iget v0, p0, Lcom/tamsiree/rxkit/interfaces/OnRepeatClickListener;->MIN_CLICK_DELAY_TIME:I

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxTool;->isFastClick(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 19
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/interfaces/OnRepeatClickListener;->onRepeatClick(Landroid/view/View;)V

    return-void

    .line 21
    :cond_0
    const-string p1, "\u8bf7\u4e0d\u8981\u91cd\u590d\u70b9\u51fb"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    return-void
.end method

.method public abstract onRepeatClick(Landroid/view/View;)V
.end method
