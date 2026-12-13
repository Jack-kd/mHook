.class Lcn/mhook/activity/debug/FridaTaskActivity$5;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaTaskActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$5;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 126
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$5;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$5$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$5$1;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity$5;)V

    const-string/jumbo v1, "\u53d6\u6d88\u6ce8\u5165"

    invoke-static {p1, v1, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mrunTask(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
