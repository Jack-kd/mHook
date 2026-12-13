.class Lcn/mhook/activity/debug/FridaAiActivity$5;
.super Ljava/lang/Object;
.source "FridaAiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaAiActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaAiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaAiActivity;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$5;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 85
    invoke-static {}, Lcn/mhook/ai/AiSession;->stop()V

    .line 86
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$5;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    const-string v0, "\n[\u5df2\u505c\u6b62]\n"

    invoke-static {p1, v0}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$mappend(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V

    return-void
.end method
