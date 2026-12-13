.class Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;
.super Ljava/lang/Object;
.source "RxShineButton.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/likeview/RxShineButton;->doShareAnim()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 273
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$200(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setSrcColor(I)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 268
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$100(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$000(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$200(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)I

    move-result v0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setSrcColor(I)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 263
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$000(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setSrcColor(I)V

    return-void
.end method
