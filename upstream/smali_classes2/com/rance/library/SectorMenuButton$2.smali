.class Lcom/rance/library/SectorMenuButton$2;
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

    .line 230
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$2;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;-><init>(Lcom/rance/library/SectorMenuButton-IA;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 239
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$2;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputanimating(Lcom/rance/library/SectorMenuButton;Z)V

    .line 240
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$2;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputexpanded(Lcom/rance/library/SectorMenuButton;Z)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 233
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$2;->this$0:Lcom/rance/library/SectorMenuButton;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputanimating(Lcom/rance/library/SectorMenuButton;Z)V

    .line 234
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$2;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mattachMask(Lcom/rance/library/SectorMenuButton;)V

    return-void
.end method
