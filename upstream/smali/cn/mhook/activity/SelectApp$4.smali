.class Lcn/mhook/activity/SelectApp$4;
.super Ljava/lang/Object;
.source "SelectApp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SelectApp;->initList(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SelectApp;

.field final synthetic val$query:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SelectApp;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcn/mhook/activity/SelectApp$4;->this$0:Lcn/mhook/activity/SelectApp;

    iput-object p2, p0, Lcn/mhook/activity/SelectApp$4;->val$query:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 96
    iget-object v0, p0, Lcn/mhook/activity/SelectApp$4;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-static {v0}, Lcn/mhook/activity/SelectApp;->-$$Nest$fgetdatas(Lcn/mhook/activity/SelectApp;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 97
    iget-object v0, p0, Lcn/mhook/activity/SelectApp$4;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-static {v0}, Lcn/mhook/activity/SelectApp;->-$$Nest$fgetdatas(Lcn/mhook/activity/SelectApp;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 100
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/SelectApp$4;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-virtual {v0}, Lcn/mhook/activity/SelectApp;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxAppTool;->getAllAppsInfo(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 101
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;

    .line 102
    invoke-virtual {v1}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/activity/SelectApp$4;->val$query:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/activity/SelectApp$4;->val$query:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 103
    :cond_2
    iget-object v2, p0, Lcn/mhook/activity/SelectApp$4;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-static {v2}, Lcn/mhook/activity/SelectApp;->-$$Nest$fgetdatas(Lcn/mhook/activity/SelectApp;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcn/mhook/activity/SelectAppItem;

    invoke-virtual {v1}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getVersionName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-direct {v3, v4, v5, v6, v1}, Lcn/mhook/activity/SelectAppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 106
    :cond_3
    iget-object v0, p0, Lcn/mhook/activity/SelectApp$4;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-static {v0}, Lcn/mhook/activity/SelectApp;->-$$Nest$fgethandler(Lcn/mhook/activity/SelectApp;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/SelectApp$4$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/SelectApp$4$1;-><init>(Lcn/mhook/activity/SelectApp$4;)V

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
