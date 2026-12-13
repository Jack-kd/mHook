.class Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$3;
.super Ljava/lang/Object;
.source "RxSwipeCaptcha.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->createMatchAnim()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$3;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 173
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 174
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$3;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->access$100(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAnimationUpdate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$3;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float p1, p1, v1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->access$202(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;Z)Z

    .line 176
    iget-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$3;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->invalidate()V

    return-void
.end method
