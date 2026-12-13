.class Lcn/mhook/fragment/page/AppXWPage$7;
.super Ljava/lang/Object;
.source "AppXWPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/AppXWPage;->initList(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/AppXWPage;

.field final synthetic val$query:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/AppXWPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 164
    iput-object p1, p0, Lcn/mhook/fragment/page/AppXWPage$7;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/AppXWPage$7;->val$query:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 167
    iget-object v0, p0, Lcn/mhook/fragment/page/AppXWPage$7;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/AppXWPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/AppXWPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 168
    iget-object v0, p0, Lcn/mhook/fragment/page/AppXWPage$7;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/AppXWPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/AppXWPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 170
    :cond_0
    sget-object v0, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-static {v0}, Lcn/mhook/mData;->listDir(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 172
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 173
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 174
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/Setting.json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/tamsiree/rxkit/RxFileTool;->fileExists(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 175
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 176
    iget-object v2, p0, Lcn/mhook/fragment/page/AppXWPage$7;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/AppXWPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/AppXWPage;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/tamsiree/rxkit/RxAppTool;->getAppName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    move-object v2, v1

    .line 180
    :cond_2
    iget-object v3, p0, Lcn/mhook/fragment/page/AppXWPage$7;->val$query:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, Lcn/mhook/fragment/page/AppXWPage$7;->val$query:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 181
    :cond_3
    iget-object v3, p0, Lcn/mhook/fragment/page/AppXWPage$7;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/AppXWPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/AppXWPage;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Lcn/mhook/activity/selectapp/SelectAppItem;

    iget-object v5, p0, Lcn/mhook/fragment/page/AppXWPage$7;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/AppXWPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/AppXWPage;)Landroid/app/Activity;

    move-result-object v5

    invoke-static {v5, v1}, Lcom/tamsiree/rxkit/RxAppTool;->getAppVersionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-direct {v4, v1, v5, v2, v6}, Lcn/mhook/activity/selectapp/SelectAppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 186
    :cond_4
    iget-object v0, p0, Lcn/mhook/fragment/page/AppXWPage$7;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/AppXWPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/AppXWPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/AppXWPage$7$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/AppXWPage$7$1;-><init>(Lcn/mhook/fragment/page/AppXWPage$7;)V

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
