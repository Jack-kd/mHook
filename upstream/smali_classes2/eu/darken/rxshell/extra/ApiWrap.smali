.class public Leu/darken/rxshell/extra/ApiWrap;
.super Ljava/lang/Object;
.source "ApiWrap.java"


# static fields
.field static SDK_INT:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    sput v0, Leu/darken/rxshell/extra/ApiWrap;->SDK_INT:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurrentSDKInt()I
    .locals 1

    .line 9
    sget v0, Leu/darken/rxshell/extra/ApiWrap;->SDK_INT:I

    return v0
.end method

.method public static hasJellyBeanMR1()Z
    .locals 2

    .line 20
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->getCurrentSDKInt()I

    move-result v0

    const/16 v1, 0x11

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static hasJellyBeanMR2()Z
    .locals 2

    .line 27
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->getCurrentSDKInt()I

    move-result v0

    const/16 v1, 0x12

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static hasKitKat()Z
    .locals 2

    .line 34
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->getCurrentSDKInt()I

    move-result v0

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static hasOreo()Z
    .locals 2

    .line 41
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->getCurrentSDKInt()I

    move-result v0

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static setSDKInt(I)V
    .locals 0

    .line 13
    sput p0, Leu/darken/rxshell/extra/ApiWrap;->SDK_INT:I

    return-void
.end method
