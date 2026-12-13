.class Lcn/mhook/floatprint/FloatActivity$11;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity;->initDragAndResize(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field baseH:F

.field startY:F

.field final synthetic this$0:Lcn/mhook/floatprint/FloatActivity;

.field final synthetic val$maxH:I

.field final synthetic val$minH:I


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$11;->this$0:Lcn/mhook/floatprint/FloatActivity;

    iput p2, p0, Lcn/mhook/floatprint/FloatActivity$11;->val$minH:I

    iput p3, p0, Lcn/mhook/floatprint/FloatActivity$11;->val$maxH:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 235
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    return v0

    .line 241
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lcn/mhook/floatprint/FloatActivity$11;->startY:F

    sub-float/2addr p1, p2

    .line 242
    iget p2, p0, Lcn/mhook/floatprint/FloatActivity$11;->val$minH:I

    iget v1, p0, Lcn/mhook/floatprint/FloatActivity$11;->val$maxH:I

    iget v2, p0, Lcn/mhook/floatprint/FloatActivity$11;->baseH:F

    add-float/2addr v2, p1

    float-to-int p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 243
    iget-object p2, p0, Lcn/mhook/floatprint/FloatActivity$11;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {p2, p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$mupdateFloatHeight(Lcn/mhook/floatprint/FloatActivity;I)V

    return v0

    .line 237
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcn/mhook/floatprint/FloatActivity$11;->startY:F

    .line 238
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$11;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$mgetFloatHeight(Lcn/mhook/floatprint/FloatActivity;)F

    move-result p1

    iput p1, p0, Lcn/mhook/floatprint/FloatActivity$11;->baseH:F

    return v0
.end method
