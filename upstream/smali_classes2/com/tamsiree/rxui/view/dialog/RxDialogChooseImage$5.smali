.class Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$5;
.super Ljava/lang/Object;
.source "RxDialogChooseImage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->setClickEvent(Landroidx/fragment/app/Fragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

.field final synthetic val$fragment:Landroidx/fragment/app/Fragment;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$5;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$5;->val$fragment:Landroidx/fragment/app/Fragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 187
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$5;->val$fragment:Landroidx/fragment/app/Fragment;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxPhotoTool;->openCameraImage(Landroidx/fragment/app/Fragment;)V

    .line 188
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$5;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->cancel()V

    return-void
.end method
