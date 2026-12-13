.class public Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;
.super Ljava/lang/Object;
.source "RxCoordinates.java"


# instance fields
.field bottom:I

.field left:I

.field right:I

.field top:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 16
    new-array v0, v0, [I

    .line 17
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v1, 0x0

    .line 18
    aget v1, v0, v1

    iput v1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    .line 19
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->right:I

    const/4 v1, 0x1

    .line 20
    aget v0, v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->top:I

    .line 21
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->bottom:I

    return-void
.end method
