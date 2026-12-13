.class Lcn/mhook/activity/debug/FridaDebugActivity$18$1;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

.field final synthetic val$apps:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity$18;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 430
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->val$apps:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 433
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->val$apps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 434
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v1, "\u672a\u627e\u5230\u53ef\u542f\u52a8\u7684\u5e94\u7528"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 437
    :cond_0
    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->val$apps:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/util/List;)V

    .line 438
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

    iget-object v2, v2, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u9009\u62e9\u5e94\u7528\uff08"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->val$apps:Ljava/util/List;

    .line 439
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity$18$1;)V

    .line 440
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 450
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 451
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
