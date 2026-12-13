.class public Lcom/qmuiteam/qmui/arch/QMUIActivity;
.super Lcom/qmuiteam/qmui/arch/InnerBaseActivity;
.source "QMUIActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "QMUIActivity"


# instance fields
.field private mIsInSwipeBack:Z

.field private mListenerRemover:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

.field private mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

.field private mSwipeCallback:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;

.field private mSwipeListener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mIsInSwipeBack:Z

    .line 50
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUIActivity$1;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity$1;-><init>(Lcom/qmuiteam/qmui/arch/QMUIActivity;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeListener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    .line 109
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUIActivity$2;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity$2;-><init>(Lcom/qmuiteam/qmui/arch/QMUIActivity;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeCallback:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;

    return-void
.end method

.method static synthetic access$002(Lcom/qmuiteam/qmui/arch/QMUIActivity;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mIsInSwipeBack:Z

    return p1
.end method

.method static synthetic access$100(Lcom/qmuiteam/qmui/arch/QMUIActivity;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    return-object p0
.end method

.method static synthetic access$102(Lcom/qmuiteam/qmui/arch/QMUIActivity;Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    return-object p1
.end method

.method private newSwipeBackLayout(Landroid/view/View;)Landroid/view/View;
    .locals 2

    .line 155
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->translucentFull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 156
    invoke-virtual {p1, v0}, Landroid/view/View;->setFitsSystemWindows(Z)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 158
    invoke-virtual {p1, v0}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 160
    :goto_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->dragViewMoveAction()Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    move-result-object v0

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeCallback:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;

    invoke-static {p1, v0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->wrap(Landroid/view/View;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    move-result-object p1

    .line 161
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeListener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->addSwipeListener(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mListenerRemover:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

    return-object p1
.end method


# virtual methods
.method protected backViewInitOffset()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    return v0
.end method

.method protected backViewInitOffset(Landroid/content/Context;II)I
    .locals 0

    .line 228
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->backViewInitOffset()I

    move-result p1

    return p1
.end method

.method protected canDragBack()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    return v0
.end method

.method protected canDragBack(Landroid/content/Context;II)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 215
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->canDragBack()Z

    move-result p1

    return p1
.end method

.method protected doOnBackPressed()V
    .locals 0

    .line 188
    invoke-super {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onBackPressed()V

    return-void
.end method

.method protected dragBackDirection()I
    .locals 3

    .line 278
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->dragBackEdge()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    const/4 v0, 0x3

    return v0

    :cond_1
    const/16 v2, 0x8

    if-ne v0, v2, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method protected dragBackEdge()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    return v0
.end method

.method protected dragViewMoveAction()Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;
    .locals 1

    .line 290
    sget-object v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->MOVE_VIEW_AUTO:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    return-object v0
.end method

.method public finish()V
    .locals 1

    .line 323
    invoke-static {}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->getInstance()Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->canSwipeBack()Z

    move-result v0

    if-nez v0, :cond_0

    .line 324
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->onLastActivityFinish()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 326
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->startActivity(Landroid/content/Intent;)V

    .line 329
    :cond_0
    invoke-super {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->finish()V

    return-void
.end method

.method protected getDragDirection(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;FFFFF)I
    .locals 3

    .line 234
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->dragBackDirection()I

    move-result v0

    .line 235
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-interface {p2, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getEdge(I)I

    move-result p2

    invoke-virtual {p0, v1, v0, p2}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->canDragBack(Landroid/content/Context;II)Z

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_0

    return v1

    .line 238
    :cond_0
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    const/16 v2, 0x14

    invoke-static {p2, v2}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result p2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    int-to-float p1, p2

    cmpg-float p1, p3, p1

    if-gez p1, :cond_4

    cmpl-float p1, p5, p7

    if-ltz p1, :cond_4

    goto :goto_0

    :cond_1
    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 244
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    sub-int/2addr p1, p2

    int-to-float p1, p1

    cmpl-float p1, p3, p1

    if-lez p1, :cond_4

    neg-float p1, p5

    cmpl-float p1, p1, p7

    if-ltz p1, :cond_4

    goto :goto_0

    :cond_2
    const/4 p3, 0x3

    if-ne v0, p3, :cond_3

    int-to-float p1, p2

    cmpg-float p1, p4, p1

    if-gez p1, :cond_4

    cmpl-float p1, p6, p7

    if-ltz p1, :cond_4

    goto :goto_0

    :cond_3
    const/4 p3, 0x4

    if-ne v0, p3, :cond_4

    .line 252
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result p1

    sub-int/2addr p1, p2

    int-to-float p1, p1

    cmpl-float p1, p4, p1

    if-lez p1, :cond_4

    neg-float p1, p6

    cmpl-float p1, p1, p7

    if-ltz p1, :cond_4

    :goto_0
    return v0

    :cond_4
    return v1
.end method

.method public bridge synthetic getSkinManager()Lcom/qmuiteam/qmui/skin/QMUISkinManager;
    .locals 1

    .line 44
    invoke-super {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->getSkinManager()Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v0

    return-object v0
.end method

.method public isInSwipeBack()Z
    .locals 1

    .line 192
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mIsInSwipeBack:Z

    return v0
.end method

.method public final onBackPressed()V
    .locals 1

    .line 182
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mIsInSwipeBack:Z

    if-nez v0, :cond_0

    .line 183
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->doOnBackPressed()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V
    .locals 0

    .line 44
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V

    return-void
.end method

.method public bridge synthetic onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 44
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 124
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 125
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->performTranslucent()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 167
    invoke-super {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onDestroy()V

    .line 168
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mListenerRemover:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

    if-eqz v0, :cond_0

    .line 169
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;->remove()V

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    if-eqz v0, :cond_1

    .line 172
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->unBind()V

    const/4 v0, 0x0

    .line 173
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    :cond_1
    return-void
.end method

.method protected onDragStart()V
    .locals 0

    return-void
.end method

.method public onLastActivityFinish()Landroid/content/Intent;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected performTranslucent()V
    .locals 0

    .line 129
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUIStatusBarHelper;->translucent(Landroid/app/Activity;)V

    return-void
.end method

.method protected restoreSubWindowWhenDragBack()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setContentView(I)V
    .locals 2

    .line 139
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->dragViewMoveAction()Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    move-result-object v0

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeCallback:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;

    invoke-static {p0, p1, v0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->wrap(Landroid/content/Context;ILcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    move-result-object p1

    .line 140
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->translucentFull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getContentView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    goto :goto_0

    .line 143
    :cond_0
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getContentView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 145
    :goto_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mSwipeListener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->addSwipeListener(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIActivity;->mListenerRemover:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

    .line 146
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 0

    .line 134
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->newSwipeBackLayout(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 151
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIActivity;->newSwipeBackLayout(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    invoke-super {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public bridge synthetic setRequestedOrientation(I)V
    .locals 0

    .line 44
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method public bridge synthetic setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)V
    .locals 0

    .line 44
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)V

    return-void
.end method

.method protected translucentFull()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
