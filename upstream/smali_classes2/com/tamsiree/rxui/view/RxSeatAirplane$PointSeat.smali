.class public Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;
.super Ljava/lang/Object;
.source "RxSeatAirplane.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PointSeat"
.end annotation


# instance fields
.field public column:I

.field public row:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 1387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1388
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->row:I

    .line 1389
    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->column:I

    return-void
.end method
