.class Lcn/mhook/activity/debug/FridaDebugActivity$21$1;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaDebugActivity$21;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity$21;)V
    .locals 0

    .line 606
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 609
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$21;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaDebugActivity$21;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetscrollOut(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method
