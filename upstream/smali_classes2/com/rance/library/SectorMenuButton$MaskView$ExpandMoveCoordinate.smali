.class Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;
.super Ljava/lang/Object;
.source "SectorMenuButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rance/library/SectorMenuButton$MaskView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ExpandMoveCoordinate"
.end annotation


# instance fields
.field moveX:F

.field moveY:F


# direct methods
.method public constructor <init>(FF)V
    .locals 0

    .line 864
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 865
    iput p1, p0, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;->moveX:F

    .line 866
    iput p2, p0, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;->moveY:F

    return-void
.end method
