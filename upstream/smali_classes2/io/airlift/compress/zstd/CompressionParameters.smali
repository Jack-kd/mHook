.class Lio/airlift/compress/zstd/CompressionParameters;
.super Ljava/lang/Object;
.source "CompressionParameters.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/zstd/CompressionParameters$Strategy;
    }
.end annotation


# static fields
.field public static final DEFAULT_COMPRESSION_LEVEL:I = 0x3

.field private static final DEFAULT_COMPRESSION_PARAMETERS:[[Lio/airlift/compress/zstd/CompressionParameters;

.field private static final MAX_COMPRESSION_LEVEL:I = 0x16

.field private static final MIN_HASH_LOG:I = 0x6


# instance fields
.field private final blockSize:I

.field private final chainLog:I

.field private final hashLog:I

.field private final searchLength:I

.field private final searchLog:I

.field private final strategy:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

.field private final targetLength:I

.field private final windowLog:I

.field private final windowSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 33

    .line 39
    new-instance v0, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v6, 0x1

    sget-object v7, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v1, 0x13

    const/16 v2, 0xc

    const/16 v3, 0xd

    const/4 v4, 0x1

    const/4 v5, 0x6

    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v1, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v7, 0x0

    sget-object v8, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v2, 0x13

    const/16 v4, 0xe

    const/4 v5, 0x1

    const/4 v6, 0x7

    invoke-direct/range {v1 .. v8}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v2, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v8, 0x0

    sget-object v9, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v3, 0x13

    const/16 v4, 0xf

    const/16 v5, 0x10

    const/4 v6, 0x1

    const/4 v7, 0x6

    invoke-direct/range {v2 .. v9}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v3, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v9, 0x1

    sget-object v10, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v4, 0x14

    const/16 v6, 0x11

    const/4 v7, 0x1

    const/4 v8, 0x5

    invoke-direct/range {v3 .. v10}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v4, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v10, 0x1

    sget-object v11, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v5, 0x14

    const/16 v6, 0x12

    const/16 v7, 0x12

    const/4 v8, 0x1

    const/4 v9, 0x5

    invoke-direct/range {v4 .. v11}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v5, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v11, 0x2

    sget-object v12, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->GREEDY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v6, 0x14

    const/16 v8, 0x12

    const/4 v9, 0x2

    const/4 v10, 0x5

    invoke-direct/range {v5 .. v12}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v6, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v12, 0x4

    sget-object v13, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v7, 0x15

    const/16 v9, 0x13

    const/4 v10, 0x2

    const/4 v11, 0x5

    invoke-direct/range {v6 .. v13}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v7, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v13, 0x8

    sget-object v14, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v8, 0x15

    const/16 v9, 0x12

    const/16 v10, 0x13

    const/4 v11, 0x3

    const/4 v12, 0x5

    invoke-direct/range {v7 .. v14}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v8, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v14, 0x10

    sget-object v15, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v9, 0x15

    const/16 v11, 0x13

    const/4 v12, 0x3

    const/4 v13, 0x5

    invoke-direct/range {v8 .. v15}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v9, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v15, 0x10

    sget-object v16, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v10, 0x15

    const/16 v12, 0x14

    const/4 v13, 0x4

    const/4 v14, 0x5

    invoke-direct/range {v9 .. v16}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v10, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v16, 0x10

    sget-object v17, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v11, 0x15

    const/16 v13, 0x15

    const/4 v14, 0x4

    const/4 v15, 0x5

    invoke-direct/range {v10 .. v17}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v11, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v17, 0x10

    sget-object v18, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v12, 0x15

    const/16 v14, 0x16

    const/4 v15, 0x4

    const/16 v16, 0x5

    invoke-direct/range {v11 .. v18}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v12, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v18, 0x10

    sget-object v19, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v13, 0x16

    const/16 v14, 0x14

    const/16 v15, 0x16

    const/16 v17, 0x5

    invoke-direct/range {v12 .. v19}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v13, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v19, 0x20

    sget-object v20, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v14, 0x16

    const/16 v15, 0x15

    const/16 v16, 0x16

    const/16 v17, 0x4

    const/16 v18, 0x5

    invoke-direct/range {v13 .. v20}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v14, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v20, 0x20

    sget-object v21, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v15, 0x16

    const/16 v16, 0x15

    const/16 v17, 0x16

    const/16 v19, 0x5

    invoke-direct/range {v14 .. v21}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v16, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v21, 0x20

    sget-object v22, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-object/from16 v15, v16

    const/16 v16, 0x16

    const/16 v18, 0x16

    const/16 v19, 0x6

    const/16 v20, 0x5

    invoke-direct/range {v15 .. v22}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v16, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v22, 0x30

    sget-object v23, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v18, 0x15

    const/16 v19, 0x16

    const/16 v20, 0x4

    const/16 v21, 0x5

    invoke-direct/range {v16 .. v23}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v17, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v23, 0x40

    sget-object v24, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v18, 0x17

    const/16 v20, 0x16

    const/16 v21, 0x4

    const/16 v22, 0x4

    invoke-direct/range {v17 .. v24}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v18, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v24, 0x100

    sget-object v25, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v19, 0x17

    const/16 v20, 0x17

    const/16 v21, 0x16

    const/16 v22, 0x6

    const/16 v23, 0x3

    invoke-direct/range {v18 .. v25}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v19, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v25, 0x100

    sget-object v26, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v21, 0x18

    const/16 v22, 0x16

    const/16 v23, 0x7

    const/16 v24, 0x3

    invoke-direct/range {v19 .. v26}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v20, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v26, 0x100

    sget-object v27, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v21, 0x19

    const/16 v22, 0x19

    const/16 v23, 0x17

    const/16 v24, 0x7

    const/16 v25, 0x3

    invoke-direct/range {v20 .. v27}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v21, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v27, 0x200

    sget-object v28, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v22, 0x1a

    const/16 v23, 0x1a

    const/16 v24, 0x18

    const/16 v25, 0x7

    const/16 v26, 0x3

    invoke-direct/range {v21 .. v28}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v22, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v28, 0x3e7

    sget-object v29, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v23, 0x1b

    const/16 v24, 0x1b

    const/16 v25, 0x19

    const/16 v26, 0x9

    const/16 v27, 0x3

    invoke-direct/range {v22 .. v29}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    move-object/from16 v23, v22

    move-object/from16 v22, v21

    move-object/from16 v21, v20

    move-object/from16 v20, v19

    move-object/from16 v19, v18

    move-object/from16 v18, v17

    move-object/from16 v17, v16

    move-object/from16 v16, v15

    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    move-object v1, v0

    filled-new-array/range {v1 .. v23}, [Lio/airlift/compress/zstd/CompressionParameters;

    move-result-object v0

    new-instance v1, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v7, 0x1

    sget-object v8, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v2, 0x12

    const/16 v3, 0xc

    const/16 v4, 0xd

    const/4 v5, 0x1

    const/4 v6, 0x5

    invoke-direct/range {v1 .. v8}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v2, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v8, 0x0

    sget-object v9, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v3, 0x12

    const/16 v5, 0xe

    const/4 v6, 0x1

    const/4 v7, 0x6

    invoke-direct/range {v2 .. v9}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v3, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v9, 0x1

    sget-object v10, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v4, 0x12

    const/16 v6, 0xe

    const/4 v7, 0x1

    const/4 v8, 0x5

    invoke-direct/range {v3 .. v10}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v4, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v10, 0x1

    sget-object v11, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v5, 0x12

    const/16 v6, 0x10

    const/16 v7, 0x10

    const/4 v8, 0x1

    const/4 v9, 0x4

    invoke-direct/range {v4 .. v11}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v5, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v11, 0x2

    sget-object v12, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->GREEDY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v6, 0x12

    const/16 v8, 0x11

    const/4 v9, 0x2

    const/4 v10, 0x5

    invoke-direct/range {v5 .. v12}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v6, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v12, 0x2

    sget-object v13, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->GREEDY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v7, 0x12

    const/16 v8, 0x12

    const/16 v9, 0x12

    const/4 v10, 0x3

    const/4 v11, 0x5

    invoke-direct/range {v6 .. v13}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v7, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v13, 0x4

    sget-object v14, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v10, 0x13

    const/4 v11, 0x3

    const/4 v12, 0x5

    invoke-direct/range {v7 .. v14}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v8, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v14, 0x4

    sget-object v15, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v10, 0x12

    const/16 v11, 0x13

    const/4 v12, 0x4

    invoke-direct/range {v8 .. v15}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v9, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v15, 0x8

    sget-object v16, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v11, 0x12

    const/16 v12, 0x13

    invoke-direct/range {v9 .. v16}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v10, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v16, 0x8

    sget-object v17, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v12, 0x12

    const/16 v13, 0x13

    const/4 v14, 0x5

    const/4 v15, 0x4

    invoke-direct/range {v10 .. v17}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v11, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v17, 0x8

    sget-object v18, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v13, 0x12

    const/16 v14, 0x13

    const/4 v15, 0x6

    const/16 v16, 0x4

    invoke-direct/range {v11 .. v18}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v12, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v18, 0x10

    sget-object v19, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v14, 0x12

    const/16 v15, 0x13

    const/16 v16, 0x5

    const/16 v17, 0x4

    invoke-direct/range {v12 .. v19}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v13, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v19, 0x10

    sget-object v20, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v16, 0x13

    const/16 v17, 0x6

    const/16 v18, 0x4

    invoke-direct/range {v13 .. v20}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v14, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v20, 0x10

    sget-object v21, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v15, 0x12

    const/16 v17, 0x13

    const/16 v18, 0x8

    const/16 v19, 0x4

    invoke-direct/range {v14 .. v21}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v15, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v21, 0x18

    sget-object v22, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v16, 0x12

    const/16 v17, 0x12

    const/16 v18, 0x13

    const/16 v20, 0x4

    invoke-direct/range {v15 .. v22}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v16, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v22, 0x18

    sget-object v23, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v18, 0x12

    const/16 v19, 0x13

    const/16 v21, 0x3

    invoke-direct/range {v16 .. v23}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v17, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v23, 0x40

    sget-object v24, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v20, 0x13

    const/16 v21, 0x6

    const/16 v22, 0x3

    invoke-direct/range {v17 .. v24}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v18, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v24, 0x80

    sget-object v25, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v19, 0x12

    const/16 v21, 0x13

    const/16 v22, 0x8

    const/16 v23, 0x3

    invoke-direct/range {v18 .. v25}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v19, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v25, 0x100

    sget-object v26, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v20, 0x12

    const/16 v22, 0x13

    const/16 v23, 0xa

    const/16 v24, 0x3

    invoke-direct/range {v19 .. v26}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v20, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v26, 0x100

    sget-object v27, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v21, 0x12

    const/16 v23, 0x13

    const/16 v24, 0xa

    const/16 v25, 0x3

    invoke-direct/range {v20 .. v27}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v21, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v27, 0x200

    sget-object v28, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v22, 0x12

    const/16 v24, 0x13

    const/16 v25, 0xb

    const/16 v26, 0x3

    invoke-direct/range {v21 .. v28}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v22, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v28, 0x200

    sget-object v29, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v23, 0x12

    const/16 v25, 0x13

    const/16 v26, 0xc

    const/16 v27, 0x3

    invoke-direct/range {v22 .. v29}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v23, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v29, 0x3e7

    sget-object v30, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v24, 0x12

    const/16 v26, 0x13

    const/16 v27, 0xd

    const/16 v28, 0x3

    invoke-direct/range {v23 .. v30}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    filled-new-array/range {v1 .. v23}, [Lio/airlift/compress/zstd/CompressionParameters;

    move-result-object v1

    new-instance v2, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v8, 0x1

    sget-object v9, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v3, 0x11

    const/16 v4, 0xc

    const/16 v5, 0xc

    const/4 v6, 0x1

    const/4 v7, 0x5

    invoke-direct/range {v2 .. v9}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v3, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v9, 0x0

    sget-object v10, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v4, 0x11

    const/16 v6, 0xd

    const/4 v7, 0x1

    const/4 v8, 0x6

    invoke-direct/range {v3 .. v10}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v4, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v10, 0x0

    sget-object v11, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v5, 0x11

    const/16 v7, 0xf

    const/4 v8, 0x1

    const/4 v9, 0x5

    invoke-direct/range {v4 .. v11}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v5, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v11, 0x1

    sget-object v12, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v6, 0x11

    const/16 v8, 0x10

    const/4 v9, 0x2

    const/4 v10, 0x5

    invoke-direct/range {v5 .. v12}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v6, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v12, 0x1

    sget-object v13, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v7, 0x11

    const/16 v8, 0x11

    const/16 v9, 0x11

    const/4 v10, 0x2

    const/4 v11, 0x4

    invoke-direct/range {v6 .. v13}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v7, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v13, 0x2

    sget-object v14, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->GREEDY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v9, 0x10

    const/16 v10, 0x11

    const/4 v11, 0x3

    const/4 v12, 0x4

    invoke-direct/range {v7 .. v14}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v8, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v14, 0x4

    sget-object v15, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v9, 0x11

    const/16 v11, 0x11

    const/4 v12, 0x3

    const/4 v13, 0x4

    invoke-direct/range {v8 .. v15}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v9, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v15, 0x8

    sget-object v16, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v12, 0x11

    const/4 v13, 0x3

    invoke-direct/range {v9 .. v16}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v10, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v16, 0x8

    sget-object v17, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v13, 0x11

    const/4 v15, 0x4

    invoke-direct/range {v10 .. v17}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v11, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v17, 0x8

    sget-object v18, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v14, 0x11

    const/4 v15, 0x5

    const/16 v16, 0x4

    invoke-direct/range {v11 .. v18}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v12, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v18, 0x8

    sget-object v19, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v15, 0x11

    const/16 v16, 0x6

    const/16 v17, 0x4

    invoke-direct/range {v12 .. v19}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v13, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v19, 0x8

    sget-object v20, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v16, 0x11

    const/16 v17, 0x7

    const/16 v18, 0x4

    invoke-direct/range {v13 .. v20}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v14, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v20, 0x10

    sget-object v21, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v16, 0x12

    const/16 v17, 0x11

    const/16 v18, 0x6

    const/16 v19, 0x4

    invoke-direct/range {v14 .. v21}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v15, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v21, 0x10

    sget-object v22, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v16, 0x11

    const/16 v17, 0x12

    const/16 v18, 0x11

    const/16 v19, 0x8

    const/16 v20, 0x4

    invoke-direct/range {v15 .. v22}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v16, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v22, 0x20

    sget-object v23, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v17, 0x11

    const/16 v18, 0x12

    const/16 v19, 0x11

    const/16 v21, 0x4

    invoke-direct/range {v16 .. v23}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v17, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v23, 0x40

    sget-object v24, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v18, 0x11

    const/16 v19, 0x12

    const/16 v20, 0x11

    const/16 v21, 0x6

    const/16 v22, 0x3

    invoke-direct/range {v17 .. v24}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v18, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v24, 0x80

    sget-object v25, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v19, 0x11

    const/16 v20, 0x12

    const/16 v21, 0x11

    const/16 v22, 0x7

    const/16 v23, 0x3

    invoke-direct/range {v18 .. v25}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v19, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v25, 0x100

    sget-object v26, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v20, 0x11

    const/16 v21, 0x12

    const/16 v22, 0x11

    const/16 v23, 0x7

    const/16 v24, 0x3

    invoke-direct/range {v19 .. v26}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v20, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v26, 0x100

    sget-object v27, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v21, 0x11

    const/16 v22, 0x12

    const/16 v23, 0x11

    const/16 v24, 0x8

    const/16 v25, 0x3

    invoke-direct/range {v20 .. v27}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v21, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v27, 0x100

    sget-object v28, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v22, 0x11

    const/16 v23, 0x12

    const/16 v24, 0x11

    const/16 v25, 0x8

    const/16 v26, 0x3

    invoke-direct/range {v21 .. v28}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v22, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v28, 0x100

    sget-object v29, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v23, 0x11

    const/16 v24, 0x12

    const/16 v25, 0x11

    const/16 v26, 0x9

    const/16 v27, 0x3

    invoke-direct/range {v22 .. v29}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v23, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v29, 0x100

    sget-object v30, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v24, 0x11

    const/16 v25, 0x12

    const/16 v26, 0x11

    const/16 v27, 0xa

    const/16 v28, 0x3

    invoke-direct/range {v23 .. v30}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v24, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v30, 0x200

    sget-object v31, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v25, 0x11

    const/16 v26, 0x12

    const/16 v27, 0x11

    const/16 v28, 0xb

    const/16 v29, 0x3

    invoke-direct/range {v24 .. v31}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    filled-new-array/range {v2 .. v24}, [Lio/airlift/compress/zstd/CompressionParameters;

    move-result-object v2

    new-instance v3, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v9, 0x1

    sget-object v10, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v4, 0xe

    const/16 v5, 0xc

    const/16 v6, 0xd

    const/4 v7, 0x1

    const/4 v8, 0x5

    invoke-direct/range {v3 .. v10}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v4, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v10, 0x0

    sget-object v11, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v5, 0xe

    const/16 v6, 0xe

    const/16 v7, 0xf

    const/4 v8, 0x1

    const/4 v9, 0x5

    invoke-direct/range {v4 .. v11}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v5, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v11, 0x0

    sget-object v12, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v7, 0xe

    const/16 v8, 0xf

    const/4 v9, 0x1

    const/4 v10, 0x4

    invoke-direct/range {v5 .. v12}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v6, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v12, 0x1

    sget-object v13, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->DFAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v8, 0xe

    const/16 v9, 0xe

    const/4 v10, 0x2

    const/4 v11, 0x4

    invoke-direct/range {v6 .. v13}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v7, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v13, 0x2

    sget-object v14, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->GREEDY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v10, 0xe

    const/4 v12, 0x4

    invoke-direct/range {v7 .. v14}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v8, Lio/airlift/compress/zstd/CompressionParameters;

    const/4 v14, 0x4

    sget-object v15, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v11, 0xe

    const/4 v12, 0x3

    const/4 v13, 0x4

    invoke-direct/range {v8 .. v15}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v9, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v15, 0x8

    sget-object v16, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v12, 0xe

    invoke-direct/range {v9 .. v16}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v10, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v16, 0x8

    sget-object v17, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v13, 0xe

    const/4 v14, 0x6

    const/4 v15, 0x4

    invoke-direct/range {v10 .. v17}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v11, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v17, 0x8

    sget-object v18, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v14, 0xe

    const/16 v15, 0x8

    const/16 v16, 0x4

    invoke-direct/range {v11 .. v18}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v12, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v18, 0x8

    sget-object v19, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v14, 0xf

    const/16 v15, 0xe

    const/16 v16, 0x5

    const/16 v17, 0x4

    invoke-direct/range {v12 .. v19}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v13, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v19, 0x8

    sget-object v20, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v14, 0xe

    const/16 v15, 0xf

    const/16 v16, 0xe

    const/16 v17, 0x9

    const/16 v18, 0x4

    invoke-direct/range {v13 .. v20}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v14, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v20, 0xc

    sget-object v21, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v15, 0xe

    const/16 v16, 0xf

    const/16 v17, 0xe

    const/16 v18, 0x3

    const/16 v19, 0x4

    invoke-direct/range {v14 .. v21}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v15, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v21, 0x10

    sget-object v22, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v16, 0xe

    const/16 v17, 0xf

    const/16 v18, 0xe

    const/16 v19, 0x6

    const/16 v20, 0x3

    invoke-direct/range {v15 .. v22}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v16, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v22, 0x18

    sget-object v23, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v17, 0xe

    const/16 v18, 0xf

    const/16 v19, 0xe

    const/16 v20, 0x6

    const/16 v21, 0x3

    invoke-direct/range {v16 .. v23}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v17, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v23, 0x30

    sget-object v24, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v18, 0xe

    const/16 v19, 0xf

    const/16 v20, 0xf

    const/16 v21, 0x6

    const/16 v22, 0x3

    invoke-direct/range {v17 .. v24}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v18, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v24, 0x40

    sget-object v25, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v19, 0xe

    const/16 v21, 0xf

    const/16 v22, 0x6

    const/16 v23, 0x3

    invoke-direct/range {v18 .. v25}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v19, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v25, 0x60

    sget-object v26, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v20, 0xe

    const/16 v22, 0xf

    const/16 v23, 0x6

    const/16 v24, 0x3

    invoke-direct/range {v19 .. v26}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v20, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v26, 0x80

    sget-object v27, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v21, 0xe

    const/16 v23, 0xf

    const/16 v24, 0x6

    const/16 v25, 0x3

    invoke-direct/range {v20 .. v27}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v21, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v27, 0x100

    sget-object v28, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v22, 0xe

    const/16 v24, 0xf

    const/16 v25, 0x8

    const/16 v26, 0x3

    invoke-direct/range {v21 .. v28}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v22, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v28, 0x100

    sget-object v29, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v23, 0xe

    const/16 v25, 0xf

    const/16 v26, 0x6

    const/16 v27, 0x3

    invoke-direct/range {v22 .. v29}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v23, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v29, 0x100

    sget-object v30, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v24, 0xe

    const/16 v26, 0xf

    const/16 v27, 0x8

    const/16 v28, 0x3

    invoke-direct/range {v23 .. v30}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v24, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v30, 0x100

    sget-object v31, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v25, 0xe

    const/16 v27, 0xf

    const/16 v28, 0x9

    const/16 v29, 0x3

    invoke-direct/range {v24 .. v31}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    new-instance v25, Lio/airlift/compress/zstd/CompressionParameters;

    const/16 v31, 0x200

    sget-object v32, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    const/16 v26, 0xe

    const/16 v28, 0xf

    const/16 v29, 0xa

    const/16 v30, 0x3

    invoke-direct/range {v25 .. v32}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    filled-new-array/range {v3 .. v25}, [Lio/airlift/compress/zstd/CompressionParameters;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Lio/airlift/compress/zstd/CompressionParameters;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/zstd/CompressionParameters;->DEFAULT_COMPRESSION_PARAMETERS:[[Lio/airlift/compress/zstd/CompressionParameters;

    return-void
.end method

.method public constructor <init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "windowLog",
            "chainLog",
            "hashLog",
            "searchLog",
            "searchLength",
            "targetLength",
            "strategy"
        }
    .end annotation

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 199
    iput p1, p0, Lio/airlift/compress/zstd/CompressionParameters;->windowLog:I

    const/4 v0, 0x1

    shl-int p1, v0, p1

    .line 200
    iput p1, p0, Lio/airlift/compress/zstd/CompressionParameters;->windowSize:I

    const/high16 v0, 0x20000

    .line 201
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lio/airlift/compress/zstd/CompressionParameters;->blockSize:I

    .line 202
    iput p2, p0, Lio/airlift/compress/zstd/CompressionParameters;->chainLog:I

    .line 203
    iput p3, p0, Lio/airlift/compress/zstd/CompressionParameters;->hashLog:I

    .line 204
    iput p4, p0, Lio/airlift/compress/zstd/CompressionParameters;->searchLog:I

    .line 205
    iput p5, p0, Lio/airlift/compress/zstd/CompressionParameters;->searchLength:I

    .line 206
    iput p6, p0, Lio/airlift/compress/zstd/CompressionParameters;->targetLength:I

    .line 207
    iput-object p7, p0, Lio/airlift/compress/zstd/CompressionParameters;->strategy:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    return-void
.end method

.method public static compute(II)Lio/airlift/compress/zstd/CompressionParameters;
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "compressionLevel",
            "estimatedInputSize"
        }
    .end annotation

    move/from16 v0, p0

    move/from16 v1, p1

    int-to-long v2, v1

    .line 257
    invoke-static {v0, v2, v3}, Lio/airlift/compress/zstd/CompressionParameters;->getDefaultParameters(IJ)Lio/airlift/compress/zstd/CompressionParameters;

    move-result-object v4

    if-gez v1, :cond_0

    return-object v4

    .line 262
    :cond_0
    iget v5, v4, Lio/airlift/compress/zstd/CompressionParameters;->targetLength:I

    .line 263
    iget v6, v4, Lio/airlift/compress/zstd/CompressionParameters;->windowLog:I

    .line 264
    iget v7, v4, Lio/airlift/compress/zstd/CompressionParameters;->chainLog:I

    .line 265
    iget v8, v4, Lio/airlift/compress/zstd/CompressionParameters;->hashLog:I

    .line 266
    iget v13, v4, Lio/airlift/compress/zstd/CompressionParameters;->searchLog:I

    .line 267
    iget v14, v4, Lio/airlift/compress/zstd/CompressionParameters;->searchLength:I

    .line 268
    iget-object v4, v4, Lio/airlift/compress/zstd/CompressionParameters;->strategy:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    if-gez v0, :cond_1

    neg-int v5, v0

    :cond_1
    move v15, v5

    const-wide/32 v9, 0x40000000

    cmp-long v0, v2, v9

    if-gez v0, :cond_3

    const/16 v0, 0x40

    if-ge v1, v0, :cond_2

    const/4 v0, 0x6

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v1, -0x1

    .line 278
    invoke-static {v0}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    :goto_0
    if-le v6, v0, :cond_3

    move v6, v0

    :cond_3
    add-int/lit8 v0, v6, 0x1

    if-le v8, v0, :cond_4

    move v12, v0

    goto :goto_1

    :cond_4
    move v12, v8

    .line 288
    :goto_1
    invoke-static {v7, v4}, Lio/airlift/compress/zstd/Util;->cycleLog(ILio/airlift/compress/zstd/CompressionParameters$Strategy;)I

    move-result v0

    if-le v0, v6, :cond_5

    sub-int/2addr v0, v6

    sub-int/2addr v7, v0

    :cond_5
    move v11, v7

    const/16 v0, 0xa

    if-ge v6, v0, :cond_6

    move v10, v0

    goto :goto_2

    :cond_6
    move v10, v6

    .line 297
    :goto_2
    new-instance v9, Lio/airlift/compress/zstd/CompressionParameters;

    move-object/from16 v16, v4

    invoke-direct/range {v9 .. v16}, Lio/airlift/compress/zstd/CompressionParameters;-><init>(IIIIIILio/airlift/compress/zstd/CompressionParameters$Strategy;)V

    return-object v9
.end method

.method private static getDefaultParameters(IJ)Lio/airlift/compress/zstd/CompressionParameters;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "compressionLevel",
            "estimatedInputSize"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ltz v0, :cond_2

    const-wide/16 v3, 0x4000

    cmp-long v0, p1, v3

    if-gtz v0, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    const-wide/32 v3, 0x20000

    cmp-long v0, p1, v3

    if-gtz v0, :cond_1

    const/4 p1, 0x2

    goto :goto_0

    :cond_1
    const-wide/32 v3, 0x40000

    cmp-long p1, p1, v3

    if-gtz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    move p1, v2

    :goto_0
    if-eqz p0, :cond_3

    .line 319
    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 p2, 0x16

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 322
    :cond_3
    sget-object p0, Lio/airlift/compress/zstd/CompressionParameters;->DEFAULT_COMPRESSION_PARAMETERS:[[Lio/airlift/compress/zstd/CompressionParameters;

    aget-object p0, p0, p1

    aget-object p0, p0, v1

    return-object p0
.end method


# virtual methods
.method public getBlockSize()I
    .locals 1

    .line 222
    iget v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->blockSize:I

    return v0
.end method

.method public getChainLog()I
    .locals 1

    .line 232
    iget v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->chainLog:I

    return v0
.end method

.method public getHashLog()I
    .locals 1

    .line 237
    iget v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->hashLog:I

    return v0
.end method

.method public getSearchLength()I
    .locals 1

    .line 227
    iget v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->searchLength:I

    return v0
.end method

.method public getSearchLog()I
    .locals 1

    .line 242
    iget v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->searchLog:I

    return v0
.end method

.method public getStrategy()Lio/airlift/compress/zstd/CompressionParameters$Strategy;
    .locals 1

    .line 252
    iget-object v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->strategy:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    return-object v0
.end method

.method public getTargetLength()I
    .locals 1

    .line 247
    iget v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->targetLength:I

    return v0
.end method

.method public getWindowLog()I
    .locals 1

    .line 212
    iget v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->windowLog:I

    return v0
.end method

.method public getWindowSize()I
    .locals 1

    .line 217
    iget v0, p0, Lio/airlift/compress/zstd/CompressionParameters;->windowSize:I

    return v0
.end method
