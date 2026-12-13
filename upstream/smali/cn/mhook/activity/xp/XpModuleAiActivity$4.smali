.class Lcn/mhook/activity/xp/XpModuleAiActivity$4;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity;->initView()V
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

    .line 91
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$4;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 94
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$4;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mstartAiAnalyze(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    return-void
.end method
