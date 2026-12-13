.class Lcn/mhook/activity/hook/HookImport$7;
.super Ljava/lang/Object;
.source "HookImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookImport;->showMultiDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$config:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$fPkg:Ljava/lang/String;

.field final synthetic val$index:I

.field final synthetic val$keyStr:Ljava/lang/String;

.field final synthetic val$list:Lcom/alibaba/fastjson/JSONArray;

.field final synthetic val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

.field final synthetic val$samePkg:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 214
    iput-object p1, p0, Lcn/mhook/activity/hook/HookImport$7;->val$samePkg:Ljava/util/List;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookImport$7;->val$fPkg:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/hook/HookImport$7;->val$activity:Landroid/app/Activity;

    iput-object p4, p0, Lcn/mhook/activity/hook/HookImport$7;->val$list:Lcom/alibaba/fastjson/JSONArray;

    iput p5, p0, Lcn/mhook/activity/hook/HookImport$7;->val$index:I

    iput-object p6, p0, Lcn/mhook/activity/hook/HookImport$7;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    iput-object p7, p0, Lcn/mhook/activity/hook/HookImport$7;->val$config:Lcom/alibaba/fastjson/JSONObject;

    iput-object p8, p0, Lcn/mhook/activity/hook/HookImport$7;->val$keyStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 217
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 218
    iget-object p1, p0, Lcn/mhook/activity/hook/HookImport$7;->val$samePkg:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/alibaba/fastjson/JSONObject;

    .line 219
    iget-object v0, p0, Lcn/mhook/activity/hook/HookImport$7;->val$fPkg:Ljava/lang/String;

    const-string v1, "KeyStr"

    invoke-virtual {p2, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 221
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/hook/HookImport$7;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcn/mhook/activity/hook/HookImport$7;->val$list:Lcom/alibaba/fastjson/JSONArray;

    iget v3, p0, Lcn/mhook/activity/hook/HookImport$7;->val$index:I

    iget-object v4, p0, Lcn/mhook/activity/hook/HookImport$7;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    iget-object v5, p0, Lcn/mhook/activity/hook/HookImport$7;->val$config:Lcom/alibaba/fastjson/JSONObject;

    iget-object v6, p0, Lcn/mhook/activity/hook/HookImport$7;->val$fPkg:Ljava/lang/String;

    iget-object v7, p0, Lcn/mhook/activity/hook/HookImport$7;->val$keyStr:Ljava/lang/String;

    invoke-static/range {v1 .. v7}, Lcn/mhook/activity/hook/HookImport;->-$$Nest$smdoAdd(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
