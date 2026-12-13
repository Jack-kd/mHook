.class Lcn/mhook/activity/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/MainActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/MainActivity;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$1;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 104
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$1;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-virtual {v0}, Lcn/mhook/activity/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcn/mhook/activity/MainActivity$1;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-virtual {v0}, Lcn/mhook/activity/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$1;->this$0:Lcn/mhook/activity/MainActivity;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcn/mhook/update/UpdateManager;->checkAndShow(Landroid/app/Activity;ZLjava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method
