.class Lcn/mhook/activity/selectapp/SelectActivity$6;
.super Ljava/lang/Object;
.source "SelectActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/selectapp/SelectActivity;->initList(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/selectapp/SelectActivity;

.field final synthetic val$query:Ljava/lang/String;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lcn/mhook/activity/selectapp/SelectActivity;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    iput-object p2, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->val$query:Ljava/lang/String;

    iput p3, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->val$seq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 111
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 112
    iget-object v3, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-virtual {v3}, Lcn/mhook/activity/selectapp/SelectActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 113
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const/4 v5, 0x0

    .line 115
    :try_start_0
    invoke-virtual {v3, v5}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ApplicationInfo;

    .line 116
    iget v6, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_0

    .line 117
    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 123
    :catchall_0
    :cond_1
    iget-object v3, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {v3}, Lcom/tamsiree/rxkit/RxAppTool;->getAllAppsInfo(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    .line 124
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;

    .line 125
    invoke-virtual {v5}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-virtual {v7}, Lcn/mhook/activity/selectapp/SelectActivity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 126
    :cond_2
    invoke-virtual {v5}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->val$query:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v5}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->val$query:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_1

    .line 127
    :cond_3
    new-instance v6, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {v5}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getVersionName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getName()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcn/mhook/activity/selectapp/SelectActivity;->ret:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v5}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/alibaba/fastjson/JSONArray;->contains(Ljava/lang/Object;)Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-direct {v6, v7, v8, v9, v10}, Lcn/mhook/activity/selectapp/SelectAppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 128
    invoke-virtual {v5}, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 129
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 131
    :cond_4
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 134
    :cond_5
    invoke-static {}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$sfgetNAME_COMPARATOR()Ljava/util/Comparator;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 135
    invoke-static {}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$sfgetNAME_COMPARATOR()Ljava/util/Comparator;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 136
    iget-object v3, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->val$query:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 137
    new-instance v3, Lcn/mhook/activity/selectapp/SelectAppItem;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u7528\u6237\u5e94\u7528 ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcn/mhook/activity/selectapp/SelectAppItem;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 139
    new-instance v2, Lcn/mhook/activity/selectapp/SelectAppItem;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u7cfb\u7edf\u5e94\u7528 ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcn/mhook/activity/selectapp/SelectAppItem;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 142
    :cond_6
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 143
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 146
    :goto_2
    iget-object v1, p0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {v1}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/selectapp/SelectActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/selectapp/SelectActivity$6$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/selectapp/SelectActivity$6$1;-><init>(Lcn/mhook/activity/selectapp/SelectActivity$6;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
