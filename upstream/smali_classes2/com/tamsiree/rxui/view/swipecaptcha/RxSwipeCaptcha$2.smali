.class Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RxSwipeCaptcha.java"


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

    .line 164
    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$2;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 167
    iget-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$2;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->access$000(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$2;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;->matchFailed(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)V

    return-void
.end method
