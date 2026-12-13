.class Lcn/mhook/fragment/page/CloudUnpackPage$5;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->buildRow(Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$t:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 288
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$5;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$5;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudUnpackPage$5;->val$t:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 291
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$5;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$5;->val$id:Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$5;->val$t:Lcom/alibaba/fastjson/JSONObject;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "name"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "file"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "filename"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "original_name"

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$smstr(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mdownload(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
