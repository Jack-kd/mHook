.class Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$4;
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

    .line 184
    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$4;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$4;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->access$302(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;I)I

    .line 188
    iget-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$4;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->invalidate()V

    return-void
.end method
