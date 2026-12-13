.class Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

.field final synthetic val$dt:J

.field final synthetic val$dump:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity$8;Ljava/lang/String;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 249
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iput-object p2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->val$dump:Ljava/lang/String;

    iput-wide p3, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->val$dt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 252
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fputextracting(Lcn/mhook/activity/xp/XpModuleAiActivity;Z)V

    .line 253
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->val$dump:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fputextractedDump(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 254
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->val$dump:Ljava/lang/String;

    iget-wide v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;->val$dt:J

    invoke-static {v0, v1, v2, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mshowExtractResult(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;J)V

    return-void
.end method
