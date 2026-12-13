.class public Lcn/mhook/floatprint/log/FloatPrintLogAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "FloatPrintLogAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcn/mhook/floatprint/log/FloatPrintLogItem;",
        "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcn/mhook/floatprint/log/FloatPrintLogItem;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method

.method static synthetic access$000(Lcn/mhook/floatprint/log/FloatPrintLogAdapter;)Landroid/content/Context;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcn/mhook/floatprint/log/FloatPrintLogAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/floatprint/log/FloatPrintLogItem;)V
    .locals 4

    .line 42
    invoke-virtual {p2}, Lcn/mhook/floatprint/log/FloatPrintLogItem;->getMsg()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p2

    .line 43
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 44
    const-string/jumbo v2, "type"

    invoke-virtual {p2, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    const-string v2, "msg"

    invoke-virtual {p2, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget v2, Lcn/mhook/mhook/R$id;->text_item:I

    invoke-static {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->toJSONString(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    .line 47
    sget v0, Lcn/mhook/mhook/R$id;->print_item:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/floatprint/log/FloatPrintLogAdapter$1;

    invoke-direct {v0, p0, p2}, Lcn/mhook/floatprint/log/FloatPrintLogAdapter$1;-><init>(Lcn/mhook/floatprint/log/FloatPrintLogAdapter;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected bridge synthetic convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 33
    check-cast p2, Lcn/mhook/floatprint/log/FloatPrintLogItem;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/floatprint/log/FloatPrintLogAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/floatprint/log/FloatPrintLogItem;)V

    return-void
.end method
