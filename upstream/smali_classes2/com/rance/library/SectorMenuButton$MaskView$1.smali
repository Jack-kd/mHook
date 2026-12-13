.class Lcom/rance/library/SectorMenuButton$MaskView$1;
.super Ljava/lang/Object;
.source "SectorMenuButton.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rance/library/SectorMenuButton$MaskView;-><init>(Landroid/content/Context;Lcom/rance/library/SectorMenuButton;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rance/library/SectorMenuButton$MaskView;


# direct methods
.method constructor <init>(Lcom/rance/library/SectorMenuButton$MaskView;)V
    .locals 0

    .line 893
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView$1;->this$0:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 896
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 897
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView$1;->this$0:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$fgetSectorMenuButton(Lcom/rance/library/SectorMenuButton$MaskView;)Lcom/rance/library/SectorMenuButton;

    move-result-object v0

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrippleInfo(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$RippleInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView$1;->this$0:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$fgetrippleRadius(Lcom/rance/library/SectorMenuButton$MaskView;)F

    move-result v1

    mul-float/2addr v1, p1

    iput v1, v0, Lcom/rance/library/SectorMenuButton$RippleInfo;->rippleRadius:F

    return-void
.end method
