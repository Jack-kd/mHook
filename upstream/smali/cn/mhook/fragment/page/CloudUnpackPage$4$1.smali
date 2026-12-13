.class Lcn/mhook/fragment/page/CloudUnpackPage$4$1;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudUnpackPage$4;

.field final synthetic val$d:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage$4;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 193
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$4$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$4;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$4$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 196
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$4$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$4;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$4;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$4$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v2, "tasks"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mrenderTasks(Lcn/mhook/fragment/page/CloudUnpackPage;Lcom/alibaba/fastjson/JSONArray;)V

    return-void
.end method
