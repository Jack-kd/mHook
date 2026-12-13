.class Lcn/mhook/activity/xp/XpModuleAiActivity$11;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity;->openAiSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V
    .locals 0

    .line 430
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$11;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 434
    :try_start_0
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$11;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$11;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const-class v1, Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Lcn/mhook/activity/xp/XpModuleAiActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 436
    :catchall_0
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$11;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const-string/jumbo p2, "\u65e0\u6cd5\u6253\u5f00 AI \u8bbe\u7f6e\u9875"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
