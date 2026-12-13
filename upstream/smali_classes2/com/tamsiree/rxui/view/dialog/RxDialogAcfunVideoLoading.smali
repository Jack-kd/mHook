.class public Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;
.super Lcom/tamsiree/rxui/view/dialog/RxDialog;
.source "RxDialogAcfunVideoLoading.java"


# instance fields
.field private loadingText:[Ljava/lang/String;

.field private loading_progressBar:Landroid/widget/ProgressBar;

.field private tv_reminder:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 24
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x6

    .line 21
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u5bf9\u7684\uff0c\u575a\u6301\uff1b\u9519\u7684\uff0c\u653e\u5f03\uff01"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u4f60\u82e5\u5b89\u597d\uff0c\u4fbf\u662f\u6674\u5929\u3002"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u8d70\u5f97\u592a\u5feb\uff0c\u7075\u9b42\u90fd\u8ddf\u4e0d\u4e0a\u4e86\u3002"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\u751f\u6c14\u662f\u62ff\u522b\u4eba\u7684\u9519\u8bef\u60e9\u7f5a\u81ea\u5df1\u3002"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\u8ba9\u672a\u6765\u5230\u6765\uff0c\u8ba9\u8fc7\u53bb\u8fc7\u53bb\u3002"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "\u6bcf\u4e00\u79cd\u521b\u4f24\uff0c\u90fd\u662f\u4e00\u79cd\u6210\u719f\u3002"

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->loadingText:[Ljava/lang/String;

    .line 25
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/tamsiree/rxui/R$layout;->dialog_loading_progress_acfun_video:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 27
    sget v0, Lcom/tamsiree/rxui/R$id;->loading_progressBar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->loading_progressBar:Landroid/widget/ProgressBar;

    .line 28
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 29
    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->loadingText:[Ljava/lang/String;

    array-length v1, v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 30
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_reminder:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->tv_reminder:Landroid/widget/TextView;

    .line 31
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->loadingText:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->setContentView(Landroid/view/View;)V

    .line 33
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->getLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/16 v0, 0x11

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    return-void
.end method


# virtual methods
.method public getLoadingBar()Landroid/widget/ProgressBar;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->loading_progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method public getReminderView()Landroid/widget/TextView;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogAcfunVideoLoading;->tv_reminder:Landroid/widget/TextView;

    return-object v0
.end method
