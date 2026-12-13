.class Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$3;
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

.field final synthetic val$rxShineButton:Lcom/tamsiree/rxui/view/likeview/RxShineButton;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$3;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$3;->val$rxShineButton:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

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

    .line 136
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$3;->val$rxShineButton:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$3;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->removeView(Landroid/view/View;)V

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
