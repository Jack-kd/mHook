.class public Lcom/lxj/xpopup/XPopup;
.super Ljava/lang/Object;
.source "XPopup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/XPopup$Builder;
    }
.end annotation


# static fields
.field private static animationDuration:I

.field private static primaryColor:I

.field private static shadowBgColor:I

.field public static statusBarShadowColor:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    const-string v0, "#121212"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/lxj/xpopup/XPopup;->primaryColor:I

    const/16 v0, 0x15e

    .line 46
    sput v0, Lcom/lxj/xpopup/XPopup;->animationDuration:I

    .line 47
    const-string v0, "#55000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/lxj/xpopup/XPopup;->statusBarShadowColor:I

    .line 48
    const-string v0, "#9F000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/lxj/xpopup/XPopup;->shadowBgColor:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAnimationDuration()I
    .locals 1

    .line 78
    sget v0, Lcom/lxj/xpopup/XPopup;->animationDuration:I

    return v0
.end method

.method public static getPrimaryColor()I
    .locals 1

    .line 68
    sget v0, Lcom/lxj/xpopup/XPopup;->primaryColor:I

    return v0
.end method

.method public static getShadowBgColor()I
    .locals 1

    .line 55
    sget v0, Lcom/lxj/xpopup/XPopup;->shadowBgColor:I

    return v0
.end method

.method public static setAnimationDuration(I)V
    .locals 0

    if-ltz p0, :cond_0

    .line 73
    sput p0, Lcom/lxj/xpopup/XPopup;->animationDuration:I

    :cond_0
    return-void
.end method

.method public static setPrimaryColor(I)V
    .locals 0

    .line 64
    sput p0, Lcom/lxj/xpopup/XPopup;->primaryColor:I

    return-void
.end method

.method public static setShadowBgColor(I)V
    .locals 0

    .line 51
    sput p0, Lcom/lxj/xpopup/XPopup;->shadowBgColor:I

    return-void
.end method
