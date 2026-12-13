.class Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "TStepperIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;->this$0:Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 234
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;->this$0:Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->isOnStepClickListenerAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 235
    :goto_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;->this$0:Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->access$000(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 236
    iget-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;->this$0:Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->access$000(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_1
    if-eq v0, v1, :cond_2

    .line 246
    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;->this$0:Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->access$100(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$OnStepClickListener;

    .line 247
    invoke-interface {v2, v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$OnStepClickListener;->onStepClicked(I)V

    goto :goto_2

    .line 251
    :cond_2
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
