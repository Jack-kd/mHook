.class Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$9;

.field final synthetic val$dump:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity$9;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 287
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$9;

    iput-object p2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;->val$dump:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 290
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$9;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;->val$dump:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fputextractedDump(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 291
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$9;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;->val$dump:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mrunAi(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    return-void
.end method
