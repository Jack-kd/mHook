.class public final enum Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;
.super Ljava/lang/Enum;
.source "RxWaveView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/waveview/RxWaveView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ShapeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

.field public static final enum CIRCLE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

.field public static final enum SQUARE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 77
    new-instance v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    const-string v1, "CIRCLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->CIRCLE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    .line 79
    new-instance v1, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    const-string v2, "SQUARE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->SQUARE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    .line 75
    filled-new-array {v0, v1}, [Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->$VALUES:[Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 75
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;
    .locals 1

    .line 75
    const-class v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;
    .locals 1

    .line 75
    sget-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->$VALUES:[Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    return-object v0
.end method
