.class Lcn/mhook/activity/debug/FridaTaskActivity$18$1;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaTaskActivity$18;

.field final synthetic val$f:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity$18;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 495
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaTaskActivity$18;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaTaskActivity$18$1;->val$f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 498
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaTaskActivity$18;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaTaskActivity$18;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgettvOut(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$18$1;->val$f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
