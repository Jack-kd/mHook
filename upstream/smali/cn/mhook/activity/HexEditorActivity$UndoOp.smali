.class Lcn/mhook/activity/HexEditorActivity$UndoOp;
.super Ljava/lang/Object;
.source "HexEditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/activity/HexEditorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UndoOp"
.end annotation


# instance fields
.field final before:[B

.field final off:I


# direct methods
.method constructor <init>(I[B)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcn/mhook/activity/HexEditorActivity$UndoOp;->off:I

    iput-object p2, p0, Lcn/mhook/activity/HexEditorActivity$UndoOp;->before:[B

    return-void
.end method
