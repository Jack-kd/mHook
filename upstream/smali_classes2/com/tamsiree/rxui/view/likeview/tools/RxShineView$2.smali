.class Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$2;
.super Ljava/lang/Object;
.source "RxShineView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;-><init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/likeview/RxShineButton;Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$2;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 114
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$2;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    const/4 v0, 0x0

    iput v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickValue:F

    .line 115
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$2;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->invalidate()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method
