.class public Lcn/mhook/mhook/xposed/dump/DexConsolidator;
.super Ljava/lang/Object;
.source "DexConsolidator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;
    }
.end annotation


# static fields
.field private static final HDR:I = 0x70


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static consolidate(Ljava/io/File;)Ljava/lang/String;
    .locals 23

    move-object/from16 v1, p0

    const/4 v2, 0x0

    if-eqz v1, :cond_2d

    .line 99
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1a

    .line 100
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v2

    .line 103
    :cond_1
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 105
    array-length v4, v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    const-string v8, "classes"

    const-string v9, ".dex"

    if-ge v6, v4, :cond_8

    aget-object v10, v0, v6

    .line 106
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    .line 107
    invoke-virtual {v11, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2

    goto/16 :goto_2

    .line 108
    :cond_2
    invoke-virtual {v11, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v11, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto/16 :goto_2

    .line 109
    :cond_3
    invoke-static {v10}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->read(Ljava/io/File;)[B

    move-result-object v8

    if-nez v8, :cond_4

    goto/16 :goto_2

    .line 111
    :cond_4
    invoke-static {v8}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->isDex([B)Z

    move-result v9

    if-eqz v9, :cond_7

    array-length v9, v8

    const/16 v11, 0x70

    if-ge v9, v11, :cond_5

    goto/16 :goto_1

    .line 115
    :cond_5
    new-instance v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    invoke-direct {v9, v2}, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;-><init>(Lcn/mhook/mhook/xposed/dump/DexConsolidator-IA;)V

    .line 116
    iput-object v10, v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    .line 117
    iput-object v8, v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->data:[B

    const/16 v10, 0x60

    .line 118
    invoke-static {v8, v10}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->le32([BI)I

    move-result v10

    iput v10, v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->classes:I

    .line 119
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v12, 0x20

    invoke-static {v8, v12}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->le32([BI)I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string/jumbo v12, "|"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v13, 0x38

    invoke-static {v8, v13}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->le32([BI)I

    move-result v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v13, 0x40

    invoke-static {v8, v13}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->le32([BI)I

    move-result v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v13, 0x48

    .line 120
    invoke-static {v8, v13}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->le32([BI)I

    move-result v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v13, 0x50

    invoke-static {v8, v13}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->le32([BI)I

    move-result v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v13, 0x58

    .line 121
    invoke-static {v8, v13}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->le32([BI)I

    move-result v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v12, v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->classes:I

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->family:Ljava/lang/String;

    .line 122
    invoke-static {v8, v11}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->sha256([BI)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->content:Ljava/lang/String;

    .line 123
    iget-object v8, v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->family:Ljava/lang/String;

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    if-nez v8, :cond_6

    .line 125
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 126
    iget-object v10, v9, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->family:Ljava/lang/String;

    invoke-interface {v3, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    :cond_6
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    :goto_1
    add-int/lit8 v7, v7, 0x1

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 130
    :cond_8
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-object v2

    .line 134
    :cond_9
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 135
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 136
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v10, 0x0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 137
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    add-int/2addr v3, v13

    .line 138
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    iget-object v14, v14, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->data:[B

    array-length v14, v14

    add-int/2addr v10, v14

    goto :goto_4

    .line 139
    :cond_a
    new-instance v13, Ljava/util/HashMap;

    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V

    .line 140
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_5
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_d

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    move-object/from16 v16, v2

    .line 141
    iget-object v2, v15, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->content:Ljava/lang/String;

    invoke-interface {v13, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    if-eqz v2, :cond_b

    .line 142
    iget-object v2, v2, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v17

    iget-object v2, v15, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v19

    cmp-long v2, v17, v19

    if-gez v2, :cond_c

    .line 143
    :cond_b
    iget-object v2, v15, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->content:Ljava/lang/String;

    invoke-interface {v13, v2, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    move-object/from16 v2, v16

    goto :goto_5

    :cond_d
    move-object/from16 v16, v2

    .line 146
    invoke-interface {v13}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    .line 147
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v13

    if-ne v13, v12, :cond_f

    .line 148
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    .line 149
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_e
    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_16

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    if-eq v12, v2, :cond_e

    iget-object v12, v12, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 153
    :cond_f
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move-object/from16 v13, v16

    :cond_10
    :goto_7
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_13

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    .line 154
    iget-object v15, v14, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->data:[B

    invoke-static {v15}, Lcn/mhook/mhook/xposed/dump/DexInspector;->inspect([B)Lcn/mhook/mhook/xposed/dump/DexInspector$Result;

    move-result-object v15

    if-nez v15, :cond_11

    goto :goto_7

    .line 156
    :cond_11
    iget v15, v15, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->emptyMethods:I

    iput v15, v14, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->empty:I

    if-eqz v13, :cond_12

    .line 157
    iget v15, v14, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->empty:I

    iget v5, v13, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->empty:I

    if-lt v15, v5, :cond_12

    iget v5, v14, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->empty:I

    iget v15, v13, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->empty:I

    if-ne v5, v15, :cond_10

    iget-object v5, v14, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    .line 158
    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v18

    iget-object v5, v13, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v20

    cmp-long v5, v18, v20

    if-lez v5, :cond_10

    :cond_12
    move-object v13, v14

    goto :goto_7

    :cond_13
    if-nez v13, :cond_14

    .line 162
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    .line 163
    :cond_14
    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15
    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    if-eq v5, v13, :cond_15

    iget-object v5, v5, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_16
    move-object/from16 v2, v16

    goto/16 :goto_3

    :cond_17
    move-object/from16 v16, v2

    .line 168
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 169
    const-string v0, "===== DEX \u6574\u7406 ====="

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u8f93\u5165: "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " \u4e2a dex / "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v10}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->fmt(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ""

    if-lez v7, :cond_18

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, ", \u8df3\u8fc7\u65e0\u6548 "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_9

    :cond_18
    move-object v10, v5

    :goto_9
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "\u8f93\u51fa: "

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " \u4e2a -> classes.dex... , \u53bb\u91cd\u5220\u9664 "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " \u4efd / "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v6}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->removedBytes(Ljava/util/List;)I

    move-result v10

    invoke-static {v10}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->fmt(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    new-instance v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$1;

    invoke-direct {v0}, Lcn/mhook/mhook/xposed/dump/DexConsolidator$1;-><init>()V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 183
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    :goto_a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v13, "classes.dex"

    if-eqz v0, :cond_21

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    if-nez v11, :cond_19

    goto :goto_b

    .line 184
    :cond_19
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v14, v11, 0x1

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 185
    :goto_b
    iget-object v14, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->data:[B

    invoke-static {v14}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->repair([B)[B

    move-result-object v14

    .line 186
    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v1, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 187
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v18

    if-eqz v18, :cond_1a

    invoke-virtual {v15}, Ljava/io/File;->length()J

    move-result-wide v18

    move/from16 v20, v12

    array-length v12, v14

    move-object/from16 v21, v4

    move-object/from16 v22, v5

    int-to-long v4, v12

    cmp-long v4, v18, v4

    if-nez v4, :cond_1b

    move/from16 v4, v20

    goto :goto_c

    :cond_1a
    move-object/from16 v21, v4

    move-object/from16 v22, v5

    move/from16 v20, v12

    :cond_1b
    const/4 v4, 0x0

    :goto_c
    if-eqz v4, :cond_1c

    .line 190
    :try_start_0
    invoke-static {v15}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->read(Ljava/io/File;)[B

    move-result-object v4

    .line 191
    invoke-static {v4, v14}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_d

    :catchall_0
    const/4 v4, 0x0

    :cond_1c
    :goto_d
    if-nez v4, :cond_1e

    .line 197
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, ".tmp"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 199
    :try_start_1
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 201
    :try_start_2
    invoke-virtual {v5, v14}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 204
    :try_start_3
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 211
    :catchall_1
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1d

    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    .line 212
    :cond_1d
    invoke-virtual {v4, v15}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    goto :goto_f

    :catchall_2
    move-exception v0

    .line 204
    :try_start_4
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 207
    :catchall_3
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :catchall_4
    :goto_e
    move/from16 v12, v20

    move-object/from16 v4, v21

    move-object/from16 v5, v22

    goto/16 :goto_a

    .line 214
    :cond_1e
    :goto_f
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "  "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "  <-  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "  (classes="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->classes:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", empty="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 215
    iget v5, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->empty:I

    const v12, 0x7fffffff

    if-ne v5, v12, :cond_1f

    const-string v5, "?"

    goto :goto_10

    :cond_1f
    iget v5, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->empty:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :goto_10
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->data:[B

    array-length v5, v5

    .line 216
    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->fmt(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 214
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    :try_start_6
    iget-object v4, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    if-eqz v4, :cond_20

    iget-object v4, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_20

    iget-object v0, v0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :catchall_5
    :cond_20
    add-int/lit8 v11, v11, 0x1

    goto :goto_e

    :cond_21
    move-object/from16 v21, v4

    move-object/from16 v22, v5

    move/from16 v20, v12

    .line 225
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 227
    array-length v4, v0

    const/4 v5, 0x0

    :goto_11
    if-ge v5, v4, :cond_27

    aget-object v10, v0, v5

    .line 228
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    .line 229
    invoke-virtual {v11, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_26

    invoke-virtual {v11, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_22

    goto :goto_14

    .line 230
    :cond_22
    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const/4 v14, -0x1

    if-eqz v12, :cond_23

    const/4 v12, 0x0

    goto :goto_12

    :cond_23
    move v12, v14

    :goto_12
    if-gez v12, :cond_24

    .line 233
    :try_start_7
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v12

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v15

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v18

    sub-int v15, v15, v18

    invoke-virtual {v11, v12, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    add-int/lit8 v14, v11, -0x1

    goto :goto_13

    :cond_24
    move v14, v12

    :catchall_6
    :goto_13
    if-ltz v14, :cond_25

    .line 238
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v11

    if-lt v14, v11, :cond_26

    :cond_25
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    :cond_26
    :goto_14
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 241
    :cond_27
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_28
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 242
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_28

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    goto :goto_15

    .line 245
    :cond_29
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 248
    :try_start_8
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v4, Ljava/io/File;

    const-string v5, "report.txt"

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 249
    :try_start_9
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_16

    .line 253
    :cond_2a
    :try_start_a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    goto :goto_18

    :catchall_7
    move-object v2, v0

    goto :goto_17

    :catchall_8
    move-object/from16 v2, v16

    :goto_17
    if-eqz v2, :cond_2b

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    .line 259
    :catchall_9
    :cond_2b
    :goto_18
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    .line 260
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6574\u7406\u5b8c\u6210: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4efd\u53bb\u91cd\u4e3a "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a classes*.dex, \u5220\u9664\u91cd\u590d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4efd"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-lez v7, :cond_2c

    .line 262
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", \u8df3\u8fc7\u975e\u6cd5 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_19

    :cond_2c
    move-object/from16 v5, v22

    :goto_19
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2d
    :goto_1a
    move-object/from16 v16, v2

    return-object v16
.end method

.method private static fmt(I)Ljava/lang/String;
    .locals 5

    const/16 v0, 0x400

    if-ge p0, v0, :cond_0

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " B"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/high16 v0, 0x100000

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    if-ge p0, v0, :cond_1

    int-to-double v3, p0

    div-double/2addr v3, v1

    .line 286
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%.1f KB"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    int-to-double v3, p0

    div-double/2addr v3, v1

    div-double/2addr v3, v1

    .line 287
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%.2f MB"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isDex([B)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 36
    array-length v1, p0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    aget-byte v1, p0, v0

    const/16 v2, 0x64

    if-ne v1, v2, :cond_3

    const/4 v1, 0x1

    aget-byte v2, p0, v1

    const/16 v3, 0x65

    if-ne v2, v3, :cond_3

    const/4 v2, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x78

    if-ne v2, v3, :cond_3

    const/4 v2, 0x3

    aget-byte v2, p0, v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    .line 39
    aget-byte v2, p0, v2

    const/16 v3, 0x30

    if-ne v2, v3, :cond_3

    const/4 v2, 0x7

    aget-byte v2, p0, v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x5

    .line 40
    aget-byte p0, p0, v2

    const/16 v2, 0x33

    if-lt p0, v2, :cond_3

    const/16 v2, 0x39

    if-gt p0, v2, :cond_3

    return v1

    :cond_3
    :goto_0
    return v0
.end method

.method private static le32([BI)I
    .locals 2

    .line 24
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static putInt([BII)V
    .locals 2

    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    .line 29
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 30
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 31
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 32
    aput-byte p2, p0, p1

    return-void
.end method

.method private static read(Ljava/io/File;)[B
    .locals 4

    .line 67
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 69
    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int p0, v1

    new-array v1, p0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p0, :cond_1

    sub-int v3, p0, v2

    .line 72
    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-gez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v2, v3

    goto :goto_0

    .line 79
    :cond_1
    :goto_1
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    return-object v1

    :catchall_1
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 82
    :catchall_2
    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static removedBytes(Ljava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)I"
        }
    .end annotation

    .line 267
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    int-to-long v2, v0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v0

    add-long/2addr v2, v0

    long-to-int v0, v2

    goto :goto_0

    :cond_0
    return v0
.end method

.method private static repair([B)[B
    .locals 5

    .line 272
    array-length v0, p0

    new-array v1, v0, [B

    .line 273
    array-length v2, p0

    const/4 v3, 0x0

    invoke-static {p0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 p0, 0x20

    .line 274
    invoke-static {v1, p0, v0}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->putInt([BII)V

    const/16 v2, 0x24

    const/16 v4, 0x70

    .line 275
    invoke-static {v1, v2, v4}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->putInt([BII)V

    .line 276
    invoke-static {v1, p0}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->sha1([BI)[B

    move-result-object p0

    const/16 v2, 0x14

    const/16 v4, 0xc

    .line 277
    invoke-static {p0, v3, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 278
    new-instance p0, Ljava/util/zip/Adler32;

    invoke-direct {p0}, Ljava/util/zip/Adler32;-><init>()V

    sub-int/2addr v0, v4

    .line 279
    invoke-virtual {p0, v1, v4, v0}, Ljava/util/zip/Adler32;->update([BII)V

    .line 280
    invoke-virtual {p0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v2

    long-to-int p0, v2

    const/16 v0, 0x8

    invoke-static {v1, v0, p0}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->putInt([BII)V

    return-object v1
.end method

.method private static sha1([BI)[B
    .locals 2

    .line 57
    :try_start_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 58
    array-length v1, p0

    sub-int/2addr v1, p1

    invoke-virtual {v0, p0, p1, v1}, Ljava/security/MessageDigest;->update([BII)V

    .line 59
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/16 p0, 0x14

    .line 61
    new-array p0, p0, [B

    return-object p0
.end method

.method private static sha256([BI)Ljava/lang/String;
    .locals 4

    .line 45
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 46
    array-length v1, p0

    sub-int/2addr v1, p1

    invoke-virtual {v0, p0, p1, v1}, Ljava/security/MessageDigest;->update([BII)V

    .line 47
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 48
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-byte v2, p1, v1

    const-string v3, "%02x"

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 51
    :catchall_0
    const-string p0, "?"

    return-object p0
.end method
