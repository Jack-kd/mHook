.class Lio/noties/markwon/editor/diff_match_patch;
.super Ljava/lang/Object;
.source "diff_match_patch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/editor/diff_match_patch$Diff;,
        Lio/noties/markwon/editor/diff_match_patch$Operation;,
        Lio/noties/markwon/editor/diff_match_patch$LinesToCharsResult;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final BLANKLINEEND:Ljava/util/regex/Pattern;

.field private static final BLANKLINESTART:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1041
    const-string v0, "\\n\\r?\\n\\Z"

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/noties/markwon/editor/diff_match_patch;->BLANKLINEEND:Ljava/util/regex/Pattern;

    .line 1042
    const-string v0, "\\A\\r?\\n\\r?\\n"

    .line 1043
    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/noties/markwon/editor/diff_match_patch;->BLANKLINESTART:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static diff_bisect(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedList;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 354
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    .line 355
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    add-int v4, v2, v3

    const/4 v5, 0x1

    add-int/2addr v4, v5

    .line 356
    div-int/lit8 v4, v4, 0x2

    mul-int/lit8 v6, v4, 0x2

    .line 359
    new-array v7, v6, [I

    .line 360
    new-array v8, v6, [I

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    const/4 v11, -0x1

    if-ge v10, v6, :cond_0

    .line 362
    aput v11, v7, v10

    .line 363
    aput v11, v8, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v10, v4, 0x1

    .line 365
    aput v9, v7, v10

    .line 366
    aput v9, v8, v10

    sub-int v10, v2, v3

    .line 370
    rem-int/lit8 v12, v10, 0x2

    if-eqz v12, :cond_1

    move v12, v5

    goto :goto_1

    :cond_1
    move v12, v9

    :goto_1
    move v13, v9

    move v14, v13

    move v15, v14

    move/from16 v16, v15

    :goto_2
    if-ge v9, v4, :cond_14

    move/from16 v17, v5

    neg-int v5, v9

    add-int v18, v5, v13

    move/from16 v19, v4

    move/from16 v11, v18

    :goto_3
    sub-int v4, v9, v14

    if-gt v11, v4, :cond_a

    add-int v4, v19, v11

    if-eq v11, v5, :cond_4

    if-eq v11, v9, :cond_2

    add-int/lit8 v20, v4, -0x1

    move/from16 v21, v4

    .line 387
    aget v4, v7, v20

    add-int/lit8 v20, v21, 0x1

    move-object/from16 v22, v7

    aget v7, v22, v20

    if-ge v4, v7, :cond_3

    goto :goto_4

    :cond_2
    move/from16 v21, v4

    move-object/from16 v22, v7

    :cond_3
    add-int/lit8 v4, v21, -0x1

    .line 390
    aget v4, v22, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_4
    move/from16 v21, v4

    move-object/from16 v22, v7

    :goto_4
    add-int/lit8 v4, v21, 0x1

    .line 388
    aget v4, v22, v4

    :goto_5
    sub-int v7, v4, v11

    :goto_6
    if-ge v4, v2, :cond_5

    if-ge v7, v3, :cond_5

    move-object/from16 v20, v8

    .line 394
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    move/from16 v23, v10

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v8, v10, :cond_6

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v8, v20

    move/from16 v10, v23

    goto :goto_6

    :cond_5
    move-object/from16 v20, v8

    move/from16 v23, v10

    .line 398
    :cond_6
    aput v4, v22, v21

    if-le v4, v2, :cond_7

    add-int/lit8 v14, v14, 0x2

    goto :goto_7

    :cond_7
    if-le v7, v3, :cond_8

    add-int/lit8 v13, v13, 0x2

    goto :goto_7

    :cond_8
    if-eqz v12, :cond_9

    add-int v8, v19, v23

    sub-int/2addr v8, v11

    if-ltz v8, :cond_9

    if-ge v8, v6, :cond_9

    .line 407
    aget v8, v20, v8

    const/4 v10, -0x1

    if-eq v8, v10, :cond_9

    sub-int v8, v2, v8

    if-lt v4, v8, :cond_9

    .line 412
    invoke-static {v0, v1, v4, v7}, Lio/noties/markwon/editor/diff_match_patch;->diff_bisectSplit(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/LinkedList;

    move-result-object v0

    return-object v0

    :cond_9
    :goto_7
    add-int/lit8 v11, v11, 0x2

    move-object/from16 v8, v20

    move-object/from16 v7, v22

    move/from16 v10, v23

    goto :goto_3

    :cond_a
    move-object/from16 v22, v7

    move-object/from16 v20, v8

    move/from16 v23, v10

    add-int v4, v5, v15

    :goto_8
    sub-int v7, v9, v16

    if-gt v4, v7, :cond_13

    add-int v7, v19, v4

    if-eq v4, v5, :cond_c

    if-eq v4, v9, :cond_b

    add-int/lit8 v8, v7, -0x1

    .line 422
    aget v8, v20, v8

    add-int/lit8 v10, v7, 0x1

    aget v10, v20, v10

    if-ge v8, v10, :cond_b

    goto :goto_9

    :cond_b
    add-int/lit8 v8, v7, -0x1

    .line 425
    aget v8, v20, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    :cond_c
    :goto_9
    add-int/lit8 v8, v7, 0x1

    .line 423
    aget v8, v20, v8

    :goto_a
    sub-int v10, v8, v4

    :goto_b
    if-ge v8, v2, :cond_d

    if-ge v10, v3, :cond_d

    sub-int v11, v2, v8

    add-int/lit8 v11, v11, -0x1

    .line 429
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    sub-int v21, v3, v10

    move/from16 v24, v4

    add-int/lit8 v4, v21, -0x1

    .line 430
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v11, v4, :cond_e

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v10, v10, 0x1

    move/from16 v4, v24

    goto :goto_b

    :cond_d
    move/from16 v24, v4

    .line 434
    :cond_e
    aput v8, v20, v7

    if-le v8, v2, :cond_10

    add-int/lit8 v16, v16, 0x2

    :cond_f
    :goto_c
    const/4 v10, -0x1

    goto :goto_d

    :cond_10
    if-le v10, v3, :cond_11

    add-int/lit8 v15, v15, 0x2

    goto :goto_c

    :cond_11
    if-nez v12, :cond_f

    add-int v4, v19, v23

    sub-int v4, v4, v24

    if-ltz v4, :cond_f

    if-ge v4, v6, :cond_f

    .line 443
    aget v7, v22, v4

    const/4 v10, -0x1

    if-eq v7, v10, :cond_12

    add-int v11, v19, v7

    sub-int/2addr v11, v4

    sub-int v4, v2, v8

    if-lt v7, v4, :cond_12

    .line 450
    invoke-static {v0, v1, v7, v11}, Lio/noties/markwon/editor/diff_match_patch;->diff_bisectSplit(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/LinkedList;

    move-result-object v0

    return-object v0

    :cond_12
    :goto_d
    add-int/lit8 v4, v24, 0x2

    goto :goto_8

    :cond_13
    const/4 v10, -0x1

    add-int/lit8 v9, v9, 0x1

    move v11, v10

    move/from16 v5, v17

    move/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v7, v22

    move/from16 v10, v23

    goto/16 :goto_2

    .line 458
    :cond_14
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 459
    new-instance v3, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v4, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {v3, v4, v0}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 460
    new-instance v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v3, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {v0, v3, v1}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object v2
.end method

.method private static diff_bisectSplit(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/LinkedList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 476
    invoke-virtual {p0, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 477
    invoke-virtual {p1, v0, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 478
    invoke-virtual {p0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 479
    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 482
    invoke-static {v1, v2, v0}, Lio/noties/markwon/editor/diff_match_patch;->diff_main(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;

    move-result-object p2

    .line 483
    invoke-static {p0, p1, v0}, Lio/noties/markwon/editor/diff_match_patch;->diff_main(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;

    move-result-object p0

    .line 485
    invoke-virtual {p2, p0}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    return-object p2
.end method

.method private static diff_charsToLines(Ljava/util/List;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 569
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 570
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 571
    :goto_1
    iget-object v3, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 572
    iget-object v3, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 574
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static diff_cleanupMerge(Ljava/util/LinkedList;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;)V"
        }
    .end annotation

    .line 1160
    new-instance v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v1, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1161
    invoke-virtual {p0}, Ljava/util/LinkedList;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    .line 1166
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v6, v2

    move-object v8, v6

    move v5, v3

    move v7, v5

    move-object v9, v4

    :goto_0
    const/4 v10, 0x1

    if-eqz v1, :cond_f

    .line 1170
    sget-object v11, Lio/noties/markwon/editor/diff_match_patch$1;->$SwitchMap$io$noties$markwon$editor$diff_match_patch$Operation:[I

    iget-object v12, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-virtual {v12}, Lio/noties/markwon/editor/diff_match_patch$Operation;->ordinal()I

    move-result v12

    aget v11, v11, v12

    if-eq v11, v10, :cond_d

    const/4 v12, 0x2

    if-eq v11, v12, :cond_c

    const/4 v12, 0x3

    if-eq v11, v12, :cond_0

    goto/16 :goto_7

    :cond_0
    add-int v11, v7, v5

    if-le v11, v10, :cond_a

    if-eqz v7, :cond_1

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move v10, v3

    .line 1185
    :goto_1
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    :goto_2
    add-int/lit8 v1, v7, -0x1

    if-lez v7, :cond_2

    .line 1187
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 1188
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    move v7, v1

    goto :goto_2

    :cond_2
    :goto_3
    add-int/lit8 v1, v5, -0x1

    if-lez v5, :cond_3

    .line 1191
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 1192
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    move v5, v1

    goto :goto_3

    :cond_3
    if-eqz v10, :cond_6

    .line 1196
    invoke-static {v6, v8}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonPrefix(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_5

    .line 1198
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1199
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 1202
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1203
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    goto :goto_4

    .line 1205
    :cond_4
    new-instance v5, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v7, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 1206
    invoke-virtual {v6, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v7, v9}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    .line 1205
    invoke-interface {v0, v5}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 1208
    :goto_4
    invoke-virtual {v6, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1209
    invoke-virtual {v8, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    move-object v8, v1

    move-object v6, v5

    .line 1212
    :cond_5
    invoke-static {v6, v8}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonSuffix(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_6

    .line 1214
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 1215
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v1

    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1217
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-virtual {v6, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 1219
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-virtual {v8, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 1221
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 1225
    :cond_6
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_7

    .line 1226
    new-instance v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v5, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {v1, v5, v8}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 1228
    :cond_7
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_8

    .line 1229
    new-instance v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v5, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {v1, v5, v6}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 1232
    :cond_8
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_5

    :cond_9
    move-object v1, v4

    goto :goto_5

    :cond_a
    if-eqz v9, :cond_b

    .line 1235
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v9, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v1, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1236
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    .line 1237
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 1238
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    :cond_b
    :goto_5
    move-object v9, v1

    move-object v6, v2

    move-object v8, v6

    move v5, v3

    move v7, v5

    goto :goto_7

    :cond_c
    add-int/lit8 v7, v7, 0x1

    .line 1178
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v1, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_6

    :cond_d
    add-int/lit8 v5, v5, 0x1

    .line 1173
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v1, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_6
    move-object v9, v4

    .line 1247
    :goto_7
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto/16 :goto_0

    :cond_e
    move-object v1, v4

    goto/16 :goto_0

    .line 1249
    :cond_f
    invoke-virtual {p0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    iget-object v0, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_10

    .line 1250
    invoke-virtual {p0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    .line 1261
    :cond_10
    invoke-virtual {p0}, Ljava/util/LinkedList;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    .line 1262
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_8

    :cond_11
    move-object v1, v4

    .line 1263
    :goto_8
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_9

    :cond_12
    move-object v2, v4

    .line 1264
    :goto_9
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_a

    :cond_13
    move-object v5, v4

    :goto_a
    move v6, v3

    :goto_b
    if-eqz v5, :cond_19

    .line 1267
    iget-object v7, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    sget-object v8, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-ne v7, v8, :cond_17

    iget-object v7, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    sget-object v8, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-ne v7, v8, :cond_17

    .line 1270
    iget-object v7, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    iget-object v8, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_15

    .line 1272
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    iget-object v8, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1273
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    iget-object v9, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1274
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v8, v9

    .line 1273
    invoke-virtual {v7, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1275
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1276
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 1277
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 1278
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 1279
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    .line 1280
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    .line 1281
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 1282
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_c

    :cond_14
    move-object v2, v4

    :goto_c
    move v6, v10

    goto :goto_e

    .line 1284
    :cond_15
    iget-object v7, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    iget-object v8, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_17

    .line 1286
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1287
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    iget-object v7, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, v5, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 1289
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    .line 1290
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_d

    :cond_16
    move-object v1, v4

    :goto_d
    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    goto :goto_c

    :cond_17
    move-object v1, v2

    move-object v2, v5

    .line 1296
    :goto_e
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_18

    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto/16 :goto_b

    :cond_18
    move-object v5, v4

    goto/16 :goto_b

    :cond_19
    if-eqz v6, :cond_1a

    .line 1300
    invoke-static {p0}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupMerge(Ljava/util/LinkedList;)V

    :cond_1a
    return-void
.end method

.method private static diff_cleanupSemantic(Ljava/util/LinkedList;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;)V"
        }
    .end annotation

    .line 759
    invoke-virtual {p0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_9

    .line 763
    :cond_0
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 765
    invoke-virtual {p0}, Ljava/util/LinkedList;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    .line 772
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v8, v3

    move v5, v4

    move v6, v5

    move v7, v6

    move v9, v7

    move v10, v9

    :goto_0
    if-eqz v2, :cond_9

    .line 774
    iget-object v11, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    sget-object v12, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-ne v11, v12, :cond_1

    .line 776
    invoke-interface {v0, v2}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 781
    iget-object v8, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    move v9, v6

    move v10, v7

    move v6, v4

    move v7, v6

    goto/16 :goto_5

    .line 784
    :cond_1
    iget-object v11, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    sget-object v12, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-ne v11, v12, :cond_2

    .line 785
    iget-object v11, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v6, v11

    goto :goto_1

    .line 787
    :cond_2
    iget-object v11, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v7, v11

    :goto_1
    if-eqz v8, :cond_7

    .line 791
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    .line 792
    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v12

    if-gt v11, v12, :cond_7

    .line 793
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    .line 794
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v12

    if-gt v11, v12, :cond_7

    .line 797
    :goto_2
    invoke-interface {v0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v5

    if-eq v2, v5, :cond_3

    .line 798
    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_2

    .line 800
    :cond_3
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    .line 803
    new-instance v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v5, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {v2, v5, v8}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 805
    new-instance v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v5, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {v2, v5, v8}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 807
    invoke-interface {v0}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    .line 808
    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 810
    invoke-interface {v0}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    .line 812
    :cond_4
    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 814
    :goto_3
    invoke-interface {v1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 815
    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    goto :goto_3

    .line 819
    :cond_5
    invoke-interface {v0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 820
    :goto_4
    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v5

    if-eq v2, v5, :cond_6

    goto :goto_4

    :cond_6
    const/4 v5, 0x1

    move-object v8, v3

    move v6, v4

    move v7, v6

    move v9, v7

    move v10, v9

    .line 833
    :cond_7
    :goto_5
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto/16 :goto_0

    :cond_8
    move-object v2, v3

    goto/16 :goto_0

    :cond_9
    if-eqz v5, :cond_a

    .line 838
    invoke-static {p0}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupMerge(Ljava/util/LinkedList;)V

    .line 840
    :cond_a
    invoke-static {p0}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupSemanticLossless(Ljava/util/LinkedList;)V

    .line 848
    invoke-virtual {p0}, Ljava/util/LinkedList;->listIterator()Ljava/util/ListIterator;

    move-result-object p0

    .line 851
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 852
    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 853
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 854
    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_6

    :cond_b
    move-object v1, v3

    goto :goto_6

    :cond_c
    move-object v0, v3

    move-object v1, v0

    :goto_6
    if-eqz v1, :cond_13

    .line 858
    iget-object v2, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    sget-object v5, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-ne v2, v5, :cond_12

    iget-object v2, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    sget-object v5, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-ne v2, v5, :cond_12

    .line 860
    iget-object v2, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 861
    iget-object v5, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 862
    invoke-static {v2, v5}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonOverlap(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 863
    invoke-static {v5, v2}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonOverlap(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    if-lt v6, v7, :cond_e

    int-to-double v10, v6

    .line 865
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    int-to-double v12, v7

    div-double/2addr v12, v8

    cmpl-double v7, v10, v12

    if-gez v7, :cond_d

    .line 866
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    int-to-double v12, v7

    div-double/2addr v12, v8

    cmpl-double v7, v10, v12

    if-ltz v7, :cond_10

    .line 868
    :cond_d
    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 869
    new-instance v7, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v8, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 870
    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    .line 869
    invoke-interface {p0, v7}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 872
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v6

    invoke-virtual {v2, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 873
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    goto :goto_7

    :cond_e
    int-to-double v10, v7

    .line 878
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    int-to-double v12, v6

    div-double/2addr v12, v8

    cmpl-double v6, v10, v12

    if-gez v6, :cond_f

    .line 879
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    int-to-double v12, v6

    div-double/2addr v12, v8

    cmpl-double v6, v10, v12

    if-ltz v6, :cond_10

    .line 882
    :cond_f
    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 883
    new-instance v6, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v8, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 884
    invoke-virtual {v2, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v8, v9}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    .line 883
    invoke-interface {p0, v6}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 885
    sget-object v6, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    iput-object v6, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 887
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v7

    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 888
    sget-object v0, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    iput-object v0, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 889
    invoke-virtual {v2, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 894
    :cond_10
    :goto_7
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_8

    :cond_11
    move-object v0, v3

    goto :goto_8

    :cond_12
    move-object v0, v1

    .line 897
    :goto_8
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto/16 :goto_6

    :cond_13
    :goto_9
    return-void
.end method

.method private static diff_cleanupSemanticLossless(Ljava/util/LinkedList;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;)V"
        }
    .end annotation

    .line 915
    invoke-virtual {p0}, Ljava/util/LinkedList;->listIterator()Ljava/util/ListIterator;

    move-result-object p0

    .line 916
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 917
    :goto_0
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_1

    :cond_1
    move-object v2, v1

    .line 918
    :goto_1
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_2

    :cond_2
    move-object v3, v1

    :goto_2
    if-eqz v3, :cond_9

    .line 921
    iget-object v4, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    sget-object v5, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-ne v4, v5, :cond_8

    iget-object v4, v3, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    sget-object v5, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-ne v4, v5, :cond_8

    .line 924
    iget-object v4, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 925
    iget-object v5, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 926
    iget-object v6, v3, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 929
    invoke-static {v4, v5}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonSuffix(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_3

    .line 931
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v7

    invoke-virtual {v5, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 932
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v7

    invoke-virtual {v4, v8, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 933
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v11

    sub-int/2addr v11, v7

    invoke-virtual {v5, v8, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 934
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 941
    :cond_3
    invoke-static {v4, v5}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupSemanticScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 942
    invoke-static {v5, v6}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupSemanticScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    add-int/2addr v7, v9

    move-object v9, v6

    move-object v10, v9

    move v11, v7

    move-object v6, v5

    move-object v7, v6

    move-object v5, v4

    .line 943
    :cond_4
    :goto_3
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_5

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_5

    .line 944
    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-ne v12, v13, :cond_5

    .line 945
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 946
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x1

    invoke-virtual {v6, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 947
    invoke-virtual {v9, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 948
    invoke-static {v5, v6}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupSemanticScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 949
    invoke-static {v6, v9}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupSemanticScore(Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    add-int/2addr v12, v13

    if-lt v12, v11, :cond_4

    move-object v4, v5

    move-object v7, v6

    move-object v10, v9

    move v11, v12

    goto :goto_3

    .line 959
    :cond_5
    iget-object v5, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 961
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_6

    .line 962
    iput-object v4, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    goto :goto_4

    .line 964
    :cond_6
    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 965
    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 966
    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 967
    invoke-interface {p0}, Ljava/util/ListIterator;->remove()V

    .line 968
    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    .line 969
    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    .line 971
    :goto_4
    iput-object v7, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    .line 972
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_7

    .line 973
    iput-object v10, v3, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    goto :goto_5

    .line 975
    :cond_7
    invoke-interface {p0}, Ljava/util/ListIterator;->remove()V

    goto :goto_6

    :cond_8
    :goto_5
    move-object v0, v2

    move-object v2, v3

    .line 983
    :goto_6
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto/16 :goto_2

    :cond_9
    return-void
.end method

.method private static diff_cleanupSemanticScore(Ljava/lang/String;Ljava/lang/String;)I
    .locals 9

    .line 997
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_a

    .line 1007
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/4 v2, 0x0

    .line 1008
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1009
    invoke-static {v0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    .line 1010
    invoke-static {v3}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v5

    if-nez v4, :cond_1

    .line 1011
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v6

    if-eqz v6, :cond_1

    move v6, v1

    goto :goto_0

    :cond_1
    move v6, v2

    :goto_0
    if-nez v5, :cond_2

    .line 1012
    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v1

    goto :goto_1

    :cond_2
    move v7, v2

    :goto_1
    const/16 v8, 0xf

    if-eqz v6, :cond_3

    .line 1014
    invoke-static {v0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    if-ne v0, v8, :cond_3

    move v0, v1

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    if-eqz v7, :cond_4

    .line 1016
    invoke-static {v3}, Ljava/lang/Character;->getType(C)I

    move-result v3

    if-ne v3, v8, :cond_4

    move v3, v1

    goto :goto_3

    :cond_4
    move v3, v2

    :goto_3
    if-eqz v0, :cond_5

    .line 1017
    sget-object v8, Lio/noties/markwon/editor/diff_match_patch;->BLANKLINEEND:Ljava/util/regex/Pattern;

    invoke-virtual {v8, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_5

    move p0, v1

    goto :goto_4

    :cond_5
    move p0, v2

    :goto_4
    if-eqz v3, :cond_6

    .line 1018
    sget-object v8, Lio/noties/markwon/editor/diff_match_patch;->BLANKLINESTART:Ljava/util/regex/Pattern;

    invoke-virtual {v8, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_6

    move p1, v1

    goto :goto_5

    :cond_6
    move p1, v2

    :goto_5
    if-nez p0, :cond_f

    if-eqz p1, :cond_7

    goto :goto_9

    :cond_7
    if-nez v0, :cond_e

    if-eqz v3, :cond_8

    goto :goto_8

    :cond_8
    if-nez v4, :cond_9

    if-nez v6, :cond_9

    if-eqz v7, :cond_9

    const/4 p0, 0x3

    return p0

    :cond_9
    if-nez v6, :cond_d

    if-eqz v7, :cond_a

    goto :goto_7

    :cond_a
    if-eqz v4, :cond_c

    if-nez v5, :cond_b

    goto :goto_6

    :cond_b
    return v2

    :cond_c
    :goto_6
    return v1

    :cond_d
    :goto_7
    const/4 p0, 0x2

    return p0

    :cond_e
    :goto_8
    const/4 p0, 0x4

    return p0

    :cond_f
    :goto_9
    const/4 p0, 0x5

    return p0

    :cond_10
    :goto_a
    const/4 p0, 0x6

    return p0
.end method

.method private static diff_commonOverlap(Ljava/lang/String;Ljava/lang/String;)I
    .locals 7

    .line 626
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 627
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v0, :cond_7

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    if-le v0, v1, :cond_1

    sub-int v3, v0, v1

    .line 634
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    if-ge v0, v1, :cond_2

    .line 636
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 638
    :cond_2
    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 640
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    :cond_3
    const/4 v1, 0x1

    move v3, v2

    :cond_4
    :goto_1
    sub-int v4, v0, v1

    .line 650
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 651
    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_5

    return v3

    :cond_5
    add-int/2addr v1, v4

    if-eqz v4, :cond_6

    sub-int v4, v0, v1

    .line 656
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 657
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 656
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_6
    add-int/lit8 v3, v1, 0x1

    move v6, v3

    move v3, v1

    move v1, v6

    goto :goto_1

    :cond_7
    :goto_2
    return v2
.end method

.method public static diff_commonPrefix(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .line 587
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 589
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static diff_commonSuffix(Ljava/lang/String;Ljava/lang/String;)I
    .locals 7

    .line 605
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 606
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 607
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x1

    move v4, v3

    :goto_0
    if-gt v4, v2, :cond_1

    sub-int v5, v0, v4

    .line 609
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    sub-int v6, v1, v4

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v5, v6, :cond_0

    sub-int/2addr v4, v3

    return v4

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private static diff_compute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;"
        }
    .end annotation

    .line 212
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 214
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    .line 216
    new-instance p0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object p2, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p0, p2, p1}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 220
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 222
    new-instance p1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object p2, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p1, p2, p0}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 226
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-le v1, v2, :cond_2

    move-object v1, p0

    goto :goto_0

    :cond_2
    move-object v1, p1

    .line 227
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-le v2, v3, :cond_3

    move-object v2, p1

    goto :goto_1

    :cond_3
    move-object v2, p0

    .line 228
    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v3, v4, :cond_5

    .line 231
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-le p0, p1, :cond_4

    .line 232
    sget-object p0, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    goto :goto_2

    :cond_4
    sget-object p0, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 233
    :goto_2
    new-instance p1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    invoke-virtual {v1, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 234
    new-instance p1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object p2, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p1, p2, v2}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 235
    new-instance p1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 239
    :cond_5
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_6

    .line 242
    new-instance p2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v1, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p2, v1, p0}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 243
    new-instance p0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object p2, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p0, p2, p1}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 248
    :cond_6
    invoke-static {p0, p1}, Lio/noties/markwon/editor/diff_match_patch;->diff_halfMatch(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 251
    aget-object p0, v0, v5

    .line 252
    aget-object p1, v0, v2

    const/4 v1, 0x2

    .line 253
    aget-object v1, v0, v1

    const/4 v2, 0x3

    .line 254
    aget-object v2, v0, v2

    const/4 v3, 0x4

    .line 255
    aget-object v0, v0, v3

    .line 257
    invoke-static {p0, v1, p2}, Lio/noties/markwon/editor/diff_match_patch;->diff_main(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;

    move-result-object p0

    .line 259
    invoke-static {p1, v2, p2}, Lio/noties/markwon/editor/diff_match_patch;->diff_main(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;

    move-result-object p1

    .line 263
    new-instance p2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v1, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p2, v1, v0}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 264
    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    return-object p0

    :cond_7
    if-eqz p2, :cond_8

    .line 268
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0x64

    if-le p2, v0, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-le p2, v0, :cond_8

    .line 269
    invoke-static {p0, p1}, Lio/noties/markwon/editor/diff_match_patch;->diff_lineMode(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedList;

    move-result-object p0

    return-object p0

    .line 272
    :cond_8
    invoke-static {p0, p1}, Lio/noties/markwon/editor/diff_match_patch;->diff_bisect(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedList;

    move-result-object p0

    return-object p0
.end method

.method private static diff_halfMatch(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 9

    .line 680
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v0, v1, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    move-object v0, p1

    .line 681
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-le v1, v2, :cond_1

    move-object v1, p1

    goto :goto_1

    :cond_1
    move-object v1, p0

    .line 682
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x4

    if-lt v2, v4, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v5, 0x2

    mul-int/2addr v2, v5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v2, v6, :cond_2

    goto :goto_3

    .line 688
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v6, 0x3

    add-int/2addr v2, v6

    div-int/2addr v2, v4

    .line 687
    invoke-static {v0, v1, v2}, Lio/noties/markwon/editor/diff_match_patch;->diff_halfMatchI(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 691
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x1

    add-int/2addr v7, v8

    div-int/2addr v7, v5

    .line 690
    invoke-static {v0, v1, v7}, Lio/noties/markwon/editor/diff_match_patch;->diff_halfMatchI(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    if-nez v2, :cond_3

    if-nez v0, :cond_3

    return-object v3

    :cond_3
    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    if-nez v2, :cond_6

    :cond_5
    move-object v2, v0

    goto :goto_2

    .line 701
    :cond_6
    aget-object v1, v2, v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    aget-object v3, v0, v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v1, v3, :cond_5

    .line 705
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-le p0, p1, :cond_7

    return-object v2

    :cond_7
    const/4 p0, 0x5

    .line 709
    new-array p0, p0, [Ljava/lang/String;

    aget-object p1, v2, v5

    const/4 v0, 0x0

    aput-object p1, p0, v0

    aget-object p1, v2, v6

    aput-object p1, p0, v8

    aget-object p1, v2, v0

    aput-object p1, p0, v5

    aget-object p1, v2, v8

    aput-object p1, p0, v6

    aget-object p1, v2, v4

    aput-object p1, p0, v4

    return-object p0

    :cond_8
    :goto_3
    return-object v3
.end method

.method private static diff_halfMatchI(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 726
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x4

    div-int/2addr v3, v4

    add-int/2addr v3, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v5, -0x1

    .line 730
    const-string v6, ""

    move v11, v5

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    move-object v10, v9

    :goto_0
    const/4 v12, 0x1

    add-int/2addr v11, v12

    .line 731
    invoke-virtual {v1, v3, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v11

    const/4 v13, 0x0

    if-eq v11, v5, :cond_1

    .line 732
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    .line 733
    invoke-virtual {v1, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    .line 732
    invoke-static {v12, v14}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonPrefix(Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 734
    invoke-virtual {v0, v13, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    .line 735
    invoke-virtual {v1, v13, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    .line 734
    invoke-static {v14, v15}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonSuffix(Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    .line 736
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v15

    move/from16 v16, v4

    add-int v4, v14, v12

    if-ge v15, v4, :cond_0

    .line 737
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sub-int v6, v11, v14

    invoke-virtual {v1, v6, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int v7, v11, v12

    .line 738
    invoke-virtual {v1, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sub-int v8, v2, v14

    .line 739
    invoke-virtual {v0, v13, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    add-int v9, v2, v12

    .line 740
    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 741
    invoke-virtual {v1, v13, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 742
    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    move-object v10, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v6

    move-object v6, v4

    :cond_0
    move/from16 v4, v16

    goto :goto_0

    :cond_1
    move/from16 v16, v4

    .line 745
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    mul-int/2addr v1, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v1, v0, :cond_2

    const/4 v0, 0x5

    .line 746
    new-array v0, v0, [Ljava/lang/String;

    aput-object v7, v0, v13

    aput-object v8, v0, v12

    aput-object v9, v0, v2

    const/4 v1, 0x3

    aput-object v10, v0, v1

    aput-object v6, v0, v16

    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private static diff_lineMode(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedList;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;"
        }
    .end annotation

    .line 286
    invoke-static {p0, p1}, Lio/noties/markwon/editor/diff_match_patch;->diff_linesToChars(Ljava/lang/String;Ljava/lang/String;)Lio/noties/markwon/editor/diff_match_patch$LinesToCharsResult;

    move-result-object p0

    .line 287
    iget-object p1, p0, Lio/noties/markwon/editor/diff_match_patch$LinesToCharsResult;->chars1:Ljava/lang/String;

    .line 288
    iget-object v0, p0, Lio/noties/markwon/editor/diff_match_patch$LinesToCharsResult;->chars2:Ljava/lang/String;

    .line 289
    iget-object p0, p0, Lio/noties/markwon/editor/diff_match_patch$LinesToCharsResult;->lineArray:Ljava/util/List;

    const/4 v1, 0x0

    .line 291
    invoke-static {p1, v0, v1}, Lio/noties/markwon/editor/diff_match_patch;->diff_main(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;

    move-result-object p1

    .line 294
    invoke-static {p1, p0}, Lio/noties/markwon/editor/diff_match_patch;->diff_charsToLines(Ljava/util/List;Ljava/util/List;)V

    .line 296
    invoke-static {p1}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupSemantic(Ljava/util/LinkedList;)V

    .line 300
    new-instance p0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v0, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    const-string v2, ""

    invoke-direct {p0, v0, v2}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 305
    invoke-virtual {p1}, Ljava/util/LinkedList;->listIterator()Ljava/util/ListIterator;

    move-result-object p0

    .line 306
    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    move v3, v1

    move v5, v3

    move-object v4, v2

    move-object v6, v4

    :goto_0
    if-eqz v0, :cond_6

    .line 308
    sget-object v7, Lio/noties/markwon/editor/diff_match_patch$1;->$SwitchMap$io$noties$markwon$editor$diff_match_patch$Operation:[I

    iget-object v8, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-virtual {v8}, Lio/noties/markwon/editor/diff_match_patch$Operation;->ordinal()I

    move-result v8

    aget v7, v7, v8

    const/4 v8, 0x1

    if-eq v7, v8, :cond_4

    const/4 v9, 0x2

    if-eq v7, v9, :cond_3

    const/4 v0, 0x3

    if-eq v7, v0, :cond_0

    goto :goto_3

    :cond_0
    if-lt v5, v8, :cond_2

    if-lt v3, v8, :cond_2

    .line 321
    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move v0, v1

    :goto_1
    add-int v7, v5, v3

    if-ge v0, v7, :cond_1

    .line 323
    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 324
    invoke-interface {p0}, Ljava/util/ListIterator;->remove()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 326
    :cond_1
    invoke-static {v6, v4, v1}, Lio/noties/markwon/editor/diff_match_patch;->diff_main(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 327
    invoke-interface {p0, v3}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    move v3, v1

    move v5, v3

    move-object v4, v2

    move-object v6, v4

    goto :goto_3

    :cond_3
    add-int/lit8 v5, v5, 0x1

    .line 315
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v0, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_4
    add-int/lit8 v3, v3, 0x1

    .line 311
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, v0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 336
    :goto_3
    invoke-interface {p0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/noties/markwon/editor/diff_match_patch$Diff;

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 338
    :cond_6
    invoke-virtual {p1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    return-object p1
.end method

.method private static diff_linesToChars(Ljava/lang/String;Ljava/lang/String;)Lio/noties/markwon/editor/diff_match_patch$LinesToCharsResult;
    .locals 3

    .line 500
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 501
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 507
    const-string v2, ""

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v2, 0x9c40

    .line 510
    invoke-static {p0, v0, v1, v2}, Lio/noties/markwon/editor/diff_match_patch;->diff_linesToCharsMunge(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;I)Ljava/lang/String;

    move-result-object p0

    const v2, 0xffff

    .line 511
    invoke-static {p1, v0, v1, v2}, Lio/noties/markwon/editor/diff_match_patch;->diff_linesToCharsMunge(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;I)Ljava/lang/String;

    move-result-object p1

    .line 512
    new-instance v1, Lio/noties/markwon/editor/diff_match_patch$LinesToCharsResult;

    invoke-direct {v1, p0, p1, v0}, Lio/noties/markwon/editor/diff_match_patch$LinesToCharsResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object v1
.end method

.method private static diff_linesToCharsMunge(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;I)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, -0x1

    move v3, v2

    .line 534
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v3, v4, :cond_3

    const/16 v3, 0xa

    .line 535
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-ne v3, v2, :cond_0

    .line 537
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :cond_0
    add-int/lit8 v4, v3, 0x1

    .line 539
    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 541
    invoke-interface {p2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 542
    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-char v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 544
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, p3, :cond_2

    .line 547
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 548
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .line 550
    :cond_2
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 551
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    int-to-char v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v3, 0x1

    goto :goto_0

    .line 556
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static diff_main(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 127
    invoke-static {p0, p1, v0}, Lio/noties/markwon/editor/diff_match_patch;->diff_main(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;

    move-result-object p0

    return-object p0
.end method

.method private static diff_main(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/LinkedList<",
            "Lio/noties/markwon/editor/diff_match_patch$Diff;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    .line 164
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 165
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 166
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_0

    .line 167
    new-instance p2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object v0, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p2, v0, p0}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p1

    .line 173
    :cond_1
    invoke-static {p0, p1}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonPrefix(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 174
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 175
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 176
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 179
    invoke-static {p0, p1}, Lio/noties/markwon/editor/diff_match_patch;->diff_commonSuffix(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 180
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 181
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 182
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {p1, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 185
    invoke-static {p0, p1, p2}, Lio/noties/markwon/editor/diff_match_patch;->diff_compute(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/LinkedList;

    move-result-object p0

    .line 188
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_2

    .line 189
    new-instance p1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object p2, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p1, p2, v2}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 191
    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_3

    .line 192
    new-instance p1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    sget-object p2, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-direct {p1, p2, v3}, Lio/noties/markwon/editor/diff_match_patch$Diff;-><init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 195
    :cond_3
    invoke-static {p0}, Lio/noties/markwon/editor/diff_match_patch;->diff_cleanupMerge(Ljava/util/LinkedList;)V

    return-object p0

    .line 159
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Null inputs. (diff_main)"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
