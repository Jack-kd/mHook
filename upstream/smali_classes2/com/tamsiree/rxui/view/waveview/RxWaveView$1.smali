.class synthetic Lcom/tamsiree/rxui/view/waveview/RxWaveView$1;
.super Ljava/lang/Object;
.source "RxWaveView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/waveview/RxWaveView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$tamsiree$rxui$view$waveview$RxWaveView$ShapeType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 341
    invoke-static {}, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->values()[Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$1;->$SwitchMap$com$tamsiree$rxui$view$waveview$RxWaveView$ShapeType:[I

    :try_start_0
    sget-object v1, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->CIRCLE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$1;->$SwitchMap$com$tamsiree$rxui$view$waveview$RxWaveView$ShapeType:[I

    sget-object v1, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->SQUARE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
