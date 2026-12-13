.class public Leu/darken/rxshell/root/SELinux;
.super Ljava/lang/Object;
.source "SELinux.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/root/SELinux$Builder;,
        Leu/darken/rxshell/root/SELinux$State;
    }
.end annotation


# instance fields
.field private final state:Leu/darken/rxshell/root/SELinux$State;


# direct methods
.method public constructor <init>(Leu/darken/rxshell/root/SELinux$State;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/root/SELinux;->state:Leu/darken/rxshell/root/SELinux$State;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 42
    :cond_1
    check-cast p1, Leu/darken/rxshell/root/SELinux;

    .line 44
    iget-object v2, p0, Leu/darken/rxshell/root/SELinux;->state:Leu/darken/rxshell/root/SELinux$State;

    iget-object p1, p1, Leu/darken/rxshell/root/SELinux;->state:Leu/darken/rxshell/root/SELinux$State;

    if-ne v2, p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public getState()Leu/darken/rxshell/root/SELinux$State;
    .locals 1

    .line 29
    iget-object v0, p0, Leu/darken/rxshell/root/SELinux;->state:Leu/darken/rxshell/root/SELinux$State;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 49
    iget-object v0, p0, Leu/darken/rxshell/root/SELinux;->state:Leu/darken/rxshell/root/SELinux$State;

    invoke-virtual {v0}, Leu/darken/rxshell/root/SELinux$State;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 34
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v1, p0, Leu/darken/rxshell/root/SELinux;->state:Leu/darken/rxshell/root/SELinux$State;

    invoke-virtual {v1}, Leu/darken/rxshell/root/SELinux$State;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "SELinux(state=%s)"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
