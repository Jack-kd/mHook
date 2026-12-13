.class Lcn/mhook/activity/debug/FridaTaskActivity$20$1;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaTaskActivity$20;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity$20;)V
    .locals 0

    .line 532
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$20$1;->this$1:Lcn/mhook/activity/debug/FridaTaskActivity$20;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 535
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$20$1;->this$1:Lcn/mhook/activity/debug/FridaTaskActivity$20;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaTaskActivity$20;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetscrollOut(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method
