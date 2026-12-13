.class public final enum Leu/darken/rxshell/root/SELinux$State;
.super Ljava/lang/Enum;
.source "SELinux.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/root/SELinux;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Leu/darken/rxshell/root/SELinux$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Leu/darken/rxshell/root/SELinux$State;

.field public static final enum DISABLED:Leu/darken/rxshell/root/SELinux$State;

.field public static final enum ENFORCING:Leu/darken/rxshell/root/SELinux$State;

.field public static final enum PERMISSIVE:Leu/darken/rxshell/root/SELinux$State;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 21
    new-instance v0, Leu/darken/rxshell/root/SELinux$State;

    const-string v1, "DISABLED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Leu/darken/rxshell/root/SELinux$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Leu/darken/rxshell/root/SELinux$State;->DISABLED:Leu/darken/rxshell/root/SELinux$State;

    new-instance v1, Leu/darken/rxshell/root/SELinux$State;

    const-string v2, "PERMISSIVE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Leu/darken/rxshell/root/SELinux$State;-><init>(Ljava/lang/String;I)V

    sput-object v1, Leu/darken/rxshell/root/SELinux$State;->PERMISSIVE:Leu/darken/rxshell/root/SELinux$State;

    new-instance v2, Leu/darken/rxshell/root/SELinux$State;

    const-string v3, "ENFORCING"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Leu/darken/rxshell/root/SELinux$State;-><init>(Ljava/lang/String;I)V

    sput-object v2, Leu/darken/rxshell/root/SELinux$State;->ENFORCING:Leu/darken/rxshell/root/SELinux$State;

    .line 20
    filled-new-array {v0, v1, v2}, [Leu/darken/rxshell/root/SELinux$State;

    move-result-object v0

    sput-object v0, Leu/darken/rxshell/root/SELinux$State;->$VALUES:[Leu/darken/rxshell/root/SELinux$State;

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

.method public static valueOf(Ljava/lang/String;)Leu/darken/rxshell/root/SELinux$State;
    .locals 1

    .line 20
    const-class v0, Leu/darken/rxshell/root/SELinux$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Leu/darken/rxshell/root/SELinux$State;

    return-object p0
.end method

.method public static values()[Leu/darken/rxshell/root/SELinux$State;
    .locals 1

    .line 20
    sget-object v0, Leu/darken/rxshell/root/SELinux$State;->$VALUES:[Leu/darken/rxshell/root/SELinux$State;

    invoke-virtual {v0}, [Leu/darken/rxshell/root/SELinux$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Leu/darken/rxshell/root/SELinux$State;

    return-object v0
.end method
