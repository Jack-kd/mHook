.class Lcn/mhook/activity/debug/FridaNativeActivity$14;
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

    .line 175
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$14;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 178
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$14;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetetScan(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 179
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$14;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v0, "\u8bf7\u586b\u641c\u7d22\u5173\u952e\u5b57"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 183
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$14;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const/16 v1, 0x64

    invoke-static {p1, v1}, Lcn/mhook/debug/NativeScriptBuilder;->scanString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mgen(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    return-void
.end method
