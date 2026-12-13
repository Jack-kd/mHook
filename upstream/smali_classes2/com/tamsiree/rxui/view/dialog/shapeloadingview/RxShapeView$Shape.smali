.class public final enum Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;
.super Ljava/lang/Enum;
.source "RxShapeView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Shape"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

.field public static final enum SHAPE_CIRCLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

.field public static final enum SHAPE_RECT:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

.field public static final enum SHAPE_TRIANGLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 264
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    const-string v1, "SHAPE_TRIANGLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_TRIANGLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    const-string v2, "SHAPE_RECT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_RECT:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    new-instance v2, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    const-string v3, "SHAPE_CIRCLE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_CIRCLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    .line 263
    filled-new-array {v0, v1, v2}, [Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->$VALUES:[Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 263
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;
    .locals 1

    .line 263
    const-class v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;
    .locals 1

    .line 263
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->$VALUES:[Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    return-object v0
.end method
