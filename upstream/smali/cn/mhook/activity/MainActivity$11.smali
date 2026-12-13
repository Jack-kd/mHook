.class Lcn/mhook/activity/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->openDrawer()V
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

    .line 640
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$11;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 643
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$11;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-virtual {v0}, Lcn/mhook/activity/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/activity/MainActivity$11;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-virtual {v0}, Lcn/mhook/activity/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 644
    invoke-static {}, Lcn/mhook/cloud/FeatureGate;->configVersion()I

    move-result v0

    iget-object v1, p0, Lcn/mhook/activity/MainActivity$11;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {v1}, Lcn/mhook/activity/MainActivity;->-$$Nest$fgetgateVersion(Lcn/mhook/activity/MainActivity;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 645
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$11;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {v0}, Lcn/mhook/activity/MainActivity;->-$$Nest$mrenderCatalog(Lcn/mhook/activity/MainActivity;)V

    :cond_0
    return-void
.end method
