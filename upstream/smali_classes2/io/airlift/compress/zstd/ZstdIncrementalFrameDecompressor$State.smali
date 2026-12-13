.class final enum Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;
.super Ljava/lang/Enum;
.source "ZstdIncrementalFrameDecompressor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

.field public static final enum FLUSH_OUTPUT:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

.field public static final enum INITIAL:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

.field public static final enum READ_BLOCK:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

.field public static final enum READ_BLOCK_CHECKSUM:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

.field public static final enum READ_BLOCK_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

.field public static final enum READ_FRAME_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

.field public static final enum READ_FRAME_MAGIC:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;


# direct methods
.method private static synthetic $values()[Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;
    .locals 7

    .line 44
    sget-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->INITIAL:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_MAGIC:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v2, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v3, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v4, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v5, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_CHECKSUM:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v6, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->FLUSH_OUTPUT:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    filled-new-array/range {v0 .. v6}, [Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 45
    new-instance v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-string v1, "INITIAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->INITIAL:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 46
    new-instance v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-string v1, "READ_FRAME_MAGIC"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_MAGIC:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 47
    new-instance v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-string v1, "READ_FRAME_HEADER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 48
    new-instance v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-string v1, "READ_BLOCK_HEADER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 49
    new-instance v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-string v1, "READ_BLOCK"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 50
    new-instance v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-string v1, "READ_BLOCK_CHECKSUM"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_CHECKSUM:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 51
    new-instance v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-string v1, "FLUSH_OUTPUT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->FLUSH_OUTPUT:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 44
    invoke-static {}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->$values()[Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->$VALUES:[Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "$enum$name",
            "$enum$ordinal"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 44
    const-class v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    return-object p0
.end method

.method public static values()[Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;
    .locals 1

    .line 44
    sget-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->$VALUES:[Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    invoke-virtual {v0}, [Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    return-object v0
.end method
