.class Lcn/mhook/activity/SandboxDumpActivity$2;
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

    .line 86
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$2;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 89
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$2;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetlogBuffer(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 90
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$2;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetlogView(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
