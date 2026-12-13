.class public Lcn/mhook/activity/TextEditorActivity;
.super Landroid/app/Activity;
.source "TextEditorActivity.java"


# static fields
.field public static final EXTRA_RESULT:Ljava/lang/String; = "te_result"

.field public static final EXTRA_TEXT:Ljava/lang/String; = "te_text"

.field public static final EXTRA_TITLE:Ljava/lang/String; = "te_title"


# instance fields
.field private btnWrap:Landroid/widget/TextView;

.field private et:Landroid/widget/EditText;

.field private hscroll:Landroid/widget/HorizontalScrollView;

.field private original:Ljava/lang/String;

.field private tvStatus:Landroid/widget/TextView;

.field private wrapped:Z


# direct methods
.method static bridge synthetic -$$Nest$mupdateStatus(Lcn/mhook/activity/TextEditorActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/TextEditorActivity;->updateStatus()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 33
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/TextEditorActivity;->original:Ljava/lang/String;

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcn/mhook/activity/TextEditorActivity;->wrapped:Z

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 108
    invoke-virtual {p0}, Lcn/mhook/activity/TextEditorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private updateStatus()V
    .locals 5

    .line 98
    iget-object v0, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 99
    const-string v1, "\n"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    .line 100
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    .line 101
    iget-object v3, p0, Lcn/mhook/activity/TextEditorActivity;->original:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 102
    iget-object v3, p0, Lcn/mhook/activity/TextEditorActivity;->tvStatus:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_0

    const-string/jumbo v0, "\u25cf \u5df2\u4fee\u6539   "

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "\u672a\u4fee\u6539   "

    :goto_0
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u884c \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5b57\u8282"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 104
    iget-boolean v1, p0, Lcn/mhook/activity/TextEditorActivity;->wrapped:Z

    if-eqz v1, :cond_1

    const-string v1, " \u00b7 \u81ea\u52a8\u6362\u884c"

    goto :goto_1

    :cond_1
    const-string v1, " \u00b7 \u6a2a\u5411\u6eda\u52a8"

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 102
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$cn-mhook-activity-TextEditorActivity(Landroid/view/View;)V
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcn/mhook/activity/TextEditorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$cn-mhook-activity-TextEditorActivity(Landroid/view/View;)V
    .locals 2

    .line 63
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 64
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 65
    const-string/jumbo v1, "te_result"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 66
    invoke-virtual {p0, p1, v0}, Lcn/mhook/activity/TextEditorActivity;->setResult(ILandroid/content/Intent;)V

    .line 67
    invoke-virtual {p0}, Lcn/mhook/activity/TextEditorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$2$cn-mhook-activity-TextEditorActivity(Landroid/view/View;)V
    .locals 1

    .line 71
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    iget-object v0, p0, Lcn/mhook/activity/TextEditorActivity;->original:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 72
    const-string/jumbo p1, "\u5df2\u6062\u590d\u4e3a\u539f\u59cb\u5185\u5bb9\uff08\u672a\u4fdd\u5b58\uff09"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$3$cn-mhook-activity-TextEditorActivity(Landroid/view/View;)V
    .locals 3

    .line 76
    iget-boolean p1, p0, Lcn/mhook/activity/TextEditorActivity;->wrapped:Z

    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lcn/mhook/activity/TextEditorActivity;->wrapped:Z

    .line 77
    iget-object v0, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHorizontallyScrolling(Z)V

    .line 78
    iget-boolean p1, p0, Lcn/mhook/activity/TextEditorActivity;->wrapped:Z

    const/4 v0, -0x1

    if-eqz p1, :cond_0

    .line 79
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->hscroll:Landroid/widget/HorizontalScrollView;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 80
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setMinWidth(I)V

    goto :goto_0

    .line 85
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    const/16 v0, 0x140

    invoke-direct {p0, v0}, Lcn/mhook/activity/TextEditorActivity;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setMinWidth(I)V

    .line 90
    :goto_0
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->btnWrap:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcn/mhook/activity/TextEditorActivity;->wrapped:Z

    if-eqz v0, :cond_1

    const-string/jumbo v0, "\u6a2a\u5411\u6eda\u52a8"

    goto :goto_1

    :cond_1
    const-string/jumbo v0, "\u81ea\u52a8\u6362\u884c"

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    invoke-direct {p0}, Lcn/mhook/activity/TextEditorActivity;->updateStatus()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 38
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    sget p1, Lcn/mhook/mhook/R$layout;->activity_text_editor:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/TextEditorActivity;->setContentView(I)V

    .line 41
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/TextEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/TextEditorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcn/mhook/activity/TextEditorActivity$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/activity/TextEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 43
    sget p1, Lcn/mhook/mhook/R$id;->tv_title:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/TextEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 44
    sget v0, Lcn/mhook/mhook/R$id;->et_text:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/TextEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    .line 45
    sget v0, Lcn/mhook/mhook/R$id;->tv_status:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/TextEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/activity/TextEditorActivity;->tvStatus:Landroid/widget/TextView;

    .line 46
    sget v0, Lcn/mhook/mhook/R$id;->btn_wrap:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/TextEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/activity/TextEditorActivity;->btnWrap:Landroid/widget/TextView;

    .line 47
    sget v0, Lcn/mhook/mhook/R$id;->hscroll:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/TextEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Lcn/mhook/activity/TextEditorActivity;->hscroll:Landroid/widget/HorizontalScrollView;

    .line 49
    invoke-virtual {p0}, Lcn/mhook/activity/TextEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v2, v1

    goto :goto_0

    .line 50
    :cond_0
    const-string/jumbo v2, "te_title"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    .line 51
    :cond_1
    const-string/jumbo v1, "te_text"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    if-eqz v2, :cond_2

    .line 52
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    if-nez v1, :cond_3

    .line 53
    const-string v1, ""

    :cond_3
    iput-object v1, p0, Lcn/mhook/activity/TextEditorActivity;->original:Ljava/lang/String;

    .line 54
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 55
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 56
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->et:Landroid/widget/EditText;

    new-instance v0, Lcn/mhook/activity/TextEditorActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/TextEditorActivity$1;-><init>(Lcn/mhook/activity/TextEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 62
    sget p1, Lcn/mhook/mhook/R$id;->btn_save:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/TextEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/TextEditorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/TextEditorActivity$$ExternalSyntheticLambda1;-><init>(Lcn/mhook/activity/TextEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    sget p1, Lcn/mhook/mhook/R$id;->btn_reset:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/TextEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/TextEditorActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/TextEditorActivity$$ExternalSyntheticLambda2;-><init>(Lcn/mhook/activity/TextEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity;->btnWrap:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/TextEditorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/TextEditorActivity$$ExternalSyntheticLambda3;-><init>(Lcn/mhook/activity/TextEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    invoke-direct {p0}, Lcn/mhook/activity/TextEditorActivity;->updateStatus()V

    return-void
.end method
