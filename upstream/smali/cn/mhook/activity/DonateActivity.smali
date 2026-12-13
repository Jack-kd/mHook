.class public Lcn/mhook/activity/DonateActivity;
.super Landroid/app/Activity;
.source "DonateActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 17
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 18
    sget p1, Lcn/mhook/mhook/R$layout;->activity_donate:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/DonateActivity;->setContentView(I)V

    .line 19
    sget p1, Lcn/mhook/mhook/R$id;->donate_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/DonateActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/DonateActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/DonateActivity$1;-><init>(Lcn/mhook/activity/DonateActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 25
    sget p1, Lcn/mhook/mhook/R$id;->donate_title:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/DonateActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/DonateActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/DonateActivity$2;-><init>(Lcn/mhook/activity/DonateActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 31
    sget p1, Lcn/mhook/mhook/R$id;->donate_alipay_img:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/DonateActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 32
    sget v0, Lcn/mhook/mhook/R$id;->donate_wxpay_img:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/DonateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 33
    new-instance v1, Lcn/mhook/activity/DonateActivity$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/DonateActivity$3;-><init>(Lcn/mhook/activity/DonateActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    new-instance p1, Lcn/mhook/activity/DonateActivity$4;

    invoke-direct {p1, p0}, Lcn/mhook/activity/DonateActivity$4;-><init>(Lcn/mhook/activity/DonateActivity;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
