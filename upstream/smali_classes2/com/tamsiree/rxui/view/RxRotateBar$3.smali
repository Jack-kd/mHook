.class Lcom/tamsiree/rxui/view/RxRotateBar$3;
.super Ljava/lang/Object;
.source "RxRotateBar.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxRotateBar;->initRotatingAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxRotateBar;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxRotateBar;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$3;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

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

    .line 122
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$3;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxRotateBar;->access$302(Lcom/tamsiree/rxui/view/RxRotateBar;Z)Z

    .line 123
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$3;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxRotateBar;->access$200(Lcom/tamsiree/rxui/view/RxRotateBar;)Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 124
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$3;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxRotateBar;->access$200(Lcom/tamsiree/rxui/view/RxRotateBar;)Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;->onRotateEnd()V

    .line 126
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$3;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxRotateBar;->access$400(Lcom/tamsiree/rxui/view/RxRotateBar;)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 127
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$3;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxRotateBar;->access$500(Lcom/tamsiree/rxui/view/RxRotateBar;)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 115
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$3;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxRotateBar;->access$200(Lcom/tamsiree/rxui/view/RxRotateBar;)Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 116
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$3;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxRotateBar;->access$200(Lcom/tamsiree/rxui/view/RxRotateBar;)Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;->onRotateStart()V

    :cond_0
    return-void
.end method
