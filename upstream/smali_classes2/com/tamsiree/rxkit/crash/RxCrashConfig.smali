.class public final Lcom/tamsiree/rxkit/crash/RxCrashConfig;
.super Ljava/lang/Object;
.source "RxCrashConfig.kt"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/crash/RxCrashConfig$BackgroundMode;,
        Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;,
        Lcom/tamsiree/rxkit/crash/RxCrashConfig$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0016\n\u0002\u0010\u0002\n\u0002\u0008\u000e\u0018\u0000 52\u00020\u0001:\u0003345B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u001c\u001a\u00020\u0004J\u0012\u0010\u001d\u001a\u000e\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\t\u0018\u00010\u0008J\u000f\u0010\u001e\u001a\u0004\u0018\u00010\u0004H\u0007\u00a2\u0006\u0002\u0010\u000cJ\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u0011J\u0006\u0010 \u001a\u00020\u0004J\u0012\u0010!\u001a\u000e\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\t\u0018\u00010\u0008J\u0006\u0010\"\u001a\u00020\u0006J\u0006\u0010#\u001a\u00020\u0006J\u0006\u0010$\u001a\u00020\u0006J\u0006\u0010%\u001a\u00020\u0006J\u0006\u0010&\u001a\u00020\u0006J\u000e\u0010\'\u001a\u00020(2\u0006\u0010\u0003\u001a\u00020\u0004J\u000e\u0010)\u001a\u00020(2\u0006\u0010\u0005\u001a\u00020\u0006J\u001a\u0010*\u001a\u00020(2\u0012\u0010\u0007\u001a\u000e\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\t\u0018\u00010\u0008J\u0017\u0010+\u001a\u00020(2\n\u0008\u0001\u0010\n\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0002\u0010\u000eJ\u0010\u0010,\u001a\u00020(2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0011J\u000e\u0010-\u001a\u00020(2\u0006\u0010\u0012\u001a\u00020\u0006J\u000e\u0010.\u001a\u00020(2\u0006\u0010\u0013\u001a\u00020\u0004J\u001a\u0010/\u001a\u00020(2\u0012\u0010\u0014\u001a\u000e\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\t\u0018\u00010\u0008J\u000e\u00100\u001a\u00020(2\u0006\u0010\u0019\u001a\u00020\u0006J\u000e\u00101\u001a\u00020(2\u0006\u0010\u001a\u001a\u00020\u0006J\u000e\u00102\u001a\u00020(2\u0006\u0010\u001b\u001a\u00020\u0006R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\t\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\n\u001a\u0004\u0018\u00010\u0004X\u0080\u000e\u00a2\u0006\u0010\n\u0002\u0010\u000f\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R&\u0010\u0014\u001a\u000e\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\t\u0018\u00010\u0008X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00066"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/crash/RxCrashConfig;",
        "Ljava/io/Serializable;",
        "()V",
        "backgroundMode",
        "",
        "enabled",
        "",
        "errorActivityClass",
        "Ljava/lang/Class;",
        "Landroid/app/Activity;",
        "errorDrawable",
        "getErrorDrawable$RxKit_release",
        "()Ljava/lang/Integer;",
        "setErrorDrawable$RxKit_release",
        "(Ljava/lang/Integer;)V",
        "Ljava/lang/Integer;",
        "eventListener",
        "Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;",
        "logErrorOnRestart",
        "minTimeBetweenCrashesMs",
        "restartActivityClass",
        "getRestartActivityClass$RxKit_release",
        "()Ljava/lang/Class;",
        "setRestartActivityClass$RxKit_release",
        "(Ljava/lang/Class;)V",
        "showErrorDetails",
        "showRestartButton",
        "trackActivities",
        "getBackgroundMode",
        "getErrorActivityClass",
        "getErrorDrawable",
        "getEventListener",
        "getMinTimeBetweenCrashesMs",
        "getRestartActivityClass",
        "isEnabled",
        "isLogErrorOnRestart",
        "isShowErrorDetails",
        "isShowRestartButton",
        "isTrackActivities",
        "setBackgroundMode",
        "",
        "setEnabled",
        "setErrorActivityClass",
        "setErrorDrawable",
        "setEventListener",
        "setLogErrorOnRestart",
        "setMinTimeBetweenCrashesMs",
        "setRestartActivityClass",
        "setShowErrorDetails",
        "setShowRestartButton",
        "setTrackActivities",
        "BackgroundMode",
        "Builder",
        "Companion",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final BACKGROUND_MODE_CRASH:I = 0x2

.field public static final BACKGROUND_MODE_SHOW_CUSTOM:I = 0x1

.field public static final BACKGROUND_MODE_SILENT:I

.field public static final Companion:Lcom/tamsiree/rxkit/crash/RxCrashConfig$Companion;


# instance fields
.field private backgroundMode:I

.field private enabled:Z

.field private errorActivityClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private errorDrawable:Ljava/lang/Integer;

.field private eventListener:Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;

.field private logErrorOnRestart:Z

.field private minTimeBetweenCrashesMs:I

.field private restartActivityClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private showErrorDetails:Z

.field private showRestartButton:Z

.field private trackActivities:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->Companion:Lcom/tamsiree/rxkit/crash/RxCrashConfig$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 25
    iput v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->backgroundMode:I

    .line 26
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->enabled:Z

    .line 27
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showErrorDetails:Z

    .line 28
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showRestartButton:Z

    .line 29
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->logErrorOnRestart:Z

    const/16 v0, 0xbb8

    .line 31
    iput v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->minTimeBetweenCrashesMs:I

    return-void
