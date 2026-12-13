.class Lcn/mhook/activity/hook/HookImport$1;
.super Ljava/lang/Object;
.source "HookImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookImport;->showIdenticalDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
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


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookImport$ImportResult;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 150
    iput-object p1, p0, Lcn/mhook/activity/hook/HookImport$1;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookImport$1;->val$fPkg:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/hook/HookImport$1;->val$keyStr:Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/activity/hook/HookImport$1;->val$activity:Landroid/app/Activity;

    iput-object p5, p0, Lcn/mhook/activity/hook/HookImport$1;->val$list:Lcom/alibaba/fastjson/JSONArray;

    iput p6, p0, Lcn/mhook/activity/hook/HookImport$1;->val$index:I

    iput-object p7, p0, Lcn/mhook/activity/hook/HookImport$1;->val$config:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    .line 153
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 154
    iget-object p1, p0, Lcn/mhook/activity/hook/HookImport$1;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->overwriteAll:Z

    .line 155
    iget-object p1, p0, Lcn/mhook/activity/hook/HookImport$1;->val$fPkg:Ljava/lang/String;

    iget-object p2, p0, Lcn/mhook/activity/hook/HookImport$1;->val$keyStr:Ljava/lang/String;

    invoke-static {p1, p2}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    iget-object v0, p0, Lcn/mhook/activity/hook/HookImport$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcn/mhook/activity/hook/HookImport$1;->val$list:Lcom/alibaba/fastjson/JSONArray;

    iget v2, p0, Lcn/mhook/activity/hook/HookImport$1;->val$index:I

    iget-object v3, p0, Lcn/mhook/activity/hook/HookImport$1;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    iget-object v4, p0, Lcn/mhook/activity/hook/HookImport$1;->val$config:Lcom/alibaba/fastjson/JSONObject;

    iget-object v5, p0, Lcn/mhook/activity/hook/HookImport$1;->val$fPkg:Ljava/lang/String;

    iget-object v6, p0, Lcn/mhook/activity/hook/HookImport$1;->val$keyStr:Ljava/lang/String;

    invoke-static/range {v0 .. v6}, Lcn/mhook/activity/hook/HookImport;->-$$Nest$smdoAdd(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
