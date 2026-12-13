.class Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$2;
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

    .line 149
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$2;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 152
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$2;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->cancel()V

    return-void
.end method
