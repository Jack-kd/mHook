.class Lcn/mhook/activity/DialogActivity$1;
.super Ljava/lang/Object;
.source "DialogActivity.java"

# interfaces
.implements Lcom/lxj/xpopup/interfaces/XPopupCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/DialogActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/DialogActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/DialogActivity;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcn/mhook/activity/DialogActivity$1;->this$0:Lcn/mhook/activity/DialogActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public beforeShow()V
    .locals 0

    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onCreated()V
    .locals 0

    return-void
.end method

.method public onDismiss()V
    .locals 1

    .line 45
    iget-object v0, p0, Lcn/mhook/activity/DialogActivity$1;->this$0:Lcn/mhook/activity/DialogActivity;

    invoke-virtual {v0}, Lcn/mhook/activity/DialogActivity;->finish()V

    return-void
.end method

.method public onShow()V
    .locals 0

    return-void
.end method
