.class Lcn/mhook/activity/debug/FridaAiActivity$7;
.super Ljava/lang/Object;
.source "FridaAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaAiActivity;->append(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaAiActivity;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 150
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$7;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaAiActivity$7;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 153
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity$7;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$fgetaiOutput(Lcn/mhook/activity/debug/FridaAiActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaAiActivity$7;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 154
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity$7;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$fgetaiOutput(Lcn/mhook/activity/debug/FridaAiActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity$7;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$fgetaiOutput(Lcn/mhook/activity/debug/FridaAiActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    :cond_0
    return-void
.end method
