.class public final enum Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;
.super Ljava/lang/Enum;
.source "RxSeatAirplane.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CabinPosition"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

.field public static final enum Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

.field public static final enum Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

.field public static final enum Top:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 314
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    const-string v1, "Top"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->Top:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    new-instance v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    const-string v2, "Middle"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    new-instance v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    const-string v3, "Last"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    .line 313
    filled-new-array {v0, v1, v2}, [Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->$VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 313
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;
    .locals 1

    .line 313
    const-class v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;
    .locals 1

    .line 313
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->$VALUES:[Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    return-object v0
.end method
