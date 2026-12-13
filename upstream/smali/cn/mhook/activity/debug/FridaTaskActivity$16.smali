.class Lcn/mhook/activity/debug/FridaTaskActivity$16;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Lcn/mhook/debug/FridaServerManager$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity;->logger()Lcn/mhook/debug/FridaServerManager$Progress;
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

    .line 433
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$16;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLog(Ljava/lang/String;)V
    .locals 1

    .line 436
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$16;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    return-void
.end method
