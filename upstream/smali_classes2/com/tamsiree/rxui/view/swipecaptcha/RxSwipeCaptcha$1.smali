.class Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$1;
.super Ljava/lang/Object;
.source "RxSwipeCaptcha.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->onSizeChanged(IIII)V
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

    .line 149
    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$1;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$1;->this$0:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->createCaptcha()V

    return-void
.end method
