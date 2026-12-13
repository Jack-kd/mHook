.class Lcom/tamsiree/rxui/view/RxSeatMovie$1;
.super Ljava/lang/Object;
.source "RxSeatMovie.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxSeatMovie;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V
    .locals 0

    .line 325
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$1;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checked(II)V
    .locals 0

    return-void
.end method

.method public checkedSeatTxt(II)[Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public isSold(II)Z
    .locals 1

    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    if-ne p2, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isValidSeat(II)Z
    .locals 0

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    const/16 p1, 0xc

    if-eq p2, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public unCheck(II)V
    .locals 0

    return-void
.end method
