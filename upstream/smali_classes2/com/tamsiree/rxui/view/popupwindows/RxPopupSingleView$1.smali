.class Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$1;
.super Ljava/lang/Object;
.source "RxPopupSingleView.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->initUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$1;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 127
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$1;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->dismiss()V

    .line 129
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$1;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$000(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 130
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$1;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$000(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;

    move-result-object p1

    iget-object p2, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$1;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$100(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/tamsiree/rxkit/model/ActionItem;

    invoke-interface {p1, p2, p3}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;->onItemClick(Lcom/tamsiree/rxkit/model/ActionItem;I)V

    :cond_0
    return-void
.end method
