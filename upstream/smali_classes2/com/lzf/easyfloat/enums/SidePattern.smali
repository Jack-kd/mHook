.class public final enum Lcom/lzf/easyfloat/enums/SidePattern;
.super Ljava/lang/Enum;
.source "SidePattern.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/lzf/easyfloat/enums/SidePattern;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0011\u0008\u0086\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lzf/easyfloat/enums/SidePattern;",
        "",
        "(Ljava/lang/String;I)V",
        "DEFAULT",
        "LEFT",
        "RIGHT",
        "TOP",
        "BOTTOM",
        "AUTO_HORIZONTAL",
        "AUTO_VERTICAL",
        "AUTO_SIDE",
        "RESULT_LEFT",
        "RESULT_RIGHT",
        "RESULT_TOP",
        "RESULT_BOTTOM",
        "RESULT_HORIZONTAL",
        "RESULT_VERTICAL",
        "RESULT_SIDE",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum AUTO_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum AUTO_SIDE:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum AUTO_VERTICAL:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum BOTTOM:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum DEFAULT:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum LEFT:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum RESULT_BOTTOM:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum RESULT_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum RESULT_LEFT:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum RESULT_RIGHT:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum RESULT_SIDE:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum RESULT_TOP:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum RESULT_VERTICAL:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum RIGHT:Lcom/lzf/easyfloat/enums/SidePattern;

.field public static final enum TOP:Lcom/lzf/easyfloat/enums/SidePattern;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    new-instance v0, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lzf/easyfloat/enums/SidePattern;->DEFAULT:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v1, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v2, "LEFT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->LEFT:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v2, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v3, "RIGHT"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/lzf/easyfloat/enums/SidePattern;->RIGHT:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v3, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v4, "TOP"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/lzf/easyfloat/enums/SidePattern;->TOP:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v4, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v5, "BOTTOM"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/lzf/easyfloat/enums/SidePattern;->BOTTOM:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v5, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v6, "AUTO_HORIZONTAL"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/lzf/easyfloat/enums/SidePattern;->AUTO_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v6, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v7, "AUTO_VERTICAL"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/lzf/easyfloat/enums/SidePattern;->AUTO_VERTICAL:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v7, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v8, "AUTO_SIDE"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/lzf/easyfloat/enums/SidePattern;->AUTO_SIDE:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v8, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v9, "RESULT_LEFT"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_LEFT:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v9, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v10, "RESULT_RIGHT"

    const/16 v11, 0x9

    invoke-direct {v9, v10, v11}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_RIGHT:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v10, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v11, "RESULT_TOP"

    const/16 v12, 0xa

    invoke-direct {v10, v11, v12}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_TOP:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v11, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v12, "RESULT_BOTTOM"

    const/16 v13, 0xb

    invoke-direct {v11, v12, v13}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_BOTTOM:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v12, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v13, "RESULT_HORIZONTAL"

    const/16 v14, 0xc

    invoke-direct {v12, v13, v14}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v13, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v14, "RESULT_VERTICAL"

    const/16 v15, 0xd

    invoke-direct {v13, v14, v15}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_VERTICAL:Lcom/lzf/easyfloat/enums/SidePattern;

    new-instance v14, Lcom/lzf/easyfloat/enums/SidePattern;

    const-string v15, "RESULT_SIDE"

    move-object/from16 v16, v0

    const/16 v0, 0xe

    invoke-direct {v14, v15, v0}, Lcom/lzf/easyfloat/enums/SidePattern;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_SIDE:Lcom/lzf/easyfloat/enums/SidePattern;

    move-object/from16 v0, v16

    filled-new-array/range {v0 .. v14}, [Lcom/lzf/easyfloat/enums/SidePattern;

    move-result-object v0

    sput-object v0, Lcom/lzf/easyfloat/enums/SidePattern;->$VALUES:[Lcom/lzf/easyfloat/enums/SidePattern;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lzf/easyfloat/enums/SidePattern;
    .locals 1

    const-class v0, Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/lzf/easyfloat/enums/SidePattern;

    return-object p0
.end method

.method public static values()[Lcom/lzf/easyfloat/enums/SidePattern;
    .locals 1

    sget-object v0, Lcom/lzf/easyfloat/enums/SidePattern;->$VALUES:[Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v0}, [Lcom/lzf/easyfloat/enums/SidePattern;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lzf/easyfloat/enums/SidePattern;

    return-object v0
.end method
