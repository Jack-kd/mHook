.class Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$1;
.super Ljava/lang/Object;
.source "RxDialogChooseImage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 142
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->access$000(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 143
    new-instance p1, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->access$000(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    .line 144
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->show()V

    :cond_0
    return-void
.end method
