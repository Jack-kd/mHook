.class public final Lcn/mhook/overlay/AssistCore;
.super Ljava/lang/Object;
.source "AssistCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/overlay/AssistCore$PanelDrag;
    }
.end annotation


# static fields
.field private static final BG_PAINT:Landroid/graphics/Paint;

.field private static final DEFAULT_POCKETS:[F

.field private static final FRAME_MS:J = 0x320L

.field private static final PREFS:Ljava/lang/String; = "mhook_assist"

.field private static final TAG:Ljava/lang/String; = "AssistCore"

.field private static final UI:Landroid/os/Handler;

.field private static final WORK:Ljava/util/concurrent/ExecutorService;

.field private static appCtx:Landroid/content/Context;

.field private static bgBmp:Landroid/graphics/Bitmap;

.field private static bgCanvas:Landroid/graphics/Canvas;

.field private static volatile detecting:Z

.field private static final frameLoop:Ljava/lang/Runnable;

.field private static frames:I

.field private static lastFrameAt:J

.field private static lastLogAt:J

.field private static lp:Landroid/view/WindowManager$LayoutParams;

.field private static volatile needBg:Z

.field private static volatile needDetect:Z

.field private static panel:Landroid/view/View;

.field private static panelLp:Landroid/view/WindowManager$LayoutParams;

.field private static panelPocket:Landroid/widget/TextView;

.field private static panelRoi:Landroid/widget/TextView;

.field private static panelRun:Landroid/widget/TextView;

.field private static panelTarget:Landroid/widget/TextView;

.field private static final pockets:[F

.field private static running:Z

.field private static volatile saveLeft:I

.field private static volatile spec:Lcn/mhook/overlay/LineDetector$Spec;

.field private static stickyBalls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/overlay/LineDetector$Ball;",
            ">;"
        }
    .end annotation
.end field

.field private static stickyCue:Lcn/mhook/overlay/LineDetector$Ball;

.field private static stickyTarget:Lcn/mhook/overlay/LineDetector$Ball;

.field private static stickyTargetAt:J

.field private static view:Lcn/mhook/overlay/OverlayView;

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$sfgetUI()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcn/mhook/overlay/AssistCore;->UI:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetlastFrameAt()J
    .locals 2

    sget-wide v0, Lcn/mhook/overlay/AssistCore;->lastFrameAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetneedBg()Z
    .locals 1

    sget-boolean v0, Lcn/mhook/overlay/AssistCore;->needBg:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetneedDetect()Z
    .locals 1

    sget-boolean v0, Lcn/mhook/overlay/AssistCore;->needDetect:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetpanel()Landroid/view/View;
    .locals 1

    sget-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetpanelLp()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    sget-object v0, Lcn/mhook/overlay/AssistCore;->panelLp:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetrunning()Z
    .locals 1

    sget-boolean v0, Lcn/mhook/overlay/AssistCore;->running:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetview()Lcn/mhook/overlay/OverlayView;
    .locals 1

    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetwm()Landroid/view/WindowManager;
    .locals 1

    sget-object v0, Lcn/mhook/overlay/AssistCore;->wm:Landroid/view/WindowManager;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputlastFrameAt(J)V
    .locals 0

    sput-wide p0, Lcn/mhook/overlay/AssistCore;->lastFrameAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$smanyEditMode()Z
    .locals 1

    invoke-static {}, Lcn/mhook/overlay/AssistCore;->anyEditMode()Z

    move-result v0

    return v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcn/mhook/overlay/AssistCore;->UI:Landroid/os/Handler;

    const/16 v0, 0xc

    .line 35
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/overlay/AssistCore;->DEFAULT_POCKETS:[F

    .line 55
    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    sput-object v0, Lcn/mhook/overlay/AssistCore;->pockets:[F

    .line 270
    new-instance v0, Lcn/mhook/overlay/AssistCore$1;

    invoke-direct {v0}, Lcn/mhook/overlay/AssistCore$1;-><init>()V

    sput-object v0, Lcn/mhook/overlay/AssistCore;->frameLoop:Ljava/lang/Runnable;

    .line 301
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcn/mhook/overlay/AssistCore;->BG_PAINT:Landroid/graphics/Paint;

    .line 302
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcn/mhook/overlay/AssistCore;->WORK:Ljava/util/concurrent/ExecutorService;

    return-void

    :array_0
    .array-data 4
        0x3e51eb85    # 0.205f
        0x3e5a1cac    # 0.213f
        0x3f4e147b    # 0.805f
        0x3e5a1cac    # 0.213f
        0x3e48b439
        0x3ef33333    # 0.475f
        0x3f4fdf3b    # 0.812f
        0x3ef33333    # 0.475f
        0x3e51eb85    # 0.205f
        0x3f3cac08    # 0.737f
        0x3f4e147b    # 0.805f
        0x3f3cac08    # 0.737f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static afterModeChange()V
    .locals 1

    .line 208
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->anyEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 209
    sput-boolean v0, Lcn/mhook/overlay/AssistCore;->needBg:Z

    goto :goto_0

    .line 211
    :cond_0
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->recycleBg()V

    .line 212
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->savePrefs()V

    .line 214
    :goto_0
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->updateTouchable()V

    .line 215
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->refreshPanel()V

    return-void
.end method

.method private static anyEditMode()Z
    .locals 1

    .line 165
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->isPocketEditing()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->isTargetPicking()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->isRoiEditing()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static applySpec(Lcn/mhook/overlay/OverlayView;Lcn/mhook/overlay/LineDetector$Spec;II)V
    .locals 5

    if-nez p0, :cond_0

    goto/16 :goto_1

    .line 379
    :cond_0
    sget v0, Lcn/mhook/overlay/AssistCore;->frames:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcn/mhook/overlay/AssistCore;->frames:I

    if-eqz p1, :cond_8

    .line 381
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 382
    iget-object v2, p1, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v2, :cond_1

    .line 383
    iget-object v2, p1, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    invoke-static {v2}, Lcn/mhook/overlay/AssistCore;->copyBall(Lcn/mhook/overlay/LineDetector$Ball;)Lcn/mhook/overlay/LineDetector$Ball;

    move-result-object v2

    sput-object v2, Lcn/mhook/overlay/AssistCore;->stickyTarget:Lcn/mhook/overlay/LineDetector$Ball;

    .line 384
    sput-wide v0, Lcn/mhook/overlay/AssistCore;->stickyTargetAt:J

    .line 386
    :cond_1
    iget-object v2, p1, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v2, :cond_2

    .line 387
    iget-object v2, p1, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    invoke-static {v2}, Lcn/mhook/overlay/AssistCore;->copyBall(Lcn/mhook/overlay/LineDetector$Ball;)Lcn/mhook/overlay/LineDetector$Ball;

    move-result-object v2

    sput-object v2, Lcn/mhook/overlay/AssistCore;->stickyCue:Lcn/mhook/overlay/LineDetector$Ball;

    .line 389
    :cond_2
    iget-object v2, p1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    if-eqz v2, :cond_3

    iget-object v2, p1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 390
    iget-object v2, p1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    invoke-static {v2}, Lcn/mhook/overlay/AssistCore;->copyBalls(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    sput-object v2, Lcn/mhook/overlay/AssistCore;->stickyBalls:Ljava/util/List;

    .line 392
    :cond_3
    iget-object v2, p1, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    if-nez v2, :cond_4

    sget-object v2, Lcn/mhook/overlay/AssistCore;->stickyTarget:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v2, :cond_4

    sget-wide v3, Lcn/mhook/overlay/AssistCore;->stickyTargetAt:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0xfa0

    cmp-long v0, v0, v3

    if-gez v0, :cond_4

    .line 393
    invoke-static {v2}, Lcn/mhook/overlay/AssistCore;->copyBall(Lcn/mhook/overlay/LineDetector$Ball;)Lcn/mhook/overlay/LineDetector$Ball;

    move-result-object v0

    iput-object v0, p1, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    .line 395
    :cond_4
    iget-object v0, p1, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    if-nez v0, :cond_5

    sget-object v0, Lcn/mhook/overlay/AssistCore;->stickyCue:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v0, :cond_5

    .line 396
    invoke-static {v0}, Lcn/mhook/overlay/AssistCore;->copyBall(Lcn/mhook/overlay/LineDetector$Ball;)Lcn/mhook/overlay/LineDetector$Ball;

    move-result-object v0

    iput-object v0, p1, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    .line 398
    :cond_5
    iget-object v0, p1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_6
    sget-object v0, Lcn/mhook/overlay/AssistCore;->stickyBalls:Ljava/util/List;

    if-eqz v0, :cond_7

    .line 399
    invoke-static {v0}, Lcn/mhook/overlay/AssistCore;->copyBalls(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    .line 401
    :cond_7
    iget-object v0, p1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    if-eqz v0, :cond_8

    iget-object v0, p1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 402
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->getHeight()I

    move-result v1

    invoke-static {p1, p2, p3, v0, v1}, Lcn/mhook/overlay/AssistCore;->scaleSpec(Lcn/mhook/overlay/LineDetector$Spec;IIII)V

    .line 403
    sput-object p1, Lcn/mhook/overlay/AssistCore;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    .line 404
    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayView;->setSpec(Lcn/mhook/overlay/LineDetector$Spec;)V

    .line 407
    :cond_8
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u5e27 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget p2, Lcn/mhook/overlay/AssistCore;->frames:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 408
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->hasManualTarget()Z

    move-result p2

    if-eqz p2, :cond_9

    .line 409
    const-string p2, " \u00b7 \u76ee\u6807\u7403\uff1a\u624b\u52a8"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 410
    :cond_9
    sget-object p2, Lcn/mhook/overlay/AssistCore;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    if-eqz p2, :cond_a

    sget-object p2, Lcn/mhook/overlay/AssistCore;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    iget-object p2, p2, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz p2, :cond_a

    .line 411
    const-string p2, " \u00b7 \u76ee\u6807\u7403\uff1a\u81ea\u52a8"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 413
    :cond_a
    const-string p2, " \u00b7 \u672a\u8bc6\u522b\u5230\u76ee\u6807\u7403\uff08\u53ef\u70b9\u300c\u76ee\u6807\u7403\u300d\u624b\u52a8\u6807\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 415
    :goto_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayView;->setInfo(Ljava/lang/String;)V

    .line 417
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    .line 418
    sget-wide p2, Lcn/mhook/overlay/AssistCore;->lastLogAt:J

    sub-long p2, p0, p2

    const-wide/16 v0, 0x3e8

    cmp-long p2, p2, v0

    if-lez p2, :cond_b

    .line 419
    sput-wide p0, Lcn/mhook/overlay/AssistCore;->lastLogAt:J

    .line 420
    const-string p0, "AssistCore"

    sget-object p1, Lcn/mhook/overlay/LineDetector;->lastDebug:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    :goto_1
    return-void
.end method

.method private static attach(Landroid/content/Context;)V
    .locals 8

    .line 104
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz v0, :cond_0

    return-void

    .line 108
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcn/mhook/overlay/AssistCore;->appCtx:Landroid/content/Context;

    .line 109
    new-instance v0, Lcn/mhook/overlay/OverlayView;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayView;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    .line 110
    invoke-static {}, Lcn/mhook/overlay/LineDetector;->roiNormalized()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setRoi(Landroid/graphics/RectF;)V

    .line 111
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    sget-object v1, Lcn/mhook/overlay/AssistCore;->pockets:[F

    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setPockets([F)V

    .line 112
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    new-instance v1, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setOnPocketsChanged(Ljava/lang/Runnable;)V

    .line 117
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    new-instance v1, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setOnRequestExit(Ljava/lang/Runnable;)V

    .line 122
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    new-instance v1, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setOnTargetPicked(Ljava/lang/Runnable;)V

    .line 126
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    .line 129
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_1
    const/16 v0, 0x7d2

    :goto_0
    move v5, v0

    const/16 v6, 0x318

    const/4 v7, -0x3

    const/4 v3, -0x1

    const/4 v4, -0x1

    .line 131
    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v0, 0x800033

    .line 137
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 138
    sput-object v2, Lcn/mhook/overlay/AssistCore;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 139
    const-string/jumbo v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    sput-object p0, Lcn/mhook/overlay/AssistCore;->wm:Landroid/view/WindowManager;

    .line 140
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    sget-object v1, Lcn/mhook/overlay/AssistCore;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p0, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    sget-object p0, Lcn/mhook/overlay/AssistCore;->UI:Landroid/os/Handler;

    sget-object v0, Lcn/mhook/overlay/AssistCore;->frameLoop:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 143
    const-string v0, "AssistCore"

    const-string v1, "attach failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    .line 144
    sput-object p0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    return-void
.end method

.method static cleanupFrames()V
    .locals 6

    .line 237
    :try_start_0
    sget-object v0, Lcn/mhook/overlay/AssistCore;->appCtx:Landroid/content/Context;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 240
    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    .line 242
    sget-object v0, Lcn/mhook/overlay/AssistCore;->appCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 244
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 246
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 247
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "assist_frame"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 248
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    :goto_1
    return-void
.end method

.method public static clearTarget()V
    .locals 2

    .line 219
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz v0, :cond_0

    const/high16 v1, -0x40800000    # -1.0f

    .line 220
    invoke-virtual {v0, v1, v1}, Lcn/mhook/overlay/OverlayView;->setManualTarget(FF)V

    .line 222
    :cond_0
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->refreshPanel()V

    return-void
.end method

.method private static copyBall(Lcn/mhook/overlay/LineDetector$Ball;)Lcn/mhook/overlay/LineDetector$Ball;
    .locals 2

    .line 479
    new-instance v0, Lcn/mhook/overlay/LineDetector$Ball;

    invoke-direct {v0}, Lcn/mhook/overlay/LineDetector$Ball;-><init>()V

    .line 480
    iget v1, p0, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iput v1, v0, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    .line 481
    iget v1, p0, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    iput v1, v0, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    .line 482
    iget v1, p0, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    iput v1, v0, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    .line 483
    iget p0, p0, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    iput p0, v0, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    return-object v0
.end method

.method private static copyBalls(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/overlay/LineDetector$Ball;",
            ">;)",
            "Ljava/util/List<",
            "Lcn/mhook/overlay/LineDetector$Ball;",
            ">;"
        }
    .end annotation

    .line 488
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 489
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/overlay/LineDetector$Ball;

    .line 490
    invoke-static {v1}, Lcn/mhook/overlay/AssistCore;->copyBall(Lcn/mhook/overlay/LineDetector$Ball;)Lcn/mhook/overlay/LineDetector$Ball;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static detach()V
    .locals 2

    .line 257
    sget-object v0, Lcn/mhook/overlay/AssistCore;->UI:Landroid/os/Handler;

    sget-object v1, Lcn/mhook/overlay/AssistCore;->frameLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 258
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz v0, :cond_0

    sget-object v1, Lcn/mhook/overlay/AssistCore;->wm:Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    .line 260
    :try_start_0
    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 264
    sput-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    .line 265
    sput-object v0, Lcn/mhook/overlay/AssistCore;->wm:Landroid/view/WindowManager;

    .line 266
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->recycleBg()V

    .line 267
    invoke-static {}, Lcn/mhook/overlay/LineDetector;->release()V

    return-void
.end method

.method public static hidePanel()V
    .locals 3

    .line 589
    :try_start_0
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v1, Lcn/mhook/overlay/AssistCore;->wm:Landroid/view/WindowManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    .line 591
    :try_start_1
    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 595
    :try_start_2
    sput-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    .line 596
    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelLp:Landroid/view/WindowManager$LayoutParams;

    .line 597
    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelRun:Landroid/widget/TextView;

    .line 598
    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelPocket:Landroid/widget/TextView;

    .line 599
    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelTarget:Landroid/widget/TextView;

    .line 600
    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelRoi:Landroid/widget/TextView;

    .line 601
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->stop()V

    .line 602
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->detach()V

    .line 603
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->cleanupFrames()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 605
    const-string v1, "AssistCore"

    const-string v2, "hidePanel failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static isPanelShown()Z
    .locals 1

    .line 610
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isRunning()Z
    .locals 1

    .line 68
    sget-boolean v0, Lcn/mhook/overlay/AssistCore;->running:Z

    return v0
.end method

.method static synthetic lambda$attach$0()V
    .locals 4

    .line 114
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->pockets()[F

    move-result-object v0

    sget-object v1, Lcn/mhook/overlay/AssistCore;->pockets:[F

    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 115
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->roi()Landroid/graphics/RectF;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/overlay/LineDetector;->setRoiNormalized(Landroid/graphics/RectF;)V

    return-void
.end method

.method static synthetic lambda$attach$1()V
    .locals 2

    .line 118
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setRoiEditing(Z)V

    .line 119
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->updateTouchable()V

    .line 120
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->refreshPanel()V

    return-void
.end method

.method static synthetic lambda$attach$2()V
    .locals 0

    .line 123
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->updateTouchable()V

    .line 124
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->refreshPanel()V

    return-void
.end method

.method static synthetic lambda$onFrame$3(Lcn/mhook/overlay/OverlayView;Lcn/mhook/overlay/LineDetector$Spec;II)V
    .locals 0

    .line 357
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/overlay/AssistCore;->applySpec(Lcn/mhook/overlay/OverlayView;Lcn/mhook/overlay/LineDetector$Spec;II)V

    return-void
.end method

.method static synthetic lambda$onFrame$4(Landroid/graphics/Bitmap;Lcn/mhook/overlay/OverlayView;II)V
    .locals 3

    .line 351
    :try_start_0
    invoke-static {p0}, Lcn/mhook/overlay/LineDetector;->detect(Landroid/graphics/Bitmap;)Lcn/mhook/overlay/LineDetector$Spec;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 353
    const-string v1, "AssistCore"

    const-string v2, "detect failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 357
    :goto_0
    sget-object v1, Lcn/mhook/overlay/AssistCore;->UI:Landroid/os/Handler;

    new-instance v2, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1, v0, p2, p3}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda2;-><init>(Lcn/mhook/overlay/OverlayView;Lcn/mhook/overlay/LineDetector$Spec;II)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 358
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p0, 0x0

    .line 359
    sput-boolean p0, Lcn/mhook/overlay/AssistCore;->detecting:Z

    return-void
.end method

.method static synthetic lambda$showPanel$10(Landroid/view/View;)V
    .locals 0

    .line 574
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->hidePanel()V

    return-void
.end method

.method static synthetic lambda$showPanel$5(Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    .line 538
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 539
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->stop()V

    goto :goto_0

    .line 541
    :cond_0
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->attach(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 542
    sput-boolean p0, Lcn/mhook/overlay/AssistCore;->running:Z

    .line 543
    sget-object p0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz p0, :cond_1

    .line 544
    sget-object p0, Lcn/mhook/overlay/AssistCore;->UI:Landroid/os/Handler;

    sget-object p1, Lcn/mhook/overlay/AssistCore;->frameLoop:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 547
    :cond_1
    :goto_0
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->refreshPanel()V

    return-void
.end method

.method static synthetic lambda$showPanel$6(Landroid/view/View;)V
    .locals 1

    .line 550
    sget-object p0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-nez p0, :cond_0

    return-void

    .line 553
    :cond_0
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->isTargetPicking()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 554
    sget-object p0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcn/mhook/overlay/OverlayView;->setTargetPicking(Z)V

    .line 555
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->updateTouchable()V

    goto :goto_0

    .line 557
    :cond_1
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->setTargetPicking()V

    .line 559
    :goto_0
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->refreshPanel()V

    return-void
.end method

.method static synthetic lambda$showPanel$7(Landroid/view/View;)V
    .locals 0

    .line 562
    sget-object p0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-nez p0, :cond_0

    return-void

    .line 565
    :cond_0
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->isPocketEditing()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->setPocketEditing(Z)V

    return-void
.end method

.method static synthetic lambda$showPanel$8(Landroid/view/View;)V
    .locals 0

    .line 567
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->clearTarget()V

    return-void
.end method

.method static synthetic lambda$showPanel$9(Landroid/view/View;)V
    .locals 0

    .line 569
    sget-object p0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-nez p0, :cond_0

    return-void

    .line 572
    :cond_0
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->isRoiEditing()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->setRoiEditing(Z)V

    return-void
.end method

.method public static lastSpec()Lcn/mhook/overlay/LineDetector$Spec;
    .locals 1

    .line 443
    sget-object v0, Lcn/mhook/overlay/AssistCore;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    return-object v0
.end method

.method private static loadPrefs()V
    .locals 9

    .line 630
    const-string v0, "pk"

    sget-object v1, Lcn/mhook/overlay/AssistCore;->appCtx:Landroid/content/Context;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 634
    :cond_0
    :try_start_0
    const-string v2, "mhook_assist"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 635
    const-string/jumbo v2, "thr"

    sget v4, Lcn/mhook/overlay/LineDetector;->threshold:I

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcn/mhook/overlay/LineDetector;->threshold:I

    .line 636
    new-instance v2, Landroid/graphics/RectF;

    const-string v4, "l"

    sget v5, Lcn/mhook/overlay/LineDetector;->roiL:F

    .line 637
    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v4

    const-string/jumbo v5, "t"

    sget v6, Lcn/mhook/overlay/LineDetector;->roiT:F

    .line 638
    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    const-string v6, "r"

    sget v7, Lcn/mhook/overlay/LineDetector;->roiR:F

    .line 639
    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v6

    const-string v7, "b"

    sget v8, Lcn/mhook/overlay/LineDetector;->roiB:F

    .line 640
    invoke-interface {v1, v7, v8}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v7

    invoke-direct {v2, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 636
    invoke-static {v2}, Lcn/mhook/overlay/LineDetector;->setRoiNormalized(Landroid/graphics/RectF;)V

    :goto_0
    const/4 v2, 0x6

    if-ge v3, v2, :cond_1

    .line 642
    sget-object v2, Lcn/mhook/overlay/AssistCore;->pockets:[F

    mul-int/lit8 v4, v3, 0x2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v6, "x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aget v6, v2, v4

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    .line 643
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v6, "y"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aget v6, v2, v4

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    aput v5, v2, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_1
    :goto_1
    return-void
.end method

.method static onFrame(Landroid/graphics/Bitmap;)V
    .locals 9

    .line 311
    const-string v0, "AssistCore"

    .line 0
    const-string v1, "assist_frame_"

    .line 311
    sget-object v2, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-nez v2, :cond_0

    .line 313
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    :cond_0
    const/4 v3, 0x0

    .line 317
    :try_start_0
    sget v4, Lcn/mhook/overlay/AssistCore;->saveLeft:I

    const/4 v5, 0x1

    if-lez v4, :cond_2

    .line 318
    sget v4, Lcn/mhook/overlay/AssistCore;->saveLeft:I

    rsub-int/lit8 v4, v4, 0x8

    .line 319
    sget v6, Lcn/mhook/overlay/AssistCore;->saveLeft:I

    sub-int/2addr v6, v5

    sput v6, Lcn/mhook/overlay/AssistCore;->saveLeft:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 321
    :try_start_1
    invoke-virtual {v2}, Lcn/mhook/overlay/OverlayView;->getContext()Landroid/content/Context;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_1

    .line 323
    invoke-virtual {v2}, Lcn/mhook/overlay/OverlayView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    .line 325
    :cond_1
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ".png"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v6, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 326
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 327
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v6, 0x64

    invoke-virtual {p0, v4, v6, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 328
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 330
    :try_start_2
    const-string v4, "save frame failed"

    invoke-static {v0, v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 334
    :cond_2
    :goto_0
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->anyEditMode()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 336
    invoke-static {v2, p0}, Lcn/mhook/overlay/AssistCore;->updateBg(Lcn/mhook/overlay/OverlayView;Landroid/graphics/Bitmap;)V

    :cond_3
    if-eqz v1, :cond_5

    .line 339
    sget-boolean v1, Lcn/mhook/overlay/AssistCore;->needDetect:Z

    if-eqz v1, :cond_4

    goto :goto_1

    .line 362
    :cond_4
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_2

    .line 340
    :cond_5
    :goto_1
    sget-boolean v1, Lcn/mhook/overlay/AssistCore;->detecting:Z

    if-eqz v1, :cond_6

    .line 341
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_2

    .line 344
    :cond_6
    sput-boolean v5, Lcn/mhook/overlay/AssistCore;->detecting:Z

    .line 345
    sput-boolean v3, Lcn/mhook/overlay/AssistCore;->needDetect:Z

    .line 347
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 348
    sget-object v5, Lcn/mhook/overlay/AssistCore;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v2, v1, v4}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;-><init>(Landroid/graphics/Bitmap;Lcn/mhook/overlay/OverlayView;II)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    .line 365
    const-string v2, "onFrame failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 367
    :try_start_3
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 370
    :catchall_2
    sput-boolean v3, Lcn/mhook/overlay/AssistCore;->detecting:Z

    :goto_2
    return-void
.end method

.method static onServiceGone()V
    .locals 1

    const/4 v0, 0x0

    .line 82
    sput-boolean v0, Lcn/mhook/overlay/AssistCore;->running:Z

    .line 83
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->detach()V

    return-void
.end method

.method static onServiceReady(Landroid/content/Context;)V
    .locals 1

    .line 76
    sget-boolean v0, Lcn/mhook/overlay/AssistCore;->running:Z

    if-eqz v0, :cond_0

    .line 77
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->attach(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static overlayAllowed(Landroid/content/Context;)Z
    .locals 0

    .line 62
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static recycleBg()V
    .locals 2

    .line 227
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 228
    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setFrame(Landroid/graphics/Bitmap;)V

    .line 230
    :cond_0
    sput-object v1, Lcn/mhook/overlay/AssistCore;->bgBmp:Landroid/graphics/Bitmap;

    .line 231
    sput-object v1, Lcn/mhook/overlay/AssistCore;->bgCanvas:Landroid/graphics/Canvas;

    return-void
.end method

.method private static refreshPanel()V
    .locals 2

    .line 614
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panelRun:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 615
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "\u505c\u6b62"

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "\u5f00\u59cb"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 617
    :cond_1
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panelPocket:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 618
    sget-object v1, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcn/mhook/overlay/OverlayView;->isPocketEditing()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string/jumbo v1, "\u7403\u888b\u5b8c\u6210"

    goto :goto_1

    :cond_2
    const-string/jumbo v1, "\u7403\u888b"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 620
    :cond_3
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panelTarget:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 621
    sget-object v1, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcn/mhook/overlay/OverlayView;->isTargetPicking()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string/jumbo v1, "\u70b9\u7403\u2026"

    goto :goto_2

    :cond_4
    const-string/jumbo v1, "\u76ee\u6807\u7403"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 623
    :cond_5
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panelRoi:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 624
    sget-object v1, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcn/mhook/overlay/OverlayView;->isRoiEditing()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string/jumbo v1, "\u6846\u5b8c\u6210"

    goto :goto_3

    :cond_6
    const-string/jumbo v1, "\u8c03\u6846"

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public static requestSaveFrame()V
    .locals 1

    .line 306
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->cleanupFrames()V

    const/16 v0, 0x8

    .line 307
    sput v0, Lcn/mhook/overlay/AssistCore;->saveLeft:I

    return-void
.end method

.method private static savePrefs()V
    .locals 7

    .line 650
    const-string v0, "pk"

    sget-object v1, Lcn/mhook/overlay/AssistCore;->appCtx:Landroid/content/Context;

    if-nez v1, :cond_0

    goto :goto_1

    .line 654
    :cond_0
    :try_start_0
    const-string v2, "mhook_assist"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 655
    const-string/jumbo v2, "thr"

    sget v4, Lcn/mhook/overlay/LineDetector;->threshold:I

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 656
    const-string v2, "l"

    sget v4, Lcn/mhook/overlay/LineDetector;->roiL:F

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 657
    const-string/jumbo v2, "t"

    sget v4, Lcn/mhook/overlay/LineDetector;->roiT:F

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 658
    const-string v2, "r"

    sget v4, Lcn/mhook/overlay/LineDetector;->roiR:F

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 659
    const-string v2, "b"

    sget v4, Lcn/mhook/overlay/LineDetector;->roiB:F

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    :goto_0
    const/4 v2, 0x6

    if-ge v3, v2, :cond_1

    .line 661
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v4, "x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcn/mhook/overlay/AssistCore;->pockets:[F

    mul-int/lit8 v5, v3, 0x2

    aget v6, v4, v5

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 662
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v6, "y"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v5, v5, 0x1

    aget v4, v4, v5

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 664
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    return-void
.end method

.method private static scaleLine([FFF)V
    .locals 2

    if-eqz p0, :cond_1

    .line 496
    array-length v0, p0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 499
    aget v1, p0, v0

    mul-float/2addr v1, p1

    aput v1, p0, v0

    const/4 v0, 0x1

    .line 500
    aget v1, p0, v0

    mul-float/2addr v1, p2

    aput v1, p0, v0

    const/4 v0, 0x2

    .line 501
    aget v1, p0, v0

    mul-float/2addr v1, p1

    aput v1, p0, v0

    const/4 p1, 0x3

    .line 502
    aget v0, p0, p1

    mul-float/2addr v0, p2

    aput v0, p0, p1

    :cond_1
    :goto_0
    return-void
.end method

.method private static scaleSpec(Lcn/mhook/overlay/LineDetector$Spec;IIII)V
    .locals 2

    if-eqz p0, :cond_5

    if-lez p1, :cond_5

    if-lez p2, :cond_5

    if-lez p3, :cond_5

    if-gtz p4, :cond_0

    goto/16 :goto_1

    :cond_0
    int-to-float p3, p3

    int-to-float p1, p1

    div-float/2addr p3, p1

    int-to-float p1, p4

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float p4, p3, p2

    .line 451
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p4

    const v0, 0x3a83126f    # 0.001f

    cmpg-float p4, p4, v0

    if-gez p4, :cond_1

    sub-float p2, p1, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p2, p2, v0

    if-gez p2, :cond_1

    goto/16 :goto_1

    .line 454
    :cond_1
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz p2, :cond_2

    .line 455
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    mul-float/2addr p4, p3

    iput p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    .line 456
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    mul-float/2addr p4, p1

    iput p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    .line 457
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr p4, v0

    iput p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    .line 459
    :cond_2
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz p2, :cond_3

    .line 460
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    mul-float/2addr p4, p3

    iput p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    .line 461
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    mul-float/2addr p4, p1

    iput p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    .line 462
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr p4, v0

    iput p4, p2, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    .line 464
    :cond_3
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    if-eqz p2, :cond_4

    .line 465
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcn/mhook/overlay/LineDetector$Ball;

    .line 466
    iget v0, p4, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    mul-float/2addr v0, p3

    iput v0, p4, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    .line 467
    iget v0, p4, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    mul-float/2addr v0, p1

    iput v0, p4, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    .line 468
    iget v0, p4, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v0, v1

    iput v0, p4, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    goto :goto_0

    .line 471
    :cond_4
    iget p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    mul-float/2addr p2, p3

    iput p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    .line 472
    iget p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    mul-float/2addr p2, p1

    iput p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    .line 473
    iget p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->ghostR:F

    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p4

    mul-float/2addr p2, p4

    iput p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->ghostR:F

    .line 474
    iget-object p2, p0, Lcn/mhook/overlay/LineDetector$Spec;->targetLine:[F

    invoke-static {p2, p3, p1}, Lcn/mhook/overlay/AssistCore;->scaleLine([FFF)V

    .line 475
    iget-object p0, p0, Lcn/mhook/overlay/LineDetector$Spec;->cueLine:[F

    invoke-static {p0, p3, p1}, Lcn/mhook/overlay/AssistCore;->scaleLine([FFF)V

    :cond_5
    :goto_1
    return-void
.end method

.method public static setPocketEditing(Z)V
    .locals 2

    .line 173
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 176
    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setTargetPicking(Z)V

    .line 177
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setRoiEditing(Z)V

    .line 178
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v0, p0}, Lcn/mhook/overlay/OverlayView;->setPocketEditing(Z)V

    .line 179
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->afterModeChange()V

    return-void
.end method

.method public static setRoiEditing(Z)V
    .locals 2

    .line 197
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 200
    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setPocketEditing(Z)V

    .line 201
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v0, v1}, Lcn/mhook/overlay/OverlayView;->setTargetPicking(Z)V

    .line 202
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v0, p0}, Lcn/mhook/overlay/OverlayView;->setRoiEditing(Z)V

    .line 203
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->afterModeChange()V

    return-void
.end method

.method public static setTargetPicking()V
    .locals 4

    .line 183
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-nez v0, :cond_0

    return-void

    .line 186
    :cond_0
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->isTargetPicking()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 187
    sget-object v2, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcn/mhook/overlay/OverlayView;->setPocketEditing(Z)V

    .line 188
    sget-object v2, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v2, v3}, Lcn/mhook/overlay/OverlayView;->setRoiEditing(Z)V

    .line 189
    sget-object v2, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    invoke-virtual {v2, v1}, Lcn/mhook/overlay/OverlayView;->setTargetPicking(Z)V

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 191
    sput-boolean v0, Lcn/mhook/overlay/AssistCore;->needDetect:Z

    .line 193
    :cond_1
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->afterModeChange()V

    return-void
.end method

.method public static setTouchable(Z)V
    .locals 2

    .line 149
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-eqz v0, :cond_2

    sget-object v0, Lcn/mhook/overlay/AssistCore;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_2

    sget-object v0, Lcn/mhook/overlay/AssistCore;->lp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p0, :cond_1

    .line 154
    :try_start_0
    iget p0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 p0, p0, -0x11

    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 156
    :cond_1
    iget p0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 p0, p0, 0x10

    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 158
    :goto_0
    sget-object p0, Lcn/mhook/overlay/AssistCore;->wm:Landroid/view/WindowManager;

    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    sget-object v1, Lcn/mhook/overlay/AssistCore;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p0, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 160
    const-string v0, "AssistCore"

    const-string/jumbo v1, "updateViewLayout failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_1
    return-void
.end method

.method public static showPanel(Landroid/content/Context;)Z
    .locals 11

    .line 506
    const-string v1, "AssistCore"

    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->overlayAllowed(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    .line 509
    :cond_0
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    return v3

    :cond_1
    const/4 v4, 0x0

    .line 513
    :try_start_0
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->attach(Landroid/content/Context;)V

    .line 514
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    if-nez v0, :cond_2

    return v2

    .line 517
    :cond_2
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v5, Lcn/mhook/mhook/R$layout;->overlay_panel:I

    invoke-virtual {v0, v5, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    sput-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    .line 518
    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    .line 521
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1a

    if-lt v0, v6, :cond_3

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_3
    const/16 v0, 0x7d2

    :goto_0
    move v8, v0

    const/16 v9, 0x308

    const/4 v10, -0x3

    const/4 v6, -0x2

    const/4 v7, -0x2

    .line 523
    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    sput-object v5, Lcn/mhook/overlay/AssistCore;->panelLp:Landroid/view/WindowManager$LayoutParams;

    const/16 v0, 0x31

    .line 528
    iput v0, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 529
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panelLp:Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x78

    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 530
    sget-object v0, Lcn/mhook/overlay/AssistCore;->wm:Landroid/view/WindowManager;

    sget-object v5, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    sget-object v6, Lcn/mhook/overlay/AssistCore;->panelLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v5, v6}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    sget v5, Lcn/mhook/mhook/R$id;->panel_run:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelRun:Landroid/widget/TextView;

    .line 533
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    sget v5, Lcn/mhook/mhook/R$id;->panel_pocket:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelPocket:Landroid/widget/TextView;

    .line 534
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    sget v5, Lcn/mhook/mhook/R$id;->panel_target:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelTarget:Landroid/widget/TextView;

    .line 535
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    sget v5, Lcn/mhook/mhook/R$id;->panel_roi_minus:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcn/mhook/overlay/AssistCore;->panelRoi:Landroid/widget/TextView;

    .line 537
    sget-object v0, Lcn/mhook/overlay/AssistCore;->panelRun:Landroid/widget/TextView;

    new-instance v5, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 549
    sget-object p0, Lcn/mhook/overlay/AssistCore;->panelTarget:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 561
    sget-object p0, Lcn/mhook/overlay/AssistCore;->panelPocket:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 567
    sget-object p0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    sget v0, Lcn/mhook/mhook/R$id;->panel_clear:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance v0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda9;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 568
    sget-object p0, Lcn/mhook/overlay/AssistCore;->panelRoi:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 574
    sget-object p0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    sget v0, Lcn/mhook/mhook/R$id;->panel_close:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance v0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 575
    sget-object p0, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    new-instance v0, Lcn/mhook/overlay/AssistCore$PanelDrag;

    invoke-direct {v0, v4}, Lcn/mhook/overlay/AssistCore$PanelDrag;-><init>(Lcn/mhook/overlay/AssistCore-IA;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 576
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->refreshPanel()V

    .line 577
    const-string p0, "panel shown"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v3

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 580
    const-string/jumbo v0, "showPanel failed"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 581
    sput-object v4, Lcn/mhook/overlay/AssistCore;->panel:Landroid/view/View;

    return v2
.end method

.method public static start(Landroid/content/Context;)Z
    .locals 1

    .line 87
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->overlayAllowed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 90
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcn/mhook/overlay/AssistCore;->appCtx:Landroid/content/Context;

    .line 91
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->loadPrefs()V

    .line 92
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->cleanupFrames()V

    const/4 v0, 0x1

    .line 93
    sput-boolean v0, Lcn/mhook/overlay/AssistCore;->running:Z

    .line 94
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->attach(Landroid/content/Context;)V

    return v0
.end method

.method public static stop()V
    .locals 1

    const/4 v0, 0x0

    .line 99
    sput-boolean v0, Lcn/mhook/overlay/AssistCore;->running:Z

    .line 100
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->detach()V

    return-void
.end method

.method private static updateBg(Lcn/mhook/overlay/OverlayView;Landroid/graphics/Bitmap;)V
    .locals 7

    .line 426
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->getHeight()I

    move-result v1

    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v2, 0x44200000    # 640.0f

    int-to-float v1, v1

    mul-float/2addr v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 431
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 432
    sget-object v1, Lcn/mhook/overlay/AssistCore;->bgBmp:Landroid/graphics/Bitmap;

    const/16 v2, 0x280

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, v2, :cond_1

    sget-object v1, Lcn/mhook/overlay/AssistCore;->bgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-eq v1, v0, :cond_2

    .line 433
    :cond_1
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    sput-object v1, Lcn/mhook/overlay/AssistCore;->bgBmp:Landroid/graphics/Bitmap;

    .line 434
    new-instance v1, Landroid/graphics/Canvas;

    sget-object v3, Lcn/mhook/overlay/AssistCore;->bgBmp:Landroid/graphics/Bitmap;

    invoke-direct {v1, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v1, Lcn/mhook/overlay/AssistCore;->bgCanvas:Landroid/graphics/Canvas;

    .line 436
    :cond_2
    sget-object v1, Lcn/mhook/overlay/AssistCore;->bgCanvas:Landroid/graphics/Canvas;

    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {v3, v6, v6, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, v6, v6, v2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    sget-object v0, Lcn/mhook/overlay/AssistCore;->BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v3, v4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 438
    sget-object p1, Lcn/mhook/overlay/AssistCore;->bgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayView;->setFrame(Landroid/graphics/Bitmap;)V

    .line 439
    sput-boolean v6, Lcn/mhook/overlay/AssistCore;->needBg:Z

    :cond_3
    :goto_0
    return-void
.end method

.method private static updateTouchable()V
    .locals 1

    .line 169
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->anyEditMode()Z

    move-result v0

    invoke-static {v0}, Lcn/mhook/overlay/AssistCore;->setTouchable(Z)V

    return-void
.end method

.method public static view()Lcn/mhook/overlay/OverlayView;
    .locals 1

    .line 72
    sget-object v0, Lcn/mhook/overlay/AssistCore;->view:Lcn/mhook/overlay/OverlayView;

    return-object v0
.end method
