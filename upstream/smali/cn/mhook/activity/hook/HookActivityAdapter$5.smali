.class Lcn/mhook/activity/hook/HookActivityAdapter$5;
.super Ljava/lang/Object;
.source "HookActivityAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivityAdapter;->showItemMenu(Lcn/mhook/activity/hook/HookActivityItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

.field final synthetic val$item:Lcn/mhook/activity/hook/HookActivityItem;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 142
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 145
    const-string/jumbo p1, "\u672a\u5b89\u88c5\u8be5\u5e94\u7528"

    if-nez p2, :cond_1

    .line 146
    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p2}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$300(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityItem;->getPkg()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/tamsiree/rxkit/RxAppTool;->isInstallApp(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 147
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$400(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getPkg()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/tamsiree/rxkit/RxAppTool;->launchApp(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 149
    :cond_0
    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p2}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$500(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 152
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 153
    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object p2

    const-string v0, "KeyStr"

    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p2}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$600(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p2

    const-class v0, Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-static {p2, v0, p1}, Lcom/tamsiree/rxkit/RxActivityTool;->skipActivity(Landroid/content/Context;Ljava/lang/Class;Landroid/os/Bundle;)V

    return-void

    :cond_2
    const/4 v0, 0x2

    if-ne p2, v0, :cond_4

    .line 156
    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p2}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$700(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityItem;->getPkg()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/tamsiree/rxkit/RxAppTool;->isInstallApp(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 157
    new-instance p1, Lcn/mhook/floatprint/FloatActivity;

    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p2}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$fgetactivity(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/app/Activity;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$800(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lcn/mhook/floatprint/FloatActivity;-><init>(Landroid/app/Activity;Landroid/content/Context;)V

    .line 158
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$900(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/lzf/easyfloat/permission/PermissionUtils;->checkPermission(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 159
    invoke-static {}, Lcom/tamsiree/rxkit/RxTool;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getPkg()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/tamsiree/rxkit/RxAppTool;->launchApp(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 162
    :cond_3
    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p2}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$1000(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_4
    const/4 p1, 0x3

    if-ne p2, p1, :cond_6

    .line 165
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {p1}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getCfgByKey(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    if-nez p1, :cond_5

    .line 167
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$1100(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p1

    const-string/jumbo p2, "\u914d\u7f6e\u4e0d\u5b58\u5728"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 170
    :cond_5
    const-string p2, "hooks"

    invoke-virtual {p1, p2}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p2

    .line 171
    invoke-static {p1, p2}, Lcn/mhook/activity/hook/HookImport;->exportConfig(Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONArray;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    .line 172
    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p2}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$1200(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/tamsiree/rxkit/RxClipboardTool;->copyText(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 173
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$5;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$1300(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object p1

    const-string/jumbo p2, "\u5df2\u590d\u5236\u914d\u7f6e\u5230\u526a\u8d34\u677f"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    :cond_6
    return-void
.end method
