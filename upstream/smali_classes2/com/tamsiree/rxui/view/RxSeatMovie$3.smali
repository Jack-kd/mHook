.class Lcom/tamsiree/rxui/view/RxSeatMovie$3;
.super Ljava/lang/Object;
.source "RxSeatMovie.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatMovie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V
    .locals 0

    .line 1085
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 6

    .line 1088
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isScaling:Z

    .line 1089
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    .line 1090
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$300(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v2

    mul-float/2addr v2, v0

    const/high16 v3, 0x40400000    # 3.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    .line 1091
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$300(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v0

    div-float v0, v3, v0

    .line 1093
    :cond_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget-boolean v2, v2, Lcom/tamsiree/rxui/view/RxSeatMovie;->firstScale:Z

    if-eqz v2, :cond_1

    .line 1094
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpanX()F

    move-result v3

    iput v3, v2, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleX:F

    .line 1095
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpanY()F

    move-result p1

    iput p1, v2, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleY:F

    .line 1096
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    const/4 v2, 0x0

    iput-boolean v2, p1, Lcom/tamsiree/rxui/view/RxSeatMovie;->firstScale:Z

    .line 1099
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$300(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result p1

    mul-float/2addr p1, v0

    float-to-double v2, p1

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    cmpg-double p1, v2, v4

    if-gez p1, :cond_2

    .line 1100
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$300(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    div-float/2addr v0, p1

    .line 1102
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget v2, v2, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleX:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget v3, v3, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleY:F

    invoke-virtual {p1, v0, v0, v2, v3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 1103
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    return v1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 1

    .line 1114
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/tamsiree/rxui/view/RxSeatMovie;->isScaling:Z

    .line 1115
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/tamsiree/rxui/view/RxSeatMovie;->firstScale:Z

    return-void
.end method
