.class Lcn/mhook/activity/ai/AiActivity$13;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->confirmOverwrite(Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiActivity;

.field final synthetic val$cfg:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$newKey:Ljava/lang/String;

.field final synthetic val$samePkg:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;Ljava/util/List;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 380
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$13;->this$0:Lcn/mhook/activity/ai/AiActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/AiActivity$13;->val$newKey:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/ai/AiActivity$13;->val$samePkg:Ljava/util/List;

    iput-object p4, p0, Lcn/mhook/activity/ai/AiActivity$13;->val$cfg:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 383
    iget-object p2, p0, Lcn/mhook/activity/ai/AiActivity$13;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p2}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetappPkg(Lcn/mhook/activity/ai/AiActivity;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$13;->val$newKey:Ljava/lang/String;

    invoke-static {p2, v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    iget-object p2, p0, Lcn/mhook/activity/ai/AiActivity$13;->val$samePkg:Ljava/util/List;

    if-eqz p2, :cond_0

    .line 385
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/alibaba/fastjson/JSONObject;

    .line 386
    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity$13;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetappPkg(Lcn/mhook/activity/ai/AiActivity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "KeyStr"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 389
    :cond_0
    iget-object p2, p0, Lcn/mhook/activity/ai/AiActivity$13;->this$0:Lcn/mhook/activity/ai/AiActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$13;->val$cfg:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity$13;->val$newKey:Ljava/lang/String;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mdoAddConfig(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    .line 390
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