.end method

.method public static final synthetic access$getBackgroundMode$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->backgroundMode:I

    return p0
.end method

.method public static final synthetic access$getEnabled$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->enabled:Z

    return p0
.end method

.method public static final synthetic access$getErrorActivityClass$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Ljava/lang/Class;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->errorActivityClass:Ljava/lang/Class;

    return-object p0
.end method

.method public static final synthetic access$getEventListener$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->eventListener:Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;

    return-object p0
.end method

.method public static final synthetic access$getLogErrorOnRestart$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->logErrorOnRestart:Z

    return p0
.end method

.method public static final synthetic access$getMinTimeBetweenCrashesMs$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->minTimeBetweenCrashesMs:I

    return p0
.end method

.method public static final synthetic access$getShowErrorDetails$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showErrorDetails:Z

    return p0
.end method

.method public static final synthetic access$getShowRestartButton$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showRestartButton:Z

    return p0
.end method

.method public static final synthetic access$getTrackActivities$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->trackActivities:Z

    return p0
.end method

.method public static final synthetic access$setBackgroundMode$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->backgroundMode:I

    return-void
.end method

.method public static final synthetic access$setEnabled$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->enabled:Z

    return-void
.end method

.method public static final synthetic access$setErrorActivityClass$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Ljava/lang/Class;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->errorActivityClass:Ljava/lang/Class;

    return-void
.end method

.method public static final synthetic access$setEventListener$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->eventListener:Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;

    return-void
.end method

.method public static final synthetic access$setLogErrorOnRestart$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->logErrorOnRestart:Z

    return-void
.end method

.method public static final synthetic access$setMinTimeBetweenCrashesMs$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->minTimeBetweenCrashesMs:I

    return-void
.end method

.method public static final synthetic access$setShowErrorDetails$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showErrorDetails:Z

    return-void
.end method

.method public static final synthetic access$setShowRestartButton$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showRestartButton:Z

    return-void
.end method

.method public static final synthetic access$setTrackActivities$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->trackActivities:Z

    return-void
.end method


# virtual methods
.method public final getBackgroundMode()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->backgroundMode:I

    return v0
.end method

.method public final getErrorActivityClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->errorActivityClass:Ljava/lang/Class;

    return-object v0
.end method

.method public final getErrorDrawable()Ljava/lang/Integer;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->errorDrawable:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getErrorDrawable$RxKit_release()Ljava/lang/Integer;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->errorDrawable:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getEventListener()Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->eventListener:Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;

    return-object v0
.end method

.method public final getMinTimeBetweenCrashesMs()I
    .locals 1

    .line 87
    iget v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->minTimeBetweenCrashesMs:I

    return v0
.end method

.method public final getRestartActivityClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->restartActivityClass:Ljava/lang/Class;

    return-object v0
.end method

.method public final getRestartActivityClass$RxKit_release()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->restartActivityClass:Ljava/lang/Class;

    return-object v0
.end method

.method public final isEnabled()Z
    .locals 1

    .line 47
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->enabled:Z

    return v0
.end method

.method public final isLogErrorOnRestart()Z
    .locals 1

    .line 71
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->logErrorOnRestart:Z

    return v0
.end method

.method public final isShowErrorDetails()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showErrorDetails:Z

    return v0
.end method

.method public final isShowRestartButton()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showRestartButton:Z

    return v0
.end method

.method public final isTrackActivities()Z
    .locals 1

    .line 79
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->trackActivities:Z

    return v0
.end method

.method public final setBackgroundMode(I)V
    .locals 0

    .line 43
    iput p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->backgroundMode:I

    return-void
.end method

.method public final setEnabled(Z)V
    .locals 0

    .line 51
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->enabled:Z

    return-void
.end method

.method public final setErrorActivityClass(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->errorActivityClass:Ljava/lang/Class;

    return-void
.end method

.method public final setErrorDrawable(Ljava/lang/Integer;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->errorDrawable:Ljava/lang/Integer;

    return-void
.end method

.method public final setErrorDrawable$RxKit_release(Ljava/lang/Integer;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->errorDrawable:Ljava/lang/Integer;

    return-void
.end method

.method public final setEventListener(Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->eventListener:Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;

    return-void
.end method

.method public final setLogErrorOnRestart(Z)V
    .locals 0

    .line 75
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->logErrorOnRestart:Z

    return-void
.end method

.method public final setMinTimeBetweenCrashesMs(I)V
    .locals 0

    .line 91
    iput p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->minTimeBetweenCrashesMs:I

    return-void
.end method

.method public final setRestartActivityClass(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->restartActivityClass:Ljava/lang/Class;

    return-void
.end method

.method public final setRestartActivityClass$RxKit_release(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    .line 34
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->restartActivityClass:Ljava/lang/Class;

    return-void
.end method

.method public final setShowErrorDetails(Z)V
    .locals 0

    .line 59
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showErrorDetails:Z

    return-void
.end method

.method public final setShowRestartButton(Z)V
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->showRestartButton:Z

    return-void
.end method

.method public final setTrackActivities(Z)V
    .locals 0

    .line 83
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->trackActivities:Z

    return-void
.end method
