.class final Lcom/tamsiree/rxui/view/dialog/RxDialogTool$3;
.super Ljava/lang/Object;
.source "RxDialogTool.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->initDialogExport(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$mContext:Landroid/content/Context;

.field final synthetic val$mDialogExport:Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$3;->val$mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$3;->val$mDialogExport:Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 209
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$3;->val$mContext:Landroid/content/Context;

    const/16 v0, 0x96

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxVibrateTool;->vibrateOnce(Landroid/content/Context;I)V

    .line 210
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$3;->val$mDialogExport:Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->cancel()V

    return-void
.end method
