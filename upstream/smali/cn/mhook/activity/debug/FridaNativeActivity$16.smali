.class Lcn/mhook/activity/debug/FridaNativeActivity$16;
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

    .line 193
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$16;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 196
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$16;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetetModule(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 197
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 198
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$16;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v0, "\u8bf7\u586b\u6a21\u5757\u540d"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 201
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$16;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetetSymbol(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$16;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetetSize(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;

    move-result-object v2

    .line 202
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/activity/debug/FridaNativeActivity$16;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v3}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v3

    .line 201
    invoke-static {p1, v1, v2, v3}, Lcn/mhook/debug/NativeScriptBuilder;->dumpModule(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mgen(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    return-void
.end method
