.class Lcn/mhook/fragment/page/CloudAccountPage$10;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage;->showChangePwd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudAccountPage;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$etNew:Landroid/widget/EditText;

.field final synthetic val$etNew2:Landroid/widget/EditText;

.field final synthetic val$etOld:Landroid/widget/EditText;

.field final synthetic val$tvPwdMsg:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 330
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$etOld:Landroid/widget/EditText;

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$etNew:Landroid/widget/EditText;

    iput-object p4, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$etNew2:Landroid/widget/EditText;

    iput-object p5, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$tvPwdMsg:Landroid/widget/TextView;

    iput-object p6, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$dlg:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 333
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$etOld:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 334
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$etNew:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 335
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$etNew2:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 336
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 337
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$tvPwdMsg:Landroid/widget/TextView;

    const-string/jumbo v1, "\u8bf7\u8f93\u5165\u5f53\u524d\u5bc6\u7801"

    invoke-static {p1, v0, v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mpwdMsg(Lcn/mhook/fragment/page/CloudAccountPage;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void

    .line 340
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x6

    if-ge v2, v3, :cond_1

    .line 341
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$tvPwdMsg:Landroid/widget/TextView;

    const-string/jumbo v1, "\u65b0\u5bc6\u7801\u81f3\u5c11 6 \u4f4d"

    invoke-static {p1, v0, v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mpwdMsg(Lcn/mhook/fragment/page/CloudAccountPage;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void

    .line 344
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 345
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$tvPwdMsg:Landroid/widget/TextView;

    const-string/jumbo v1, "\u4e24\u6b21\u8f93\u5165\u7684\u65b0\u5bc6\u7801\u4e0d\u4e00\u81f4"

    invoke-static {p1, v0, v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mpwdMsg(Lcn/mhook/fragment/page/CloudAccountPage;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void

    .line 348
    :cond_2
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$tvPwdMsg:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mpwdMsg(Lcn/mhook/fragment/page/CloudAccountPage;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 349
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/fragment/page/CloudAccountPage$10$1;

    invoke-direct {v2, p0, p1, v0}, Lcn/mhook/fragment/page/CloudAccountPage$10$1;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$10;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 372
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
