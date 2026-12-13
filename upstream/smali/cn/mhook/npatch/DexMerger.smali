.class public final Lcn/mhook/npatch/DexMerger;
.super Ljava/lang/Object;
.source "DexMerger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/DexMerger$Log;
    }
.end annotation


# direct methods
.method static bridge synthetic -$$Nest$smsay(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 241
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 242
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 243
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 244
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/npatch/DexMerger;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 246
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static flushVolume(Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lcn/mhook/npatch/DexMerger$Log;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Lcn/mhook/npatch/DexMerger$Log;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 191
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 192
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "part"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".dex"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 194
    :try_start_0
    new-instance v2, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 195
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ClassDef;

    .line 196
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    goto :goto_0

    .line 198
    :cond_1
    new-instance v3, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {v3, v1}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 199
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 201
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {p4, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    .line 202
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u5df2\u5199\u51fa\u7b2c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u5377\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u7c7b\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p5, v1}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 205
    :catchall_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_2

    .line 206
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u8df3\u8fc7 1 \u4e2a\u65e0\u6cd5\u5199\u51fa\u7684\u7c7b\uff1a"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p5, p0}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V

    return v2

    .line 209
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 210
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {p1, v0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-static/range {v2 .. v7}, Lcn/mhook/npatch/DexMerger;->flushVolume(Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lcn/mhook/npatch/DexMerger$Log;)I

    move-result p0

    .line 211
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    invoke-interface {p1, v1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static/range {v2 .. v7}, Lcn/mhook/npatch/DexMerger;->flushVolume(Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lcn/mhook/npatch/DexMerger$Log;)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    :cond_3
    :goto_1
    return v0
.end method

.method public static merge(Ljava/io/File;Lcn/mhook/npatch/DexMerger$Log;)I
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    const/4 v11, 0x0

    if-eqz v0, :cond_18

    .line 43
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_12

    .line 44
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_17

    .line 45
    array-length v2, v1

    if-nez v2, :cond_1

    goto/16 :goto_11

    .line 47
    :cond_1
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 48
    array-length v2, v1

    move v3, v11

    :goto_0
    const-string v12, ".dex"

    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 49
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 51
    :cond_3
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    return v11

    .line 53
    :cond_4
    new-instance v1, Lcn/mhook/npatch/DexMerger$1;

    invoke-direct {v1}, Lcn/mhook/npatch/DexMerger$1;-><init>()V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 61
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v11}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 62
    new-instance v7, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v7}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 63
    new-instance v5, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v5}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 64
    new-instance v10, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v10}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    move-object v9, v5

    .line 65
    new-instance v5, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v5, v11}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v13, "\u5171 "

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v13, " \u4e2a dex \u5f85\u5904\u7406\uff08\u6d41\u5f0f\u5408\u5e76\uff0c\u5185\u5b58\u53d7\u9650\uff09\uff0c\u5f00\u59cb\u68c0\u6d4b\u53bb\u91cd + \u5408\u5e76..."

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V

    .line 67
    new-instance v13, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/npatch/DexMerger$2;

    invoke-direct/range {v1 .. v10}, Lcn/mhook/npatch/DexMerger$2;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;JLjava/util/concurrent/atomic/AtomicInteger;Lcn/mhook/npatch/DexMerger$Log;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;)V

    move-object v15, v5

    move-object v14, v7

    move-object v5, v9

    move-object v7, v2

    move-wide/from16 v25, v3

    move-object v4, v10

    move-wide/from16 v9, v25

    invoke-direct {v13, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const/4 v1, 0x1

    .line 87
    invoke-virtual {v13, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 88
    invoke-virtual {v13}, Ljava/lang/Thread;->start()V

    .line 90
    new-instance v2, Ljava/io/File;

    const-string v3, "merged_tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 93
    :try_start_0
    invoke-static {v2}, Lcn/mhook/npatch/DexMerger;->deleteRecursive(Ljava/io/File;)V

    .line 94
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v13

    if-nez v13, :cond_5

    .line 95
    const-string/jumbo v0, "\u65e0\u6cd5\u521b\u5efa\u5408\u5e76\u4e34\u65f6\u76ee\u5f55"

    invoke-static {v6, v0}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    .line 180
    invoke-virtual {v7, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v11

    .line 98
    :cond_5
    :try_start_1
    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    .line 101
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    .line 103
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    move/from16 v17, v11

    move/from16 v18, v17

    move/from16 v19, v18

    move/from16 v20, v19

    move-object/from16 v11, v16

    move/from16 v16, v20

    :goto_1
    :try_start_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v21
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    if-eqz v21, :cond_b

    :try_start_3
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/io/File;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    move/from16 v22, v1

    .line 106
    :try_start_4
    invoke-static/range {v21 .. v21}, Lcn/mhook/npatch/DexMerger;->readAll(Ljava/io/File;)[B

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    move-object/from16 v21, v2

    .line 112
    :try_start_5
    array-length v2, v1

    move-object/from16 v23, v3

    const/16 v3, 0x70

    if-lt v2, v3, :cond_a

    aget-byte v2, v1, v17

    const/16 v3, 0x64

    if-ne v2, v3, :cond_a

    aget-byte v2, v1, v22

    const/16 v3, 0x65

    if-ne v2, v3, :cond_a

    const/4 v2, 0x2

    aget-byte v2, v1, v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    const/16 v3, 0x78

    if-eq v2, v3, :cond_6

    goto/16 :goto_7

    .line 118
    :cond_6
    :try_start_6
    new-instance v2, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    .line 119
    invoke-virtual {v2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move/from16 v2, v20

    :goto_2
    :try_start_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/ClassDef;

    move-object/from16 v24, v1

    .line 120
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    add-int/lit8 v19, v19, 0x1

    :goto_3
    move-object/from16 v1, v24

    goto :goto_2

    .line 124
    :cond_7
    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    invoke-static {v3}, Lcn/mhook/npatch/DexMerger;->methodCount(Lorg/jf/dexlib2/iface/ClassDef;)I

    move-result v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move/from16 v3, v22

    :try_start_8
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    add-int/2addr v2, v1

    move/from16 v22, v3

    goto :goto_3

    :catchall_0
    move/from16 v20, v2

    move-object v2, v11

    move-object/from16 v1, v21

    move v11, v3

    goto :goto_5

    :cond_8
    move/from16 v3, v22

    const v1, 0xd6d8

    if-lt v2, v1, :cond_9

    move/from16 v20, v2

    move-object v2, v11

    move-object/from16 v1, v21

    move v11, v3

    move-object/from16 v3, v23

    .line 131
    :try_start_9
    invoke-static/range {v1 .. v6}, Lcn/mhook/npatch/DexMerger;->flushVolume(Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lcn/mhook/npatch/DexMerger$Log;)I

    move-result v21

    add-int v16, v16, v21

    .line 132
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    move/from16 v2, v17

    goto :goto_4

    :cond_9
    move/from16 v20, v2

    move-object v2, v11

    move-object/from16 v1, v21

    move v11, v3

    move-object/from16 v3, v23

    move-object v6, v2

    move/from16 v2, v20

    :goto_4
    move/from16 v20, v2

    move-object v2, v6

    goto :goto_6

    :catchall_1
    move/from16 v20, v2

    :catchall_2
    move-object v2, v11

    move-object/from16 v1, v21

    move/from16 v11, v22

    :goto_5
    move-object/from16 v3, v23

    :catchall_3
    move/from16 v6, v18

    add-int/lit8 v18, v6, 0x1

    .line 138
    :goto_6
    :try_start_a
    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    goto :goto_8

    :cond_a
    :goto_7
    move-object v2, v11

    move/from16 v6, v18

    move-object/from16 v1, v21

    move/from16 v11, v22

    move-object/from16 v3, v23

    add-int/lit8 v18, v6, 0x1

    .line 114
    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    goto :goto_8

    :catchall_4
    move-exception v0

    move-object/from16 v1, v21

    move/from16 v11, v22

    goto/16 :goto_e

    :catchall_5
    move-object v1, v2

    move-object v2, v11

    move/from16 v6, v18

    move/from16 v11, v22

    add-int/lit8 v18, v6, 0x1

    .line 109
    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :goto_8
    move-object v6, v2

    move-object v2, v1

    move v1, v11

    move-object v11, v6

    move-object/from16 v6, p1

    goto/16 :goto_1

    :catchall_6
    move-exception v0

    move v11, v1

    move-object v1, v2

    goto/16 :goto_e

    :cond_b
    move-object v6, v11

    move v11, v1

    move-object v1, v2

    move-object v2, v6

    move/from16 v6, v18

    .line 140
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v8
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    if-nez v8, :cond_c

    move v8, v6

    move-object/from16 v6, p1

    .line 141
    :try_start_b
    invoke-static/range {v1 .. v6}, Lcn/mhook/npatch/DexMerger;->flushVolume(Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lcn/mhook/npatch/DexMerger$Log;)I

    move-result v2

    add-int v16, v16, v2

    .line 142
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_9

    :cond_c
    move v8, v6

    move-object/from16 v6, p1

    :goto_9
    move/from16 v2, v16

    .line 144
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "\u68c0\u6d4b\u5b8c\u6210\uff1a\u626b\u63cf "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v13

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, " \u4e2a dex / \u635f\u574f "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " \u4e2a\uff1b\u7c7b\u53bb\u91cd "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v8, v19

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " \u4e2a\uff0c\u5199\u5165 "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 145
    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " \u4e2a\u7c7b\uff0c\u5206 "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " \u5377"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-lez v2, :cond_d

    .line 146
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "\uff0c\u8df3\u8fc7\u5199\u4e0d\u51fa\u7684\u7c7b "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, " \u4e2a"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_a

    :cond_d
    const-string v2, ""

    :goto_a
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 144
    invoke-static {v6, v2}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V

    .line 147
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 148
    invoke-static {v1}, Lcn/mhook/npatch/DexMerger;->deleteRecursive(Ljava/io/File;)V

    .line 149
    const-string/jumbo v0, "\u5408\u5e76\u5931\u8d25\uff1a\u6ca1\u6709\u4ea7\u51fa"

    invoke-static {v6, v0}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 180
    invoke-virtual {v7, v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v17

    .line 154
    :cond_e
    :try_start_c
    invoke-virtual {v15, v11}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 155
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_10

    .line 158
    array-length v4, v2

    move/from16 v8, v17

    move v13, v8

    :goto_b
    if-ge v8, v4, :cond_11

    aget-object v14, v2, v8

    .line 159
    invoke-virtual {v14}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_f

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_f

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    move-result v14

    if-eqz v14, :cond_f

    add-int/lit8 v13, v13, 0x1

    :cond_f
    add-int/lit8 v8, v8, 0x1

    goto :goto_b

    :cond_10
    move/from16 v13, v17

    .line 163
    :cond_11
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move/from16 v3, v17

    :cond_12
    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 164
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_13

    goto :goto_c

    .line 165
    :cond_13
    new-instance v8, Ljava/io/File;

    if-nez v3, :cond_14

    const-string v14, "classes.dex"

    goto :goto_d

    :cond_14
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "classes"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    add-int/lit8 v15, v3, 0x1

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    :goto_d
    invoke-direct {v8, v0, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 166
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v14

    if-eqz v14, :cond_15

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 167
    :cond_15
    invoke-virtual {v4, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_12

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 169
    :cond_16
    invoke-static {v1}, Lcn/mhook/npatch/DexMerger;->deleteRecursive(Ljava/io/File;)V

    .line 170
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v9

    const-wide/16 v8, 0x3e8

    div-long/2addr v14, v8

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5408\u5e76\u4fee\u590d\u5b8c\u6210\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\u8f93\u5165 dex -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a dex\uff08\u8017\u65f6 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "s\uff0c"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 172
    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\u7c7b\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 171
    invoke-static {v6, v0}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 180
    invoke-virtual {v7, v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v3

    :catchall_7
    move-exception v0

    goto :goto_10

    :catchall_8
    move-exception v0

    :goto_e
    move-object/from16 v6, p1

    goto :goto_10

    :catchall_9
    move-exception v0

    goto :goto_f

    :catchall_a
    move-exception v0

    move/from16 v17, v11

    :goto_f
    move v11, v1

    move-object v1, v2

    .line 175
    :goto_10
    :try_start_d
    const-string v2, "DexMerger"

    const-string v3, "merge failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    invoke-static {v1}, Lcn/mhook/npatch/DexMerger;->deleteRecursive(Ljava/io/File;)V

    .line 177
    const-string v1, "mhook.internal"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string/jumbo v0, "\u5408\u5e76\u5931\u8d25\uff0c\u4efb\u52a1\u5df2\u4e2d\u6b62"

    invoke-static {v6, v0}, Lcn/mhook/npatch/DexMerger;->say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_b

    .line 180
    invoke-virtual {v7, v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v17

    :catchall_b
    move-exception v0

    invoke-virtual {v7, v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 181
    throw v0

    :cond_17
    :goto_11
    move/from16 v17, v11

    return v17

    :cond_18
    :goto_12
    move/from16 v17, v11

    return v17
.end method

.method private static methodCount(Lorg/jf/dexlib2/iface/ClassDef;)I
    .locals 2

    const/4 v0, 0x0

    .line 219
    :try_start_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    :cond_0
    return v0
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 232
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v1, v0, [B

    .line 233
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 p0, 0x0

    :goto_0
    if-ge p0, v0, :cond_0

    sub-int v3, v0, p0

    .line 235
    :try_start_0
    invoke-virtual {v2, v1, p0, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v3, :cond_0

    add-int/2addr p0, v3

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 233
    :try_start_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0

    .line 236
    :cond_0
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object v1
.end method

.method private static say(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V
    .locals 1

    .line 227
    const-string v0, "DexMerger"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_0

    .line 228
    invoke-interface {p0, p1}, Lcn/mhook/npatch/DexMerger$Log;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
