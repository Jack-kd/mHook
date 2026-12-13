.class Lcn/mhook/activity/editcfg/EditHookActivity$8;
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

    .line 228
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iput-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->val$dups:Ljava/util/List;

    iput-object p3, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->val$hookCfg:Lcom/alibaba/fastjson/JSONObject;

    iput-object p4, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->val$replaceItem:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 231
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->val$dups:Ljava/util/List;

    invoke-static {p2, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mremoveHookItems(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/util/List;)V

    .line 232
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->val$hookCfg:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$8;->val$replaceItem:Landroid/view/View;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mdoAddHook(Lcn/mhook/activity/editcfg/EditHookActivity;Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    .line 233
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
