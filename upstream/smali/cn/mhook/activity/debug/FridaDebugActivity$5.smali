.class Lcn/mhook/activity/debug/FridaDebugActivity$5;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 121
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$5;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 124
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$5;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mshowDownloadDialog(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    return-void
.end method
