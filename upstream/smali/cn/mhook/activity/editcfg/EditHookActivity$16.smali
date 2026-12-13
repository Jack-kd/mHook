.class Lcn/mhook/activity/editcfg/EditHookActivity$16;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->saveCfg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

.field final synthetic val$newKey:Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$samePkg:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 446
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iput-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$samePkg:Ljava/util/List;

    iput-object p4, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$newKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 v0, 0x1

    .line 449
    const-string v1, "KeyStr"

    if-ne p2, v0, :cond_0

    .line 450
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$pkg:Ljava/lang/String;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$samePkg:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$pkg:Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$newKey:Ljava/lang/String;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mdoAddNewConfig(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 v0, 0x3

    if-ne p2, v0, :cond_2

    .line 453
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$samePkg:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/alibaba/fastjson/JSONObject;

    .line 454
    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 456
    :cond_1
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$pkg:Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$16;->val$newKey:Ljava/lang/String;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mdoAddNewConfig(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    :cond_2
    :goto_1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
