.class Lcn/mhook/activity/ai/AiActivity$10$2;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/ai/AiActivity$10;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity$10;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$10$2;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10$2;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const-string/jumbo v1, "\u8bfb\u53d6 APK \u5931\u8d25"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
