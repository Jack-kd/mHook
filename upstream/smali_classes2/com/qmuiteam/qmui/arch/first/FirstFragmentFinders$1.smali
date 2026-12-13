.class final Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders$1;
.super Ljava/lang/Object;
.source "FirstFragmentFinders.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFragmentClassById(I)Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getIdByFragmentClass(Ljava/lang/Class;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;)I"
        }
    .end annotation

    const/4 p1, -0x1

    return p1
.end method
