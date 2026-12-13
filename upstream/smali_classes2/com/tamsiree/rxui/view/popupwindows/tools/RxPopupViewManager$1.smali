.class Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$1;
.super Ljava/lang/Object;
.source "RxPopupViewManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->create(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$1;->this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$1;->this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->dismiss(Landroid/view/View;Z)Z

    return-void
.end method
