.class Lcn/mhook/update/NoticeManager$1;
.super Ljava/lang/Object;
.source "NoticeManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/update/NoticeManager;->checkAndShow(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$forceIgnore:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcn/mhook/update/NoticeManager$1;->val$forceIgnore:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 85
    :try_start_0
    iget-object v1, p0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->notice(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 86
    sget-object v1, Lcn/mhook/cloud/CloudApi;->lastNoticeError:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 88
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-nez v0, :cond_2

    .line 92
    iget-boolean v0, p0, Lcn/mhook/update/NoticeManager$1;->val$forceIgnore:Z

    if-eqz v0, :cond_7

    .line 93
    iget-object v0, p0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u516c\u544a\u62c9\u53d6\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    const-string/jumbo v1, "\u65e0\u54cd\u5e94"

    :cond_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/update/NoticeManager;->-$$Nest$smtoast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_3

    .line 98
    :cond_2
    const-string/jumbo v1, "text"

    invoke-static {v0, v1}, Lcn/mhook/update/NoticeManager;->-$$Nest$smstr(Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/update/NoticeManager;->-$$Nest$smtrim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 99
    const-string/jumbo v2, "version"

    invoke-static {v0, v2}, Lcn/mhook/update/NoticeManager;->-$$Nest$smstr(Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/update/NoticeManager;->-$$Nest$smtrim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 100
    const-string v3, "on"

    invoke-virtual {v0, v3}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/update/NoticeManager;->-$$Nest$smisTrue(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 101
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 111
    :cond_3
    iget-boolean v0, p0, Lcn/mhook/update/NoticeManager$1;->val$forceIgnore:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/update/NoticeManager;->seenVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    .line 115
    :cond_4
    iget-object v0, p0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    new-instance v3, Lcn/mhook/update/NoticeManager$1$1;

    invoke-direct {v3, p0, v1, v2}, Lcn/mhook/update/NoticeManager$1$1;-><init>(Lcn/mhook/update/NoticeManager$1;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 102
    :cond_5
    :goto_1
    iget-boolean v1, p0, Lcn/mhook/update/NoticeManager$1;->val$forceIgnore:Z

    if-eqz v1, :cond_7

    .line 103
    iget-object v1, p0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    if-eqz v0, :cond_6

    const-string/jumbo v0, "\u516c\u544a\u5185\u5bb9\u4e3a\u7a7a"

    goto :goto_2

    :cond_6
    const-string/jumbo v0, "\u540e\u53f0\u5f53\u524d\u6ca1\u6709\u5f00\u542f\u516c\u544a"

    :goto_2
    invoke-static {v1, v0}, Lcn/mhook/update/NoticeManager;->-$$Nest$smtoast(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_7
    :goto_3
    return-void
.end method
