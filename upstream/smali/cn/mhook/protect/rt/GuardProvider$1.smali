.class Lcn/mhook/protect/rt/GuardProvider$1;
.super Ljava/lang/Object;
.source "GuardProvider.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/protect/rt/GuardProvider;->onCreate()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/protect/rt/GuardProvider;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$clip:Z

.field final synthetic val$secure:Z


# direct methods
.method constructor <init>(Lcn/mhook/protect/rt/GuardProvider;ZZLandroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcn/mhook/protect/rt/GuardProvider$1;->this$0:Lcn/mhook/protect/rt/GuardProvider;

    iput-boolean p2, p0, Lcn/mhook/protect/rt/GuardProvider$1;->val$secure:Z

    iput-boolean p3, p0, Lcn/mhook/protect/rt/GuardProvider$1;->val$clip:Z

    iput-object p4, p0, Lcn/mhook/protect/rt/GuardProvider$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 2

    .line 97
    const-string p1, ""

    iget-boolean v0, p0, Lcn/mhook/protect/rt/GuardProvider$1;->val$clip:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcn/mhook/protect/rt/GuardProvider$1;->val$c:Landroid/content/Context;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_1

    .line 100
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    .line 90
    iget-boolean v0, p0, Lcn/mhook/protect/rt/GuardProvider$1;->val$secure:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x2000

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
