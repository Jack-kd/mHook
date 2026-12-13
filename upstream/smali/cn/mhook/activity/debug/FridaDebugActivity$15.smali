.class Lcn/mhook/activity/debug/FridaDebugActivity$15;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Lcn/mhook/debug/FridaServerManager$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->logger()Lcn/mhook/debug/FridaServerManager$Progress;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$15;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLog(Ljava/lang/String;)V
    .locals 1

    .line 306
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$15;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    return-void
.end method
