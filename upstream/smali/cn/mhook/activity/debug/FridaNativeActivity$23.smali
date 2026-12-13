.class Lcn/mhook/activity/debug/FridaNativeActivity$23;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaNativeActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V
    .locals 0

    .line 319
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$23;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 322
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$23;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$23$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$23$1;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity$23;)V

    const-string/jumbo v1, "\u53d6\u6d88\u6ce8\u5165"

    invoke-static {p1, v1, v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mrunTask(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
