.class Lcn/mhook/activity/ai/AiSettingActivity$6;
.super Ljava/lang/Object;
.source "AiSettingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiSettingActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiSettingActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiSettingActivity;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$6;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 82
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$6;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$msaveSettings(Lcn/mhook/activity/ai/AiSettingActivity;)V

    .line 83
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$6;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    const-string/jumbo v0, "\u5df2\u4fdd\u5b58"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 84
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$6;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/ai/AiSettingActivity;->finish()V

    return-void
.end method
