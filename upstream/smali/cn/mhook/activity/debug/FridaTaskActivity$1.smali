.class Lcn/mhook/activity/debug/FridaTaskActivity$1;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 76
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$1;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 79
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$1;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->finish()V

    return-void
.end method
