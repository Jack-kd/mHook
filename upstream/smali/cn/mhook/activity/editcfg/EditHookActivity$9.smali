.class Lcn/mhook/activity/editcfg/EditHookActivity$9;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->onHookResult(Lcom/alibaba/fastjson/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

.field final synthetic val$dups:Ljava/util/List;

.field final synthetic val$hookCfg:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$replaceItem:Landroid/view/View;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/util/List;Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 240
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iput-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$dups:Ljava/util/List;

    iput-object p3, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$hookCfg:Lcom/alibaba/fastjson/JSONObject;

    iput-object p4, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$replaceItem:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 244
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$dups:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p2, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mremoveHookItems(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/util/List;)V

    .line 245
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$hookCfg:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$replaceItem:Landroid/view/View;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mdoAddHook(Lcn/mhook/activity/editcfg/EditHookActivity;Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    .line 247
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$dups:Ljava/util/List;

    invoke-static {p2, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mremoveHookItems(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/util/List;)V

    .line 248
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$hookCfg:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$9;->val$replaceItem:Landroid/view/View;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mdoAddHook(Lcn/mhook/activity/editcfg/EditHookActivity;Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    .line 250
    :cond_1
    :goto_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
