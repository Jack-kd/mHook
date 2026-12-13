.class Lcom/tamsiree/rxui/view/RxSeatAirplane$3;
.super Ljava/lang/Object;
.source "RxSeatAirplane.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;->startViewAnim(FFJZ)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

.field final synthetic val$zoomOut:Z


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;Z)V
    .locals 0

    .line 1189
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$3;->val$zoomOut:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 1193
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$102(Lcom/tamsiree/rxui/view/RxSeatAirplane;F)F

    .line 1195
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$3;->val$zoomOut:Z

    if-eqz p1, :cond_0

    .line 1196
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$100(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$102(Lcom/tamsiree/rxui/view/RxSeatAirplane;F)F

    .line 1199
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->invalidate()V

    return-void
.end method
