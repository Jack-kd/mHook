.class Lcom/rance/library/SectorMenuButton$1;
.super Ljava/lang/Object;
.source "SectorMenuButton.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rance/library/SectorMenuButton;->initViewTreeObserver()V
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

    .line 209
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$1;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 5

    .line 212
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$1;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRect(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/rance/library/SectorMenuButton;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 213
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$1;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v0

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$1;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRect(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$1;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRect(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton$1;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v3}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRect(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/rance/library/SectorMenuButton$1;->this$0:Lcom/rance/library/SectorMenuButton;

    invoke-static {v4}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRect(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method
