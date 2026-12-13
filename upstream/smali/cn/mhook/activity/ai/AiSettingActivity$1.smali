.class Lcn/mhook/activity/ai/AiSettingActivity$1;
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

    .line 43
    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$1;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 46
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$1;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcn/mhook/activity/ai/AiSettingActivity$1;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    const-class v2, Lcn/mhook/activity/ai/SkillManageActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcn/mhook/activity/ai/AiSettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
