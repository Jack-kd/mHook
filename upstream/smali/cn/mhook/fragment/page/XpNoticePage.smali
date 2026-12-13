.class public Lcn/mhook/fragment/page/XpNoticePage;
.super Ljava/lang/Object;
.source "XpNoticePage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# instance fields
.field private final detail:Ljava/lang/String;

.field private final feature:Ljava/lang/String;

.field private final host:Landroid/app/Activity;

.field private final onBack:Ljava/lang/Runnable;

.field private final root:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/XpNoticePage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/XpNoticePage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonBack(Lcn/mhook/fragment/page/XpNoticePage;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/XpNoticePage;->onBack:Ljava/lang/Runnable;

    return-object p0
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage;->host:Landroid/app/Activity;

    .line 39
    iput-object p3, p0, Lcn/mhook/fragment/page/XpNoticePage;->feature:Ljava/lang/String;

    .line 40
    iput-object p4, p0, Lcn/mhook/fragment/page/XpNoticePage;->detail:Ljava/lang/String;

    .line 41
    iput-object p5, p0, Lcn/mhook/fragment/page/XpNoticePage;->onBack:Ljava/lang/Runnable;

    .line 42
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p3, Lcn/mhook/mhook/R$layout;->page_xp_notice:I

    const/4 p4, 0x0

    invoke-virtual {p1, p3, p2, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage;->root:Landroid/view/View;

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Lcn/mhook/fragment/page/XpNoticePage;
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-static {p0, p1, p2, p3, v0}, Lcn/mhook/fragment/page/XpNoticePage;->create(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcn/mhook/fragment/page/XpNoticePage;

    move-result-object p0

    return-object p0
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcn/mhook/fragment/page/XpNoticePage;
    .locals 6

    .line 31
    new-instance v0, Lcn/mhook/fragment/page/XpNoticePage;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcn/mhook/fragment/page/XpNoticePage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 32
    invoke-direct {v0}, Lcn/mhook/fragment/page/XpNoticePage;->initViews()V

    return-object v0
.end method

.method private initViews()V
    .locals 5

    .line 55
    iget-object v0, p0, Lcn/mhook/fragment/page/XpNoticePage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/fragment/page/XpNoticePage;->feature:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u6a21\u5757\u72b6\u6001"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/XpNoticePage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_reason:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 60
    iget-object v1, p0, Lcn/mhook/fragment/page/XpNoticePage;->root:Landroid/view/View;

    sget v2, Lcn/mhook/mhook/R$id;->tv_steps:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 61
    invoke-static {}, Lcn/mhook/xp/XpGuard;->frameworkPresent()Z

    move-result v2

    .line 62
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u300c"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcn/mhook/fragment/page/XpNoticePage;->feature:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "\u300d\u7684\u529f\u80fd\u9700\u8981\u5728\u76ee\u6807\u5e94\u7528\u8fdb\u7a0b\u91cc\u7531 Xposed \u6a21\u5757\u6ce8\u5165\u624d\u80fd\u751f\u6548\u3002"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v2, :cond_1

    .line 64
    const-string/jumbo v2, "\u5df2\u68c0\u6d4b\u5230 Xposed \u6846\u67b6\uff0c\u4f46\u6682\u65f6\u65e0\u6cd5\u786e\u8ba4\u672c\u6a21\u5757\u5df2\u88ab\u6846\u67b6\u52a0\u8f7d\u3002"

    goto :goto_0

    .line 65
    :cond_1
    const-string/jumbo v2, "\u672a\u68c0\u6d4b\u5230 Xposed \u6846\u67b6\uff0c\u6216\u672c\u6a21\u5757\u5c1a\u672a\u542f\u7528\u3002"

    :goto_0
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n\u6ce8\u610f\uff1aLSPosed \u4e0d\u5141\u8bb8\u628a\u6a21\u5757\u81ea\u8eab\u52a0\u5165\u4f5c\u7528\u57df\uff0c\u672c\u5e94\u7528\u65e0\u9700\u3001\u4e5f\u4e0d\u80fd\u52fe\u9009\u81ea\u5df1\uff1b\u53ea\u8981\u5728\u4f5c\u7528\u57df\u91cc\u52fe\u9009\u4f60\u8981\u64cd\u4f5c\u7684\u76ee\u6807\u5e94\u7528\u5373\u53ef\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 68
    iget-object v3, p0, Lcn/mhook/fragment/page/XpNoticePage;->detail:Ljava/lang/String;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\n\n\u8bca\u65ad\u4fe1\u606f\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcn/mhook/fragment/page/XpNoticePage;->detail:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    :goto_1
    const-string v3, ""

    :goto_2
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 62
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    const-string v0, "1. \u6253\u5f00 LSPosed \u7ba1\u7406\u5668\n2. \u6a21\u5757\u5217\u8868\u91cc\u542f\u7528\u300cmhook Pro\u300d\uff08\u5305\u540d xm.mhook.pro\uff09\n3. \u4f5c\u7528\u57df\u53ea\u52fe\u9009\u8981\u64cd\u4f5c\u7684\u76ee\u6807\u5e94\u7528\uff0c\u4e0d\u8981\u52fe\u9009\u672c\u5e94\u7528\n4. \u5f3a\u5236\u505c\u6b62\u76ee\u6807\u5e94\u7528\u540e\u91cd\u65b0\u542f\u52a8\u5b83\n5. \u91cd\u542f\u672c\u5e94\u7528\uff0c\u56de\u5230\u8fd9\u91cc\u70b9\u300c\u91cd\u65b0\u68c0\u6d4b\u300d"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    iget-object v0, p0, Lcn/mhook/fragment/page/XpNoticePage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_retry:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/XpNoticePage$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/XpNoticePage$1;-><init>(Lcn/mhook/fragment/page/XpNoticePage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    iget-object v0, p0, Lcn/mhook/fragment/page/XpNoticePage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_enter:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 89
    iget-object v1, p0, Lcn/mhook/fragment/page/XpNoticePage;->onBack:Ljava/lang/Runnable;

    if-nez v1, :cond_4

    const/16 v1, 0x8

    .line 90
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4
    const/4 v1, 0x0

    .line 92
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 93
    new-instance v1, Lcn/mhook/fragment/page/XpNoticePage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/XpNoticePage$2;-><init>(Lcn/mhook/fragment/page/XpNoticePage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5
    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 47
    iget-object v0, p0, Lcn/mhook/fragment/page/XpNoticePage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method
