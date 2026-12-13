.class Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;
.super Ljava/lang/Object;
.source "SwipeBackgroundView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewInfo"
.end annotation


# instance fields
.field isMain:Z

.field lp:Landroid/view/WindowManager$LayoutParams;

.field private tempLocations:[I

.field viewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V
    .locals 1

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 177
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->tempLocations:[I

    .line 180
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->viewRef:Ljava/lang/ref/WeakReference;

    .line 181
    iput-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 182
    iput-boolean p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->isMain:Z

    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 186
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_2

    .line 188
    iget-boolean v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->isMain:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->lp:Landroid/view/WindowManager$LayoutParams;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v2, -0x1000000

    .line 191
    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    invoke-static {v2, v1}, Lcom/qmuiteam/qmui/util/QMUIColorHelper;->setColorAlpha(IF)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 192
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->tempLocations:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 193
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->tempLocations:[I

    const/4 v2, 0x0

    aget v3, v1, v2

    int-to-float v3, v3

    const/4 v4, 0x1

    aget v1, v1, v4

    int-to-float v1, v1

    invoke-virtual {p1, v3, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 194
    invoke-virtual {v0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 195
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->tempLocations:[I

    aget v1, v0, v2

    neg-int v1, v1

    int-to-float v1, v1

    aget v0, v0, v4

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    return-void

    .line 189
    :cond_1
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    :cond_2
    return-void
.end method
