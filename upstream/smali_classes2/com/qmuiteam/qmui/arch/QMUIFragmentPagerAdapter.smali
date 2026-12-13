.class public abstract Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;
.super Lcom/qmuiteam/qmui/widget/QMUIPagerAdapter;
.source "QMUIFragmentPagerAdapter.java"


# instance fields
.field private mCurrentPrimaryItem:Landroidx/fragment/app/Fragment;

.field private mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

.field private final mFragmentManager:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUIPagerAdapter;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentPrimaryItem:Landroidx/fragment/app/Fragment;

    .line 37
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    return-void
.end method

.method private makeFragmentName(IJ)Ljava/lang/String;
    .locals 2

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "QMUIFragmentPagerAdapter:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public abstract createFragment(I)Lcom/qmuiteam/qmui/arch/QMUIFragment;
.end method

.method protected destroy(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 88
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    if-nez p1, :cond_0

    .line 89
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    .line 91
    :cond_0
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    check-cast p3, Landroidx/fragment/app/Fragment;

    invoke-virtual {p1, p3}, Landroidx/fragment/app/FragmentTransaction;->detach(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    return-void
.end method

.method public finishUpdate(Landroid/view/ViewGroup;)V
    .locals 0

    .line 104
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    if-eqz p1, :cond_0

    .line 105
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commitNowAllowingStateLoss()V

    const/4 p1, 0x0

    .line 106
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    :cond_0
    return-void
.end method

.method protected hydrate(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 2

    .line 51
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I

    move-result p1

    int-to-long v0, p2

    invoke-direct {p0, p1, v0, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->makeFragmentName(IJ)Ljava/lang/String;

    move-result-object p1

    .line 52
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    if-nez v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    if-eqz p1, :cond_1

    return-object p1

    .line 59
    :cond_1
    invoke-virtual {p0, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->createFragment(I)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object p1

    return-object p1
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 44
    check-cast p2, Landroidx/fragment/app/Fragment;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p2

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected populate(Landroid/view/ViewGroup;Ljava/lang/Object;I)V
    .locals 3

    .line 65
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I

    move-result v0

    int-to-long v1, p3

    invoke-direct {p0, v0, v1, v2}, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->makeFragmentName(IJ)Ljava/lang/String;

    move-result-object p3

    .line 66
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    if-nez v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0, p3}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 71
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentTransaction;->attach(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 72
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    if-nez p1, :cond_2

    .line 73
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    goto :goto_0

    .line 76
    :cond_1
    move-object v0, p2

    check-cast v0, Landroidx/fragment/app/Fragment;

    .line 77
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentTransaction:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I

    move-result p1

    invoke-virtual {p2, p1, v0, p3}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 79
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentPrimaryItem:Landroidx/fragment/app/Fragment;

    if-eq v0, p1, :cond_3

    const/4 p1, 0x0

    .line 80
    invoke-virtual {v0, p1}, Landroidx/fragment/app/Fragment;->setMenuVisibility(Z)V

    .line 81
    invoke-virtual {v0, p1}, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V

    :cond_3
    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 112
    check-cast p3, Landroidx/fragment/app/Fragment;

    .line 113
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentPrimaryItem:Landroidx/fragment/app/Fragment;

    if-eq p3, p1, :cond_1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 115
    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->setMenuVisibility(Z)V

    .line 116
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentPrimaryItem:Landroidx/fragment/app/Fragment;

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V

    :cond_0
    const/4 p1, 0x1

    .line 118
    invoke-virtual {p3, p1}, Landroidx/fragment/app/Fragment;->setMenuVisibility(Z)V

    .line 119
    invoke-virtual {p3, p1}, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V

    .line 120
    iput-object p3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentPagerAdapter;->mCurrentPrimaryItem:Landroidx/fragment/app/Fragment;

    :cond_1
    return-void
.end method

.method public startUpdate(Landroid/view/ViewGroup;)V
    .locals 2

    .line 96
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    return-void

    .line 97
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ViewPager with adapter "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " requires a view id"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
