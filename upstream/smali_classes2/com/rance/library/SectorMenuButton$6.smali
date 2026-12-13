.class Lcom/rance/library/SectorMenuButton$6;
.super Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;
.source "SectorMenuButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rance/library/SectorMenuButton;->hideBlur()V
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

    .line 571
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$6;->this$0:Lcom/rance/library/SectorMenuButton;

    iput-object p2, p0, Lcom/rance/library/SectorMenuButton$6;->val$root:Landroid/view/ViewGroup;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;-><init>(Lcom/rance/library/SectorMenuButton-IA;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 574
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$6;->val$root:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$6;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetblurImageView(Lcom/rance/library/SectorMenuButton;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method
