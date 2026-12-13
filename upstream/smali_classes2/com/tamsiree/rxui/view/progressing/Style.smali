.class public final enum Lcom/tamsiree/rxui/view/progressing/Style;
.super Ljava/lang/Enum;
.source "Style.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/progressing/Style;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum CHASING_DOTS:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum CIRCLE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum CUBE_GRID:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum DOUBLE_BOUNCE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum FADING_CIRCLE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum FOLDING_CUBE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum MULTIPLE_PULSE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum MULTIPLE_PULSE_RING:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum PULSE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum PULSE_RING:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum ROTATING_CIRCLE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum ROTATING_PLANE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum THREE_BOUNCE:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum WANDERING_CUBES:Lcom/tamsiree/rxui/view/progressing/Style;

.field public static final enum WAVE:Lcom/tamsiree/rxui/view/progressing/Style;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 8
    new-instance v0, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v1, "ROTATING_PLANE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/tamsiree/rxui/view/progressing/Style;->ROTATING_PLANE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 9
    new-instance v1, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v2, "DOUBLE_BOUNCE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/tamsiree/rxui/view/progressing/Style;->DOUBLE_BOUNCE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 10
    new-instance v2, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v3, "WAVE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4, v4}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/tamsiree/rxui/view/progressing/Style;->WAVE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 11
    new-instance v3, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v4, "WANDERING_CUBES"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5, v5}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/tamsiree/rxui/view/progressing/Style;->WANDERING_CUBES:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 12
    new-instance v4, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v5, "PULSE"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6, v6}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/tamsiree/rxui/view/progressing/Style;->PULSE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 13
    new-instance v5, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v6, "CHASING_DOTS"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7, v7}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/tamsiree/rxui/view/progressing/Style;->CHASING_DOTS:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 14
    new-instance v6, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v7, "THREE_BOUNCE"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8, v8}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/tamsiree/rxui/view/progressing/Style;->THREE_BOUNCE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 15
    new-instance v7, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v8, "CIRCLE"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9, v9}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/tamsiree/rxui/view/progressing/Style;->CIRCLE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 16
    new-instance v8, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v9, "CUBE_GRID"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10, v10}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/tamsiree/rxui/view/progressing/Style;->CUBE_GRID:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 17
    new-instance v9, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v10, "FADING_CIRCLE"

    const/16 v11, 0x9

    invoke-direct {v9, v10, v11, v11}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/tamsiree/rxui/view/progressing/Style;->FADING_CIRCLE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 18
    new-instance v10, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v11, "FOLDING_CUBE"

    const/16 v12, 0xa

    invoke-direct {v10, v11, v12, v12}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/tamsiree/rxui/view/progressing/Style;->FOLDING_CUBE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 19
    new-instance v11, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v12, "ROTATING_CIRCLE"

    const/16 v13, 0xb

    invoke-direct {v11, v12, v13, v13}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/tamsiree/rxui/view/progressing/Style;->ROTATING_CIRCLE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 20
    new-instance v12, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v13, "MULTIPLE_PULSE"

    const/16 v14, 0xc

    invoke-direct {v12, v13, v14, v14}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/tamsiree/rxui/view/progressing/Style;->MULTIPLE_PULSE:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 21
    new-instance v13, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v14, "PULSE_RING"

    const/16 v15, 0xd

    invoke-direct {v13, v14, v15, v15}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/tamsiree/rxui/view/progressing/Style;->PULSE_RING:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 22
    new-instance v14, Lcom/tamsiree/rxui/view/progressing/Style;

    const-string v15, "MULTIPLE_PULSE_RING"

    move-object/from16 v16, v0

    const/16 v0, 0xe

    invoke-direct {v14, v15, v0, v0}, Lcom/tamsiree/rxui/view/progressing/Style;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lcom/tamsiree/rxui/view/progressing/Style;->MULTIPLE_PULSE_RING:Lcom/tamsiree/rxui/view/progressing/Style;

    move-object/from16 v0, v16

    .line 6
    filled-new-array/range {v0 .. v14}, [Lcom/tamsiree/rxui/view/progressing/Style;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/progressing/Style;->$VALUES:[Lcom/tamsiree/rxui/view/progressing/Style;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 28
    iput p3, p0, Lcom/tamsiree/rxui/view/progressing/Style;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/progressing/Style;
    .locals 1

    .line 6
    const-class v0, Lcom/tamsiree/rxui/view/progressing/Style;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/progressing/Style;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/progressing/Style;
    .locals 1

    .line 6
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/Style;->$VALUES:[Lcom/tamsiree/rxui/view/progressing/Style;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/progressing/Style;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/progressing/Style;

    return-object v0
.end method
