.class Lcn/mhook/activity/debug/FridaTaskActivity$3;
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

    .line 89
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 92
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetetClass(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 93
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetetMethod(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 98
    :cond_0
    new-instance v1, Lcn/mhook/debug/HookTaskStore$Item;

    invoke-direct {v1}, Lcn/mhook/debug/HookTaskStore$Item;-><init>()V

    .line 99
    iput-object p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->className:Ljava/lang/String;

    .line 100
    iput-object v0, v1, Lcn/mhook/debug/HookTaskStore$Item;->methodName:Ljava/lang/String;

    .line 101
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetetCondition(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->condition:Ljava/lang/String;

    .line 102
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetcbOverrideArgs(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    iput-boolean p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->overrideArgs:Z

    .line 103
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetetArgIndex(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->argIndex:Ljava/lang/String;

    .line 104
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetetArgValue(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->argValue:Ljava/lang/String;

    .line 105
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetetOverride(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->overrideExpr:Ljava/lang/String;

    .line 106
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetcbArgs(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    iput-boolean p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->printArgs:Z

    .line 107
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetcbRet(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    iput-boolean p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->printReturn:Z

    .line 108
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetcbStack(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    iput-boolean p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->printStack:Z

    .line 109
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetcbOverride(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    iput-boolean p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->overrideReturn:Z

    .line 110
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetcbBypass(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    iput-boolean p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->bypassDebug:Z

    const/4 p1, 0x1

    .line 111
    iput-boolean p1, v1, Lcn/mhook/debug/HookTaskStore$Item;->enabled:Z

    .line 112
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaTaskActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lcn/mhook/debug/HookTaskStore;->add(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/HookTaskStore$Item;)V

    .line 113
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u4fdd\u5b58\u65ad\u70b9\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcn/mhook/debug/HookTaskStore$Item;->title()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    .line 114
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    const-string/jumbo v0, "\u5df2\u4fdd\u5b58\u65ad\u70b9"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 95
    :cond_1
    :goto_0
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$3;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    const-string/jumbo v0, "\u8bf7\u5148\u586b\u7c7b\u540d\u548c\u65b9\u6cd5\u540d"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
