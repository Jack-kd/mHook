.class Lcn/mhook/activity/editcfg/EditHookActivity$11;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->createHookItem()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

.field final synthetic val$row:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 357
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$11;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iput-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$11;->val$row:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 360
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$11;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 361
    const-string/jumbo v0, "\u5220\u9664"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo v1, "\u786e\u5b9a\u8981\u5220\u9664\u8be5 Hook \u914d\u7f6e\u5417\uff1f"

    .line 362
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 363
    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcn/mhook/activity/editcfg/EditHookActivity$11$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/editcfg/EditHookActivity$11$1;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity$11;)V

    .line 364
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 372
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p1, 0x1

    return p1
.end method
