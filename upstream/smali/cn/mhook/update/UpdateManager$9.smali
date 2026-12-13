.class Lcn/mhook/update/UpdateManager$9;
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
.method constructor <init>(Lcn/mhook/update/UpdateChecker$ReleaseInfo;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lcn/mhook/update/UpdateManager$9;->val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    iput-object p2, p0, Lcn/mhook/update/UpdateManager$9;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 200
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 201
    iget-object p1, p0, Lcn/mhook/update/UpdateManager$9;->val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    iget-object p1, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->apkUrl:Ljava/lang/String;

    if-nez p1, :cond_0

    .line 202
    const-string/jumbo p1, "\u8be5\u7248\u672c\u53d1\u5e03\u5185\u5bb9\u6ca1\u6709 APK \u9644\u4ef6"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->warning(Ljava/lang/String;)V

    return-void

    .line 205
    :cond_0
    iget-object p1, p0, Lcn/mhook/update/UpdateManager$9;->val$activity:Landroid/app/Activity;

    iget-object p2, p0, Lcn/mhook/update/UpdateManager$9;->val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    iget-object p2, p2, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->apkUrl:Ljava/lang/String;

    invoke-static {p1, p2}, Lcn/mhook/update/UpdateManager;->-$$Nest$smopenBrowser(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
