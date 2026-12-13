.class Lcn/mhook/fragment/page/DumpPage$9;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage;->initList(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/DumpPage;

.field final synthetic val$query:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 417
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/DumpPage$9;->val$query:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 422
    const-string v0, ""

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 424
    :try_start_0
    sget-object v2, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-static {v2}, Lcn/mhook/mData;->listDir(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 426
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 427
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 428
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/dump"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/tamsiree/rxkit/RxFileTool;->fileExists(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 431
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 434
    :try_start_1
    iget-object v4, p0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v4}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/DumpPage;)Landroid/app/Activity;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/tamsiree/rxkit/RxAppTool;->getAppName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-object v4, v3

    :goto_1
    if-nez v4, :cond_2

    move-object v4, v3

    .line 441
    :cond_2
    :try_start_2
    iget-object v5, p0, Lcn/mhook/fragment/page/DumpPage$9;->val$query:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, p0, Lcn/mhook/fragment/page/DumpPage$9;->val$query:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v5, :cond_0

    .line 444
    :cond_3
    :try_start_3
    iget-object v5, p0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/DumpPage;)Landroid/app/Activity;

    move-result-object v5

    invoke-static {v5, v3}, Lcom/tamsiree/rxkit/RxAppTool;->getAppVersionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-object v5, v0

    .line 448
    :goto_2
    :try_start_4
    new-instance v6, Lcn/mhook/activity/selectapp/SelectAppItem;

    if-nez v5, :cond_4

    move-object v5, v0

    :cond_4
    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-direct {v6, v3, v5, v4, v7}, Lcn/mhook/activity/selectapp/SelectAppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    .line 454
    :catchall_2
    :cond_5
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/DumpPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcn/mhook/fragment/page/DumpPage$9$1;

    invoke-direct {v2, p0, v1}, Lcn/mhook/fragment/page/DumpPage$9$1;-><init>(Lcn/mhook/fragment/page/DumpPage$9;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
