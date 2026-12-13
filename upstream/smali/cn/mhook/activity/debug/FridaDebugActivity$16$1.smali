.class Lcn/mhook/activity/debug/FridaDebugActivity$16$1;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaDebugActivity$16;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity$16;)V
    .locals 0

    .line 327
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 330
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$16;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mrefreshStatus(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    return-void
.end method
