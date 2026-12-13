.class Lcn/mhook/activity/SandboxDumpActivity$5;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SandboxDumpActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$5;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 135
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$5;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetbusy(Lcn/mhook/activity/SandboxDumpActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 136
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$5;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mchooseInstalledApp(Lcn/mhook/activity/SandboxDumpActivity;)V

    return-void
.end method
