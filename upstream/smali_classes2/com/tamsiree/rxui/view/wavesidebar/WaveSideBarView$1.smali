.class Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$1;
.super Ljava/lang/Object;
.source "WaveSideBarView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->startAnimator([F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;)V
    .locals 0

    .line 307
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$1;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$1;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->access$002(Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;F)F

    .line 311
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$1;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->invalidate()V

    return-void
.end method
