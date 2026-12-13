.class public final Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
.super Ljava/lang/Object;
.source "RxCrashConfig.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/crash/RxCrashConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRxCrashConfig.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RxCrashConfig.kt\ncom/tamsiree/rxkit/crash/RxCrashConfig$Builder\n*L\n1#1,296:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\n\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00002\u0006\u0010\u0007\u001a\u00020\u0008J\u000e\u0010\t\u001a\u00020\u00002\u0006\u0010\t\u001a\u00020\nJ\u001a\u0010\u000b\u001a\u00020\u00002\u0012\u0010\u000c\u001a\u000e\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\u000e\u0018\u00010\rJ\u0017\u0010\u000f\u001a\u00020\u00002\n\u0008\u0001\u0010\u000f\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\u0010J\u0010\u0010\u0011\u001a\u00020\u00002\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012J\u0006\u0010\u0013\u001a\u00020\u0004J\u000e\u0010\u0014\u001a\u00020\u00002\u0006\u0010\u0014\u001a\u00020\nJ\u000e\u0010\u0015\u001a\u00020\u00002\u0006\u0010\u0015\u001a\u00020\u0008J\u001a\u0010\u0016\u001a\u00020\u00002\u0012\u0010\u0017\u001a\u000e\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\u000e\u0018\u00010\rJ\u000e\u0010\u0018\u001a\u00020\u00002\u0006\u0010\u0018\u001a\u00020\nJ\u000e\u0010\u0019\u001a\u00020\u00002\u0006\u0010\u0019\u001a\u00020\nJ\u000e\u0010\u001a\u001a\u00020\u00002\u0006\u0010\u001a\u001a\u00020\nR\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;",
        "",
        "()V",
        "config",
        "Lcom/tamsiree/rxkit/crash/RxCrashConfig;",
        "apply",
        "",
        "backgroundMode",
        "",
        "enabled",
        "",
        "errorActivity",
        "errorActivityClass",
        "Ljava/lang/Class;",
        "Landroid/app/Activity;",
        "errorDrawable",
        "(Ljava/lang/Integer;)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;",
        "eventListener",
        "Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;",
        "get",
        "logErrorOnRestart",
        "minTimeBetweenCrashesMs",
        "restartActivity",
        "restartActivityClass",
        "showErrorDetails",
        "showRestartButton",
        "trackActivities",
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
.field public static final Companion:Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder$Companion;


# instance fields
.field private config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->Companion:Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getConfig$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;)Lcom/tamsiree/rxkit/crash/RxCrashConfig;
    .locals 0

    .line 132
    iget-object p0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    return-object p0
.end method

.method public static final synthetic access$setConfig$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;Lcom/tamsiree/rxkit/crash/RxCrashConfig;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    return-void
.end method


# virtual methods
.method public final apply()V
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0}, Lcom/tamsiree/rxkit/crash/RxCrashTool;->setConfig(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)V

    return-void
.end method

.method public final backgroundMode(I)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setBackgroundMode$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;I)V

    return-object p0
.end method

.method public final enabled(Z)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setEnabled$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    return-object p0
.end method

.method public final errorActivity(Ljava/lang/Class;)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)",
            "Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;"
        }
    .end annotation

    .line 233
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setErrorActivityClass$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Ljava/lang/Class;)V

    return-object p0
.end method

.method public final errorDrawable(Ljava/lang/Integer;)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->setErrorDrawable$RxKit_release(Ljava/lang/Integer;)V

    return-object p0
.end method

.method public final eventListener(Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    if-eqz p1, :cond_1

    .line 256
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getEnclosingClass()Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_3

    .line 257
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setEventListener$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;)V

    return-object p0

    .line 256
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The event listener cannot be an inner or anonymous class, because it will need to be serialized. Change it to a class of its own, or make it a static inner class."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public final get()Lcom/tamsiree/rxkit/crash/RxCrashConfig;
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    return-object v0
.end method

.method public final logErrorOnRestart(Z)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setLogErrorOnRestart$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    return-object p0
.end method

.method public final minTimeBetweenCrashesMs(I)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setMinTimeBetweenCrashesMs$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;I)V

    return-object p0
.end method

.method public final restartActivity(Ljava/lang/Class;)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)",
            "Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;"
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->setRestartActivityClass$RxKit_release(Ljava/lang/Class;)V

    return-object p0
.end method

.method public final showErrorDetails(Z)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setShowErrorDetails$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    return-object p0
.end method

.method public final showRestartButton(Z)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setShowRestartButton$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    return-object p0
.end method

.method public final trackActivities(Z)Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->config:Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setTrackActivities$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    return-object p0
.end method
