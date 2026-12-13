.class Lcn/mhook/activity/hook/HookActivity$14;
.super Ljava/lang/Object;
.source "HookActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivity;->importByNetwork(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/hook/HookActivity;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 292
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivity$14;->this$0:Lcn/mhook/activity/hook/HookActivity;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookActivity$14;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 296
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$14;->this$0:Lcn/mhook/activity/hook/HookActivity;

    iget-object v1, p0, Lcn/mhook/activity/hook/HookActivity$14;->val$url:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$mdownload(Lcn/mhook/activity/hook/HookActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 297
    iget-object v1, p0, Lcn/mhook/activity/hook/HookActivity$14;->this$0:Lcn/mhook/activity/hook/HookActivity;

    new-instance v2, Lcn/mhook/activity/hook/HookActivity$14$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/hook/HookActivity$14$1;-><init>(Lcn/mhook/activity/hook/HookActivity$14;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcn/mhook/activity/hook/HookActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 309
    iget-object v1, p0, Lcn/mhook/activity/hook/HookActivity$14;->this$0:Lcn/mhook/activity/hook/HookActivity;

    new-instance v2, Lcn/mhook/activity/hook/HookActivity$14$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/hook/HookActivity$14$2;-><init>(Lcn/mhook/activity/hook/HookActivity$14;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcn/mhook/activity/hook/HookActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
