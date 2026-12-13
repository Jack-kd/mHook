.class public final synthetic Lio/airlift/compress/hadoop/CodecAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getPosition()J
    .locals 2

    .line 0
    invoke-static {}, Lio/airlift/compress/hadoop/CodecAdapter;->lambda$getPositionSupplier$0()J

    move-result-wide v0

    return-wide v0
.end method
