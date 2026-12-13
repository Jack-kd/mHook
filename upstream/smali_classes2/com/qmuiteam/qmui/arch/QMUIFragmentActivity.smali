.class public abstract Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;
.super Lcom/qmuiteam/qmui/arch/InnerBaseActivity;
.source "QMUIFragmentActivity.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;,
        Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;
    }
.end annotation


# static fields
.field public static final QMUI_INTENT_DST_FRAGMENT:Ljava/lang/String; = "qmui_intent_dst_fragment"

.field public static final QMUI_INTENT_DST_FRAGMENT_NAME:Ljava/lang/String; = "qmui_intent_dst_fragment_name"

.field public static final QMUI_INTENT_FRAGMENT_ARG:Ljava/lang/String; = "qmui_intent_fragment_arg"

.field private static final TAG:Ljava/lang/String; = "QMUIFragmentActivity"


# instance fields
.field private mIsFirstFragmentAdded:Z

.field private mRootView:Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    const-class v0, Landroidx/fragment/app/FragmentContainerView;

    invoke-static {v0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->addHandleContainer(Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 59
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->mIsFirstFragmentAdded:Z

    return-void
.end method

.method private getCurrentQMUIFragment()Lcom/qmuiteam/qmui/arch/QMUIFragment;
    .locals 2

    .line 201
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getCurrentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    .line 202
    instance-of v1, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    if-eqz v1, :cond_0

    .line 203
    check-cast v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static intentOf(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Class;)Landroid/content/Intent;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;",
            ">;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;)",
            "Landroid/content/Intent;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 330
    invoke-static {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->intentOf(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Class;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static intentOf(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Class;Landroid/os/Bundle;)Landroid/content/Intent;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;",
            ">;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;",
            "Landroid/os/Bundle;",
            ")",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 346
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 347
    invoke-static {}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->getInstance()Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->get(Ljava/lang/Class;)Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 350
    invoke-interface {p0, p2}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;->getIdByFragmentClass(Ljava/lang/Class;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    .line 352
    :goto_0
    const-string p1, "qmui_intent_dst_fragment"

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 353
    const-string p0, "qmui_intent_dst_fragment_name"

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p3, :cond_1

    .line 355
    const-string p0, "qmui_intent_fragment_arg"

    invoke-virtual {v0, p0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    :cond_1
    return-object v0
.end method

.method public static intentOf(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;",
            ">;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ")",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 364
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 365
    const-string p0, "qmui_intent_dst_fragment_name"

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p3, :cond_0

    .line 367
    const-string p0, "qmui_intent_fragment_arg"

    invoke-virtual {v0, p0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    return-object v0
.end method

.method public getContainerViewModelStoreOwner()Landroidx/lifecycle/ViewModelStoreOwner;
    .locals 0

    return-object p0
.end method

.method public getContextViewId()I
    .locals 1

    .line 67
    sget v0, Lcom/qmuiteam/qmui/arch/R$id;->qmui_activity_fragment_container_id:I

    return v0
.end method

.method public getCurrentFragment()Landroidx/fragment/app/Fragment;
    .locals 2

    .line 196
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getContextViewId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    return-object v0
.end method

.method protected getDefaultFirstFragment()Ljava/lang/Class;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;"
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 149
    const-class v1, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;

    if-eq v0, v1, :cond_1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 150
    const-class v1, Lcom/qmuiteam/qmui/arch/annotation/DefaultFirstFragment;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 151
    const-class v1, Lcom/qmuiteam/qmui/arch/annotation/DefaultFirstFragment;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/annotation/DefaultFirstFragment;

    if-eqz v1, :cond_0

    .line 153
    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/annotation/DefaultFirstFragment;->value()Ljava/lang/Class;

    move-result-object v0

    return-object v0

    .line 156
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->mRootView:Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;->getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getSkinManager()Lcom/qmuiteam/qmui/skin/QMUISkinManager;
    .locals 1

    .line 53
    invoke-super {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->getSkinManager()Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v0

    return-object v0
.end method

.method protected instantiationFirstFragment(Ljava/lang/Class;Landroid/content/Intent;)Lcom/qmuiteam/qmui/arch/QMUIFragment;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;",
            "Landroid/content/Intent;",
            ")",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;"
        }
    .end annotation

    .line 163
    const-string v0, " for first fragment"

    const-string v1, "QMUIFragmentActivity"

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 164
    const-string v4, "qmui_intent_fragment_arg"

    invoke-virtual {p2, v4}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 166
    invoke-virtual {v3, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->setArguments(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v3

    .line 172
    :catch_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "Can not instance "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    invoke-static {v1, p1, p2}, Lcom/qmuiteam/qmui/QMUILog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 170
    :catch_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "Can not access "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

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

.method protected isFirstFragmentAdded()Z
    .locals 1

    .line 140
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->mIsFirstFragmentAdded:Z

    return v0
.end method

.method public bridge synthetic onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V
    .locals 0

    .line 53
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V

    return-void
.end method

.method public bridge synthetic onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 53
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 78
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 79
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->performTranslucent()V

    .line 80
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getContextViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->onCreateRootView(I)Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->mRootView:Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;

    .line 81
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->setContentView(Landroid/view/View;)V

    if-nez p1, :cond_4

    .line 83
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 84
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 88
    const-string v2, "qmui_intent_dst_fragment"

    const/4 v3, -0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v3, :cond_0

    .line 90
    invoke-static {}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->getInstance()Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->get(Ljava/lang/Class;)Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 92
    invoke-interface {v3, v2}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;->getFragmentClassById(I)Ljava/lang/Class;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 98
    :goto_0
    const-string v3, "QMUIFragmentActivity"

    if-nez v2, :cond_1

    .line 99
    const-string v4, "qmui_intent_dst_fragment_name"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 102
    :try_start_0
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 104
    :catch_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Can not find "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lcom/qmuiteam/qmui/QMUILog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    :goto_1
    if-nez v2, :cond_2

    .line 111
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getDefaultFirstFragment()Ljava/lang/Class;

    move-result-object v2

    :cond_2
    if-eqz v2, :cond_3

    .line 115
    invoke-virtual {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->instantiationFirstFragment(Ljava/lang/Class;Landroid/content/Intent;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 117
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    .line 118
    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    .line 119
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getContextViewId()I

    move-result v4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, p1, v5}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    .line 120
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 121
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    const/4 p1, 0x1

    .line 122
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->mIsFirstFragmentAdded:Z

    .line 125
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "the time it takes to inject first fragment from annotation is "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void
.end method

.method protected onCreateRootView(I)Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;
    .locals 1

    .line 188
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;

    invoke-direct {v0, p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 306
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getCurrentQMUIFragment()Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isInSwipeBack()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 310
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 315
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getCurrentQMUIFragment()Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 316
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isInSwipeBack()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 319
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected performTranslucent()V
    .locals 0

    .line 130
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUIStatusBarHelper;->translucent(Landroid/app/Activity;)V

    return-void
.end method

.method public popBackStack()V
    .locals 1

    .line 323
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    return-void
.end method

.method protected setFirstFragmentAdded(Z)V
    .locals 0

    .line 144
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->mIsFirstFragmentAdded:Z

    return-void
.end method

.method public bridge synthetic setRequestedOrientation(I)V
    .locals 0

    .line 53
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method public bridge synthetic setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)V
    .locals 0

    .line 53
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)V

    return-void
.end method

.method public startFragment(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I
    .locals 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 293
    const-string v0, "QMUIFragmentActivity"

    const-string v1, "startFragment"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onFetchTransitionConfig()Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    move-result-object v0

    .line 295
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 296
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    .line 297
    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    iget v3, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->enter:I

    iget v4, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->exit:I

    iget v5, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    iget v0, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    .line 298
    invoke-virtual {v2, v3, v4, v5, v0}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 299
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getContextViewId()I

    move-result v2

    invoke-virtual {v0, v2, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 300
    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 301
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    move-result p1

    return p1
.end method

.method public startFragmentAndDestroyCurrent(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)I
    .locals 8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 225
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onFetchTransitionConfig()Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    move-result-object v0

    .line 226
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 227
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    .line 228
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v3

    iget v4, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->enter:I

    iget v5, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->exit:I

    iget v6, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    iget v7, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    .line 229
    invoke-virtual {v3, v4, v5, v6, v7}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v3

    .line 231
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->getContextViewId()I

    move-result v4

    invoke-virtual {v3, v4, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 232
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    move-result v1

    .line 233
    new-instance v3, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$1;

    invoke-direct {v3, p0, p2, v0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$1;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;ZLcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    const/4 p1, -0x1

    invoke-static {v2, p1, v3}, Lcom/qmuiteam/qmui/arch/Utils;->findAndModifyOpInBackStackRecord(Landroidx/fragment/app/FragmentManager;ILcom/qmuiteam/qmui/arch/Utils$OpHandler;)V

    return v1
.end method
