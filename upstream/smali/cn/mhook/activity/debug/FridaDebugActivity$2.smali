.class Lcn/mhook/activity/debug/FridaDebugActivity$2;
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

    .line 78
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$2;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 81
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$2;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgettvAppLog(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
