.class Lcn/mhook/activity/editcfg/EditHookActivity$10;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->addItem(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

.field final synthetic val$cfg:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$item:Landroid/view/View;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/view/View;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 303
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$10;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iput-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$10;->val$item:Landroid/view/View;

    iput-object p3, p0, Lcn/mhook/activity/editcfg/EditHookActivity$10;->val$cfg:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 306
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$10;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$10;->val$item:Landroid/view/View;

    invoke-static {p1, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$fputedit(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/view/View;)V

    .line 307
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 308
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 309
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$10;->val$cfg:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "data"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    invoke-virtual {p1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 311
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$10;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    const-class v1, Lcn/mhook/activity/editcfg/EditSetReturn;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 312
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$10;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
