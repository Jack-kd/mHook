.class public Lcn/mhook/activity/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field public static activity:Landroid/app/Activity;


# instance fields
.field private contentHost:Landroid/widget/FrameLayout;

.field private currentInline:Lcn/mhook/fragment/page/InlinePage;

.field private drawer:Landroid/view/View;

.field private drawerOpened:Z

.field private drawerWidth:I

.field private gateVersion:I

.field private scrim:Landroid/view/View;

.field private sections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/fragment/FunctionCatalog$Section;",
            ">;"
        }
    .end annotation
.end field

.field private final stack:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private titleView:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetcontentHost(Lcn/mhook/activity/MainActivity;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdrawerOpened(Lcn/mhook/activity/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/activity/MainActivity;->drawerOpened:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgateVersion(Lcn/mhook/activity/MainActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/activity/MainActivity;->gateVersion:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetscrim(Lcn/mhook/activity/MainActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/MainActivity;->scrim:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsections(Lcn/mhook/activity/MainActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/MainActivity;->sections:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcloseDrawer(Lcn/mhook/activity/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->closeDrawer()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenDrawer(Lcn/mhook/activity/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->openDrawer()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenEntry(Lcn/mhook/activity/MainActivity;Lcn/mhook/fragment/NavEntry;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/MainActivity;->openEntry(Lcn/mhook/fragment/NavEntry;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderCatalog(Lcn/mhook/activity/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->renderCatalog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowMoreMenu(Lcn/mhook/activity/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->showMoreMenu(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowPage(Lcn/mhook/activity/MainActivity;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/MainActivity;->showPage(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowSearch(Lcn/mhook/activity/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->showSearch()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowXpNotice(Lcn/mhook/activity/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->showXpNotice(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 60
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, -0x1

    .line 72
    iput v0, p0, Lcn/mhook/activity/MainActivity;->gateVersion:I

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/MainActivity;->sections:Ljava/util/List;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/MainActivity;->stack:Ljava/util/List;

    return-void
.end method

.method private buildXpBanner(I)Landroid/view/View;
    .locals 3

    .line 399
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 400
    sget v1, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 401
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_warning:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 402
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x10

    .line 403
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 404
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, 0x0

    .line 405
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v1, 0x1

    .line 406
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 407
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 408
    const-string/jumbo v1, "\u6a21\u5757\u72b6\u6001\u672a\u786e\u8ba4 \u00b7 \u4f5c\u7528\u57df\u53ea\u9700\u52fe\u9009\u76ee\u6807\u5e94\u7528\uff0c\u70b9\u6b64\u67e5\u770b\u8bf4\u660e"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 409
    new-instance v1, Lcn/mhook/activity/MainActivity$8;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/MainActivity$8;-><init>(Lcn/mhook/activity/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private closeDrawer()V
    .locals 3

    .line 657
    iget-boolean v0, p0, Lcn/mhook/activity/MainActivity;->drawerOpened:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 660
    iput-boolean v0, p0, Lcn/mhook/activity/MainActivity;->drawerOpened:Z

    .line 661
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->drawer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcn/mhook/activity/MainActivity;->drawerWidth:I

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 662
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->scrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/MainActivity$12;

    invoke-direct {v1, p0}, Lcn/mhook/activity/MainActivity$12;-><init>(Lcn/mhook/activity/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 667
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private errorPage(ILjava/lang/Throwable;)Lcn/mhook/fragment/page/InlinePage;
    .locals 6

    .line 454
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 455
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 456
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 457
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 458
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcn/mhook/mhook/R$color;->md_bg:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 460
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 461
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->pageTitle(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, " \u6253\u5f00\u5931\u8d25"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 462
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v5, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 463
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 464
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 465
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 467
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 468
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 469
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    const-string/jumbo p2, "\uff08\u65e0\u8be6\u7ec6\u4fe1\u606f\uff09"

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 468
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v3, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {p2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41500000    # 13.0f

    .line 471
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 472
    div-int/lit8 v2, v2, 0x2

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v2, p2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 473
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 474
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 476
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 477
    const-string/jumbo p2, "\u5df2\u5199\u5165 Download/mhook_dump/crash_*.txt\uff0c\u53ef\u628a\u8be5\u6587\u4ef6\u53d1\u7ed9\u5f00\u53d1\u8005\u5b9a\u4f4d\u3002"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 478
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v1, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 479
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 480
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 482
    new-instance p1, Lcn/mhook/activity/MainActivity$10;

    invoke-direct {p1, p0, v0}, Lcn/mhook/activity/MainActivity$10;-><init>(Lcn/mhook/activity/MainActivity;Landroid/widget/LinearLayout;)V

    return-object p1
.end method

.method private inlinePageFor(I)Lcn/mhook/fragment/page/InlinePage;
    .locals 1

    .line 446
    :try_start_0
    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->inlinePageForInner(I)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v0

    .line 448
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->errorPage(ILjava/lang/Throwable;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    return-object p1
.end method

.method private inlinePageForInner(I)Lcn/mhook/fragment/page/InlinePage;
    .locals 1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 p1, 0x0

    return-object p1

    .line 546
    :pswitch_1
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/ForumPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/ForumPage;

    move-result-object p1

    return-object p1

    .line 544
    :pswitch_2
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/StressPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/StressPage;

    move-result-object p1

    return-object p1

    .line 512
    :pswitch_3
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/SoDumpPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/SoDumpPage;

    move-result-object p1

    return-object p1

    .line 548
    :pswitch_4
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/CloudRegisterPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/CloudRegisterPage;

    move-result-object p1

    return-object p1

    .line 542
    :pswitch_5
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/CloudUnpackPage;

    move-result-object p1

    return-object p1

    .line 540
    :pswitch_6
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/CloudAccountPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/CloudAccountPage;

    move-result-object p1

    return-object p1

    .line 532
    :pswitch_7
    const-string v0, "MK \u70ed\u4fee\u590d"

    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->xpGuard(ILjava/lang/String;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    .line 535
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/MKFixPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/MKFixPage;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 537
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->xpFallback(Ljava/lang/Throwable;Ljava/lang/String;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    return-object p1

    .line 554
    :pswitch_8
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/DonatePage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/DonatePage;

    move-result-object p1

    return-object p1

    .line 552
    :pswitch_9
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {}, Lcn/mhook/activity/ThanksActivity;->buildThanks()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcn/mhook/fragment/page/TextPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Lcn/mhook/fragment/page/TextPage;

    move-result-object p1

    return-object p1

    .line 550
    :pswitch_a
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    sget v0, Lcn/mhook/mhook/R$string;->mianze:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcn/mhook/fragment/page/TextPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Lcn/mhook/fragment/page/TextPage;

    move-result-object p1

    return-object p1

    .line 524
    :pswitch_b
    const-string/jumbo v0, "\u5e94\u7528\u884c\u4e3a\u63a7\u5236"

    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->xpGuard(ILjava/lang/String;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    if-eqz p1, :cond_1

    return-object p1

    .line 527
    :cond_1
    :try_start_1
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/AppXWPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/AppXWPage;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p1

    :catchall_1
    move-exception p1

    .line 529
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->xpFallback(Ljava/lang/Throwable;Ljava/lang/String;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    return-object p1

    .line 516
    :pswitch_c
    const-string/jumbo v0, "\u81ea\u5b9a\u4e49 Hook"

    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->xpGuard(ILjava/lang/String;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    if-eqz p1, :cond_2

    return-object p1

    .line 519
    :cond_2
    :try_start_2
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/HookPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/HookPage;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p1

    :catchall_2
    move-exception p1

    .line 521
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->xpFallback(Ljava/lang/Throwable;Ljava/lang/String;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    return-object p1

    .line 514
    :pswitch_d
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/RootlessDumpPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/RootlessDumpPage;

    move-result-object p1

    return-object p1

    .line 510
    :pswitch_e
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/SignBypassPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/SignBypassPage;

    move-result-object p1

    return-object p1

    .line 508
    :pswitch_f
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcn/mhook/fragment/page/SandboxPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;Z)Lcn/mhook/fragment/page/SandboxPage;

    move-result-object p1

    return-object p1

    .line 506
    :pswitch_10
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcn/mhook/fragment/page/SandboxPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;Z)Lcn/mhook/fragment/page/SandboxPage;

    move-result-object p1

    return-object p1

    .line 498
    :pswitch_11
    const-string/jumbo v0, "\u5185\u5b58\u5206\u6790"

    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->xpGuard(ILjava/lang/String;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    if-eqz p1, :cond_3

    return-object p1

    .line 501
    :cond_3
    :try_start_3
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/DumpPage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/DumpPage;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    return-object p1

    :catchall_3
    move-exception p1

    .line 503
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->xpFallback(Ljava/lang/Throwable;Ljava/lang/String;)Lcn/mhook/fragment/page/InlinePage;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_11
        :pswitch_0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_0
        :pswitch_0
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static isXpDependentPage(I)Z
    .locals 1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    const/16 v0, 0x12

    if-eq p0, v0, :cond_1

    const/16 v0, 0x13

    if-eq p0, v0, :cond_1

    const/16 v0, 0x19

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private openDrawer()V
    .locals 4

    .line 631
    iget-boolean v0, p0, Lcn/mhook/activity/MainActivity;->drawerOpened:Z

    if-eqz v0, :cond_0

    return-void

    .line 634
    :cond_0
    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->updateAccountHeader()V

    .line 636
    invoke-static {}, Lcn/mhook/cloud/FeatureGate;->invalidateNetwork()V

    .line 638
    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->renderCatalog()V

    .line 640
    new-instance v0, Lcn/mhook/activity/MainActivity$11;

    invoke-direct {v0, p0}, Lcn/mhook/activity/MainActivity$11;-><init>(Lcn/mhook/activity/MainActivity;)V

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lcn/mhook/cloud/FeatureGate;->refreshAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    .line 649
    iput-boolean v1, p0, Lcn/mhook/activity/MainActivity;->drawerOpened:Z

    .line 650
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->scrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 651
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->scrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 652
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->scrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 653
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->drawer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private openEntry(Lcn/mhook/fragment/NavEntry;Z)V
    .locals 1

    .line 282
    iget-object v0, p1, Lcn/mhook/fragment/NavEntry;->key:Ljava/lang/String;

    invoke-static {p0, v0}, Lcn/mhook/cloud/FeatureGate;->reason(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 284
    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 285
    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->renderCatalog()V

    return-void

    .line 288
    :cond_0
    iget v0, p1, Lcn/mhook/fragment/NavEntry;->page:I

    if-ltz v0, :cond_1

    .line 289
    iget p1, p1, Lcn/mhook/fragment/NavEntry;->page:I

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/MainActivity;->showPage(IZ)V

    return-void

    .line 291
    :cond_1
    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/MainActivity;->showFeature(Lcn/mhook/fragment/NavEntry;Z)V

    return-void
.end method

.method private openPageFromIntent(Landroid/content/Intent;)V
    .locals 10

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 124
    :cond_0
    const-string v0, "page"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    goto/16 :goto_1

    .line 129
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xf

    const/16 v2, 0xe

    const/16 v3, 0xd

    const/16 v4, 0xc

    const/16 v5, 0xa

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x1

    const/4 v9, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "sandbox"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v9, 0x11

    goto/16 :goto_0

    :sswitch_1
    const-string/jumbo v0, "settings"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v9, 0x10

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "agreement"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :cond_4
    move v9, v1

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "console"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :cond_5
    move v9, v2

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "mkfix"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_0

    :cond_6
    move v9, v3

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "forum"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_0

    :cond_7
    move v9, v4

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "cloud"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v9, 0xb

    goto/16 :goto_0

    :sswitch_7
    const-string v0, "appxw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto/16 :goto_0

    :cond_9
    move v9, v5

    goto/16 :goto_0

    :sswitch_8
    const-string/jumbo v0, "sign"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v9, 0x9

    goto/16 :goto_0

    :sswitch_9
    const-string v0, "hook"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v9, 0x8

    goto/16 :goto_0

    :sswitch_a
    const-string v0, "ebpf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_0

    :cond_c
    const/4 v9, 0x7

    goto :goto_0

    :sswitch_b
    const-string v0, "dump"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_0

    :cond_d
    const/4 v9, 0x6

    goto :goto_0

    :sswitch_c
    const-string v0, "rootless"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_0

    :cond_e
    const/4 v9, 0x5

    goto :goto_0

    :sswitch_d
    const-string v0, "register"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_0

    :cond_f
    move v9, v6

    goto :goto_0

    :sswitch_e
    const-string/jumbo v0, "thanks"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_0

    :cond_10
    move v9, v7

    goto :goto_0

    :sswitch_f
    const-string/jumbo v0, "sodump"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_0

    :cond_11
    const/4 v9, 0x2

    goto :goto_0

    :sswitch_10
    const-string v0, "account"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_12

    goto :goto_0

    :cond_12
    move v9, v8

    goto :goto_0

    :sswitch_11
    const-string v0, "donate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    goto :goto_0

    :cond_13
    const/4 v9, 0x0

    :goto_0
    packed-switch v9, :pswitch_data_0

    :goto_1
    return-void

    :pswitch_0
    move v1, v4

    goto :goto_2

    :pswitch_1
    move v1, v7

    goto :goto_2

    :pswitch_2
    const/16 v1, 0x16

    goto :goto_2

    :pswitch_3
    move v1, v6

    goto :goto_2

    :pswitch_4
    const/16 v1, 0x19

    goto :goto_2

    :pswitch_5
    const/16 v1, 0x20

    goto :goto_2

    :pswitch_6
    const/16 v1, 0x1c

    goto :goto_2

    :pswitch_7
    const/16 v1, 0x13

    goto :goto_2

    :pswitch_8
    move v1, v2

    goto :goto_2

    :pswitch_9
    const/16 v1, 0x12

    goto :goto_2

    :pswitch_a
    move v1, v3

    goto :goto_2

    :pswitch_b
    move v1, v5

    goto :goto_2

    :pswitch_c
    const/16 v1, 0x1d

    goto :goto_2

    :pswitch_d
    const/16 v1, 0x17

    goto :goto_2

    :pswitch_e
    const/16 v1, 0x1e

    goto :goto_2

    :pswitch_f
    const/16 v1, 0x1b

    goto :goto_2

    :pswitch_10
    const/16 v1, 0x18

    .line 150
    :goto_2
    :pswitch_11
    invoke-direct {p0, v1, v8}, Lcn/mhook/activity/MainActivity;->showPage(IZ)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4f0bb591 -> :sswitch_11
        -0x462c75d3 -> :sswitch_10
        -0x357745b0 -> :sswitch_f
        -0x34268937 -> :sswitch_e
        -0x2923d15d -> :sswitch_d
        -0x9e71e85 -> :sswitch_c
        0x2f39f4 -> :sswitch_b
        0x2f6753 -> :sswitch_a
        0x30f523 -> :sswitch_9
        0x35ddbd -> :sswitch_8
        0x58b84e0 -> :sswitch_7
        0x5a5de35 -> :sswitch_6
        0x5d18d21 -> :sswitch_5
        0x63231b7 -> :sswitch_4
        0x38b6e557 -> :sswitch_3
        0x3a29520a -> :sswitch_2
        0x5582bc23 -> :sswitch_1
        0x6f2fbec7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_11
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private pageTitle(I)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_5

    const/16 v0, 0xa

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/16 v0, 0x12

    if-eq p1, v0, :cond_1

    const/16 v0, 0x13

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    .line 626
    const-string/jumbo p1, "\u63a7\u5236\u53f0"

    return-object p1

    .line 623
    :pswitch_0
    const-string/jumbo p1, "\u5206\u4eab\u8bba\u575b"

    return-object p1

    .line 613
    :pswitch_1
    const-string/jumbo p1, "\u538b\u529b\u6d4b\u8bd5"

    return-object p1

    .line 599
    :pswitch_2
    const-string p1, "SoDump \u5185\u5b58\u8131\u58f3"

    return-object p1

    .line 615
    :pswitch_3
    const-string/jumbo p1, "\u6ce8\u518c\u8d26\u53f7"

    return-object p1

    .line 611
    :pswitch_4
    const-string/jumbo p1, "\u4e91\u8131\u58f3"

    return-object p1

    .line 609
    :pswitch_5
    const-string/jumbo p1, "\u8d26\u53f7\u4e0e\u79ef\u5206"

    return-object p1

    .line 607
    :pswitch_6
    const-string p1, "MK \u70ed\u4fee\u590d"

    return-object p1

    .line 621
    :pswitch_7
    const-string/jumbo p1, "\u6253\u8d4f\u652f\u6301"

    return-object p1

    .line 619
    :pswitch_8
    const-string/jumbo p1, "\u611f\u8c22\u9879\u76ee"

    return-object p1

    .line 617
    :pswitch_9
    const-string/jumbo p1, "\u7528\u6237\u534f\u8bae"

    return-object p1

    .line 601
    :pswitch_a
    const-string/jumbo p1, "\u91cd\u6253\u5305\u5206\u6790"

    return-object p1

    .line 597
    :pswitch_b
    const-string/jumbo p1, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b"

    return-object p1

    .line 595
    :pswitch_c
    const-string p1, "eBPF \u6df1\u5ea6\u8c03\u8bd5"

    return-object p1

    .line 593
    :pswitch_d
    const-string/jumbo p1, "\u6c99\u7bb1\u5206\u6790"

    return-object p1

    .line 605
    :cond_0
    const-string/jumbo p1, "\u5e94\u7528\u884c\u4e3a\u63a7\u5236"

    return-object p1

    .line 603
    :cond_1
    const-string/jumbo p1, "\u81ea\u5b9a\u4e49 Hook"

    return-object p1

    .line 589
    :cond_2
    const-string/jumbo p1, "\u8bbe\u7f6e"

    return-object p1

    .line 587
    :cond_3
    const-string/jumbo p1, "\u5e94\u7528\u4fee\u590d"

    return-object p1

    .line 591
    :cond_4
    const-string/jumbo p1, "\u5185\u5b58\u5206\u6790"

    return-object p1

    .line 585
    :cond_5
    const-string/jumbo p1, "\u52a8\u6001\u5206\u6790"

    return-object p1

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x16
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1b
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private renderCatalog()V
    .locals 6

    .line 197
    invoke-static {p0}, Lcn/mhook/fragment/FunctionCatalog;->build(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v0

    .line 198
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 199
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/fragment/FunctionCatalog$Section;

    .line 200
    new-instance v3, Lcn/mhook/fragment/FunctionCatalog$Section;

    iget-object v4, v2, Lcn/mhook/fragment/FunctionCatalog$Section;->title:Ljava/lang/String;

    invoke-direct {v3, v4}, Lcn/mhook/fragment/FunctionCatalog$Section;-><init>(Ljava/lang/String;)V

    .line 201
    iget-object v2, v2, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/fragment/NavEntry;

    .line 202
    iget-object v5, v4, Lcn/mhook/fragment/NavEntry;->key:Ljava/lang/String;

    invoke-static {p0, v5}, Lcn/mhook/cloud/FeatureGate;->visible(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 203
    iget-object v5, v3, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 206
    :cond_2
    iget-object v2, v3, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 207
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 210
    :cond_3
    iput-object v1, p0, Lcn/mhook/activity/MainActivity;->sections:Ljava/util/List;

    .line 211
    invoke-static {}, Lcn/mhook/cloud/FeatureGate;->configVersion()I

    move-result v0

    iput v0, p0, Lcn/mhook/activity/MainActivity;->gateVersion:I

    .line 212
    sget v0, Lcn/mhook/mhook/R$id;->md_drawer_items:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 213
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_4

    goto :goto_2

    .line 216
    :cond_4
    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcn/mhook/activity/MainActivity;->sections:Ljava/util/List;

    new-instance v2, Lcn/mhook/activity/MainActivity$5;

    invoke-direct {v2, p0}, Lcn/mhook/activity/MainActivity$5;-><init>(Lcn/mhook/activity/MainActivity;)V

    invoke-static {p0, v0, v1, v2}, Lcn/mhook/fragment/DrawerBuilder;->render(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;)V

    .line 229
    sget v0, Lcn/mhook/mhook/R$id;->md_user_name:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 230
    sget v1, Lcn/mhook/mhook/R$id;->md_user_sub:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 231
    new-instance v1, Lcn/mhook/activity/MainActivity$6;

    invoke-direct {v1, p0}, Lcn/mhook/activity/MainActivity$6;-><init>(Lcn/mhook/activity/MainActivity;)V

    if-eqz v0, :cond_5

    .line 239
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_5

    .line 243
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_5

    .line 246
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    :cond_5
    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->updateAccountHeader()V

    .line 251
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->scrim:Landroid/view/View;

    if-eqz v0, :cond_6

    .line 252
    new-instance v1, Lcn/mhook/activity/MainActivity$7;

    invoke-direct {v1, p0}, Lcn/mhook/activity/MainActivity$7;-><init>(Lcn/mhook/activity/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_6
    :goto_2
    return-void
.end method

.method private setupAppBar()V
    .locals 2

    .line 154
    sget v0, Lcn/mhook/mhook/R$id;->md_btn_menu:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 156
    new-instance v1, Lcn/mhook/activity/MainActivity$2;

    invoke-direct {v1, p0}, Lcn/mhook/activity/MainActivity$2;-><init>(Lcn/mhook/activity/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    :cond_0
    sget v0, Lcn/mhook/mhook/R$id;->md_btn_search:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 169
    new-instance v1, Lcn/mhook/activity/MainActivity$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/MainActivity$3;-><init>(Lcn/mhook/activity/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    :cond_1
    sget v0, Lcn/mhook/mhook/R$id;->md_btn_more:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 178
    new-instance v1, Lcn/mhook/activity/MainActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/activity/MainActivity$4;-><init>(Lcn/mhook/activity/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-void
.end method

.method private showFeature(Lcn/mhook/fragment/NavEntry;Z)V
    .locals 4

    .line 561
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 564
    :cond_0
    invoke-static {p0, v0, p1}, Lcn/mhook/fragment/FeaturePageBuilder;->build(Landroid/app/Activity;Landroid/view/ViewGroup;Lcn/mhook/fragment/NavEntry;)Landroid/view/View;

    move-result-object v0

    .line 565
    iget-object v1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 566
    iget-object v1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 568
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    if-eqz v0, :cond_1

    .line 570
    :try_start_0
    invoke-interface {v0}, Lcn/mhook/fragment/page/InlinePage;->onShow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 574
    :catchall_0
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->titleView:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 575
    iget-object v1, p1, Lcn/mhook/fragment/NavEntry;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    if-eqz p2, :cond_3

    .line 578
    iget-object p2, p0, Lcn/mhook/activity/MainActivity;->stack:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_0
    return-void
.end method

.method private showMoreMenu(Landroid/view/View;)V
    .locals 5

    .line 746
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-direct {v0, p0, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 747
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string/jumbo v1, "\u8bbe\u7f6e"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {p1, v2, v3, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 748
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string/jumbo v1, "\u68c0\u67e5\u66f4\u65b0"

    const/4 v4, 0x2

    invoke-interface {p1, v2, v4, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 749
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string/jumbo v1, "\u611f\u8c22\u9879\u76ee"

    const/4 v3, 0x3

    invoke-interface {p1, v2, v3, v4, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 750
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const/4 v1, 0x4

    const-string/jumbo v4, "\u6253\u8d4f\u652f\u6301"

    invoke-interface {p1, v2, v1, v3, v4}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 751
    new-instance p1, Lcn/mhook/activity/MainActivity$16;

    invoke-direct {p1, p0}, Lcn/mhook/activity/MainActivity$16;-><init>(Lcn/mhook/activity/MainActivity;)V

    invoke-virtual {v0, p1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 772
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method private showPage(IZ)V
    .locals 6

    .line 296
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 301
    :cond_0
    invoke-static {p1}, Lcn/mhook/cloud/FeatureGate;->keyForPage(I)Ljava/lang/String;

    move-result-object v0

    .line 300
    invoke-static {p0, v0}, Lcn/mhook/cloud/FeatureGate;->reason(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 303
    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 308
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    if-eqz v0, :cond_2

    .line 310
    :try_start_0
    invoke-interface {v0}, Lcn/mhook/fragment/page/InlinePage;->onRelease()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 313
    iput-object v0, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 316
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, v0}, Lcn/mhook/fragment/ConsolePageBuilder;->build(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    .line 318
    :cond_3
    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->inlinePageFor(I)Lcn/mhook/fragment/page/InlinePage;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 320
    iput-object v0, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    .line 321
    invoke-interface {v0}, Lcn/mhook/fragment/page/InlinePage;->getView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    .line 323
    :cond_4
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p0, v0, p1}, Lcn/mhook/fragment/HomePageBuilder;->build(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v0

    .line 326
    :goto_0
    iget-object v1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 329
    invoke-static {p1}, Lcn/mhook/activity/MainActivity;->isXpDependentPage(I)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_5

    invoke-static {}, Lcn/mhook/xp/XpGuard;->available()Z

    move-result v1

    if-nez v1, :cond_5

    .line 331
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x42300000    # 44.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 332
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 334
    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 335
    iget-object v4, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->buildXpBanner(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x30

    invoke-direct {v4, v2, v1, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 340
    :cond_5
    iget-object v1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    :goto_1
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    if-eqz v0, :cond_6

    .line 345
    :try_start_1
    invoke-interface {v0}, Lcn/mhook/fragment/page/InlinePage;->onShow()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 349
    :catchall_1
    :cond_6
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->titleView:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 350
    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->pageTitle(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    if-eqz p2, :cond_8

    .line 353
    iget-object p2, p0, Lcn/mhook/activity/MainActivity;->stack:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    :goto_2
    return-void
.end method

.method private showSearch()V
    .locals 9

    .line 672
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 673
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 674
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const/4 v3, 0x0

    .line 675
    invoke-virtual {v0, v2, v2, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 677
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 678
    const-string/jumbo v3, "\u641c\u7d22\u529f\u80fd\uff0c\u4f8b\u5982\uff1a\u8131\u58f3 / Hook / \u8fc7\u7b7e"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 679
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 680
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 683
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 684
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 685
    new-instance v5, Landroid/widget/ArrayAdapter;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const v7, 0x1090003

    invoke-direct {v5, p0, v7, v6}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 687
    invoke-virtual {v1, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 688
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 690
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x43960000    # 300.0f

    mul-float/2addr v7, v8

    float-to-int v7, v7

    invoke-direct {v6, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 688
    invoke-virtual {v0, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 692
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u641c\u7d22\u529f\u80fd"

    .line 693
    invoke-virtual {v4, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 694
    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v4, "\u5173\u95ed"

    const/4 v6, 0x0

    .line 695
    invoke-virtual {v0, v4, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 696
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 698
    new-instance v4, Lcn/mhook/activity/MainActivity$13;

    invoke-direct {v4, p0, v2, v3, v5}, Lcn/mhook/activity/MainActivity$13;-><init>(Lcn/mhook/activity/MainActivity;Landroid/widget/EditText;Ljava/util/List;Landroid/widget/ArrayAdapter;)V

    .line 716
    new-instance v5, Lcn/mhook/activity/MainActivity$14;

    invoke-direct {v5, p0, v4}, Lcn/mhook/activity/MainActivity$14;-><init>(Lcn/mhook/activity/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 730
    new-instance v2, Lcn/mhook/activity/MainActivity$15;

    invoke-direct {v2, p0, v3, v0}, Lcn/mhook/activity/MainActivity$15;-><init>(Lcn/mhook/activity/MainActivity;Ljava/util/List;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 741
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    .line 742
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showXpNotice(I)V
    .locals 4

    .line 419
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 421
    :try_start_0
    invoke-interface {v0}, Lcn/mhook/fragment/page/InlinePage;->onRelease()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 424
    :catchall_0
    iput-object v1, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    .line 426
    :cond_0
    invoke-static {p1}, Lcn/mhook/activity/MainActivity;->xpFeature(I)Ljava/lang/String;

    move-result-object v0

    .line 427
    iget-object v2, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    new-instance v3, Lcn/mhook/activity/MainActivity$9;

    invoke-direct {v3, p0, p1}, Lcn/mhook/activity/MainActivity$9;-><init>(Lcn/mhook/activity/MainActivity;I)V

    invoke-static {p0, v2, v0, v1, v3}, Lcn/mhook/fragment/page/XpNoticePage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcn/mhook/fragment/page/XpNoticePage;

    move-result-object p1

    .line 434
    iput-object p1, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    .line 435
    invoke-virtual {p1}, Lcn/mhook/fragment/page/XpNoticePage;->getView()Landroid/view/View;

    move-result-object p1

    .line 436
    iget-object v1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 437
    iget-object v1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 439
    iget-object p1, p0, Lcn/mhook/activity/MainActivity;->titleView:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 440
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u6a21\u5757\u72b6\u6001"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private startAppInfo()V
    .locals 2

    .line 776
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/MainActivity$17;

    invoke-direct {v1, p0}, Lcn/mhook/activity/MainActivity$17;-><init>(Lcn/mhook/activity/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 781
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private updateAccountHeader()V
    .locals 5

    .line 263
    sget v0, Lcn/mhook/mhook/R$id;->md_user_name:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 264
    sget v1, Lcn/mhook/mhook/R$id;->md_user_sub:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 265
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v2

    if-eqz v0, :cond_2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 267
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->vipActive(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    move v4, v3

    .line 268
    :goto_0
    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    if-eqz v2, :cond_1

    .line 270
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->userName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    const-string/jumbo v3, "\u672a\u767b\u5f55"

    .line 269
    :goto_1
    invoke-static {p0, v3, v4}, Lcn/mhook/widget/VipBadge;->name(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    if-eqz v1, :cond_4

    if-eqz v2, :cond_3

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->credits(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u79ef\u5206"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 275
    :cond_3
    const-string/jumbo v0, "\u70b9\u6b64\u767b\u5f55"

    .line 273
    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    return-void
.end method

.method private xpFallback(Ljava/lang/Throwable;Ljava/lang/String;)Lcn/mhook/fragment/page/InlinePage;
    .locals 1

    .line 373
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p2, p1}, Lcn/mhook/fragment/page/XpNoticePage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Lcn/mhook/fragment/page/XpNoticePage;

    move-result-object p1

    return-object p1
.end method

.method private static xpFeature(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_3

    const/16 v0, 0x19

    if-eq p0, v0, :cond_2

    const/16 v0, 0x12

    if-eq p0, v0, :cond_1

    const/16 v0, 0x13

    if-eq p0, v0, :cond_0

    .line 394
    const-string/jumbo p0, "\u8be5\u529f\u80fd"

    return-object p0

    .line 390
    :cond_0
    const-string/jumbo p0, "\u5e94\u7528\u884c\u4e3a\u63a7\u5236"

    return-object p0

    .line 388
    :cond_1
    const-string/jumbo p0, "\u81ea\u5b9a\u4e49 Hook"

    return-object p0

    .line 392
    :cond_2
    const-string p0, "MK \u70ed\u4fee\u590d"

    return-object p0

    .line 386
    :cond_3
    const-string/jumbo p0, "\u5185\u5b58\u5206\u6790"

    return-object p0
.end method

.method private xpGuard(ILjava/lang/String;)Lcn/mhook/fragment/page/InlinePage;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 793
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 794
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    if-eqz v0, :cond_0

    .line 795
    invoke-interface {v0, p1, p2, p3}, Lcn/mhook/fragment/page/InlinePage;->onActivityResult(IILandroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .line 801
    iget-boolean v0, p0, Lcn/mhook/activity/MainActivity;->drawerOpened:Z

    if-eqz v0, :cond_0

    .line 802
    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->closeDrawer()V

    return-void

    .line 806
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->currentInline:Lcn/mhook/fragment/page/InlinePage;

    if-eqz v0, :cond_1

    .line 808
    :try_start_0
    invoke-interface {v0}, Lcn/mhook/fragment/page/InlinePage;->onBackPressed()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 814
    :catchall_0
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_4

    .line 815
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 816
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 817
    instance-of v1, v0, Ljava/lang/Integer;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 818
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0, v2}, Lcn/mhook/activity/MainActivity;->showPage(IZ)V

    goto :goto_0

    .line 819
    :cond_2
    instance-of v1, v0, Lcn/mhook/fragment/NavEntry;

    if-eqz v1, :cond_3

    .line 820
    check-cast v0, Lcn/mhook/fragment/NavEntry;

    invoke-direct {p0, v0, v2}, Lcn/mhook/activity/MainActivity;->showFeature(Lcn/mhook/fragment/NavEntry;Z)V

    :cond_3
    :goto_0
    return-void

    .line 824
    :cond_4
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 83
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 84
    sput-object p0, Lcn/mhook/activity/MainActivity;->activity:Landroid/app/Activity;

    .line 85
    sget p1, Lcn/mhook/mhook/R$layout;->activity_main:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/MainActivity;->setContentView(I)V

    .line 87
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 89
    sget p1, Lcn/mhook/mhook/R$id;->md_title:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/MainActivity;->titleView:Landroid/widget/TextView;

    .line 90
    sget p1, Lcn/mhook/mhook/R$id;->md_content:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcn/mhook/activity/MainActivity;->contentHost:Landroid/widget/FrameLayout;

    .line 91
    sget p1, Lcn/mhook/mhook/R$id;->md_drawer:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/MainActivity;->drawer:Landroid/view/View;

    .line 92
    sget p1, Lcn/mhook/mhook/R$id;->md_scrim:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/MainActivity;->scrim:Landroid/view/View;

    .line 93
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x43980000    # 304.0f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcn/mhook/activity/MainActivity;->drawerWidth:I

    .line 94
    iget-object v0, p0, Lcn/mhook/activity/MainActivity;->drawer:Landroid/view/View;

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    .line 96
    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->renderCatalog()V

    .line 97
    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->setupAppBar()V

    const/4 p1, 0x4

    const/4 v0, 0x1

    .line 98
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->showPage(IZ)V

    .line 100
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcn/mhook/activity/MainActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/MainActivity$1;-><init>(Lcn/mhook/activity/MainActivity;)V

    const-wide/16 v1, 0x9c4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 115
    invoke-direct {p0}, Lcn/mhook/activity/MainActivity;->startAppInfo()V

    .line 116
    invoke-virtual {p0}, Lcn/mhook/activity/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->openPageFromIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 837
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 840
    :catchall_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 786
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 787
    invoke-virtual {p0, p1}, Lcn/mhook/activity/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 788
    invoke-direct {p0, p1}, Lcn/mhook/activity/MainActivity;->openPageFromIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public onReceiveMsg(Lcn/mhook/mhook/EventMessage;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 829
    invoke-virtual {p1}, Lcn/mhook/mhook/EventMessage;->getType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcn/mhook/mhook/EventMessage;->getType()Ljava/lang/String;

    move-result-object p1

    const-string v0, "goHome"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    const/4 v0, 0x1

    .line 830
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->showPage(IZ)V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 189
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public openInlinePage(I)V
    .locals 1

    const/4 v0, 0x1

    .line 360
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/MainActivity;->showPage(IZ)V

    return-void
.end method
