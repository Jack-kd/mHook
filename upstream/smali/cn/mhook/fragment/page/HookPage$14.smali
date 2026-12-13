.class Lcn/mhook/fragment/page/HookPage$14;
.super Ljava/lang/Object;
.source "HookPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/HookPage;->importByNetwork(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/HookPage;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/HookPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 317
    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage$14;->this$0:Lcn/mhook/fragment/page/HookPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/HookPage$14;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 321
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage$14;->this$0:Lcn/mhook/fragment/page/HookPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage$14;->val$url:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$mdownload(Lcn/mhook/fragment/page/HookPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 322
    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage$14;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/HookPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/HookPage$14$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/HookPage$14$1;-><init>(Lcn/mhook/fragment/page/HookPage$14;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 334
    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage$14;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/HookPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/HookPage$14$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/HookPage$14$2;-><init>(Lcn/mhook/fragment/page/HookPage$14;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
