.class public Lcn/mhook/activity/UserAgreementActivity;
.super Landroid/app/Activity;
.source "UserAgreementActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 17
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 18
    sget p1, Lcn/mhook/mhook/R$layout;->activity_text_page:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/UserAgreementActivity;->setContentView(I)V

    .line 20
    sget p1, Lcn/mhook/mhook/R$id;->page_title:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/UserAgreementActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const-string/jumbo v0, "\u7528\u6237\u534f\u8bae"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    sget p1, Lcn/mhook/mhook/R$id;->page_content:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/UserAgreementActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    sget v0, Lcn/mhook/mhook/R$string;->mianze:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 23
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/UserAgreementActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/UserAgreementActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/UserAgreementActivity$1;-><init>(Lcn/mhook/activity/UserAgreementActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
