.class Lcom/tamsiree/rxui/view/ticker/RxTickerView$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RxTickerView.java"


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

    .line 160
    iput-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView$2;->this$0:Lcom/tamsiree/rxui/view/ticker/RxTickerView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 163
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView$2;->this$0:Lcom/tamsiree/rxui/view/ticker/RxTickerView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->access$000(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->onAnimationEnd()V

    .line 164
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView$2;->this$0:Lcom/tamsiree/rxui/view/ticker/RxTickerView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->access$100(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)V

    return-void
.end method
