.class Lcn/mhook/activity/ai/McpSettingActivity$6;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity;->buildOpItems()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/McpSettingActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/McpSettingActivity;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$6;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 99
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$6;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    const-string/jumbo v0, "\u8bf7\u5148\u5728\u5bf9\u5e94 App \u5185\u542f\u52a8 MCP \u670d\u52a1\u5e76\u4fdd\u6301\u8fd0\u884c"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
