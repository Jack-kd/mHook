.class Lcn/mhook/floatprint/log/FloatPrintLogAdapter$1;
.super Ljava/lang/Object;
.source "FloatPrintLogAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/log/FloatPrintLogAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/floatprint/log/FloatPrintLogItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

.field final synthetic val$msg:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/log/FloatPrintLogAdapter;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcn/mhook/floatprint/log/FloatPrintLogAdapter$1;->this$0:Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

    iput-object p2, p0, Lcn/mhook/floatprint/log/FloatPrintLogAdapter$1;->val$msg:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 50
    iget-object p1, p0, Lcn/mhook/floatprint/log/FloatPrintLogAdapter$1;->this$0:Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

    invoke-static {p1}, Lcn/mhook/floatprint/log/FloatPrintLogAdapter;->access$000(Lcn/mhook/floatprint/log/FloatPrintLogAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->float_print_dialog:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 51
    sget v0, Lcn/mhook/mhook/R$id;->con:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 52
    iget-object v1, p0, Lcn/mhook/floatprint/log/FloatPrintLogAdapter$1;->val$msg:Lcom/alibaba/fastjson/JSONObject;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->toJSONString(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    new-instance v0, Landroid/app/AlertDialog$Builder;

    sget-object v1, Lcn/mhook/activity/MainActivity;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 55
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 57
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7f6

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 61
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
