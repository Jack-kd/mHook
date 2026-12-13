.class public final Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder$Companion;
.super Ljava/lang/Object;
.source "RxCrashConfig.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0003\u001a\u00020\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder$Companion;",
        "",
        "()V",
        "create",
        "Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 269
    invoke-direct {p0}, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final create()Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;
    .locals 4

    .line 271
    new-instance v0, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;-><init>()V

    .line 272
    invoke-static {}, Lcom/tamsiree/rxkit/crash/RxCrashTool;->getConfig()Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    move-result-object v1

    const-string v2, "RxCrashTool.getConfig()"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 273
    new-instance v2, Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    invoke-direct {v2}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;-><init>()V

    .line 274
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getBackgroundMode$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setBackgroundMode$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;I)V

    .line 275
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getEnabled$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setEnabled$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    .line 276
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getShowErrorDetails$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setShowErrorDetails$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    .line 277
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getShowRestartButton$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setShowRestartButton$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    .line 278
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getLogErrorOnRestart$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setLogErrorOnRestart$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    .line 279
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getTrackActivities$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setTrackActivities$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Z)V

    .line 280
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getMinTimeBetweenCrashesMs$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setMinTimeBetweenCrashesMs$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;I)V

    .line 281
    invoke-virtual {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->getErrorDrawable$RxKit_release()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->setErrorDrawable$RxKit_release(Ljava/lang/Integer;)V

    .line 282
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getErrorActivityClass$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Ljava/lang/Class;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setErrorActivityClass$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Ljava/lang/Class;)V

    .line 283
    invoke-virtual {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->getRestartActivityClass$RxKit_release()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->setRestartActivityClass$RxKit_release(Ljava/lang/Class;)V

    .line 284
    invoke-static {v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$getEventListener$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;)Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->access$setEventListener$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig;Lcom/tamsiree/rxkit/crash/RxCrashTool$EventListener;)V

    .line 285
    invoke-static {v0, v2}, Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;->access$setConfig$p(Lcom/tamsiree/rxkit/crash/RxCrashConfig$Builder;Lcom/tamsiree/rxkit/crash/RxCrashConfig;)V

    return-object v0
.end method
