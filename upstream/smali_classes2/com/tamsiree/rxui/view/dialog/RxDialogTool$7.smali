.class final Lcom/tamsiree/rxui/view/dialog/RxDialogTool$7;
.super Ljava/lang/Object;
.source "RxDialogTool.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->initDialogShowPicture(Landroid/content/Context;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$mDialogShowPicture:Lcom/tamsiree/rxui/view/dialog/RxDialog;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialog;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$7;->val$mDialogShowPicture:Lcom/tamsiree/rxui/view/dialog/RxDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 268
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$7;->val$mDialogShowPicture:Lcom/tamsiree/rxui/view/dialog/RxDialog;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->cancel()V

    return-void
.end method
