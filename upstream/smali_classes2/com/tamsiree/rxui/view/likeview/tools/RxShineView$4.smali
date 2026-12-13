.class Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;
.super Ljava/lang/Object;
.source "RxShineView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->showAnimation(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 7

    .line 173
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    .line 174
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget p1, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    const/high16 v0, 0x40400000    # 3.0f

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget p1, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    if-lez p1, :cond_0

    .line 175
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->access$000(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)Landroid/graphics/Paint;

    move-result-object p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    sub-float/2addr v2, v3

    mul-float/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 176
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->access$100(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)Landroid/graphics/Paint;

    move-result-object p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    int-to-float v1, v1

    div-float/2addr v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    sub-float/2addr v2, v3

    mul-float/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_0

    .line 178
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->access$000(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)Landroid/graphics/Paint;

    move-result-object p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    sub-float/2addr v2, v3

    mul-float/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 179
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->access$100(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)Landroid/graphics/Paint;

    move-result-object p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    div-int/lit8 v1, v1, 0x3

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    sub-float/2addr v2, v3

    mul-float/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 183
    :goto_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimX:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    sub-float v3, v0, v3

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimY:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnHeight:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v4, v4, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    sub-float v4, v0, v4

    div-float/2addr v3, v4

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v4, v4, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimX:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v4, v4, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v5, v5, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    sub-float v5, v0, v5

    div-float/2addr v4, v5

    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v5, v5, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v4, v4, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimY:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v5, v5, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnHeight:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v6, v6, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    sub-float v6, v0, v6

    div-float/2addr v5, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v6, v6, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 184
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectFSmall:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimX:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    sub-float v3, v0, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->access$200(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)F

    move-result v4

    add-float/2addr v3, v4

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimY:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnHeight:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v4, v4, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    sub-float v4, v0, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->access$200(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v3, v4

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v4, v4, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v3, v3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimX:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v4, v4, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v5, v5, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    sub-float v5, v0, v5

    iget-object v6, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->access$200(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v4, v5

    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v5, v5, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v4, v4, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimY:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v5, v5, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnHeight:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v6, v6, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    sub-float/2addr v0, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->access$200(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)F

    move-result v6

    add-float/2addr v0, v6

    div-float/2addr v5, v0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget v0, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 186
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->invalidate()V

    return-void
.end method
