.class Lcom/rance/library/SectorMenuButton$MaskView$2;
.super Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;
.source "SectorMenuButton.java"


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

    .line 900
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView$2;->this$0:Lcom/rance/library/SectorMenuButton$MaskView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;-><init>(Lcom/rance/library/SectorMenuButton-IA;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 903
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView$2;->this$0:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$fgetSectorMenuButton(Lcom/rance/library/SectorMenuButton$MaskView;)Lcom/rance/library/SectorMenuButton;

    move-result-object p1

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrippleInfo(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$RippleInfo;

    move-result-object p1

    const/4 v0, 0x0

    iput v0, p1, Lcom/rance/library/SectorMenuButton$RippleInfo;->rippleRadius:F

    .line 904
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView$2;->this$0:Lcom/rance/library/SectorMenuButton$MaskView;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$msetRippleState(Lcom/rance/library/SectorMenuButton$MaskView;I)V

    return-void
.end method
