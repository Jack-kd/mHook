.class public final synthetic Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcn/mhook/activity/ScriptAnalyzeActivity;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcn/mhook/activity/ScriptAnalyzeActivity;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda9;->f$0:Lcn/mhook/activity/ScriptAnalyzeActivity;

    iput-object p2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda9;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda9;->f$0:Lcn/mhook/activity/ScriptAnalyzeActivity;

    iget-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda9;->f$1:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->lambda$onActivityResult$9$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/net/Uri;)V

    return-void
.end method
