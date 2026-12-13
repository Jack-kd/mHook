.class final enum Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;
.super Ljava/lang/Enum;
.source "RxSeatAirplane.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "CabinType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

.field public static final enum Frist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

.field public static final enum Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

.field public static final enum Second:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

.field public static final enum Tourist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 326
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    const-string v1, "Frist"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Frist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    new-instance v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    const-string v2, "Second"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Second:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    new-instance v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    const-string v3, "Tourist"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Tourist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    new-instance v3, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    const-string v4, "Last"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    .line 325
    filled-new-array {v0, v1, v2, v3}, [Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->$VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 325
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;
    .locals 1

    .line 325
    const-class v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;
    .locals 1

    .line 325
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->$VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    return-object v0
.end method
