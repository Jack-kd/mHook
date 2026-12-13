.class Lcn/mhook/activity/debug/FridaNativeActivity$1;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaNativeActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$1;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 62
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$1;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->finish()V

    return-void
.end method
