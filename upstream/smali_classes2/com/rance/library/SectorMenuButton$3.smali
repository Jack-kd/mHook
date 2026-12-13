.class Lcom/rance/library/SectorMenuButton$3;
.super Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;
.source "SectorMenuButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rance/library/SectorMenuButton;->initAnimators()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rance/library/SectorMenuButton;


# direct methods
.method constructor <init>(Lcom/rance/library/SectorMenuButton;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;-><init>(Lcom/rance/library/SectorMenuButton-IA;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 259
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputanimating(Lcom/rance/library/SectorMenuButton;Z)V

    .line 260
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputexpanded(Lcom/rance/library/SectorMenuButton;Z)V

    .line 261
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrotateValueAnimator(Lcom/rance/library/SectorMenuButton;)Landroid/animation/ValueAnimator;

    move-result-object p1

    if-nez p1, :cond_0

    .line 262
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mdetachMask(Lcom/rance/library/SectorMenuButton;)V

    return-void

    .line 264
    :cond_0
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpandAnimDuration(Lcom/rance/library/SectorMenuButton;)I

    move-result p1

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrotateAnimDuration(Lcom/rance/library/SectorMenuButton;)I

    move-result v0

    if-lt p1, v0, :cond_1

    .line 265
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mdetachMask(Lcom/rance/library/SectorMenuButton;)V

    :cond_1
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 252
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputanimating(Lcom/rance/library/SectorMenuButton;Z)V

    .line 253
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mhideBlur(Lcom/rance/library/SectorMenuButton;)V

    .line 254
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$3;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetmaskView(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$MaskView;

    move-result-object p1

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$mreset(Lcom/rance/library/SectorMenuButton$MaskView;)V

    return-void
.end method
