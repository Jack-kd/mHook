.class Lcn/mhook/activity/debug/FridaNativeActivity$17;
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

    .line 205
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$17;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 208
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$17;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetetSymbol(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 209
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$17;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetetScan(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 210
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$17;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {p1, v0}, Lcn/mhook/debug/NativeScriptBuilder;->writeMemory(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mgen(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    return-void

    .line 211
    :cond_1
    :goto_0
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$17;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v0, "\u5199\u5165\u9700\u586b\u5730\u5740(\u7b26\u53f7\u6846)\u4e0e\u5b57\u8282(\u641c\u7d22\u6846)"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
