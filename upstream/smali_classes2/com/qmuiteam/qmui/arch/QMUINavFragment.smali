.class public Lcom/qmuiteam/qmui/arch/QMUINavFragment;
.super Lcom/qmuiteam/qmui/arch/QMUIFragment;
.source "QMUINavFragment.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;


# static fields
.field private static final QMUI_ARGUMENT_DST_FRAGMENT:Ljava/lang/String; = "qmui_argument_dst_fragment"

.field private static final QMUI_ARGUMENT_FRAGMENT_ARG:Ljava/lang/String; = "qmui_argument_fragment_arg"

.field private static final TAG:Ljava/lang/String; = "QMUINavFragment"


# instance fields
.field private mContainerView:Landroidx/fragment/app/FragmentContainerView;

.field private mIsFirstFragmentAdded:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mIsFirstFragmentAdded:Z

    return-void
.end method

.method public static getDefaultInstance(Ljava/lang/Class;Landroid/os/Bundle;)Lcom/qmuiteam/qmui/arch/QMUINavFragment;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;",
            "Landroid/os/Bundle;",
            ")",
            "Lcom/qmuiteam/qmui/arch/QMUINavFragment;"
        }
    .end annotation

    .line 24
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;-><init>()V

    .line 25
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 26
    const-string v2, "qmui_argument_dst_fragment"

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v2, "qmui_argument_fragment_arg"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 28
    invoke-static {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->initArguments(Ljava/lang/Class;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public static initArguments(Ljava/lang/Class;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;",
            "Landroid/os/Bundle;",
            ")",
            "Landroid/os/Bundle;"
        }
    .end annotation

    .line 34
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 35
    const-string v1, "qmui_argument_dst_fragment"

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const-string p0, "qmui_argument_fragment_arg"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object v0
.end method

.method static initArguments(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 2

    .line 41
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 42
    const-string v1, "qmui_argument_dst_fragment"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    const-string p0, "qmui_argument_fragment_arg"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object v0
.end method

.method private instantiationFirstFragment(Ljava/lang/String;Landroid/os/Bundle;)Lcom/qmuiteam/qmui/arch/QMUIFragment;
    .locals 5

    .line 96
    const-string v0, " for first fragment"

    const-string v1, "QMUINavFragment"

    const/4 v2, 0x0

    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 97
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 98
    const-string v4, "qmui_argument_fragment_arg"

    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 100
    invoke-virtual {v3, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->setArguments(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v3

    .line 108
    :catch_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Can not find "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    invoke-static {v1, p1, p2}, Lcom/qmuiteam/qmui/QMUILog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 106
    :catch_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "Can not instance "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    invoke-static {v1, p1, p2}, Lcom/qmuiteam/qmui/QMUILog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 104
    :catch_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "Can not access "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    invoke-static {v1, p1, p2}, Lcom/qmuiteam/qmui/QMUILog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    return-object v0
.end method

.method public getContainerViewModelStoreOwner()Landroidx/lifecycle/ViewModelStoreOwner;
    .locals 0

    return-object p0
.end method

.method public getContextViewId()I
    .locals 1

    .line 139
    sget v0, Lcom/qmuiteam/qmui/arch/R$id;->qmui_activity_fragment_container_id:I

    return v0
.end method

.method public getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mContainerView:Landroidx/fragment/app/FragmentContainerView;

    return-object v0
.end method

.method public isFirstFragmentAdded()Z
    .locals 1

    .line 69
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mIsFirstFragmentAdded:Z

    return v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 1

    .line 49
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onAttach(Landroid/content/Context;)V

    .line 50
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUINavFragment$1;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment$1;-><init>(Lcom/qmuiteam/qmui/arch/QMUINavFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->addOnBackStackChangedListener(Landroidx/fragment/app/FragmentManager$OnBackStackChangedListener;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 62
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onCreate(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    .line 64
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->onCreateFirstFragment()V

    :cond_0
    return-void
.end method

.method protected onCreateFirstFragment()V
    .locals 4

    .line 77
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 79
    const-string v1, "qmui_argument_dst_fragment"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-direct {p0, v1, v0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->instantiationFirstFragment(Ljava/lang/String;Landroid/os/Bundle;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 82
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mIsFirstFragmentAdded:Z

    .line 83
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    .line 84
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 85
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getContextViewId()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 86
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method

.method protected onCreateView()Landroid/view/View;
    .locals 2

    .line 115
    new-instance v0, Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/fragment/app/FragmentContainerView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->setContainerView(Landroidx/fragment/app/FragmentContainerView;)V

    .line 116
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mContainerView:Landroidx/fragment/app/FragmentContainerView;

    return-object v0
.end method

.method public onDestroyView()V
    .locals 1

    .line 133
    invoke-super {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 134
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mContainerView:Landroidx/fragment/app/FragmentContainerView;

    return-void
.end method

.method protected onViewCreated(Landroid/view/View;)V
    .locals 1

    .line 121
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mContainerView:Landroidx/fragment/app/FragmentContainerView;

    if-eqz p1, :cond_0

    return-void

    .line 122
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "must call #setContainerView() in onCreateView()"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected setContainerView(Landroidx/fragment/app/FragmentContainerView;)V
    .locals 1

    .line 127
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mContainerView:Landroidx/fragment/app/FragmentContainerView;

    .line 128
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getContextViewId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentContainerView;->setId(I)V

    return-void
.end method

.method protected setFirstFragmentAdded(Z)V
    .locals 0

    .line 73
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->mIsFirstFragmentAdded:Z

    return-void
.end method
