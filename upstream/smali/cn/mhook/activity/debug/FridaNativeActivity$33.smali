.class Lcn/mhook/activity/debug/FridaNativeActivity$33;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity;->appendLog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 602
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$33;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$33;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 605
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$33;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgettvOut(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$33;->val$s:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 606
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$33;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetscrollLog(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 607
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$33;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetscrollLog(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/debug/FridaNativeActivity$33$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$33$1;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity$33;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
