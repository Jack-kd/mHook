.class final Lcom/tamsiree/rxui/view/dialog/RxDialogTool$1;
.super Ljava/lang/Object;
.source "RxDialogTool.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->initDialogSurePermission(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$mContext:Landroid/content/Context;

.field final synthetic val$rxDialogSure:Lcom/tamsiree/rxui/view/dialog/RxDialogSure;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialogSure;Landroid/content/Context;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$1;->val$rxDialogSure:Lcom/tamsiree/rxui/view/dialog/RxDialogSure;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$1;->val$mContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 161
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$1;->val$rxDialogSure:Lcom/tamsiree/rxui/view/dialog/RxDialogSure;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->cancel()V

    .line 162
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$1;->val$mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxIntentTool;->getAppDetailsSettingsIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
