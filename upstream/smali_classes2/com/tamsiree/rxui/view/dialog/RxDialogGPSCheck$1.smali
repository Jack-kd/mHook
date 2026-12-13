.class Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck$1;
.super Ljava/lang/Object;
.source "RxDialogGPSCheck.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 55
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxLocationTool;->openGpsSettings(Landroid/content/Context;)V

    .line 56
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->cancel()V

    return-void
.end method
