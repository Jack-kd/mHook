.class final enum Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;
.super Ljava/lang/Enum;
.source "RxSeatAirplane.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "SeatState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

.field public static final enum Normal:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

.field public static final enum Selected:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

.field public static final enum Selecting:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 322
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    const-string v1, "Normal"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Normal:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    new-instance v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    const-string v2, "Selected"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Selected:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    new-instance v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    const-string v3, "Selecting"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Selecting:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    .line 321
    filled-new-array {v0, v1, v2}, [Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->$VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 321
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;
    .locals 1

    .line 321
    const-class v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;
    .locals 1

    .line 321
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->$VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    return-object v0
.end method
