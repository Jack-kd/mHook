.class public Lcn/mhook/activity/fix/MKFix;
.super Lcn/mhook/BaseActivity;
.source "MKFix.java"


# instance fields
.field private handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcn/mhook/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 15
    invoke-super {p0, p1}, Lcn/mhook/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 16
    sget p1, Lcn/mhook/mhook/R$layout;->activity_mkfix:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/fix/MKFix;->setContentView(I)V

    .line 17
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/fix/MKFix;->handler:Landroid/os/Handler;

    return-void
.end method
