.class Lcn/mhook/activity/MainActivity$17;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->startAppInfo()V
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

    .line 776
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$17;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 779
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$17;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxAppTool;->getAllAppsInfo(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcn/mhook/mData;->appInfos:Ljava/util/List;

    return-void
.end method
