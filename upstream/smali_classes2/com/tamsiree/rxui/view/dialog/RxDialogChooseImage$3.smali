.class Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$3;
.super Ljava/lang/Object;
.source "RxDialogChooseImage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->setClickEvent(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;Landroid/app/Activity;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$3;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 166
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$3;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxPhotoTool;->openCameraImage(Landroid/app/Activity;)V

    .line 167
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$3;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->cancel()V

    return-void
.end method
