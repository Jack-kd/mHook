.class Lcn/mhook/activity/hook/HookImport$9;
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
.method constructor <init>(Ljava/lang/String;Ljava/util/List;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcn/mhook/activity/hook/HookImport$9;->val$fPkg:Ljava/lang/String;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookImport$9;->val$samePkg:Ljava/util/List;

    iput-object p3, p0, Lcn/mhook/activity/hook/HookImport$9;->val$activity:Landroid/app/Activity;

    iput-object p4, p0, Lcn/mhook/activity/hook/HookImport$9;->val$list:Lcom/alibaba/fastjson/JSONArray;

    iput p5, p0, Lcn/mhook/activity/hook/HookImport$9;->val$index:I

    iput-object p6, p0, Lcn/mhook/activity/hook/HookImport$9;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    iput-object p7, p0, Lcn/mhook/activity/hook/HookImport$9;->val$config:Lcom/alibaba/fastjson/JSONObject;

    iput-object p8, p0, Lcn/mhook/activity/hook/HookImport$9;->val$keyStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    .line 201
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 202
    iget-object p1, p0, Lcn/mhook/activity/hook/HookImport$9;->val$fPkg:Ljava/lang/String;

    iget-object p2, p0, Lcn/mhook/activity/hook/HookImport$9;->val$samePkg:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/alibaba/fastjson/JSONObject;

    const-string v0, "KeyStr"

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    iget-object v0, p0, Lcn/mhook/activity/hook/HookImport$9;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcn/mhook/activity/hook/HookImport$9;->val$list:Lcom/alibaba/fastjson/JSONArray;

    iget v2, p0, Lcn/mhook/activity/hook/HookImport$9;->val$index:I

    iget-object v3, p0, Lcn/mhook/activity/hook/HookImport$9;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    iget-object v4, p0, Lcn/mhook/activity/hook/HookImport$9;->val$config:Lcom/alibaba/fastjson/JSONObject;

    iget-object v5, p0, Lcn/mhook/activity/hook/HookImport$9;->val$fPkg:Ljava/lang/String;

    iget-object v6, p0, Lcn/mhook/activity/hook/HookImport$9;->val$keyStr:Ljava/lang/String;

    invoke-static/range {v0 .. v6}, Lcn/mhook/activity/hook/HookImport;->-$$Nest$smdoAdd(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
