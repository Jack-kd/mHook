.class public abstract Lcom/qmuiteam/qmui/arch/QMUIFragment;
.super Landroidx/fragment/app/Fragment;
.source "QMUIFragment.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner$Callback;
.implements Lcom/qmuiteam/qmui/arch/record/LatestVisitArgumentCollector;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;
    }
.end annotation


# static fields
.field public static final ANIMATION_ENTER_STATUS_END:I = 0x1

.field public static final ANIMATION_ENTER_STATUS_NOT_START:I = -0x1

.field public static final ANIMATION_ENTER_STATUS_STARTED:I = 0x0

.field private static final NO_REQUEST_CODE:I = 0x0

.field public static final RESULT_CANCELED:I = 0x0

.field public static final RESULT_FIRST_USER:I = 0x1

.field public static final RESULT_OK:I = -0x1

.field public static final SCALE_TRANSITION_CONFIG:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

.field public static final SLIDE_TRANSITION_CONFIG:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

.field static final SWIPE_BACK_VIEW:Ljava/lang/String; = "swipe_back_view"

.field private static final TAG:Ljava/lang/String; = "QMUIFragment"

.field private static sLatestVisitFragmentUUid:I

.field private static final sNextRc:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private isCreateForSwipeBack:Z

.field private mBaseView:Landroid/view/View;

.field private mCacheRootView:Landroid/view/View;

.field private mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

.field private mCalled:Z

.field private mCheckPostResumeRunnable:Ljava/lang/Runnable;

.field private mDelayRenderRunnableList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mEnterAnimationStatus:I

.field private mFragmentEffectRegistry:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

.field private mIsInSwipeBack:Z

.field private mLazyViewLifecycleOwner:Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;

.field private mListenerRemover:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

.field private mOnBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

.field private mOnBackPressedDispatcher:Landroidx/activity/OnBackPressedDispatcher;

.field private mPostResumeRunnableList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mSourceRequestCode:I

.field private mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

.field private mSwipeListener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

.field private mTargetFragmentUUid:I

.field private mTargetRequestCode:I

