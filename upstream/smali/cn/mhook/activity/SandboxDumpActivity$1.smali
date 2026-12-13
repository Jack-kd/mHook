.class Lcn/mhook/activity/SandboxDumpActivity$1;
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

    .line 77
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$1;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 80
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$1;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/SandboxDumpActivity;->finish()V

    return-void
.end method
