.class public final enum Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;
.super Ljava/lang/Enum;
.source "RxConstTool.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/RxConstTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TimeUnit"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;",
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
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0007\u0008\u0086\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;",
        "",
        "(Ljava/lang/String;I)V",
        "MSEC",
        "SEC",
        "MIN",
        "HOUR",
        "DAY",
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
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

.field public static final enum DAY:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

.field public static final enum HOUR:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

.field public static final enum MIN:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

.field public static final enum MSEC:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

.field public static final enum SEC:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    const-string v1, "MSEC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->MSEC:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    new-instance v1, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    const-string v2, "SEC"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->SEC:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    new-instance v2, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    const-string v3, "MIN"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->MIN:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    new-instance v3, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    const-string v4, "HOUR"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->HOUR:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    new-instance v4, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    const-string v5, "DAY"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->DAY:Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->$VALUES:[Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 140
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;
    .locals 1

    const-class v0, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;
    .locals 1

    sget-object v0, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->$VALUES:[Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    invoke-virtual {v0}, [Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;

    return-object v0
.end method
