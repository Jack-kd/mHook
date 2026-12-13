.class Lcn/mhook/activity/xp/XpModuleAiActivity$12;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity;->scrollBottom()V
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

    .line 454
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$12;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 457
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$12;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetscrollView(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method
