.class Lcn/mhook/activity/ai/AiActivity$2;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$2;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 69
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$2;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetaiOutput(Lcn/mhook/activity/ai/AiActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "AI \u8f93\u51fa\u5c06\u5728\u8fd9\u91cc\u663e\u793a..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
