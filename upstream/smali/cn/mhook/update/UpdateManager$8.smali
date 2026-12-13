.class Lcn/mhook/update/UpdateManager$8;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/update/UpdateManager;->showUpdate(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 188
    iput-object p1, p0, Lcn/mhook/update/UpdateManager$8;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcn/mhook/update/UpdateManager$8;->val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 191
    iget-object p2, p0, Lcn/mhook/update/UpdateManager$8;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcn/mhook/update/UpdateManager$8;->val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    iget-object v0, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    invoke-static {p2, v0}, Lcn/mhook/update/UpdateManager;->setIgnoredVersion(Landroid/content/Context;Ljava/lang/String;)V

    .line 192
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 193
    const-string/jumbo p1, "\u5df2\u5ffd\u7565\u8be5\u7248\u672c\u66f4\u65b0"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->info(Ljava/lang/String;)V

    return-void
.end method
