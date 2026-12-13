.class public final enum Leu/darken/rxshell/root/Root$State;
.super Ljava/lang/Enum;
.source "Root.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/root/Root;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Leu/darken/rxshell/root/Root$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Leu/darken/rxshell/root/Root$State;

.field public static final enum DENIED:Leu/darken/rxshell/root/Root$State;

.field public static final enum ROOTED:Leu/darken/rxshell/root/Root$State;

.field public static final enum UNAVAILABLE:Leu/darken/rxshell/root/Root$State;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 24
    new-instance v0, Leu/darken/rxshell/root/Root$State;

    const-string v1, "ROOTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Leu/darken/rxshell/root/Root$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Leu/darken/rxshell/root/Root$State;->ROOTED:Leu/darken/rxshell/root/Root$State;

    .line 28
    new-instance v1, Leu/darken/rxshell/root/Root$State;

    const-string v2, "DENIED"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Leu/darken/rxshell/root/Root$State;-><init>(Ljava/lang/String;I)V

    sput-object v1, Leu/darken/rxshell/root/Root$State;->DENIED:Leu/darken/rxshell/root/Root$State;

    .line 32
    new-instance v2, Leu/darken/rxshell/root/Root$State;

    const-string v3, "UNAVAILABLE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Leu/darken/rxshell/root/Root$State;-><init>(Ljava/lang/String;I)V

    sput-object v2, Leu/darken/rxshell/root/Root$State;->UNAVAILABLE:Leu/darken/rxshell/root/Root$State;

    .line 20
    filled-new-array {v0, v1, v2}, [Leu/darken/rxshell/root/Root$State;

    move-result-object v0

    sput-object v0, Leu/darken/rxshell/root/Root$State;->$VALUES:[Leu/darken/rxshell/root/Root$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Leu/darken/rxshell/root/Root$State;
    .locals 1

    .line 20
    const-class v0, Leu/darken/rxshell/root/Root$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Leu/darken/rxshell/root/Root$State;

    return-object p0
.end method

.method public static values()[Leu/darken/rxshell/root/Root$State;
    .locals 1

    .line 20
    sget-object v0, Leu/darken/rxshell/root/Root$State;->$VALUES:[Leu/darken/rxshell/root/Root$State;

    invoke-virtual {v0}, [Leu/darken/rxshell/root/Root$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Leu/darken/rxshell/root/Root$State;

    return-object v0
.end method
