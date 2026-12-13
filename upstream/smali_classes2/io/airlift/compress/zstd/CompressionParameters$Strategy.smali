.class public final enum Lio/airlift/compress/zstd/CompressionParameters$Strategy;
.super Ljava/lang/Enum;
.source "CompressionParameters.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/zstd/CompressionParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Strategy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/airlift/compress/zstd/CompressionParameters$Strategy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field public static final enum BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field public static final enum BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field public static final enum BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field public static final enum DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field public static final enum FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field public static final enum GREEDY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field public static final enum LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field public static final enum LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;


# instance fields
.field private final compressor:Lio/airlift/compress/zstd/BlockCompressor;


# direct methods
.method private static synthetic $values()[Lio/airlift/compress/zstd/CompressionParameters$Strategy;
    .locals 8

    .line 146
    sget-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    sget-object v1, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    sget-object v2, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->GREEDY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    sget-object v3, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    sget-object v4, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    sget-object v5, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    sget-object v6, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    sget-object v7, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    filled-new-array/range {v0 .. v7}, [Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 151
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/4 v1, 0x0

    sget-object v2, Lio/airlift/compress/zstd/BlockCompressor;->UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;

    const-string v3, "FAST"

    invoke-direct {v0, v3, v1, v2}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;-><init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    .line 155
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    new-instance v1, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;

    invoke-direct {v1}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;-><init>()V

    const-string v2, "DFAST"

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;-><init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    .line 160
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/4 v1, 0x2

    sget-object v2, Lio/airlift/compress/zstd/BlockCompressor;->UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;

    const-string v3, "GREEDY"

    invoke-direct {v0, v3, v1, v2}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;-><init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->GREEDY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    .line 165
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/4 v1, 0x3

    sget-object v2, Lio/airlift/compress/zstd/BlockCompressor;->UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;

    const-string v3, "LAZY"

    invoke-direct {v0, v3, v1, v2}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;-><init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    .line 168
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/4 v1, 0x4

    sget-object v2, Lio/airlift/compress/zstd/BlockCompressor;->UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;

    const-string v3, "LAZY2"

    invoke-direct {v0, v3, v1, v2}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;-><init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    .line 174
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/4 v1, 0x5

    sget-object v2, Lio/airlift/compress/zstd/BlockCompressor;->UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;

    const-string v3, "BTLAZY2"

    invoke-direct {v0, v3, v1, v2}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;-><init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    .line 179
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/4 v1, 0x6

    sget-object v2, Lio/airlift/compress/zstd/BlockCompressor;->UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;

    const-string v3, "BTOPT"

    invoke-direct {v0, v3, v1, v2}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;-><init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    .line 182
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/4 v1, 0x7

    sget-object v2, Lio/airlift/compress/zstd/BlockCompressor;->UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;

    const-string v3, "BTULTRA"

    invoke-direct {v0, v3, v1, v2}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;-><init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    .line 146
    invoke-static {}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->$values()[Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->$VALUES:[Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILio/airlift/compress/zstd/BlockCompressor;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            "$enum$name",
            "$enum$ordinal",
            "compressor"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/airlift/compress/zstd/BlockCompressor;",
            ")V"
        }
    .end annotation

    .line 187
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 188
    iput-object p3, p0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->compressor:Lio/airlift/compress/zstd/BlockCompressor;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/airlift/compress/zstd/CompressionParameters$Strategy;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 146
    const-class v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    return-object p0
.end method

.method public static values()[Lio/airlift/compress/zstd/CompressionParameters$Strategy;
    .locals 1

    .line 146
    sget-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->$VALUES:[Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    invoke-virtual {v0}, [Lio/airlift/compress/zstd/CompressionParameters$Strategy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    return-object v0
.end method


# virtual methods
.method public getCompressor()Lio/airlift/compress/zstd/BlockCompressor;
    .locals 1

    .line 193
    iget-object v0, p0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->compressor:Lio/airlift/compress/zstd/BlockCompressor;

    return-object v0
.end method
