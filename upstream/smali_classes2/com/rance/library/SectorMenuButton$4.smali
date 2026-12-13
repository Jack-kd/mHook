.class Lcom/rance/library/SectorMenuButton$4;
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

    .line 279
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$4;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;-><init>(Lcom/rance/library/SectorMenuButton-IA;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 282
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$4;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpanded(Lcom/rance/library/SectorMenuButton;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$4;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpandAnimDuration(Lcom/rance/library/SectorMenuButton;)I

    move-result p1

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$4;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrotateAnimDuration(Lcom/rance/library/SectorMenuButton;)I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 283
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$4;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mdetachMask(Lcom/rance/library/SectorMenuButton;)V

    :cond_0
    return-void
.end method
