.class Lcn/mhook/activity/xp/XpModuleAiActivity$2;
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

    .line 78
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$2;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 81
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$2;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetoutputView(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string/jumbo v0, "\u5206\u6790\u8fc7\u7a0b\u5c06\u5728\u8fd9\u91cc\u5b9e\u65f6\u663e\u793a"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
