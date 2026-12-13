.class public Lcn/mhook/overlay/AssistService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "AssistService.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "AssistService"

.field private static sInstance:Lcn/mhook/overlay/AssistService;


# instance fields
.field private volatile sBusy:Z

.field private volatile sBusyAt:J

.field private volatile sLastFailLog:J


# direct methods
.method static bridge synthetic -$$Nest$fgetsLastFailLog(Lcn/mhook/overlay/AssistService;)J
    .locals 2

    iget-wide v0, p0, Lcn/mhook/overlay/AssistService;->sLastFailLog:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fputsBusy(Lcn/mhook/overlay/AssistService;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/overlay/AssistService;->sBusy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsLastFailLog(Lcn/mhook/overlay/AssistService;J)V
    .locals 0

    iput-wide p1, p0, Lcn/mhook/overlay/AssistService;->sLastFailLog:J

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcn/mhook/overlay/AssistService;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    return-void
.end method

.method public static get()Lcn/mhook/overlay/AssistService;
    .locals 1

    .line 32
    sget-object v0, Lcn/mhook/overlay/AssistService;->sInstance:Lcn/mhook/overlay/AssistService;

    return-object v0
.end method

.method public static isConnected()Z
    .locals 1

    .line 28
    sget-object v0, Lcn/mhook/overlay/AssistService;->sInstance:Lcn/mhook/overlay/AssistService;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 45
    sput-object v0, Lcn/mhook/overlay/AssistService;->sInstance:Lcn/mhook/overlay/AssistService;

    .line 46
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->onServiceGone()V

    .line 47
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    return-void
.end method

.method public onInterrupt()V
    .locals 0

    return-void
.end method

.method protected onServiceConnected()V
    .locals 3

    .line 37
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 38
    sput-object p0, Lcn/mhook/overlay/AssistService;->sInstance:Lcn/mhook/overlay/AssistService;

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "connected, canTakeScreenshot="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AssistService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->onServiceReady(Landroid/content/Context;)V

    return-void
.end method

.method public requestFrame()V
    .locals 6

    .line 61
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    iget-boolean v0, p0, Lcn/mhook/overlay/AssistService;->sBusy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 66
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcn/mhook/overlay/AssistService;->sBusyAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    :goto_0
    return-void

    .line 69
    :cond_1
    iput-boolean v1, p0, Lcn/mhook/overlay/AssistService;->sBusy:Z

    :cond_2
    const/4 v0, 0x1

    .line 71
    iput-boolean v0, p0, Lcn/mhook/overlay/AssistService;->sBusy:Z

    .line 72
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcn/mhook/overlay/AssistService;->sBusyAt:J

    .line 74
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/overlay/AssistService;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v2, Lcn/mhook/overlay/AssistService$1;

    invoke-direct {v2, p0}, Lcn/mhook/overlay/AssistService$1;-><init>(Lcn/mhook/overlay/AssistService;)V

    invoke-virtual {p0, v1, v0, v2}, Lcn/mhook/overlay/AssistService;->takeScreenshot(ILjava/util/concurrent/Executor;Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 124
    iput-boolean v1, p0, Lcn/mhook/overlay/AssistService;->sBusy:Z

    .line 125
    const-string v1, "AssistService"

    const-string/jumbo v2, "takeScreenshot failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
