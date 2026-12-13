.class Lcn/mhook/activity/ai/AiSettingActivity$4;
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

    .line 66
    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$4;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 69
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$4;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$msaveSettings(Lcn/mhook/activity/ai/AiSettingActivity;)V

    .line 70
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$4;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$mtestConnection(Lcn/mhook/activity/ai/AiSettingActivity;)V

    return-void
.end method
