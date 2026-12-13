.class public Leu/darken/rxshell/root/RootContext;
.super Ljava/lang/Object;
.source "RootContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/root/RootContext$Builder;,
        Leu/darken/rxshell/root/RootContext$ContextSwitch;
    }
.end annotation


# static fields
.field public static final EMPTY:Leu/darken/rxshell/root/RootContext;


# instance fields
.field private final contextSwitch:Leu/darken/rxshell/root/RootContext$ContextSwitch;

.field private final root:Leu/darken/rxshell/root/Root;

.field private final seLinux:Leu/darken/rxshell/root/SELinux;

.field private final suApp:Leu/darken/rxshell/root/SuApp;

.field private final suBinary:Leu/darken/rxshell/root/SuBinary;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 18
    new-instance v0, Leu/darken/rxshell/root/RootContext;

    new-instance v1, Leu/darken/rxshell/root/Root;

    sget-object v2, Leu/darken/rxshell/root/Root$State;->UNAVAILABLE:Leu/darken/rxshell/root/Root$State;

    invoke-direct {v1, v2}, Leu/darken/rxshell/root/Root;-><init>(Leu/darken/rxshell/root/Root$State;)V

    new-instance v2, Leu/darken/rxshell/root/SuBinary;

    sget-object v4, Leu/darken/rxshell/root/SuBinary$Type;->NONE:Leu/darken/rxshell/root/SuBinary$Type;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Leu/darken/rxshell/root/SuBinary;-><init>(Leu/darken/rxshell/root/SuBinary$Type;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    new-instance v3, Leu/darken/rxshell/root/SuApp;

    sget-object v4, Leu/darken/rxshell/root/SuBinary$Type;->NONE:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-direct/range {v3 .. v8}, Leu/darken/rxshell/root/SuApp;-><init>(Leu/darken/rxshell/root/SuBinary$Type;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    new-instance v4, Leu/darken/rxshell/root/SELinux;

    sget-object v5, Leu/darken/rxshell/root/SELinux$State;->ENFORCING:Leu/darken/rxshell/root/SELinux$State;

    invoke-direct {v4, v5}, Leu/darken/rxshell/root/SELinux;-><init>(Leu/darken/rxshell/root/SELinux$State;)V

    new-instance v5, Leu/darken/rxshell/root/RootContext$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Leu/darken/rxshell/root/RootContext$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct/range {v0 .. v5}, Leu/darken/rxshell/root/RootContext;-><init>(Leu/darken/rxshell/root/Root;Leu/darken/rxshell/root/SuBinary;Leu/darken/rxshell/root/SuApp;Leu/darken/rxshell/root/SELinux;Leu/darken/rxshell/root/RootContext$ContextSwitch;)V

    sput-object v0, Leu/darken/rxshell/root/RootContext;->EMPTY:Leu/darken/rxshell/root/RootContext;

    return-void
.end method

.method public constructor <init>(Leu/darken/rxshell/root/Root;Leu/darken/rxshell/root/SuBinary;Leu/darken/rxshell/root/SuApp;Leu/darken/rxshell/root/SELinux;Leu/darken/rxshell/root/RootContext$ContextSwitch;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Leu/darken/rxshell/root/RootContext;->root:Leu/darken/rxshell/root/Root;

    .line 38
    iput-object p2, p0, Leu/darken/rxshell/root/RootContext;->suBinary:Leu/darken/rxshell/root/SuBinary;

    .line 39
    iput-object p4, p0, Leu/darken/rxshell/root/RootContext;->seLinux:Leu/darken/rxshell/root/SELinux;

    .line 40
    iput-object p5, p0, Leu/darken/rxshell/root/RootContext;->contextSwitch:Leu/darken/rxshell/root/RootContext$ContextSwitch;

    .line 41
    iput-object p3, p0, Leu/darken/rxshell/root/RootContext;->suApp:Leu/darken/rxshell/root/SuApp;

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method


# virtual methods
.method public getContextSwitch()Leu/darken/rxshell/root/RootContext$ContextSwitch;
    .locals 1

    .line 65
    iget-object v0, p0, Leu/darken/rxshell/root/RootContext;->contextSwitch:Leu/darken/rxshell/root/RootContext$ContextSwitch;

    return-object v0
.end method

.method public getRoot()Leu/darken/rxshell/root/Root;
    .locals 1

    .line 49
    iget-object v0, p0, Leu/darken/rxshell/root/RootContext;->root:Leu/darken/rxshell/root/Root;

    return-object v0
.end method

.method public getSELinux()Leu/darken/rxshell/root/SELinux;
    .locals 1

    .line 61
    iget-object v0, p0, Leu/darken/rxshell/root/RootContext;->seLinux:Leu/darken/rxshell/root/SELinux;

    return-object v0
.end method

.method public getSuApp()Leu/darken/rxshell/root/SuApp;
    .locals 1

    .line 57
    iget-object v0, p0, Leu/darken/rxshell/root/RootContext;->suApp:Leu/darken/rxshell/root/SuApp;

    return-object v0
.end method

.method public getSuBinary()Leu/darken/rxshell/root/SuBinary;
    .locals 1

    .line 53
    iget-object v0, p0, Leu/darken/rxshell/root/RootContext;->suBinary:Leu/darken/rxshell/root/SuBinary;

    return-object v0
.end method

.method public isRooted()Z
    .locals 2

    .line 45
    iget-object v0, p0, Leu/darken/rxshell/root/RootContext;->root:Leu/darken/rxshell/root/Root;

    invoke-virtual {v0}, Leu/darken/rxshell/root/Root;->getState()Leu/darken/rxshell/root/Root$State;

    move-result-object v0

    sget-object v1, Leu/darken/rxshell/root/Root$State;->ROOTED:Leu/darken/rxshell/root/Root$State;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 70
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v1, p0, Leu/darken/rxshell/root/RootContext;->root:Leu/darken/rxshell/root/Root;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "RootContext(rootState=%s"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
