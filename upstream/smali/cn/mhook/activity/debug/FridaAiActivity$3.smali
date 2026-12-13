.class Lcn/mhook/activity/debug/FridaAiActivity$3;
.super Ljava/lang/Object;
.source "FridaAiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaAiActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaAiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaAiActivity;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$3;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 73
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$3;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$mshowAppPicker(Lcn/mhook/activity/debug/FridaAiActivity;)V

    return-void
.end method
