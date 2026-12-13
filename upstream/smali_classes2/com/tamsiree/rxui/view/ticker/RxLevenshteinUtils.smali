.class public Lcom/tamsiree/rxui/view/ticker/RxLevenshteinUtils;
.super Ljava/lang/Object;
.source "RxLevenshteinUtils.java"


# static fields
.field static final ACTION_DELETE:I = 0x2

.field static final ACTION_INSERT:I = 0x1

.field static final ACTION_SAME:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static computeColumnActions([C[C)[I
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 26
    array-length v2, v0

    .line 27
    array-length v3, v1

    .line 28
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 30
    new-array v5, v4, [I

    if-ne v2, v3, :cond_0

    goto/16 :goto_9

    :cond_0
    add-int/lit8 v6, v2, 0x1

    add-int/lit8 v7, v3, 0x1

    const/4 v8, 0x2

    .line 41
    new-array v9, v8, [I

    const/4 v10, 0x1

    aput v7, v9, v10

    const/4 v11, 0x0

    aput v6, v9, v11

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v12, v9}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [[I

    move v12, v11

    :goto_0
    if-ge v12, v6, :cond_1

    .line 44
    aget-object v13, v9, v12

    aput v12, v13, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_1
    move v12, v11

    :goto_1
    if-ge v12, v7, :cond_2

    .line 47
    aget-object v13, v9, v11

    aput v12, v13, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_2
    move v12, v10

    :goto_2
    if-ge v12, v7, :cond_5

    move v13, v10

    :goto_3
    if-ge v13, v6, :cond_4

    add-int/lit8 v14, v13, -0x1

    .line 53
    aget-char v15, v0, v14

    add-int/lit8 v16, v12, -0x1

    move/from16 v17, v8

    aget-char v8, v1, v16

    if-ne v15, v8, :cond_3

    move v8, v11

    goto :goto_4

    :cond_3
    move v8, v10

    .line 55
    :goto_4
    aget-object v15, v9, v13

    aget-object v14, v9, v14

    aget v18, v14, v12

    move/from16 v19, v10

    add-int/lit8 v10, v18, 0x1

    aget v18, v15, v16

    move/from16 v20, v11

    add-int/lit8 v11, v18, 0x1

    aget v14, v14, v16

    add-int/2addr v14, v8

    invoke-static {v10, v11, v14}, Lcom/tamsiree/rxui/view/ticker/RxLevenshteinUtils;->min(III)I

    move-result v8

    aput v8, v15, v12

    add-int/lit8 v13, v13, 0x1

    move/from16 v8, v17

    move/from16 v10, v19

    move/from16 v11, v20

    goto :goto_3

    :cond_4
    move/from16 v17, v8

    move/from16 v19, v10

    move/from16 v20, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_5
    move/from16 v17, v8

    move/from16 v19, v10

    move/from16 v20, v11

    add-int/lit8 v4, v4, -0x1

    :goto_5
    if-ltz v4, :cond_a

    if-nez v2, :cond_6

    .line 69
    aput v19, v5, v4

    :goto_6
    add-int/lit8 v3, v3, -0x1

    goto :goto_8

    :cond_6
    if-nez v3, :cond_7

    .line 73
    aput v17, v5, v4

    :goto_7
    add-int/lit8 v2, v2, -0x1

    goto :goto_8

    :cond_7
    add-int/lit8 v0, v2, -0x1

    .line 76
    aget-object v0, v9, v0

    aget v1, v0, v3

    .line 77
    aget-object v6, v9, v2

    add-int/lit8 v7, v3, -0x1

    aget v6, v6, v7

    .line 78
    aget v0, v0, v7

    if-gt v0, v1, :cond_8

    if-gt v0, v6, :cond_8

    .line 81
    aput v20, v5, v4

    add-int/lit8 v2, v2, -0x1

    goto :goto_6

    :cond_8
    if-gt v1, v6, :cond_9

    .line 85
    aput v17, v5, v4

    goto :goto_7

    .line 88
    :cond_9
    aput v19, v5, v4

    goto :goto_6

    :goto_8
    add-int/lit8 v4, v4, -0x1

    goto :goto_5

    :cond_a
    :goto_9
    return-object v5
.end method

.method private static min(III)I
    .locals 0

    .line 99
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method
