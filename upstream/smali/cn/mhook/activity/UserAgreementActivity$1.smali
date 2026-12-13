.class Lcn/mhook/activity/UserAgreementActivity$1;
.super Ljava/lang/Object;
.source "UserAgreementActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/UserAgreementActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/UserAgreementActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/UserAgreementActivity;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcn/mhook/activity/UserAgreementActivity$1;->this$0:Lcn/mhook/activity/UserAgreementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 26
    iget-object p1, p0, Lcn/mhook/activity/UserAgreementActivity$1;->this$0:Lcn/mhook/activity/UserAgreementActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/UserAgreementActivity;->finish()V

    return-void
.end method
