.class Lcom/qmuiteam/qmui/arch/InnerBaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "InnerBaseActivity.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/record/LatestVisitArgumentCollector;


# static fields
.field private static NO_REQUESTED_ORIENTATION_SET:I = -0x64

.field private static sLatestVisitActivityUUid:I

.field private static final sNextRc:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private mConvertToTranslucentCauseOrientationChanged:Z

.field private mPendingRequestedOrientation:I

.field private mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

.field private final mUUid:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 43
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->sNextRc:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, -0x1

    .line 44
    sput v0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->sLatestVisitActivityUUid:I

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mConvertToTranslucentCauseOrientationChanged:Z

    .line 46
    sget v0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->NO_REQUESTED_ORIENTATION_SET:I

    iput v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mPendingRequestedOrientation:I

    .line 48
    sget-object v0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->sNextRc:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mUUid:I

    return-void
.end method

.method private checkLatestVisitRecord()V
    .locals 2

    .line 124
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 125
    iget v1, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mUUid:I

    sput v1, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->sLatestVisitActivityUUid:I

    .line 126
    const-class v1, Lcom/qmuiteam/qmui/arch/annotation/LatestVisitRecord;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 127
    invoke-static {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->clearActivityLatestVisitRecord()V

    return-void

    .line 130
    :cond_0
    invoke-static {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->performLatestVisitRecord(Lcom/qmuiteam/qmui/arch/InnerBaseActivity;)V

    return-void
.end method


# virtual methods
.method convertToTranslucentCauseOrientationChanged()V
    .locals 1

    .line 61
    invoke-static {p0}, Lcom/qmuiteam/qmui/arch/Utils;->convertActivityToTranslucent(Landroid/app/Activity;)V

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mConvertToTranslucentCauseOrientationChanged:Z

    return-void
.end method

.method public getSkinManager()Lcom/qmuiteam/qmui/skin/QMUISkinManager;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    return-object v0
.end method

.method public onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V
    .locals 0

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 79
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 80
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mConvertToTranslucentCauseOrientationChanged:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 81
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mConvertToTranslucentCauseOrientationChanged:Z

    .line 82
    invoke-static {p0}, Lcom/qmuiteam/qmui/arch/Utils;->convertActivityFromTranslucent(Landroid/app/Activity;)V

    .line 83
    iget p1, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mPendingRequestedOrientation:I

    sget v0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->NO_REQUESTED_ORIENTATION_SET:I

    if-eq p1, v0, :cond_0

    .line 84
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->setRequestedOrientation(I)V

    .line 85
    sget p1, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->NO_REQUESTED_ORIENTATION_SET:I

    iput p1, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mPendingRequestedOrientation:I

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 52
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->useQMUISkinLayoutInflaterFactory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 54
    new-instance v1, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;

    invoke-direct {v1, p0, v0}, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;-><init>(Landroid/app/Activity;Landroid/view/LayoutInflater;)V

    invoke-static {v0, v1}, Landroidx/core/view/LayoutInflaterCompat;->setFactory2(Landroid/view/LayoutInflater;Landroid/view/LayoutInflater$Factory2;)V

    .line 57
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public final onLatestVisitArgumentChanged()V
    .locals 2

    .line 117
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->INITIALIZED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->sLatestVisitActivityUUid:I

    iget v1, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mUUid:I

    if-ne v0, v1, :cond_0

    .line 119
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->checkLatestVisitRecord()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 112
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->checkLatestVisitRecord()V

    .line 113
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 96
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 97
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->register(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 104
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 105
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->unRegister(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public setRequestedOrientation(I)V
    .locals 2

    .line 67
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mConvertToTranslucentCauseOrientationChanged:Z

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-ne v0, v1, :cond_1

    .line 69
    :cond_0
    const-string v0, "InnerBaseActivity"

    const-string v1, "setRequestedOrientation when activity is translucent"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    iput p1, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mPendingRequestedOrientation:I

    return-void

    .line 72
    :cond_1
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method public setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)V
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->unRegister(Landroid/app/Activity;)V

    .line 142
    :cond_0
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz p1, :cond_1

    .line 144
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 145
    invoke-virtual {p1, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->register(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method protected useQMUISkinLayoutInflaterFactory()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
