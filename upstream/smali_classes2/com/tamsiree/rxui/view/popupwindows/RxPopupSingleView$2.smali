.class Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;
.super Landroid/widget/BaseAdapter;
.source "RxPopupSingleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->populateActions()V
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

    .line 188
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$100(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$100(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 194
    iget-object p2, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$200(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget p3, Lcom/tamsiree/rxui/R$layout;->item_listview_popup:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 196
    :cond_0
    sget p3, Lcom/tamsiree/rxui/R$id;->tv_itpop:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 197
    sget v0, Lcom/tamsiree/rxui/R$id;->iv_itpop:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 198
    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$300(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)I

    move-result v1

    if-nez v1, :cond_1

    .line 199
    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$200(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x106000b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-static {v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$302(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;I)I

    .line 201
    :cond_1
    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$300(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 202
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    .line 204
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    const/16 v2, 0xa

    .line 206
    invoke-virtual {p3, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v2, 0x1

    .line 208
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 210
    iget-object v2, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->access$100(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxkit/model/ActionItem;

    .line 213
    iget-object v2, p1, Lcom/tamsiree/rxkit/model/ActionItem;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    iget p3, p1, Lcom/tamsiree/rxkit/model/ActionItem;->mResourcesId:I

    if-nez p3, :cond_2

    const/16 p1, 0x8

    .line 215
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-object p2

    .line 217
    :cond_2
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 218
    iget p1, p1, Lcom/tamsiree/rxkit/model/ActionItem;->mResourcesId:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-object p2
.end method
