.class Lcom/rance/library/SectorMenuButton$5;
.super Ljava/lang/Object;
.source "SectorMenuButton.java"

# interfaces
.implements Lcom/rance/library/Blur$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rance/library/SectorMenuButton;->showBlur()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rance/library/SectorMenuButton;

.field final synthetic val$root:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lcom/rance/library/SectorMenuButton;Landroid/view/ViewGroup;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 524
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    iput-object p2, p0, Lcom/rance/library/SectorMenuButton$5;->val$root:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBlurred(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 527
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetblurImageView(Lcom/rance/library/SectorMenuButton;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 528
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->val$root:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setDrawingCacheEnabled(Z)V

    .line 529
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->val$root:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetblurImageView(Lcom/rance/library/SectorMenuButton;)Landroid/widget/ImageView;

    move-result-object v0

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetblurImageView(Lcom/rance/library/SectorMenuButton;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    const-string v2, "alpha"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpandAnimDuration(Lcom/rance/library/SectorMenuButton;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputblurAnimator(Lcom/rance/library/SectorMenuButton;Landroid/animation/ObjectAnimator;)V

    .line 532
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetblurListener(Lcom/rance/library/SectorMenuButton;)Landroid/animation/Animator$AnimatorListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 533
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetblurAnimator(Lcom/rance/library/SectorMenuButton;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetblurListener(Lcom/rance/library/SectorMenuButton;)Landroid/animation/Animator$AnimatorListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 535
    :cond_0
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetblurAnimator(Lcom/rance/library/SectorMenuButton;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 537
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->val$root:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetmaskView(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$MaskView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 538
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputmaskAttached(Lcom/rance/library/SectorMenuButton;Z)V

    .line 539
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetmaskView(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$MaskView;

    move-result-object p1

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$mreset(Lcom/rance/library/SectorMenuButton$MaskView;)V

    .line 540
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetmaskView(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$MaskView;

    move-result-object p1

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$minitButtonRect(Lcom/rance/library/SectorMenuButton$MaskView;)V

    .line 541
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$5;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetmaskView(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$MaskView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/rance/library/SectorMenuButton$MaskView;->onClickMainButton()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
