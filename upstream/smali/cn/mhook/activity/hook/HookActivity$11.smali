.class Lcn/mhook/activity/hook/HookActivity$11;
.super Ljava/lang/Object;
.source "HookActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivity;->deleteSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/hook/HookActivity;

.field final synthetic val$sel:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivity;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 233
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivity$11;->this$0:Lcn/mhook/activity/hook/HookActivity;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookActivity$11;->val$sel:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 236
    iget-object p2, p0, Lcn/mhook/activity/hook/HookActivity$11;->val$sel:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/activity/hook/HookActivityItem;

    .line 237
    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityItem;->getPkg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 239
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 240
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivity$11;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$mexitSelectMode(Lcn/mhook/activity/hook/HookActivity;)V

    .line 241
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivity$11;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$minitList(Lcn/mhook/activity/hook/HookActivity;)V

    return-void
.end method
