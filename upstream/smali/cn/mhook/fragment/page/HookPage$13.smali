.class Lcn/mhook/fragment/page/HookPage$13;
.super Ljava/lang/Object;
.source "HookPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/HookPage;->importFromNetwork()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/HookPage;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/HookPage;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 300
    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage$13;->this$0:Lcn/mhook/fragment/page/HookPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/HookPage$13;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 303
    iget-object p2, p0, Lcn/mhook/fragment/page/HookPage$13;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    if-nez p2, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcn/mhook/fragment/page/HookPage$13;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 304
    :goto_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 305
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 306
    iget-object p1, p0, Lcn/mhook/fragment/page/HookPage$13;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/HookPage;)Landroid/app/Activity;

    move-result-object p1

    const-string/jumbo p2, "\u94fe\u63a5\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 309
    :cond_1
    iget-object p1, p0, Lcn/mhook/fragment/page/HookPage$13;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$mimportByNetwork(Lcn/mhook/fragment/page/HookPage;Ljava/lang/String;)V

    return-void
.end method
