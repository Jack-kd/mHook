.class public final Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;
.super Ljava/lang/Object;
.source "QMUIFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TransitionConfig"
.end annotation


# instance fields
.field public final enter:I

.field public final exit:I

.field public final popenter:I

.field public final popout:I


# direct methods
.method public constructor <init>(II)V
    .locals 1

    const/4 v0, 0x0

    .line 1421
    invoke-direct {p0, p1, v0, v0, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;-><init>(IIII)V

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 1424
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1425
    iput p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->enter:I

    .line 1426
    iput p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->exit:I

    .line 1427
    iput p3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    .line 1428
    iput p4, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    return-void
.end method
