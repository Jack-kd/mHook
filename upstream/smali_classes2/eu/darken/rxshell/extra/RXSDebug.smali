.class public Leu/darken/rxshell/extra/RXSDebug;
.super Ljava/lang/Object;
.source "RXSDebug.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;,
        Leu/darken/rxshell/extra/RXSDebug$Callback;
    }
.end annotation


# static fields
.field static final CALLBACKS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Leu/darken/rxshell/extra/RXSDebug$Callback;",
            ">;"
        }
    .end annotation
.end field

.field private static DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "RXS:Debug"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Leu/darken/rxshell/extra/RXSDebug;->CALLBACKS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addCallback(Leu/darken/rxshell/extra/RXSDebug$Callback;)V
    .locals 1

    .line 65
    sget-object v0, Leu/darken/rxshell/extra/RXSDebug;->CALLBACKS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static getProcessCallbacks()Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;",
            ">;"
        }
    .end annotation

    .line 29
    sget-object v0, Leu/darken/rxshell/extra/RXSDebug;->CALLBACKS:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0

    .line 31
    :cond_0
    monitor-enter v0

    .line 32
    :try_start_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 33
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Leu/darken/rxshell/extra/RXSDebug$Callback;

    .line 34
    instance-of v4, v3, Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;

    if-eqz v4, :cond_1

    .line 35
    check-cast v3, Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 38
    :cond_2
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isDebug()Z
    .locals 1

    .line 23
    sget-boolean v0, Leu/darken/rxshell/extra/RXSDebug;->DEBUG:Z

    return v0
.end method

.method public static notifyOnProcessEnd(Ljava/lang/Process;)V
    .locals 2

    .line 49
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->getProcessCallbacks()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;

    .line 50
    invoke-interface {v1, p0}, Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;->onProcessEnd(Ljava/lang/Process;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static notifyOnProcessStart(Ljava/lang/Process;)V
    .locals 2

    .line 43
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->getProcessCallbacks()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;

    .line 44
    invoke-interface {v1, p0}, Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;->onProcessStart(Ljava/lang/Process;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static removeCallback(Leu/darken/rxshell/extra/RXSDebug$Callback;)V
    .locals 1

    .line 69
    sget-object v0, Leu/darken/rxshell/extra/RXSDebug;->CALLBACKS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public static setDebug(Z)V
    .locals 3

    .line 18
    const-string v0, "RXS:Debug"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setDebug(debug=%b)"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 19
    sput-boolean p0, Leu/darken/rxshell/extra/RXSDebug;->DEBUG:Z

    return-void
.end method
