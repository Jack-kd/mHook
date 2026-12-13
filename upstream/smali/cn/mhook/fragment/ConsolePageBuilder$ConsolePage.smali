.class final Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/fragment/ConsolePageBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ConsolePage"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field accountLoading:Z

.field private final autoTick:Ljava/lang/Runnable;

.field final cards:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final content:Landroid/widget/LinearLayout;

.field final empty:Landroid/widget/TextView;

.field final handler:Landroid/os/Handler;

.field lastAccountAt:J

.field final list:Landroid/widget/LinearLayout;

.field manualRefreshing:Z

.field final pill:Landroid/widget/TextView;

.field final root:Landroid/view/View;

.field scanning:Z

.field final scroll:Landroid/widget/ScrollView;

.field final sub:Landroid/widget/TextView;

.field final swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.field final title:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$mapply(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->apply(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbindAccountTexts(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->bindAccountTexts()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishManual(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->finishManual()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->refresh(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshAccount(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->refreshAccount(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartAuto(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->startAuto()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopAuto(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->stopAuto()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mvisible(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)Z
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->visible()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smpathOf(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->pathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->handler:Landroid/os/Handler;

    .line 78
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->cards:Ljava/util/LinkedHashMap;

    .line 209
    new-instance v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$5;

    invoke-direct {v0, p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$5;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    iput-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->autoTick:Ljava/lang/Runnable;

    .line 86
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    .line 87
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->fragment_console:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->root:Landroid/view/View;

    .line 88
    sget p2, Lcn/mhook/mhook/R$id;->console_refresh:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 89
    sget p2, Lcn/mhook/mhook/R$id;->console_scroll:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ScrollView;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->scroll:Landroid/widget/ScrollView;

    .line 90
    invoke-virtual {p2, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->content:Landroid/widget/LinearLayout;

    .line 91
    sget p2, Lcn/mhook/mhook/R$id;->console_recent:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    .line 92
    sget p2, Lcn/mhook/mhook/R$id;->console_empty:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->empty:Landroid/widget/TextView;

    .line 93
    sget p2, Lcn/mhook/mhook/R$id;->console_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->title:Landroid/widget/TextView;

    .line 94
    sget p2, Lcn/mhook/mhook/R$id;->console_sub:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->sub:Landroid/widget/TextView;

    .line 95
    sget p2, Lcn/mhook/mhook/R$id;->console_license_pill:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->pill:Landroid/widget/TextView;

    .line 97
    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->bindHeader()V

    .line 98
    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->bindSwipe()V

    .line 99
    new-instance p2, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$1;

    invoke-direct {p2, p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$1;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 112
    invoke-direct {p0, v1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->refresh(Z)V

    .line 113
    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 114
    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->startAuto()V

    :cond_0
    return-void
.end method

.method private apply(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 290
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->empty:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 291
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 293
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    goto/16 :goto_7

    .line 299
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->cards:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    .line 300
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_5

    .line 301
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 303
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 304
    invoke-static {v6}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->pathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    .line 310
    :cond_4
    iget-object v2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 311
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    move v2, v4

    goto :goto_1

    .line 316
    :cond_5
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->content:Landroid/widget/LinearLayout;

    if-nez v0, :cond_6

    move v0, v1

    goto :goto_2

    :cond_6
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    .line 317
    :goto_2
    iget-object v3, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->scroll:Landroid/widget/ScrollView;

    if-nez v3, :cond_7

    move v3, v1

    goto :goto_3

    :cond_7
    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    :goto_3
    move v5, v1

    .line 320
    :goto_4
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_9

    .line 321
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 322
    invoke-static {v6}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->pathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    .line 323
    iget-object v8, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->cards:Ljava/util/LinkedHashMap;

    invoke-virtual {v8, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    if-nez v8, :cond_8

    .line 325
    invoke-direct {p0, v6}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->card(Ljava/io/File;)Landroid/view/View;

    move-result-object v2

    .line 326
    iget-object v6, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->cards:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v7, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    iget-object v6, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v6, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    move v2, v4

    goto :goto_5

    .line 330
    :cond_8
    invoke-direct {p0, v8, v6}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->updateCard(Landroid/view/View;Ljava/io/File;)V

    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 335
    :cond_9
    :goto_6
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_b

    .line 336
    iget-object v5, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->cards:Ljava/util/LinkedHashMap;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-static {v6}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->pathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    if-eqz v5, :cond_a

    .line 337
    iget-object v6, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    if-eq v6, v5, :cond_a

    .line 338
    iget-object v2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 339
    iget-object v2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    move v2, v4

    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_b
    if-eqz v2, :cond_c

    .line 346
    iget-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->scroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_c

    if-lez v3, :cond_c

    .line 347
    iget-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    new-instance v1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$7;

    invoke-direct {v1, p0, v0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$7;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;I)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    :cond_c
    :goto_7
    return-void
.end method

.method private bindAccountTexts()V
    .locals 6

    .line 139
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v0

    .line 140
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->title:Landroid/widget/TextView;

    const-string/jumbo v2, "\u672a\u767b\u5f55"

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 141
    iget-object v3, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcn/mhook/cloud/CloudApi;->vipActive(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v1

    .line 142
    :goto_0
    iget-object v4, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->title:Landroid/widget/TextView;

    invoke-virtual {v4, v1, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 143
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->title:Landroid/widget/TextView;

    iget-object v4, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 144
    invoke-static {v4}, Lcn/mhook/cloud/CloudApi;->userName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    move-object v5, v2

    .line 143
    :goto_1
    invoke-static {v4, v5, v3}, Lcn/mhook/widget/VipBadge;->name(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    :cond_2
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->sub:Landroid/widget/TextView;

    if-eqz v1, :cond_4

    if-eqz v0, :cond_3

    .line 147
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-static {v4}, Lcn/mhook/cloud/CloudApi;->credits(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u79ef\u5206"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    const-string/jumbo v3, "\u70b9\u6b64\u767b\u5f55\u8d26\u53f7"

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :cond_4
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->pill:Landroid/widget/TextView;

    if-eqz v1, :cond_8

    if-eqz v0, :cond_5

    .line 151
    const-string/jumbo v2, "\u5df2\u767b\u5f55"

    :cond_5
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->pill:Landroid/widget/TextView;

    iget-object v2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v0, :cond_6

    .line 153
    sget v3, Lcn/mhook/mhook/R$color;->md_success:I

    goto :goto_3

    :cond_6
    sget v3, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    .line 152
    :goto_3
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 154
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->pill:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 155
    sget v0, Lcn/mhook/mhook/R$drawable;->md_pill_success:I

    goto :goto_4

    :cond_7
    sget v0, Lcn/mhook/mhook/R$drawable;->md_badge_bg:I

    .line 154
    :goto_4
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_8
    return-void
.end method

.method private bindHeader()V
    .locals 2

    .line 121
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->console_brand:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 123
    new-instance v1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$2;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    :cond_0
    invoke-direct {p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->bindAccountTexts()V

    return-void
.end method

.method private bindSwipe()V
    .locals 4

    .line 189
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-nez v0, :cond_0

    return-void

    .line 192
    :cond_0
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    .line 193
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iget-object v2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    .line 194
    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcn/mhook/mhook/R$color;->md_primary_light:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 192
    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 195
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    .line 196
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_card:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 195
    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setProgressBackgroundColorSchemeColor(I)V

    .line 197
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/high16 v1, 0x42600000    # 56.0f

    invoke-direct {p0, v1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setDistanceToTriggerSync(I)V

    .line 198
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$4;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    return-void
.end method

.method private card(Ljava/io/File;)Landroid/view/View;
    .locals 4

    .line 362
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$layout;->item_recent_output:I

    iget-object v2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->list:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 363
    invoke-direct {p0, v0, p1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->updateCard(Landroid/view/View;Ljava/io/File;)V

    .line 364
    new-instance v1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$8;

    invoke-direct {v1, p0, p1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$8;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 414
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private finishManual()V
    .locals 2

    .line 279
    iget-boolean v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->manualRefreshing:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 282
    iput-boolean v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->manualRefreshing:Z

    .line 283
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->isRefreshing()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 284
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static pathOf(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 410
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private refresh(Z)V
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 252
    iput-boolean v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->manualRefreshing:Z

    .line 253
    iget-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->swipe:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-eqz p1, :cond_0

    .line 254
    invoke-virtual {p1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 257
    :cond_0
    iget-boolean p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->scanning:Z

    if-eqz p1, :cond_1

    return-void

    .line 261
    :cond_1
    iput-boolean v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->scanning:Z

    .line 262
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;

    invoke-direct {v0, p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 275
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private refreshAccount(Z)V
    .locals 4

    .line 160
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->accountLoading:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 163
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->lastAccountAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x1d4c0

    cmp-long p1, v0, v2

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 166
    iput-boolean p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->accountLoading:Z

    .line 167
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;

    invoke-direct {v0, p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 183
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_0
    return-void
.end method

.method private startAuto()V
    .locals 4

    .line 237
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->autoTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 238
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->autoTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private stopAuto()V
    .locals 2

    .line 242
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->autoTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateCard(Landroid/view/View;Ljava/io/File;)V
    .locals 8

    .line 376
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    .line 377
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-lez v1, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 378
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "FILE"

    .line 380
    :goto_0
    sget v2, Lcn/mhook/mhook/R$id;->recent_title:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 381
    sget v3, Lcn/mhook/mhook/R$id;->recent_path:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 382
    sget v4, Lcn/mhook/mhook/R$id;->recent_time:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 383
    sget v5, Lcn/mhook/mhook/R$id;->recent_tag:I

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 384
    sget v6, Lcn/mhook/mhook/R$id;->recent_size:I

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 385
    sget v7, Lcn/mhook/mhook/R$id;->recent_status:I

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 388
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v3, :cond_3

    .line 391
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 392
    const-string v2, ""

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v7, "/storage/emulated/0/"

    invoke-virtual {v0, v7, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    if-eqz v4, :cond_4

    .line 395
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcn/mhook/fragment/ConsolePageBuilder;->-$$Nest$smrelative(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    if-eqz v5, :cond_5

    .line 398
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    if-eqz v6, :cond_6

    .line 401
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcn/mhook/fragment/ConsolePageBuilder;->-$$Nest$smreadable(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    if-eqz p1, :cond_8

    .line 404
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x36ee80

    cmp-long p2, v0, v2

    if-gez p2, :cond_7

    .line 405
    const-string/jumbo p2, "\u521a\u751f\u6210"

    goto :goto_2

    :cond_7
    const-string/jumbo p2, "\u4ea7\u7269\u5df2\u751f\u6210"

    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    return-void
.end method

.method private visible()Z
    .locals 3

    const/4 v0, 0x1

    .line 227
    :try_start_0
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 230
    :cond_0
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowVisibility()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    return v0

    :cond_1
    return v2

    :catchall_0
    return v0
.end method