.field private final mUUid:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 97
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    sget v1, Lcom/qmuiteam/qmui/arch/R$anim;->slide_in_right:I

    sget v2, Lcom/qmuiteam/qmui/arch/R$anim;->slide_out_left:I

    sget v3, Lcom/qmuiteam/qmui/arch/R$anim;->slide_in_left:I

    sget v4, Lcom/qmuiteam/qmui/arch/R$anim;->slide_out_right:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;-><init>(IIII)V

    sput-object v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->SLIDE_TRANSITION_CONFIG:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    .line 101
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    sget v1, Lcom/qmuiteam/qmui/arch/R$anim;->scale_enter:I

    sget v2, Lcom/qmuiteam/qmui/arch/R$anim;->slide_still:I

    sget v3, Lcom/qmuiteam/qmui/arch/R$anim;->slide_still:I

    sget v4, Lcom/qmuiteam/qmui/arch/R$anim;->scale_exit:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;-><init>(IIII)V

    sput-object v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->SCALE_TRANSITION_CONFIG:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    .line 116
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->sNextRc:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, -0x1

    .line 117
    sput v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->sLatestVisitFragmentUUid:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 161
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 118
    iput v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSourceRequestCode:I

    .line 119
    sget-object v1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->sNextRc:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v1

    iput v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mUUid:I

    const/4 v1, -0x1

    .line 120
    iput v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mTargetFragmentUUid:I

    .line 121
    iput v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mTargetRequestCode:I

    .line 126
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isCreateForSwipeBack:Z

    .line 129
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mIsInSwipeBack:Z

    .line 131
    iput v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    const/4 v0, 0x1

    .line 132
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCalled:Z

    .line 135
    new-instance v1, Lcom/qmuiteam/qmui/arch/QMUIFragment$1;

    invoke-direct {v1, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$1;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCheckPostResumeRunnable:Ljava/lang/Runnable;

    .line 153
    new-instance v1, Lcom/qmuiteam/qmui/arch/QMUIFragment$2;

    invoke-direct {v1, p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$2;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)V

    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mOnBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    .line 570
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSwipeListener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    return-void
.end method

.method static synthetic access$000(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Ljava/util/ArrayList;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mPostResumeRunnableList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$002(Lcom/qmuiteam/qmui/arch/QMUIFragment;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mPostResumeRunnableList:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$100(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I
    .locals 0

    .line 92
    iget p0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSourceRequestCode:I

    return p0
.end method

.method static synthetic access$102(Lcom/qmuiteam/qmui/arch/QMUIFragment;I)I
    .locals 0

    .line 92
    iput p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSourceRequestCode:I

    return p1
.end method

.method static synthetic access$1300(Lcom/qmuiteam/qmui/arch/QMUIFragment;Landroid/view/animation/Animation;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkAndCallOnEnterAnimationEnd(Landroid/view/animation/Animation;)V

    return-void
.end method

.method static synthetic access$200(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I
    .locals 0

    .line 92
    iget p0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mUUid:I

    return p0
.end method

.method static synthetic access$300(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I
    .locals 0

    .line 92
    iget p0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    return p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 92
    sget-object v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$502(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mIsInSwipeBack:Z

    return p1
.end method

.method static synthetic access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    return-object p0
.end method

.method static synthetic access$602(Lcom/qmuiteam/qmui/arch/QMUIFragment;Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    return-object p1
.end method

.method static synthetic access$700(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Landroid/view/View;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mBaseView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$902(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isCreateForSwipeBack:Z

    return p1
.end method

.method private canNotUseCacheViewInCreateView()Z
    .locals 1

    .line 871
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    invoke-static {v0}, Landroidx/core/view/ViewCompat;->isAttachedToWindow(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private checkAndCallOnEnterAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2

    const/4 v0, 0x0

    .line 1083
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCalled:Z

    .line 1084
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onEnterAnimationEnd(Landroid/view/animation/Animation;)V

    .line 1085
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCalled:Z

    if-eqz p1, :cond_0

    return-void

    .line 1086
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "QMUIFragment "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " did not call through to super.onEnterAnimationEnd(Animation)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private checkLatestVisitRecord()V
    .locals 4

    .line 215
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 216
    instance-of v1, v0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;

    if-nez v1, :cond_0

    goto :goto_0

    .line 220
    :cond_0
    instance-of v1, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    if-eqz v1, :cond_1

    goto :goto_0

    .line 224
    :cond_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v1

    .line 225
    instance-of v1, v1, Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    if-nez v1, :cond_2

    :goto_0
    return-void

    .line 229
    :cond_2
    iget v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mUUid:I

    sput v1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->sLatestVisitFragmentUUid:I

    .line 230
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 231
    const-class v2, Lcom/qmuiteam/qmui/arch/annotation/LatestVisitRecord;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 232
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->clearFragmentLatestVisitRecord()V

    return-void

    .line 235
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/qmuiteam/qmui/arch/annotation/LatestVisitRecord;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 239
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/qmuiteam/qmui/arch/annotation/DefaultFirstFragment;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lcom/qmuiteam/qmui/arch/annotation/DefaultFirstFragment;

    if-eqz v2, :cond_4

    .line 240
    invoke-interface {v2}, Lcom/qmuiteam/qmui/arch/annotation/DefaultFirstFragment;->value()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_4

    .line 241
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->performLatestVisitRecord(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    return-void

    .line 243
    :cond_4
    move-object v2, v0

    check-cast v2, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;

    .line 244
    invoke-static {}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->getInstance()Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->get(Ljava/lang/Class;)Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;->getIdByFragmentClass(Ljava/lang/Class;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_5

    .line 250
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->performLatestVisitRecord(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    return-void

    .line 246
    :cond_5
    new-instance v2, Ljava/lang/RuntimeException;

    .line 248
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 246
    const-string v1, "Can not perform LatestVisitRecord, %s must be annotated by FirstFragments which contains %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 236
    :cond_6
    new-instance v1, Ljava/lang/RuntimeException;

    .line 237
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 236
    const-string v2, "Can not perform LatestVisitRecord, %s must be annotated by LatestVisitRecord"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private checkPopBack()Z
    .locals 2

    .line 992
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 995
    :cond_0
    const-string v0, "popBackStack"

    invoke-direct {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkStateLoss(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private checkStateLoss(Ljava/lang/String;)Z
    .locals 3

    .line 1021
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 1022
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->isStateSaved()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1023
    sget-object v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " can not be invoked after onSaveInstanceState"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, p1, v2}, Lcom/qmuiteam/qmui/QMUILog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private ensureFragmentEffectRegistry()V
    .locals 2

    .line 289
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mFragmentEffectRegistry:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    if-nez v0, :cond_1

    .line 290
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 291
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContainerViewModelStoreOwner()Landroidx/lifecycle/ViewModelStoreOwner;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 292
    :goto_0
    new-instance v1, Landroidx/lifecycle/ViewModelProvider;

    invoke-direct {v1, v0}, Landroidx/lifecycle/ViewModelProvider;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;)V

    const-class v0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    invoke-virtual {v1, v0}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mFragmentEffectRegistry:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    :cond_1
    return-void
.end method

.method private isParentVisibleToUser()Z
    .locals 2

    .line 1344
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 1346
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getUserVisibleHint()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1349
    :cond_0
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private newSwipeBackLayout()Lcom/qmuiteam/qmui/arch/SwipeBackLayout;
    .locals 4

    .line 500
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheRootView:Landroid/view/View;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 502
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onCreateView()Landroid/view/View;

    move-result-object v0

    .line 503
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheRootView:Landroid/view/View;

    goto :goto_0

    .line 505
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 506
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 508
    :cond_1
    sget v2, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_reused_layout:I

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 510
    :goto_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->translucentFull()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v1, 0x0

    .line 511
    invoke-virtual {v0, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    goto :goto_1

    .line 513
    :cond_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 516
    :goto_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->dragViewMoveAction()Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    move-result-object v1

    new-instance v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$5;

    invoke-direct {v2, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$5;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    .line 515
    invoke-static {v0, v1, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->wrap(Landroid/view/View;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    move-result-object v0

    .line 566
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSwipeListener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->addSwipeListener(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

    move-result-object v1

    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mListenerRemover:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

    return-object v0
.end method

.method private notifyFragmentVisibleToUserChanged(Z)V
    .locals 3

    .line 1355
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mLazyViewLifecycleOwner:Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;

    if-eqz v0, :cond_0

    .line 1356
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->setViewVisible(Z)V

    .line 1358
    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1359
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v0

    .line 1360
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    .line 1361
    instance-of v2, v1, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    if-eqz v2, :cond_1

    .line 1362
    move-object v2, v1

    check-cast v2, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    if-eqz p1, :cond_2

    .line 1363
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->getUserVisibleHint()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 1362
    :goto_1
    invoke-direct {v2, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->notifyFragmentVisibleToUserChanged(Z)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private startFragment(Lcom/qmuiteam/qmui/arch/QMUIFragment;Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;)I
    .locals 6

    .line 463
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onFetchTransitionConfig()Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    move-result-object v0

    .line 464
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 465
    invoke-interface {p2}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    .line 466
    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    iget v3, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->enter:I

    iget v4, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->exit:I

    iget v5, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    iget v0, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    .line 467
    invoke-virtual {v2, v3, v4, v5, v0}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 468
    invoke-interface {p2}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContextViewId()I

    move-result p2

    invoke-virtual {v0, p2, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 469
    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 470
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    move-result p1

    return p1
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

    .line 1159
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->backViewInitOffset()I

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

    .line 1146
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->canDragBack()Z

    move-result p1

    return p1
.end method

.method protected dragBackDirection()I
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1185
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->dragBackEdge()I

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

    .line 1197
    sget-object v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->MOVE_VIEW_AUTO:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    return-object v0
.end method

.method protected findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;
    .locals 2

    .line 298
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 300
    instance-of v1, v0, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    if-eqz v1, :cond_0

    .line 301
    check-cast v0, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    return-object v0

    .line 303
    :cond_0
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    goto :goto_0

    .line 306
    :cond_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 307
    instance-of v1, v0, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    if-eqz v1, :cond_2

    .line 308
    check-cast v0, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getBaseFragmentActivity()Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;
    .locals 1

    .line 190
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;

    return-object v0
.end method

.method protected getDragDirection(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;FFFFF)I
    .locals 3

    .line 1203
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->dragBackDirection()I

    move-result v0

    .line 1204
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-interface {p2, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getEdge(I)I

    move-result p2

    invoke-virtual {p0, v1, v0, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->canDragBack(Landroid/content/Context;II)Z

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_0

    return v1

    .line 1207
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

    .line 1213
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

    .line 1221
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

.method public getLazyViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;
    .locals 2

    .line 1370
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mLazyViewLifecycleOwner:Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;

    if-eqz v0, :cond_0

    return-object v0

    .line 1371
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can\'t access the QMUIFragment View\'s LifecycleOwner when getView() is null i.e., before onViewCreated() or after onDestroyView()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isAttachedToActivity()Z
    .locals 1

    .line 194
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isRemoving()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mBaseView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isInSwipeBack()Z
    .locals 1

    .line 875
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mIsInSwipeBack:Z

    return v0
.end method

.method public isVisibleToUser()Z
    .locals 1

    .line 1329
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getUserVisibleHint()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isParentVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public notifyEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/qmuiteam/qmui/arch/effect/Effect;",
            ">(TT;)V"
        }
    .end annotation

    .line 279
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    .line 281
    sget-object p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fragment("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") not attached to Activity."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Lcom/qmuiteam/qmui/QMUILog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 284
    :cond_0
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->ensureFragmentEffectRegistry()V

    .line 285
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mFragmentEffectRegistry:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->notifyEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 1

    .line 166
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 167
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mOnBackPressedDispatcher:Landroidx/activity/OnBackPressedDispatcher;

    .line 168
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mOnBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 169
    new-instance p1, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;

    invoke-direct {p1, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    invoke-virtual {p0, p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->registerEffect(Landroidx/lifecycle/LifecycleOwner;Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;)Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistration;

    return-void
.end method

.method protected onBackPressed()V
    .locals 4

    .line 919
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v0

    .line 920
    instance-of v1, v0, Landroidx/fragment/app/FragmentActivity;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 921
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-le v0, v2, :cond_0

    goto :goto_0

    .line 928
    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onFetchTransitionConfig()Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    move-result-object v0

    .line 929
    invoke-static {}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->getInstance()Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->canSwipeBack()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 930
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    .line 931
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget v2, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    iget v0, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentActivity;->overridePendingTransition(II)V

    return-void

    .line 934
    :cond_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onLastFragmentFinish()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 936
    instance-of v2, v1, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    if-eqz v2, :cond_2

    .line 937
    check-cast v1, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 938
    invoke-virtual {p0, v1, v3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->startFragmentAndDestroyCurrent(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)I

    return-void

    .line 939
    :cond_2
    instance-of v2, v1, Landroid/content/Intent;

    if-eqz v2, :cond_3

    .line 940
    check-cast v1, Landroid/content/Intent;

    .line 941
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->startActivity(Landroid/content/Intent;)V

    .line 942
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget v2, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    iget v0, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentActivity;->overridePendingTransition(II)V

    .line 943
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void

    .line 945
    :cond_3
    new-instance v0, Ljava/lang/Error;

    const-string v1, "can not handle the result in onLastFragmentFinish"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0

    .line 948
    :cond_4
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    .line 949
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget v2, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    iget v0, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentActivity;->overridePendingTransition(II)V

    return-void

    .line 924
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mOnBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    invoke-virtual {v0, v3}, Landroidx/activity/OnBackPressedCallback;->setEnabled(Z)V

    .line 925
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mOnBackPressedDispatcher:Landroidx/activity/OnBackPressedDispatcher;

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    .line 926
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mOnBackPressedCallback:Landroidx/activity/OnBackPressedCallback;

    invoke-virtual {v0, v2}, Landroidx/activity/OnBackPressedCallback;->setEnabled(Z)V

    return-void
.end method

.method public onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V
    .locals 0

    return-void
.end method

.method public onCreateAnimation(IZI)Landroid/view/animation/Animation;
    .locals 3

    const/4 p1, 0x0

    if-nez p2, :cond_1

    .line 1036
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    move-object v1, p1

    :goto_0
    if-eqz v0, :cond_0

    .line 1039
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v1

    move-object v2, v1

    move-object v1, v0

    move-object v0, v2

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 1041
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->isRemoving()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1042
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, p2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 1043
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/qmuiteam/qmui/arch/R$integer;->qmui_anim_duration:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    int-to-long p2, p2

    .line 1044
    invoke-virtual {p1, p2, p3}, Landroid/view/animation/Animation;->setDuration(J)V

    return-object p1

    :cond_1
    if-eqz p2, :cond_3

    .line 1052
    :try_start_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-object p2, p1

    :goto_1
    if-eqz p2, :cond_2

    .line 1057
    new-instance p1, Lcom/qmuiteam/qmui/arch/QMUIFragment$8;

    invoke-direct {p1, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$8;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    invoke-virtual {p2, p1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    goto :goto_2

    .line 1074
    :cond_2
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onEnterAnimationStart(Landroid/view/animation/Animation;)V

    .line 1075
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkAndCallOnEnterAnimationEnd(Landroid/view/animation/Animation;)V

    :goto_2
    return-object p2

    :cond_3
    return-object p1
.end method

.method protected abstract onCreateView()Landroid/view/View;
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 881
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    if-nez p1, :cond_0

    .line 882
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->newSwipeBackLayout()Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    move-result-object p1

    .line 883
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    goto :goto_0

    .line 885
    :cond_0
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->canNotUseCacheViewInCreateView()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 887
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 890
    :cond_1
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->canNotUseCacheViewInCreateView()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 892
    sget-object p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->TAG:Ljava/lang/String;

    const-string p2, "can not use cache swipeBackLayout, this may happen if invoke popBackStack duration fragment transition"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 894
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->clearSwipeListeners()V

    .line 895
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->newSwipeBackLayout()Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    move-result-object p1

    .line 896
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    goto :goto_0

    .line 898
    :cond_2
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    .line 899
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheRootView:Landroid/view/View;

    sget p3, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_reused_layout:I

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 904
    :goto_0
    iget-boolean p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isCreateForSwipeBack:Z

    if-nez p2, :cond_3

    .line 905
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getContentView()Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mBaseView:Landroid/view/View;

    .line 906
    sget p2, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_swipe_layout_in_back:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setTag(ILjava/lang/Object;)V

    :cond_3
    const/4 p2, 0x0

    .line 909
    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setFitsSystemWindows(Z)V

    .line 911
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 912
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-static {p2}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->requestApplyInsets(Landroid/view/Window;)V

    :cond_4
    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 1304
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 1305
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mListenerRemover:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;

    if-eqz v0, :cond_0

    .line 1306
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;->remove()V

    .line 1308
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1309
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->unBind()V

    .line 1310
    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSwipeBackgroundView:Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    .line 1315
    :cond_1
    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheSwipeBackLayout:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    .line 1316
    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCacheRootView:Landroid/view/View;

    .line 1317
    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mDelayRenderRunnableList:Ljava/util/ArrayList;

    .line 1318
    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCheckPostResumeRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public onDestroyView()V
    .locals 1

    .line 199
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mBaseView:Landroid/view/View;

    const/4 v0, -0x1

    .line 201
    iput v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    return-void
.end method

.method protected onDragStart()V
    .locals 0

    return-void
.end method

.method protected onEnterAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 1286
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCalled:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 1289
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCalled:Z

    .line 1290
    iput p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    .line 1291
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mDelayRenderRunnableList:Ljava/util/ArrayList;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 1293
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mDelayRenderRunnableList:Ljava/util/ArrayList;

    .line 1294
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1295
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 1296
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    return-void

    .line 1287
    :cond_1
    new-instance p1, Ljava/lang/IllegalAccessError;

    const-string v0, "don\'t call #onEnterAnimationEnd() directly"

    invoke-direct {p1, v0}, Ljava/lang/IllegalAccessError;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected onEnterAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    const/4 p1, 0x0

    .line 1282
    iput p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    return-void
.end method

.method public onFetchTransitionConfig()Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;
    .locals 1

    .line 1410
    sget-object v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->SLIDE_TRANSITION_CONFIG:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    return-object v0
.end method

.method protected onFragmentResult(IILandroid/content/Intent;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onLastFragmentFinish()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final onLatestVisitArgumentChanged()V
    .locals 2

    .line 255
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->INITIALIZED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->sLatestVisitFragmentUUid:I

    iget v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mUUid:I

    if-ne v0, v1, :cond_0

    .line 256
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkLatestVisitRecord()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 206
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkLatestVisitRecord()V

    .line 207
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 208
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mBaseView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mPostResumeRunnableList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mBaseView:Landroid/view/View;

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mCheckPostResumeRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method protected onViewCreated(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 490
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 491
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mBaseView:Landroid/view/View;

    sget p2, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_reused_layout:I

    invoke-virtual {p1, p2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    .line 492
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mBaseView:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onViewCreated(Landroid/view/View;)V

    .line 494
    :cond_0
    new-instance p1, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;

    invoke-direct {p1, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner$Callback;)V

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mLazyViewLifecycleOwner:Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;

    .line 495
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getUserVisibleHint()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->setViewVisible(Z)V

    .line 496
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    invoke-interface {p1}, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mLazyViewLifecycleOwner:Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;

    invoke-virtual {p1, p2}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    return-void
.end method

.method protected popBackStack()V
    .locals 1

    .line 958
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mOnBackPressedDispatcher:Landroidx/activity/OnBackPressedDispatcher;

    if-eqz v0, :cond_0

    .line 959
    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    :cond_0
    return-void
.end method

.method protected popBackStack(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;)V"
        }
    .end annotation

    .line 975
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkPopBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 976
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroidx/fragment/app/FragmentManager;->popBackStack(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method protected popBackStackAfterResume()V
    .locals 2

    .line 999
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isResumed()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    if-ne v0, v1, :cond_0

    .line 1000
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->popBackStack()V

    return-void

    .line 1002
    :cond_0
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$7;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$7;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    invoke-virtual {p0, v0, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->runAfterAnimation(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method protected popBackStackInclusive(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragment;",
            ">;)V"
        }
    .end annotation

    .line 986
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkPopBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 987
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroidx/fragment/app/FragmentManager;->popBackStack(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public registerEffect(Landroidx/lifecycle/LifecycleOwner;Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;)Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistration;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/qmuiteam/qmui/arch/effect/Effect;",
            ">(",
            "Landroidx/lifecycle/LifecycleOwner;",
            "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler<",
            "TT;>;)",
            "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistration;"
        }
    .end annotation

    .line 270
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 274
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->ensureFragmentEffectRegistry()V

    .line 275
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mFragmentEffectRegistry:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    invoke-virtual {v0, p1, p2}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->register(Landroidx/lifecycle/LifecycleOwner;Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;)Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistration;

    move-result-object p1

    return-object p1

    .line 272
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Fragment("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ") not attached to Activity."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected restoreSubWindowWhenDragBack()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public runAfterAnimation(Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x0

    .line 1236
    invoke-virtual {p0, p1, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->runAfterAnimation(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public runAfterAnimation(Ljava/lang/Runnable;Z)V
    .locals 1

    .line 1249
    invoke-static {}, Lcom/qmuiteam/qmui/arch/Utils;->assertInMainThread()V

    if-eqz p2, :cond_0

    .line 1250
    iget p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mEnterAnimationStatus:I

    if-eqz p2, :cond_1

    .line 1253
    :goto_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1255
    :cond_1
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mDelayRenderRunnableList:Ljava/util/ArrayList;

    if-nez p2, :cond_2

    .line 1256
    new-instance p2, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mDelayRenderRunnableList:Ljava/util/ArrayList;

    .line 1258
    :cond_2
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mDelayRenderRunnableList:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public runAfterResumed(Ljava/lang/Runnable;)V
    .locals 2

    .line 1270
    invoke-static {}, Lcom/qmuiteam/qmui/arch/Utils;->assertInMainThread()V

    .line 1271
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1272
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1274
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mPostResumeRunnableList:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 1275
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mPostResumeRunnableList:Ljava/util/ArrayList;

    .line 1277
    :cond_1
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mPostResumeRunnableList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setFragmentResult(ILandroid/content/Intent;)V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 482
    iget v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mTargetRequestCode:I

    if-nez v0, :cond_0

    return-void

    .line 485
    :cond_0
    new-instance v0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;

    iget v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mTargetFragmentUUid:I

    iget v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mTargetRequestCode:I

    invoke-direct {v0, v1, p1, v2, p2}, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;-><init>(IIILandroid/content/Intent;)V

    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->notifyEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 1323
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V

    .line 1324
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isParentVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->notifyFragmentVisibleToUserChanged(Z)V

    return-void
.end method

.method public startFragment(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I
    .locals 2

    .line 412
    const-string v0, "startFragment"

    invoke-direct {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkStateLoss(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 415
    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v0

    if-nez v0, :cond_1

    .line 420
    sget-object p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->TAG:Ljava/lang/String;

    const-string v0, "Can not find the fragment container provider."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 424
    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->startFragment(Lcom/qmuiteam/qmui/arch/QMUIFragment;Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;)I

    move-result p1

    return p1
.end method

.method protected startFragmentAndDestroyCurrent(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I
    .locals 1

    const/4 v0, 0x1

    .line 314
    invoke-virtual {p0, p1, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->startFragmentAndDestroyCurrent(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)I

    move-result p1

    return p1
.end method

.method protected startFragmentAndDestroyCurrent(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)I
    .locals 10

    .line 332
    const-string v0, "startFragmentAndDestroyCurrent"

    invoke-direct {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkStateLoss(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 336
    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v0

    if-nez v0, :cond_1

    .line 341
    sget-object p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->TAG:Ljava/lang/String;

    const-string p2, "Can not find the fragment container provider."

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 346
    :cond_1
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onFetchTransitionConfig()Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    move-result-object v2

    .line 347
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    .line 348
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v4

    .line 349
    invoke-virtual {v4}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v5

    iget v6, v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->enter:I

    iget v7, v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->exit:I

    iget v8, v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    iget v9, v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    .line 350
    invoke-virtual {v5, v6, v7, v8, v9}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v5

    .line 353
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContextViewId()I

    move-result v0

    invoke-virtual {v5, v0, p1, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 354
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    move-result v0

    .line 355
    new-instance v3, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;

    invoke-direct {v3, p0, p2, v2, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;ZLcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;Lcom/qmuiteam/qmui/arch/QMUIFragment;)V

    invoke-static {v4, v1, v3}, Lcom/qmuiteam/qmui/arch/Utils;->findAndModifyOpInBackStackRecord(Landroidx/fragment/app/FragmentManager;ILcom/qmuiteam/qmui/arch/Utils$OpHandler;)V

    return v0
.end method

.method public startFragmentForResult(Lcom/qmuiteam/qmui/arch/QMUIFragment;I)I
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 440
    const-string v0, "startFragmentForResult"

    invoke-direct {p0, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->checkStateLoss(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p2, :cond_2

    .line 446
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v0

    if-nez v0, :cond_1

    .line 451
    sget-object p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->TAG:Ljava/lang/String;

    const-string p2, "Can not find the fragment container provider."

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 456
    :cond_1
    iput p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mSourceRequestCode:I

    .line 457
    iget v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mUUid:I

    iput v1, p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mTargetFragmentUUid:I

    .line 458
    iput p2, p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;->mTargetRequestCode:I

    .line 459
    invoke-direct {p0, p1, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->startFragment(Lcom/qmuiteam/qmui/arch/QMUIFragment;Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;)I

    move-result p1

    return p1

    .line 444
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "requestCode can not be 0"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected translucentFull()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
