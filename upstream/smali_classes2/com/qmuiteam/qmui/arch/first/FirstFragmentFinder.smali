.class public interface abstract Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;
.super Ljava/lang/Object;
.source "FirstFragmentFinder.java"


# static fields
.field public static final NO_ID:I = -0x1


# virtual methods
.method public abstract getFragmentClassById(I)Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getIdByFragmentClass(Ljava/lang/Class;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;)I"
        }
    .end annotation
.end method
