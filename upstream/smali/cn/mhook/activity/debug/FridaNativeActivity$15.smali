.class Lcn/mhook/activity/debug/FridaNativeActivity$15;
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

    .line 186
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$15;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 189
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$15;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {}, Lcn/mhook/debug/NativeScriptBuilder;->bypassAntiDebug()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mgen(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    return-void
.end method
