.class Lcom/tamsiree/rxui/view/ticker/RxTickerView$1;
.super Ljava/lang/Object;
.source "RxTickerView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/ticker/RxTickerView;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/ticker/RxTickerView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView$1;->this$0:Lcom/tamsiree/rxui/view/ticker/RxTickerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView$1;->this$0:Lcom/tamsiree/rxui/view/ticker/RxTickerView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->access$000(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->setAnimationProgress(F)V

    .line 156
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView$1;->this$0:Lcom/tamsiree/rxui/view/ticker/RxTickerView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->access$100(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)V

    .line 157
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView$1;->this$0:Lcom/tamsiree/rxui/view/ticker/RxTickerView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->invalidate()V

    return-void
.end method
