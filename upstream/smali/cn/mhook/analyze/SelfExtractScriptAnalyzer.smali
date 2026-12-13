.class public Lcn/mhook/analyze/SelfExtractScriptAnalyzer;
.super Ljava/lang/Object;
.source "SelfExtractScriptAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;,
        Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;
    }
.end annotation


# static fields
.field private static final MAX_DEPTH:I = 0x6

.field private static final MAX_OUTPUT:J = 0x25800000L

.field private static final SCAN_LIMIT:I = 0x3000000


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static analyze(Ljava/io/File;Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    new-instance v5, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;

    invoke-direct {v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;-><init>()V

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    new-instance v1, Ljava/io/File;

    const-string v0, "extracted"

    invoke-direct {v1, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 60
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->deleteRecursive(Ljava/io/File;)V

    .line 61
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 62
    iput-object v1, v5, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->exportDir:Ljava/io/File;

    .line 64
    const-string/jumbo p1, "\u6587\u4ef6\uff1a"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\u5927\u5c0f\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x1000

    .line 68
    invoke-static {p0, p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readHead(Ljava/io/File;I)[B

    move-result-object p1

    .line 69
    invoke-static {p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->kindOf([B)Ljava/lang/String;

    move-result-object v6

    .line 71
    invoke-static {p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isShellScript([B)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 73
    const-string/jumbo p1, "\u3010\u5916\u5c42\u3011shell \u811a\u672c\uff08\u81ea\u89e3\u538b\u52a0\u8f7d\u5668\uff09\n"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    move-object v0, p0

    move-object v3, p2

    .line 74
    invoke-static/range {v0 .. v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->analyzeScript(Ljava/io/File;Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;ILcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;)V

    goto :goto_0

    :cond_1
    move-object v0, p0

    move-object v3, p2

    const/4 v4, 0x0

    .line 77
    invoke-static/range {v0 .. v6}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->analyzeBinary(Ljava/io/File;Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;ILcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;Ljava/lang/String;)V

    .line 80
    :goto_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v5, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->report:Ljava/lang/String;

    return-object v5
.end method

.method private static analyzeBinary(Ljava/io/File;Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;ILcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x40

    .line 239
    invoke-static {p0, v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readHead(Ljava/io/File;I)[B

    move-result-object v1

    .line 240
    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isElf([B)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 241
    invoke-static {p0, p2, p3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->analyzeElf(Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)V

    return-void

    .line 242
    :cond_0
    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isShellScript([B)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 243
    const-string p6, "  \uff08\u5185\u5c42\u4ecd\u662f\u811a\u672c\uff0c\u7ee7\u7eed\u89e3\u6790\uff09\n"

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    invoke-static/range {p0 .. p5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->analyzeScript(Ljava/io/File;Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;ILcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;)V

    return-void

    :cond_1
    move-object v2, p1

    move-object v3, p2

    move v4, p4

    move-object v5, p5

    .line 246
    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isZip([B)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 247
    const-string p1, "  ZIP \u5bb9\u5668\uff1a\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    invoke-static {p0, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->listZip(Ljava/io/File;Ljava/lang/StringBuilder;)V

    return-void

    .line 249
    :cond_2
    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isCompressed([B)Z

    move-result p1

    const-string/jumbo v6, "\uff09\n"

    if-eqz p1, :cond_5

    const/4 p1, 0x6

    if-lt v4, p1, :cond_3

    .line 250
    const-string p0, "  \u26a0 \u5d4c\u5957\u5c42\u6570\u8d85\u9650\uff0c\u505c\u6b62\n"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 251
    :cond_3
    new-instance p4, Ljava/io/File;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "layer"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "_decompressed.bin"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    .line 252
    invoke-virtual {p6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p5

    move-object v7, p5

    move-object p5, p3

    move-object p3, v7

    invoke-static/range {p0 .. p5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->decompressToFile(Ljava/io/File;JLjava/lang/String;Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Z

    move-result p0

    move-object p3, p5

    if-eqz p0, :cond_4

    .line 253
    const-string p0, "  \u89e3\u51fa\u5d4c\u5957\u8f7d\u8377\uff1a"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p1, "\uff08"

    .line 254
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p4}, Ljava/io/File;->length()J

    move-result-wide p1

    invoke-static {p1, p2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    iput-object p4, v5, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->innerPayload:Ljava/io/File;

    .line 256
    invoke-static {p4, v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readHead(Ljava/io/File;I)[B

    move-result-object p0

    add-int/lit8 p1, v4, 0x1

    .line 257
    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->kindOf([B)Ljava/lang/String;

    move-result-object p6

    move-object p0, p4

    move-object p2, v3

    move-object p5, v5

    move p4, p1

    move-object p1, v2

    invoke-static/range {p0 .. p6}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->analyzeBinary(Ljava/io/File;Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;ILcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;Ljava/lang/String;)V

    return-void

    :cond_4
    move-object p2, v3

    .line 259
    const-string p0, "  \u26a0 \u5d4c\u5957\u89e3\u538b\u5931\u8d25\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_5
    move-object p2, v3

    .line 261
    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isDex([B)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 262
    invoke-static {p0, p2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->analyzeDex(Ljava/io/File;Ljava/lang/StringBuilder;)V

    return-void

    .line 264
    :cond_6
    const-string p0, "  \u672a\u8bc6\u522b\u7684\u4e8c\u8fdb\u5236\u683c\u5f0f\uff08\u9b54\u6570 "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->hex([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private static analyzeDex(Ljava/io/File;Ljava/lang/StringBuilder;)V
    .locals 6

    const/16 v0, 0x70

    .line 805
    :try_start_0
    invoke-static {p0, v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readHead(Ljava/io/File;I)[B

    move-result-object p0

    const/16 v0, 0x20

    const/4 v1, 0x1

    const/4 v2, 0x4

    .line 806
    invoke-static {p0, v0, v2, v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v3

    const/16 v0, 0x60

    .line 807
    invoke-static {p0, v0, v2, v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v0

    .line 808
    const-string v5, "  DEX \u7248\u672c "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget-byte v2, p0, v2

    int-to-char v2, v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v2, 0x5

    aget-byte v2, p0, v2

    int-to-char v2, v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v2, 0x6

    aget-byte p0, p0, v2

    int-to-char p0, p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "  \u7c7b\u6570 "

    .line 809
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "  \u6587\u4ef6 "

    .line 810
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v3, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static analyzeElf(Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)V
    .locals 39

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 271
    const-string v0, " / "

    const/16 v4, 0x40

    :try_start_0
    invoke-static {v1, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readHead(Ljava/io/File;I)[B

    move-result-object v4

    const/4 v6, 0x4

    .line 272
    aget-byte v7, v4, v6

    and-int/lit16 v7, v7, 0xff

    const/4 v8, 0x5

    .line 273
    aget-byte v8, v4, v8

    and-int/lit16 v8, v8, 0xff

    const/4 v10, 0x1

    const/4 v11, 0x2

    if-ne v7, v11, :cond_0

    move/from16 v17, v10

    goto :goto_0

    :cond_0
    const/16 v17, 0x0

    :goto_0
    if-ne v8, v10, :cond_1

    move v7, v10

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    :goto_1
    const/16 v8, 0x10

    .line 277
    invoke-static {v4, v8, v11, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v12

    const/16 v8, 0x12

    .line 278
    invoke-static {v4, v8, v11, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v14

    const/16 v8, 0x18

    const/16 v16, 0x0

    const/16 v9, 0x8

    if-eqz v17, :cond_2

    .line 279
    invoke-static {v4, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v18

    goto :goto_2

    :cond_2
    invoke-static {v4, v8, v6, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v18

    :goto_2
    const/16 v8, 0x20

    if-eqz v17, :cond_3

    .line 280
    invoke-static {v4, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v20

    move-wide/from16 v23, v20

    goto :goto_3

    :cond_3
    const/16 v10, 0x1c

    invoke-static {v4, v10, v6, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v21

    move-wide/from16 v23, v21

    :goto_3
    if-eqz v17, :cond_4

    const/16 v10, 0x28

    .line 281
    invoke-static {v4, v10, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v21

    goto :goto_4

    :cond_4
    invoke-static {v4, v8, v6, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v21

    :goto_4
    move-wide/from16 v25, v21

    if-eqz v17, :cond_5

    const/16 v10, 0x36

    goto :goto_5

    :cond_5
    const/16 v10, 0x2a

    :goto_5
    move/from16 v22, v8

    .line 282
    invoke-static {v4, v10, v11, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v8

    long-to-int v8, v8

    if-eqz v17, :cond_6

    const/16 v9, 0x38

    goto :goto_6

    :cond_6
    const/16 v9, 0x2c

    .line 283
    :goto_6
    invoke-static {v4, v9, v11, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v9

    long-to-int v9, v9

    if-eqz v17, :cond_7

    const/16 v10, 0x3a

    goto :goto_7

    :cond_7
    const/16 v10, 0x2e

    .line 284
    :goto_7
    invoke-static {v4, v10, v11, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v5

    long-to-int v5, v5

    if-eqz v17, :cond_8

    const/16 v6, 0x3c

    goto :goto_8

    :cond_8
    const/16 v6, 0x30

    :goto_8
    move v10, v5

    .line 285
    invoke-static {v4, v6, v11, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v5

    long-to-int v5, v5

    if-eqz v17, :cond_9

    const/16 v6, 0x3e

    goto :goto_9

    :cond_9
    const/16 v6, 0x32

    :goto_9
    move/from16 v27, v10

    .line 286
    invoke-static {v4, v6, v11, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v10

    long-to-int v4, v10

    .line 288
    const-string v6, "  \u67b6\u6784   : "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v17, :cond_a

    const-string v10, "64 \u4f4d"

    goto :goto_a

    :cond_a
    const-string v10, "32 \u4f4d"

    :goto_a
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 289
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v7, :cond_b

    const-string/jumbo v10, "\u5c0f\u7aef"

    goto :goto_b

    :cond_b
    const-string/jumbo v10, "\u5927\u7aef"

    :goto_b
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 290
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v14, v15}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->machine(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 291
    const-string v0, "  \u7c7b\u578b   : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v12, v13}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->elfType(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "  \u5165\u53e3 0x"

    .line 292
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 297
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 298
    new-instance v12, Ljava/io/RandomAccessFile;

    const-string v6, "r"

    invoke-direct {v12, v1, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v6, 0x1

    .line 300
    :try_start_1
    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    mul-int/2addr v10, v6

    new-array v6, v10, [B

    move-wide/from16 v10, v23

    .line 301
    invoke-virtual {v12, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 302
    invoke-virtual {v12, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    const-wide/16 v13, -0x1

    move-object/from16 v20, v0

    move/from16 v15, v16

    const-wide/16 v0, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v18, 0x0

    :goto_c
    if-ge v15, v9, :cond_11

    move/from16 v23, v8

    mul-int v8, v15, v23

    move/from16 v24, v9

    const/4 v9, 0x4

    .line 305
    invoke-static {v6, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v28

    move/from16 v30, v8

    add-int/lit8 v8, v30, 0x4

    .line 306
    invoke-static {v6, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    if-eqz v17, :cond_c

    add-int/lit8 v8, v30, 0x8

    const/16 v9, 0x8

    .line 307
    invoke-static {v6, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v31

    goto :goto_d

    :cond_c
    invoke-static {v6, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v31

    :goto_d
    if-eqz v17, :cond_d

    add-int/lit8 v8, v30, 0x10

    const/16 v9, 0x8

    .line 308
    invoke-static {v6, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v33

    goto :goto_e

    :cond_d
    add-int/lit8 v8, v30, 0x8

    const/4 v9, 0x4

    invoke-static {v6, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v33

    :goto_e
    if-eqz v17, :cond_e

    add-int/lit8 v8, v30, 0x20

    const/16 v9, 0x8

    .line 309
    invoke-static {v6, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v35

    goto :goto_f

    :cond_e
    add-int/lit8 v8, v30, 0x10

    const/4 v9, 0x4

    invoke-static {v6, v8, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v35

    :goto_f
    const-wide/16 v8, 0x3

    cmp-long v8, v28, v8

    if-nez v8, :cond_f

    move-wide/from16 v13, v31

    move-wide/from16 v10, v35

    goto :goto_10

    :cond_f
    const-wide/16 v8, 0x1

    cmp-long v8, v28, v8

    if-nez v8, :cond_10

    add-long v8, v33, v35

    .line 314
    invoke-static {v0, v1, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :cond_10
    :goto_10
    add-int/lit8 v15, v15, 0x1

    move/from16 v8, v23

    move/from16 v9, v24

    goto :goto_c

    :cond_11
    cmp-long v0, v13, v18

    if-lez v0, :cond_12

    cmp-long v0, v10, v18

    if-lez v0, :cond_12

    const-wide/16 v0, 0x200

    cmp-long v0, v10, v0

    if-gez v0, :cond_12

    long-to-int v0, v10

    .line 318
    new-array v0, v0, [B

    .line 319
    invoke-virtual {v12, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 320
    invoke-virtual {v12, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 321
    new-instance v1, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v0, "\u0000"

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v16

    .line 322
    const-string v1, "  \u89e3\u91ca\u5668 : "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 326
    :cond_12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-wide/from16 v13, v25

    cmp-long v1, v13, v18

    if-lez v1, :cond_1d

    if-lez v5, :cond_1d

    if-lez v27, :cond_1d

    mul-int v1, v5, v27

    .line 328
    new-array v1, v1, [B

    .line 329
    invoke-virtual {v12, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 330
    invoke-virtual {v12, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    if-ge v4, v5, :cond_15

    mul-int v4, v4, v27

    if-eqz v17, :cond_13

    add-int/lit8 v6, v4, 0x18

    const/16 v9, 0x8

    .line 335
    invoke-static {v1, v6, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v10

    goto :goto_11

    :cond_13
    add-int/lit8 v6, v4, 0x10

    const/4 v9, 0x4

    invoke-static {v1, v6, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v10

    :goto_11
    if-eqz v17, :cond_14

    add-int/lit8 v4, v4, 0x20

    const/16 v9, 0x8

    .line 336
    invoke-static {v1, v4, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v22

    goto :goto_12

    :cond_14
    add-int/lit8 v4, v4, 0x14

    const/4 v9, 0x4

    invoke-static {v1, v4, v9, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v22

    :goto_12
    move-wide/from16 v8, v22

    goto :goto_13

    :cond_15
    move-wide/from16 v8, v18

    move-wide v10, v8

    :goto_13
    move-wide/from16 v22, v13

    const-wide/32 v13, 0x100000

    .line 338
    invoke-static {v8, v9, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v4, v8

    new-array v6, v4, [B

    cmp-long v8, v10, v18

    if-lez v8, :cond_16

    if-lez v4, :cond_16

    .line 340
    invoke-virtual {v12, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 341
    invoke-virtual {v12, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    :cond_16
    move/from16 v9, v16

    move-wide/from16 v10, v18

    move-wide v15, v10

    :goto_14
    if-ge v9, v5, :cond_1c

    mul-int v4, v9, v27

    move-wide/from16 v24, v13

    const/4 v8, 0x4

    .line 345
    invoke-static {v1, v4, v8, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v13

    if-eqz v17, :cond_17

    add-int/lit8 v4, v4, 0x20

    const/16 v8, 0x8

    .line 346
    invoke-static {v1, v4, v8, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v28

    const/4 v8, 0x4

    goto :goto_15

    :cond_17
    const/16 v8, 0x8

    add-int/lit8 v4, v4, 0x14

    const/4 v8, 0x4

    invoke-static {v1, v4, v8, v7}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v28

    :goto_15
    long-to-int v4, v13

    .line 347
    invoke-static {v6, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->cstr([BI)Ljava/lang/String;

    move-result-object v4

    .line 348
    const-string v13, ".rodata"

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_18

    move-wide/from16 v10, v28

    goto :goto_16

    .line 349
    :cond_18
    const-string v13, ".text"

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_19

    move-wide/from16 v18, v28

    goto :goto_16

    .line 350
    :cond_19
    const-string v13, ".bss"

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1a

    move-wide/from16 v15, v28

    :cond_1a
    :goto_16
    cmp-long v13, v28, v24

    if-lez v13, :cond_1b

    .line 351
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_1b

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, "="

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v28 .. v29}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1b
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v13, v24

    goto :goto_14

    :cond_1c
    move-wide/from16 v37, v18

    move-wide/from16 v18, v10

    move-wide/from16 v10, v37

    goto :goto_17

    :cond_1d
    move-wide/from16 v22, v13

    move-wide/from16 v10, v18

    move-wide v15, v10

    .line 354
    :goto_17
    const-string v0, "  \u8282\u5927\u5c0f : .text="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v10, v11}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   .rodata="

    .line 355
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {v18 .. v19}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   .bss="

    .line 356
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {v15 .. v16}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-wide/16 v0, 0x4

    mul-long/2addr v10, v0

    cmp-long v0, v18, v10

    if-lez v0, :cond_1e

    const-wide/32 v0, 0x400000

    cmp-long v0, v18, v0

    if-lez v0, :cond_1e

    .line 358
    const-string v0, "  \u26a0 .rodata \u8fdc\u5927\u4e8e .text\uff1a\u6570\u636e/\u8d44\u6e90\u5360\u4e3b\u4f53\uff0c\u53ef\u80fd\u5185\u5d4c\u8d44\u6e90\u6216\u4e8c\u7ea7\u8f7d\u8377\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1e
    move v15, v5

    move/from16 v18, v7

    move-wide/from16 v13, v22

    move/from16 v16, v27

    .line 361
    invoke-static/range {v12 .. v18}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readNeeded(Ljava/io/RandomAccessFile;JIIZZ)Ljava/util/List;

    move-result-object v0

    move-object/from16 v1, v20

    .line 362
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 363
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1f

    .line 364
    const-string v4, "  \u4f9d\u8d56   : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-static {v0, v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 367
    :cond_1f
    :try_start_2
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V

    move-object/from16 v4, p0

    .line 371
    invoke-static {v4, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->capabilityScan(Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Ljava/util/List;

    move-result-object v0

    .line 372
    const-string v5, "  \u80fd\u529b\u6307\u7eb9\uff1a\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_20

    const-string v5, "    \uff08\u672a\u547d\u4e2d\u5df2\u77e5\u7279\u5f81\uff09\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    :cond_20
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-string v6, "    - "

    if-eqz v5, :cond_21

    :try_start_3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_18

    .line 377
    :cond_21
    invoke-static {v4, v1, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->integrityScan(Ljava/io/File;Ljava/util/List;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Ljava/util/List;

    move-result-object v0

    .line 378
    const-string v1, "  \u5b8c\u6574\u6027\u6821\u9a8c\uff1a\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 380
    const-string v0, "    \uff08\u672a\u53d1\u73b0\u660e\u663e\u6821\u9a8c\u7ebf\u7d22\uff09\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1a

    .line 382
    :cond_22
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v5, "    "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_19

    .line 387
    :cond_23
    :goto_1a
    :try_start_4
    invoke-static {v4}, Lcn/mhook/analyze/NativeGuardScanner;->scan(Ljava/io/File;)Lcn/mhook/analyze/NativeGuardScanner$Result;

    move-result-object v0

    .line 388
    iget-object v1, v0, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    if-eqz v1, :cond_24

    iget-object v1, v0, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_24

    .line 389
    const-string v1, "  \u68c0\u6d4b\u70b9\u626b\u63cf\uff1a\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1b

    :catchall_0
    move-exception v0

    .line 392
    :try_start_5
    const-string v1, "  \u68c0\u6d4b\u70b9\u626b\u63cf\u5f02\u5e38\uff1a"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 396
    :cond_24
    :goto_1b
    invoke-static {v4, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->embeddedScan(Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Ljava/util/List;

    move-result-object v0

    .line 397
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_25

    .line 398
    const-string v1, "  \u5185\u5d4c\u8f7d\u8377\uff1a\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1c

    :cond_25
    const/16 v6, 0xa

    .line 401
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1d

    :catchall_1
    move-exception v0

    .line 367
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V

    .line 368
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    .line 403
    const-string v1, "  \u26a0 ELF \u89e3\u6790\u5f02\u5e38\uff1a"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1d
    return-void
.end method

.method private static analyzeScript(Ljava/io/File;Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;ILcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v6, p2

    move/from16 v7, p4

    const/16 v1, 0x2000

    .line 88
    invoke-static {p0, v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readHead(Ljava/io/File;I)[B

    move-result-object v1

    .line 89
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 91
    const-string v1, "\n"

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 92
    array-length v2, v1

    const/4 v4, 0x0

    if-lez v2, :cond_0

    aget-object v2, v1, v4

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, ""

    .line 93
    :goto_0
    const-string v5, "  shebang : "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v8, 0xa

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 98
    array-length v2, v1

    const/4 v5, 0x0

    move-object v9, v5

    :goto_1
    if-ge v4, v2, :cond_9

    aget-object v10, v1, v4

    .line 99
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 100
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8

    const-string v11, "#!"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    goto :goto_3

    .line 102
    :cond_1
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v12, 0x190

    if-le v11, v12, :cond_2

    goto :goto_3

    .line 103
    :cond_2
    const-string/jumbo v11, "tail"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_6

    const-string v11, "-n"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_6

    const/16 v12, 0x2b

    .line 104
    invoke-virtual {v10, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-gez v13, :cond_3

    .line 105
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v12, v11}, Ljava/lang/String;->indexOf(II)I

    move-result v13

    :cond_3
    if-gez v13, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v13, v13, 0x1

    move v11, v13

    .line 112
    :goto_2
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v11, v12, :cond_5

    invoke-virtual {v10, v11}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isDigit(C)Z

    move-result v12

    if-eqz v12, :cond_5

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_5
    if-le v11, v13, :cond_6

    .line 113
    invoke-virtual {v10, v13, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 115
    :cond_6
    invoke-static {v10}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->detectDecompressor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_7

    if-nez v5, :cond_7

    move-object v9, v10

    move-object v5, v11

    :cond_7
    if-lez v3, :cond_8

    if-eqz v5, :cond_8

    goto :goto_4

    :cond_8
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_9
    :goto_4
    if-gtz v3, :cond_a

    .line 120
    const-string v0, "  \u672a\u53d1\u73b0 `tail -n +N` \u8f7d\u8377\u5b9a\u4f4d\u8bed\u53e5\uff0c\u6309\u666e\u901a\u811a\u672c\u5904\u7406\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 123
    :cond_a
    const-string v1, "  \u8f7d\u8377\u5b9a\u4f4d\uff1atail -n +"

    if-nez v5, :cond_b

    .line 124
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff08\u672a\u8bc6\u522b\u89e3\u538b\u547d\u4ee4\uff09\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    const-string/jumbo v5, "unknown"

    goto :goto_5

    .line 127
    :cond_b
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 128
    const-string v1, "  \u89e3\u538b\u547d\u4ee4\uff1a"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_5
    if-eqz v9, :cond_c

    .line 130
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_c

    .line 131
    const-string v1, "  \u88c5\u8f7d\u8bed\u53e5\uff1a"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 134
    :cond_c
    invoke-static {p0, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->offsetOfLine(Ljava/io/File;I)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gez v3, :cond_d

    .line 136
    const-string v0, "  \u26a0 \u8f7d\u8377\u8d77\u59cb\u504f\u79fb\u8ba1\u7b97\u5931\u8d25\uff08\u811a\u672c\u884c\u6570\u4e0d\u8db3\uff09\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 139
    :cond_d
    const-string v3, "  \u8f7d\u8377\u504f\u79fb\uff1a0x"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v3, 0x8

    .line 140
    invoke-static {p0, v1, v2, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readAt(Ljava/io/File;JI)[B

    move-result-object v3

    .line 141
    const-string v4, "  \u8f7d\u8377\u9b54\u6570\uff1a"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->hex([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, "  ("

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->kindOf([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    new-instance v4, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "layer"

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, "_payload.bin"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, p0

    move-object v3, v5

    move-object/from16 v5, p3

    .line 145
    invoke-static/range {v0 .. v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->decompressToFile(Ljava/io/File;JLjava/lang/String;Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 147
    const-string v0, "  \u26a0 \u672a\u80fd\u89e3\u51fa\u8f7d\u8377\uff08\u683c\u5f0f\uff1a"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff09\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    const-string/jumbo v0, "xz"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "bzip2"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string/jumbo v0, "zstd"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "lzma"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_6

    :cond_e
    return-void

    .line 149
    :cond_f
    :goto_6
    const-string v0, "  \uff08mHook \u5185\u7f6e\u89e3\u7801\u5668\u4e0d\u542b "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff1b\u53ef\u7528\u5916\u90e8\u5de5\u5177\u89e3\u538b\uff0c\u6216\u7528\u5185\u7f6e gzip/deflate \u8303\u56f4\uff09\n"

    .line 150
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 154
    :cond_10
    const-string v0, "  \u5df2\u8fd8\u539f\u5185\u5c42\u8f7d\u8377\uff1a"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff08"

    .line 155
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff09\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p5

    .line 156
    iput-object v4, v5, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->innerPayload:Ljava/io/File;

    const/16 v0, 0x1000

    .line 159
    invoke-static {v4, v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readHead(Ljava/io/File;I)[B

    move-result-object v0

    .line 160
    invoke-static {v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->kindOf([B)Ljava/lang/String;

    move-result-object v0

    .line 161
    const-string/jumbo v1, "\u3010\u5185\u5c42\u3011"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v7, 0x1

    move-object/from16 v3, p3

    move-object v2, v6

    move-object v6, v0

    move-object v0, v4

    move v4, v1

    move-object v1, p1

    .line 162
    invoke-static/range {v0 .. v6}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->analyzeBinary(Ljava/io/File;Ljava/io/File;Ljava/lang/StringBuilder;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;ILcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;Ljava/lang/String;)V

    return-void
.end method

.method private static capabilityScan(Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x5

    .line 449
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "eglCreateContext"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "glCreateProgram"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "glDrawElements"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "eglSwapBuffers"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "glShaderSource"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string/jumbo v2, "\u539f\u751f GLES \u81ea\u7ed8 UI\uff08\u60ac\u6d6e/\u53e0\u52a0\u7ed8\u5236\uff09"

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/String;

    const-string v8, "SurfaceComposerClient"

    aput-object v8, v2, v3

    const-string v8, "getPhysicalDisplayToken"

    aput-object v8, v2, v4

    const-string v8, "getInternalDisplayToken"

    aput-object v8, v2, v5

    const-string v8, "screencap"

    aput-object v8, v2, v6

    const-string v8, "SurfaceFlinger"

    aput-object v8, v2, v7

    const-string/jumbo v8, "\u8bfb\u5c4f/\u622a\u5c4f\uff08SurfaceComposer\uff09"

    filled-new-array {v8, v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v8, 0x6

    new-array v9, v8, [Ljava/lang/String;

    const-string v10, "gethostbyname"

    aput-object v10, v9, v3

    const-string v10, "getaddrinfo"

    aput-object v10, v9, v4

    const-string v10, "sendto"

    aput-object v10, v9, v5

    const-string v10, "recvfrom"

    aput-object v10, v9, v6

    const-string v10, "connect"

    aput-object v10, v9, v7

    const-string/jumbo v10, "socket"

    aput-object v10, v9, v0

    const-string/jumbo v10, "\u7f51\u7edc\u901a\u4fe1"

    filled-new-array {v10, v9}, [Ljava/lang/Object;

    move-result-object v9

    new-array v10, v8, [Ljava/lang/String;

    const-string v11, "dlopen"

    aput-object v11, v10, v3

    const-string v11, "dlsym"

    aput-object v11, v10, v4

    const-string v11, "execvp"

    aput-object v11, v10, v5

    const-string v11, "popen"

    aput-object v11, v10, v6

    const-string/jumbo v11, "system("

    aput-object v11, v10, v7

    const-string v11, "fork("

    aput-object v11, v10, v0

    const-string/jumbo v11, "\u52a8\u6001\u52a0\u8f7d/\u6267\u884c"

    filled-new-array {v11, v10}, [Ljava/lang/Object;

    move-result-object v10

    new-array v11, v7, [Ljava/lang/String;

    const-string v12, "JNI_OnLoad"

    aput-object v12, v11, v3

    const-string v12, "JNIEnv"

    aput-object v12, v11, v4

    const-string v12, "libart.so"

    aput-object v12, v11, v5

    const-string v12, "dalvik"

    aput-object v12, v11, v6

    const-string v12, "JNI / Android \u8fd0\u884c\u65f6"

    filled-new-array {v12, v11}, [Ljava/lang/Object;

    move-result-object v11

    const/4 v12, 0x7

    new-array v13, v12, [Ljava/lang/String;

    const-string v14, "ptrace"

    aput-object v14, v13, v3

    const-string v14, "frida"

    aput-object v14, v13, v4

    const-string v14, "gum-js"

    aput-object v14, v13, v5

    const-string/jumbo v14, "xposed"

    aput-object v14, v13, v6

    const-string/jumbo v14, "substrate"

    aput-object v14, v13, v7

    const-string v14, "libdobby"

    aput-object v14, v13, v0

    const-string v14, "inline hook"

    aput-object v14, v13, v8

    const-string/jumbo v14, "\u53cd\u8c03\u8bd5/\u6ce8\u5165\u75d5\u8ff9"

    filled-new-array {v14, v13}, [Ljava/lang/Object;

    move-result-object v13

    new-array v14, v7, [Ljava/lang/String;

    const-string v15, "AccessibilityService"

    aput-object v15, v14, v3

    const-string v15, "input tap"

    aput-object v15, v14, v4

    const-string v15, "dispatchTouchEvent"

    aput-object v15, v14, v5

    const-string v15, "injectInputEvent"

    aput-object v15, v14, v6

    const-string/jumbo v15, "\u65e0\u969c\u788d/\u8f93\u5165\u6ce8\u5165"

    filled-new-array {v15, v14}, [Ljava/lang/Object;

    move-result-object v14

    new-array v15, v12, [[Ljava/lang/Object;

    aput-object v1, v15, v3

    aput-object v2, v15, v4

    aput-object v9, v15, v5

    aput-object v10, v15, v6

    aput-object v11, v15, v7

    aput-object v13, v15, v0

    aput-object v14, v15, v8

    .line 458
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/high16 v2, 0x3000000

    move-object/from16 v9, p0

    .line 459
    invoke-static {v9, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readChunkSmart(Ljava/io/File;I)[B

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    :cond_0
    move v9, v3

    .line 461
    :goto_0
    const-string/jumbo v10, "\uff09"

    const-string v11, ", "

    if-ge v9, v12, :cond_4

    aget-object v13, v15, v9

    .line 462
    aget-object v14, v13, v3

    check-cast v14, Ljava/lang/String;

    .line 463
    aget-object v13, v13, v4

    check-cast v13, [Ljava/lang/String;

    move/from16 p1, v0

    .line 464
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move/from16 v16, v3

    .line 465
    array-length v3, v13

    move/from16 v17, v4

    move/from16 v4, v16

    :goto_1
    if-ge v4, v3, :cond_2

    move/from16 v18, v5

    aget-object v5, v13, v4

    move/from16 v19, v6

    .line 466
    sget-object v6, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-static {v2, v6}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result v6

    if-ltz v6, :cond_1

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    move/from16 v5, v18

    move/from16 v6, v19

    goto :goto_1

    :cond_2
    move/from16 v18, v5

    move/from16 v19, v6

    .line 468
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "\uff08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0, v11}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v9, v9, 0x1

    move/from16 v0, p1

    move/from16 v3, v16

    move/from16 v4, v17

    move/from16 v5, v18

    move/from16 v6, v19

    goto :goto_0

    :cond_4
    move/from16 p1, v0

    move/from16 v16, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move/from16 v19, v6

    .line 471
    new-array v0, v8, [Ljava/lang/String;

    const-string v3, "https://"

    aput-object v3, v0, v16

    const-string v3, "http://"

    aput-object v3, v0, v17

    const-string v3, "/data/adb/"

    aput-object v3, v0, v18

    const-string v3, "/sdcard/"

    aput-object v3, v0, v19

    const-string/jumbo v3, "t.me/"

    aput-object v3, v0, v7

    const-string/jumbo v3, "telegram"

    aput-object v3, v0, p1

    .line 472
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move/from16 v4, v16

    :goto_2
    if-ge v4, v8, :cond_6

    .line 473
    aget-object v5, v0, v4

    sget-object v6, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-static {v2, v6}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result v6

    if-ltz v6, :cond_5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 474
    :cond_6
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5916\u8054/\u8def\u5f84\u7279\u5f81\uff08"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v11}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_3
    return-object v1
.end method

.method private static checkDigest([BLjava/lang/String;[BLjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 591
    invoke-static {p0, p2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result v0

    .line 592
    const-string/jumbo v1, "\u26a0 "

    if-ltz v0, :cond_0

    .line 593
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "(\u81ea\u8eab) \u6458\u8981\u4ee5\u539f\u59cb\u5b57\u8282\u5185\u5d4c @0x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u2192 \u5f3a\u70c8\u63d0\u793a\u81ea\u6821\u9a8c"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 597
    :cond_0
    invoke-static {p2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->toHex([B)Ljava/lang/String;

    move-result-object p2

    .line 598
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result v0

    if-ltz v0, :cond_1

    .line 599
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "(\u81ea\u8eab) \u6458\u8981\u4ee5\u5c0f\u5199 hex \u5b57\u7b26\u4e32\u5185\u5d4c \u2192 \u63d0\u793a\u81ea\u6821\u9a8c"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 602
    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-static {p0, p2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result p0

    if-ltz p0, :cond_2

    .line 603
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "(\u81ea\u8eab) \u6458\u8981\u4ee5\u5927\u5199 hex \u5b57\u7b26\u4e32\u5185\u5d4c \u2192 \u63d0\u793a\u81ea\u6821\u9a8c"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method private static containsHex([BLjava/lang/String;)Z
    .locals 1

    .line 608
    invoke-static {p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->hexToBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 609
    array-length v0, p1

    if-lez v0, :cond_0

    invoke-static {p0, p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/File;)Z
    .locals 8

    const/4 v0, 0x0

    .line 742
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 743
    :try_start_1
    new-array p1, p1, [B

    const-wide/16 v2, 0x0

    move-wide v4, v2

    .line 746
    :cond_0
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    .line 747
    invoke-virtual {v1, p1, v0, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v6, v6

    add-long/2addr v4, v6

    const-wide/32 v6, 0x25800000

    cmp-long v6, v4, v6

    if-lez v6, :cond_0

    :cond_1
    cmp-long p0, v4, v2

    if-lez p0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    move p0, v0

    .line 752
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return p0

    :catchall_0
    move-exception p0

    .line 742
    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return v0
.end method

.method private static copyLimited(Ljava/io/InputStream;Ljava/io/File;J)Z
    .locals 8

    const/4 v0, 0x0

    .line 758
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 759
    :try_start_1
    new-array p1, p1, [B

    const-wide/16 v2, 0x0

    move-wide v4, v2

    .line 762
    :cond_0
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    .line 763
    invoke-virtual {v1, p1, v0, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v6, v6

    add-long/2addr v4, v6

    cmp-long v6, v4, p2

    if-lez v6, :cond_0

    :cond_1
    cmp-long p0, v4, v2

    if-lez p0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    move p0, v0

    .line 768
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return p0

    :catchall_0
    move-exception p0

    .line 758
    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return v0
.end method

.method private static cstr([BI)Ljava/lang/String;
    .locals 3

    if-ltz p1, :cond_2

    .line 888
    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_1

    :cond_0
    move v0, p1

    .line 890
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget-byte v1, p0, v0

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 891
    :cond_1
    new-instance v1, Ljava/lang/String;

    sub-int/2addr v0, p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, p1, v0, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1

    .line 888
    :cond_2
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static decompressToFile(Ljava/io/File;JLjava/lang/String;Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Z
    .locals 6

    if-nez p3, :cond_0

    .line 168
    const-string p3, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p3

    :goto_0
    const/4 v0, 0x0

    .line 170
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 171
    :try_start_1
    invoke-static {v1, p1, p2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->skipFully(Ljava/io/InputStream;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    .line 172
    :try_start_2
    new-instance p0, Ljava/io/BufferedInputStream;

    const/high16 p1, 0x10000

    invoke-direct {p0, v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 174
    const-string p1, "gzip"

    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "gunzip"

    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto/16 :goto_6

    .line 177
    :cond_1
    const-string/jumbo p1, "zip"

    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_5

    .line 178
    new-instance p1, Ljava/util/zip/ZipInputStream;

    invoke-direct {p1, p0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    move p0, v0

    move p3, p0

    .line 182
    :goto_1
    :try_start_3
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 183
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 184
    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-virtual {p4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "layer_zip_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, p3, 0x1

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v4, "_"

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v2, v3, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 185
    invoke-static {p1, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->copy(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p3, :cond_3

    move p0, p2

    :cond_3
    move p3, v5

    goto :goto_1

    .line 188
    :cond_4
    :try_start_4
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    return p0

    :catchall_0
    move-exception p0

    .line 178
    :try_start_5
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    .line 190
    :cond_5
    const-string/jumbo p1, "xz"

    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "bzip"

    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string/jumbo p1, "zstd"

    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "lzma"

    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_4

    :cond_6
    const-wide/32 v1, 0x10000000

    .line 195
    invoke-static {p0, v1, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readAtStream(Ljava/io/InputStream;J)[B

    move-result-object p0

    .line 196
    invoke-static {p0, v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->inflate([BZ)[B

    move-result-object p1

    if-nez p1, :cond_7

    .line 197
    invoke-static {p0, p2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->inflate([BZ)[B

    move-result-object p1

    :cond_7
    if-nez p1, :cond_8

    .line 198
    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->inflateGzip([B)[B

    move-result-object p1

    :cond_8
    if-nez p1, :cond_9

    return v0

    .line 200
    :cond_9
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    :try_start_7
    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    return p2

    :catchall_2
    move-exception p1

    :try_start_9
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    :try_start_a
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    :cond_a
    :goto_4
    const-wide/32 p1, 0x25800000

    .line 192
    :try_start_b
    invoke-static {p0, p4, p1, p2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->copyLimited(Ljava/io/InputStream;Ljava/io/File;J)Z

    move-result p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :try_start_c
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    return p1

    :catchall_4
    move-exception p1

    :try_start_d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p0

    :try_start_e
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p1

    .line 175
    :cond_b
    :goto_6
    new-instance p1, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p1, p0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    :try_start_f
    invoke-static {p1, p4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->copy(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    :try_start_10
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    return p0

    :catchall_6
    move-exception p0

    :try_start_11
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    goto :goto_7

    :catchall_7
    move-exception p1

    :try_start_12
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw p0

    .line 171
    :catchall_8
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    return v0

    :catchall_9
    move-exception p0

    .line 203
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u89e3\u538b\u5931\u8d25\uff1a"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p5, p0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->log(Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;Ljava/lang/String;)V

    return v0
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    .line 951
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 952
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 953
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public static detectDecompressor(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 701
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 702
    const-string v0, "gzip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "gunzip"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 703
    :cond_0
    const-string/jumbo v0, "zstd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 704
    :cond_1
    const-string v0, "bzip2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "bunzip"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    .line 705
    :cond_2
    const-string/jumbo v0, "xz -d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string/jumbo v0, "unxz"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, " xz "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 706
    :cond_3
    const-string v0, "lzma"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-object v0

    .line 707
    :cond_4
    const-string/jumbo v0, "unzip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string/jumbo v0, "zip -"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 708
    :cond_5
    const-string v0, "base64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-object v0

    .line 709
    :cond_6
    const-string v0, "openssl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "enc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-object v0

    :cond_7
    const/4 p0, 0x0

    return-object p0

    .line 707
    :cond_8
    :goto_0
    const-string/jumbo p0, "zip"

    return-object p0

    .line 705
    :cond_9
    :goto_1
    const-string/jumbo p0, "xz"

    return-object p0

    :cond_a
    :goto_2
    return-object v0
.end method

.method private static elfType(J)Ljava/lang/String;
    .locals 2

    long-to-int v0, p0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 912
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "type="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 911
    :cond_0
    const-string p0, "CORE"

    return-object p0

    .line 910
    :cond_1
    const-string p0, "DYN\uff08PIE/\u5171\u4eab\u5e93\uff09"

    return-object p0

    .line 909
    :cond_2
    const-string p0, "EXEC\uff08\u53ef\u6267\u884c\uff09"

    return-object p0

    .line 908
    :cond_3
    const-string p0, "REL\uff08\u53ef\u91cd\u5b9a\u4f4d\uff09"

    return-object p0
.end method

.method private static embeddedScan(Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 635
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/high16 v0, 0x3000000

    .line 636
    invoke-static {p0, v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readChunkSmart(Ljava/io/File;I)[B

    move-result-object p0

    if-nez p0, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v0, 0x3

    .line 638
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    const-string v2, "gzip"

    invoke-static {p0, v1, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->findAll([B[BLjava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v1, 0x4

    .line 639
    new-array v2, v1, [B

    fill-array-data v2, :array_1

    const-string/jumbo v3, "zip"

    invoke-static {p0, v2, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->findAll([B[BLjava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v2, 0x6

    .line 640
    new-array v2, v2, [B

    fill-array-data v2, :array_2

    const-string/jumbo v3, "xz"

    invoke-static {p0, v2, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->findAll([B[BLjava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 641
    new-array v0, v0, [B

    fill-array-data v0, :array_3

    const-string v2, "bzip2"

    invoke-static {p0, v0, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->findAll([B[BLjava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 642
    new-array v0, v1, [B

    fill-array-data v0, :array_4

    const-string/jumbo v2, "zstd"

    invoke-static {p0, v0, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->findAll([B[BLjava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 643
    const-string v0, "dex\n"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v2, "dex"

    invoke-static {p0, v0, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->findAll([B[BLjava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 644
    new-array v0, v1, [B

    fill-array-data v0, :array_5

    const-string v1, "ELF"

    invoke-static {p0, v0, v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->findAll([B[BLjava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 645
    const-string v1, "@0x0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 648
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/16 v0, 0xc

    if-le p0, v0, :cond_3

    .line 649
    new-instance p0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 650
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u2026\uff08\u5171 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u5904\uff0c\u5df2\u7701\u7565\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    :cond_3
    :goto_1
    return-object p1

    :array_0
    .array-data 1
        0x1ft
        -0x75t
        0x8t
    .end array-data

    :array_1
    .array-data 1
        0x50t
        0x4bt
        0x3t
        0x4t
    .end array-data

    :array_2
    .array-data 1
        -0x3t
        0x37t
        0x7at
        0x58t
        0x5at
        0x0t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x42t
        0x5at
        0x68t
    .end array-data

    :array_4
    .array-data 1
        0x28t
        -0x4bt
        0x2ft
        -0x3t
    .end array-data

    :array_5
    .array-data 1
        0x7ft
        0x45t
        0x4ct
        0x46t
    .end array-data
.end method

.method private static findAll([B[BLjava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 659
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v1, v3, :cond_1

    .line 662
    invoke-static {p0, p1, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[BI)I

    move-result v2

    if-gez v2, :cond_0

    goto :goto_1

    .line 664
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " @0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v0
.end method

.method public static fmtSize(J)Ljava/lang/String;
    .locals 5

    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    .line 944
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    if-gez v0, :cond_1

    .line 945
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-wide/32 v3, 0x40000000

    cmp-long v0, p0, v3

    if-gez v0, :cond_2

    .line 946
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    div-double/2addr p0, v1

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 947
    :cond_2
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    div-double/2addr p0, v1

    div-double/2addr p0, v1

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f GB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    .line 932
    const-string p0, ""

    return-object p0

    .line 933
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 934
    array-length v1, p0

    const/16 v2, 0x8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 936
    aget-byte v3, p0, v2

    shr-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0xf

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 937
    aget-byte v3, p0, v2

    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v1, -0x1

    if-ge v2, v3, :cond_1

    const/16 v3, 0x20

    .line 938
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 940
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hexToBytes(Ljava/lang/String;)[B
    .locals 6

    .line 613
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v5, v4, 0x2

    .line 616
    :try_start_0
    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v1, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 618
    :catchall_0
    new-array p0, v2, [B

    return-object p0

    :cond_0
    return-object v1
.end method

.method private static indexOf([B[B)I
    .locals 1

    const/4 v0, 0x0

    .line 671
    invoke-static {p0, p1, v0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[BI)I

    move-result p0

    return p0
.end method

.method private static indexOf([B[BI)I
    .locals 5

    .line 674
    array-length v0, p1

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    array-length v0, p0

    array-length v2, p1

    if-ge v0, v2, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 676
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    :goto_0
    array-length v2, p0

    array-length v3, p1

    sub-int/2addr v2, v3

    if-gt p2, v2, :cond_3

    move v2, v0

    .line 677
    :goto_1
    array-length v3, p1

    if-ge v2, v3, :cond_2

    add-int v3, p2, v2

    aget-byte v3, p0, v3

    aget-byte v4, p1, v2

    if-eq v3, v4, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return p2

    :cond_3
    :goto_2
    return v1
.end method

.method private static inflate([BZ)[B
    .locals 6

    const/4 v0, 0x0

    .line 210
    :try_start_0
    new-instance v1, Ljava/util/zip/Inflater;

    invoke-direct {v1, p1}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 211
    invoke-virtual {v1, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 212
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x2

    const/16 v2, 0x400

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {p1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/high16 p0, 0x10000

    .line 213
    new-array p0, p0, [B

    .line 214
    :cond_0
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_2

    .line 215
    invoke-virtual {v1, p0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    if-nez v2, :cond_1

    .line 216
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 217
    invoke-virtual {p1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 218
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    int-to-long v2, v2

    const-wide/32 v4, 0x25800000

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 220
    :cond_2
    :goto_0
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    .line 221
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-lez p0, :cond_3

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_3
    return-object v0
.end method

.method private static inflateGzip([B)[B
    .locals 3

    .line 228
    :try_start_0
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-wide/32 v1, 0x25800000

    .line 229
    :try_start_1
    invoke-static {v0, v1, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readAtStream(Ljava/io/InputStream;J)[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 230
    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 228
    :try_start_3
    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static integrityScan(Ljava/io/File;Ljava/util/List;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 485
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/high16 v2, 0x3000000

    .line 486
    invoke-static {v0, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readChunkSmart(Ljava/io/File;I)[B

    move-result-object v2

    if-nez v2, :cond_0

    return-object v1

    .line 490
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 491
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 492
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 493
    const-string v7, "crypto"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string/jumbo v7, "ssl"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "mbed"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string/jumbo v7, "sodium"

    .line 494
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "gcrypt"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_2
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 496
    :cond_3
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const-string v5, ", "

    if-nez v4, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u4f9d\u8d56\u5bc6\u7801\u5b66\u5e93\uff1a"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "\uff08\u53ef\u80fd\u505a\u6458\u8981/\u7b7e\u540d\u6821\u9a8c\uff09"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    const/16 v3, 0x17

    .line 499
    new-array v4, v3, [Ljava/lang/String;

    const-string v6, "EVP_DigestInit"

    const/4 v7, 0x0

    aput-object v6, v4, v7

    const-string v6, "EVP_DigestUpdate"

    const/4 v8, 0x1

    aput-object v6, v4, v8

    const-string v6, "EVP_DigestFinal"

    const/4 v9, 0x2

    aput-object v6, v4, v9

    const-string v6, "EVP_DigestVerify"

    const/4 v10, 0x3

    aput-object v6, v4, v10

    const-string v6, "EVP_VerifyInit"

    const/4 v11, 0x4

    aput-object v6, v4, v11

    const-string v6, "EVP_PKEY_verify"

    const/4 v12, 0x5

    aput-object v6, v4, v12

    const-string v6, "RSA_verify"

    const/4 v13, 0x6

    aput-object v6, v4, v13

    const-string v6, "ECDSA_verify"

    const/4 v14, 0x7

    aput-object v6, v4, v14

    const-string v6, "MD5_Init"

    const/16 v15, 0x8

    aput-object v6, v4, v15

    const-string v6, "MD5_Update"

    const/16 v16, 0x9

    aput-object v6, v4, v16

    const-string v6, "MD5_Final"

    const/16 v17, 0xa

    aput-object v6, v4, v17

    const-string v6, "SHA1_Init"

    const/16 v18, 0xb

    aput-object v6, v4, v18

    const-string v6, "SHA1_Update"

    const/16 v19, 0xc

    aput-object v6, v4, v19

    const-string v6, "SHA256_Init"

    move/from16 p1, v7

    const/16 v7, 0xd

    aput-object v6, v4, v7

    const/16 v6, 0xe

    const-string v20, "SHA256_Update"

    aput-object v20, v4, v6

    const/16 v6, 0xf

    const-string v20, "SHA512_Init"

    aput-object v20, v4, v6

    const/16 v6, 0x10

    const-string v20, "mbedtls_md5"

    aput-object v20, v4, v6

    const/16 v6, 0x11

    const-string v20, "mbedtls_sha256"

    aput-object v20, v4, v6

    const/16 v6, 0x12

    const-string v20, "mbedtls_md"

    aput-object v20, v4, v6

    const/16 v6, 0x13

    const-string/jumbo v20, "sodium_crypto_hash"

    aput-object v20, v4, v6

    const/16 v6, 0x14

    const-string v20, "crypto_hash_sha256"

    aput-object v20, v4, v6

    const/16 v6, 0x15

    const-string v20, "adler32"

    aput-object v20, v4, v6

    const/16 v6, 0x16

    const-string v20, "crc32"

    aput-object v20, v4, v6

    .line 507
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move/from16 p2, v8

    move/from16 v8, p1

    :goto_1
    if-ge v8, v3, :cond_6

    .line 508
    aget-object v3, v4, v8

    move/from16 v21, v9

    .line 509
    sget-object v9, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    invoke-static {v2, v9}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result v9

    if-ltz v9, :cond_5

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v8, v8, 0x1

    move/from16 v9, v21

    const/16 v3, 0x17

    goto :goto_1

    :cond_6
    move/from16 v21, v9

    .line 511
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u6458\u8981/\u7b7e\u540d API \u7b26\u53f7\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6, v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 514
    :cond_7
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 515
    const-string v4, "0123456789abcdeffedcba9876543210"

    invoke-static {v2, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->containsHex([BLjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v4, "MD5/SHA-1 \u521d\u59cb\u5316\u5e38\u91cf(0x67452301\u2026)"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    :cond_8
    const-string v4, "78a46ad756b7c7e8db702024eecfbdc1"

    invoke-static {v2, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->containsHex([BLjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    const-string v4, "MD5 sine \u5e38\u91cf\u8868"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 517
    :cond_9
    const-string v4, "428a2f9871374491b5c0fbce9b5dba5"

    invoke-static {v2, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->containsHex([BLjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    const-string v4, "SHA-256 K \u5e38\u91cf\u8868"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 518
    :cond_a
    const-string v4, "2083b8ed"

    invoke-static {v2, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->containsHex([BLjava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v4, "edb88320"

    invoke-static {v2, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->containsHex([BLjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    :cond_b
    const-string v4, "CRC32 \u591a\u9879\u5f0f(0xEDB88320)"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 519
    :cond_c
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u7b97\u6cd5\u5e38\u91cf\u8868\uff1a"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 522
    :cond_d
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 523
    new-array v4, v14, [Ljava/lang/String;

    const-string v6, "/proc/self/exe"

    aput-object v6, v4, p1

    const-string v6, "/proc/self/maps"

    aput-object v6, v4, p2

    const-string v6, "/proc/self/cmdline"

    aput-object v6, v4, v21

    const-string v6, "/proc/self/stat"

    aput-object v6, v4, v10

    const-string v6, "/proc/self/fd"

    aput-object v6, v4, v11

    const-string v6, "AT_EXECFN"

    aput-object v6, v4, v12

    const-string v6, "/data/local/tmp/"

    aput-object v6, v4, v13

    move/from16 v6, p1

    :goto_2
    if-ge v6, v14, :cond_f

    .line 525
    aget-object v8, v4, v6

    .line 526
    sget-object v9, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    invoke-static {v2, v9}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result v9

    if-ltz v9, :cond_e

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 528
    :cond_f
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u81ea\u8bfb\u8def\u5f84\uff1a"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "\uff08\u53ef\u80fd\u8bfb\u53d6\u81ea\u8eab\u505a\u6821\u9a8c\uff09"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 531
    :cond_10
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 532
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 533
    new-array v6, v7, [Ljava/lang/String;

    const-string/jumbo v8, "tamper"

    aput-object v8, v6, p1

    const-string v8, "integrity"

    aput-object v8, v6, p2

    const-string v8, "checksum"

    aput-object v8, v6, v21

    const-string/jumbo v8, "verify fail"

    aput-object v8, v6, v10

    const-string/jumbo v8, "signature"

    aput-object v8, v6, v11

    const-string v8, "corrupt"

    aput-object v8, v6, v12

    const-string v8, "modified"

    aput-object v8, v6, v13

    const-string/jumbo v8, "\u6821\u9a8c"

    aput-object v8, v6, v14

    const-string/jumbo v8, "\u7be1\u6539"

    aput-object v8, v6, v15

    const-string/jumbo v8, "\u5b8c\u6574\u6027"

    aput-object v8, v6, v16

    const-string/jumbo v8, "\u7b7e\u540d"

    aput-object v8, v6, v17

    const-string/jumbo v8, "\u975e\u6cd5"

    aput-object v8, v6, v18

    const-string/jumbo v8, "\u88ab\u4fee\u6539"

    aput-object v8, v6, v19

    move/from16 v8, p1

    :goto_3
    if-ge v8, v7, :cond_12

    .line 535
    aget-object v9, v6, v8

    .line 536
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    invoke-static {v2, v10}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result v10

    if-ltz v10, :cond_11

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 538
    :cond_12
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_13

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u6821\u9a8c\u76f8\u5173\u5b57\u7b26\u4e32\uff08\u5f31\uff09\uff1a"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 541
    :cond_13
    invoke-static {v0, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->selfHashHit(Ljava/io/File;[B)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 543
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 544
    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 545
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    .line 546
    const-string/jumbo v1, "\u2192 \u5b58\u5728\u6821\u9a8c\u7ebf\u7d22\uff1a\u6539\u52a8\u5185\u5c42\u540e\u82e5\u8fd0\u884c\u5931\u8d25\uff0c\u4f18\u5148\u786e\u8ba4\u6821\u9a8c\u8986\u76d6\u8303\u56f4\uff1b\u8986\u76d6\u6574\u6587\u4ef6\u9700\u540c\u6b65\u4fee\u6b63\u5185\u5d4c\u671f\u671b\u503c\uff0c\u7b7e\u540d\u7c7b\u53ea\u80fd patch \u6821\u9a8c\u5206\u652f\u3002"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 548
    :cond_14
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    .line 549
    const-string/jumbo v1, "\u2192 \u672a\u53d1\u73b0\u660e\u786e\u7684\u5b8c\u6574\u6027\u6821\u9a8c\u5b9e\u73b0\uff08\u4ec5\u547d\u4e2d\u901a\u7528\u5b57\u7b26\u4e32\uff09\u3002\u5982\u9700\u786e\u8ba4\uff0c\u7528\u5dee\u5206\u6cd5\u5b9e\u6d4b\uff1a\u53ea\u6539 1 \u4e2a\u4e0d\u5173\u952e\u5b57\u8282\u8fd0\u884c\uff0c\u62a5\u9519\u5219\u8bf4\u660e\u5b58\u5728\u6821\u9a8c\u3002"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15
    return-object v0
.end method

.method private static isCompressed([B)Z
    .locals 5

    .line 819
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-lt v0, v3, :cond_0

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v4, 0x1f

    if-ne v0, v4, :cond_0

    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v4, 0x8b

    if-ne v0, v4, :cond_0

    return v2

    .line 820
    :cond_0
    array-length v0, p0

    const/4 v4, 0x3

    if-lt v0, v4, :cond_1

    aget-byte v0, p0, v1

    const/16 v4, 0x42

    if-ne v0, v4, :cond_1

    aget-byte v0, p0, v2

    const/16 v4, 0x5a

    if-ne v0, v4, :cond_1

    aget-byte v0, p0, v3

    const/16 v4, 0x68

    if-ne v0, v4, :cond_1

    return v2

    .line 821
    :cond_1
    array-length v0, p0

    const/4 v4, 0x6

    if-lt v0, v4, :cond_2

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v4, 0xfd

    if-ne v0, v4, :cond_2

    aget-byte v0, p0, v2

    const/16 v4, 0x37

    if-ne v0, v4, :cond_2

    aget-byte v0, p0, v3

    const/16 v3, 0x7a

    if-ne v0, v3, :cond_2

    return v2

    .line 822
    :cond_2
    array-length v0, p0

    const/4 v3, 0x4

    if-lt v0, v3, :cond_3

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v3, 0x28

    if-ne v0, v3, :cond_3

    aget-byte p0, p0, v2

    and-int/lit16 p0, p0, 0xff

    const/16 v0, 0xb5

    if-ne p0, v0, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method private static isDex([B)Z
    .locals 4

    .line 817
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    aget-byte v0, p0, v2

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    aget-byte v1, p0, v0

    const/16 v3, 0x65

    if-ne v1, v3, :cond_0

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    const/16 v3, 0x78

    if-ne v1, v3, :cond_0

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    const/16 v1, 0xa

    if-ne p0, v1, :cond_0

    return v0

    :cond_0
    return v2
.end method

.method private static isElf([B)Z
    .locals 4

    .line 815
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    aget-byte v0, p0, v2

    const/16 v1, 0x7f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    aget-byte v1, p0, v0

    const/16 v3, 0x45

    if-ne v1, v3, :cond_0

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    const/16 v3, 0x4c

    if-ne v1, v3, :cond_0

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    const/16 v1, 0x46

    if-ne p0, v1, :cond_0

    return v0

    :cond_0
    return v2
.end method

.method private static isShellScript([B)Z
    .locals 4

    .line 827
    array-length v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 828
    :cond_0
    aget-byte v0, p0, v2

    const/16 v1, 0x23

    const/4 v3, 0x1

    if-ne v0, v1, :cond_1

    aget-byte v0, p0, v3

    const/16 v1, 0x21

    if-ne v0, v1, :cond_1

    return v3

    .line 829
    :cond_1
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 830
    const-string p0, "#!/system/bin/sh"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "#!/bin/sh"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "#!/bin/bash"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    return v2

    :cond_3
    :goto_0
    return v3
.end method

.method private static isZip([B)Z
    .locals 3

    .line 816
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    aget-byte v0, p0, v2

    const/16 v1, 0x50

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    aget-byte p0, p0, v0

    const/16 v1, 0x4b

    if-ne p0, v1, :cond_0

    return v0

    :cond_0
    return v2
.end method

.method private static join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 923
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 924
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 925
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 926
    :cond_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 928
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static kindOf([B)Ljava/lang/String;
    .locals 8

    if-eqz p0, :cond_b

    .line 834
    array-length v0, p0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 835
    :cond_0
    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isElf([B)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "ELF \u53ef\u6267\u884c\u6587\u4ef6"

    return-object p0

    .line 836
    :cond_1
    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isShellScript([B)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string/jumbo p0, "shell \u811a\u672c"

    return-object p0

    .line 837
    :cond_2
    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isDex([B)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "DEX"

    return-object p0

    .line 838
    :cond_3
    array-length v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0xff

    if-lt v0, v1, :cond_4

    aget-byte v0, p0, v3

    and-int/2addr v0, v4

    const/16 v5, 0x1f

    if-ne v0, v5, :cond_4

    aget-byte v0, p0, v2

    and-int/2addr v0, v4

    const/16 v5, 0x8b

    if-ne v0, v5, :cond_4

    const-string p0, "gzip \u538b\u7f29\u6d41"

    return-object p0

    .line 839
    :cond_4
    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->isZip([B)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "ZIP \u5bb9\u5668"

    return-object p0

    .line 840
    :cond_5
    array-length v0, p0

    const/4 v5, 0x3

    if-lt v0, v5, :cond_6

    aget-byte v0, p0, v3

    const/16 v6, 0x42

    if-ne v0, v6, :cond_6

    aget-byte v0, p0, v2

    const/16 v6, 0x5a

    if-ne v0, v6, :cond_6

    aget-byte v0, p0, v1

    const/16 v6, 0x68

    if-ne v0, v6, :cond_6

    const-string p0, "bzip2 \u538b\u7f29\u6d41"

    return-object p0

    .line 841
    :cond_6
    array-length v0, p0

    const/4 v6, 0x6

    if-lt v0, v6, :cond_7

    aget-byte v0, p0, v3

    and-int/2addr v0, v4

    const/16 v6, 0xfd

    if-ne v0, v6, :cond_7

    aget-byte v0, p0, v2

    const/16 v6, 0x37

    if-ne v0, v6, :cond_7

    const-string/jumbo p0, "xz \u538b\u7f29\u6d41"

    return-object p0

    .line 842
    :cond_7
    array-length v0, p0

    const/4 v6, 0x4

    if-lt v0, v6, :cond_8

    aget-byte v0, p0, v3

    and-int/2addr v0, v4

    const/16 v7, 0x28

    if-ne v0, v7, :cond_8

    aget-byte v0, p0, v2

    and-int/2addr v0, v4

    const/16 v7, 0xb5

    if-ne v0, v7, :cond_8

    const-string/jumbo p0, "zstd \u538b\u7f29\u6d41"

    return-object p0

    .line 843
    :cond_8
    array-length v0, p0

    if-lt v0, v6, :cond_9

    aget-byte v0, p0, v3

    and-int/2addr v0, v4

    const/16 v6, 0x89

    if-ne v0, v6, :cond_9

    aget-byte v0, p0, v2

    const/16 v6, 0x50

    if-ne v0, v6, :cond_9

    aget-byte v0, p0, v1

    const/16 v1, 0x4e

    if-ne v0, v1, :cond_9

    aget-byte v0, p0, v5

    const/16 v1, 0x47

    if-ne v0, v1, :cond_9

    const-string p0, "PNG \u56fe\u7247"

    return-object p0

    .line 844
    :cond_9
    array-length v0, p0

    if-lt v0, v5, :cond_a

    aget-byte v0, p0, v3

    and-int/2addr v0, v4

    if-ne v0, v4, :cond_a

    aget-byte p0, p0, v2

    and-int/2addr p0, v4

    const/16 v0, 0xd8

    if-ne p0, v0, :cond_a

    const-string p0, "JPEG \u56fe\u7247"

    return-object p0

    .line 845
    :cond_a
    const-string/jumbo p0, "\u672a\u77e5"

    return-object p0

    .line 834
    :cond_b
    :goto_0
    const-string/jumbo p0, "\u7a7a"

    return-object p0
.end method

.method private static listZip(Ljava/io/File;Ljava/lang/StringBuilder;)V
    .locals 6

    .line 791
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 p0, 0x0

    .line 794
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_1

    const/16 v2, 0x28

    if-ge p0, v2, :cond_1

    .line 795
    const-string v2, "    "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 796
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v1, "/"

    goto :goto_1

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->fmtSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 799
    :cond_1
    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-void

    :catchall_0
    move-exception p0

    .line 791
    :try_start_3
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-void
.end method

.method private static log(Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 41
    invoke-interface {p0, p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static machine(J)Ljava/lang/String;
    .locals 2

    long-to-int v0, p0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5

    const/16 v1, 0x8

    if-eq v0, v1, :cond_4

    const/16 v1, 0x28

    if-eq v0, v1, :cond_3

    const/16 v1, 0x3e

    if-eq v0, v1, :cond_2

    const/16 v1, 0xb7

    if-eq v0, v1, :cond_1

    const/16 v1, 0xf3

    if-eq v0, v1, :cond_0

    .line 902
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "machine=0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 901
    :cond_0
    const-string p0, "RISC-V"

    return-object p0

    .line 899
    :cond_1
    const-string p0, "AArch64\uff08ARM64\uff09"

    return-object p0

    .line 898
    :cond_2
    const-string/jumbo p0, "x86_64"

    return-object p0

    .line 897
    :cond_3
    const-string p0, "ARM"

    return-object p0

    .line 900
    :cond_4
    const-string p0, "MIPS"

    return-object p0

    .line 896
    :cond_5
    const-string/jumbo p0, "x86"

    return-object p0
.end method

.method public static offsetOfLine(Ljava/io/File;I)J
    .locals 6

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    if-gt p1, v2, :cond_0

    return-wide v0

    .line 716
    :cond_0
    :try_start_0
    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    invoke-direct {v3, v4, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 720
    :cond_1
    :try_start_1
    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v4, -0x1

    if-eq p0, v4, :cond_2

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    const/16 v4, 0xa

    if-ne p0, v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    if-ne v2, p1, :cond_1

    .line 727
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    return-wide v0

    :cond_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 716
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :goto_1
    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method private static rd([BIIZ)J
    .locals 8

    const-wide/16 v0, 0xff

    const/16 v2, 0x8

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    if-eqz p3, :cond_2

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ltz p2, :cond_1

    shl-long/2addr v4, v2

    add-int p3, p1, p2

    .line 880
    array-length v6, p0

    if-ge p3, v6, :cond_0

    aget-byte p3, p0, p3

    goto :goto_1

    :cond_0
    move p3, v3

    :goto_1
    int-to-long v6, p3

    and-long/2addr v6, v0

    or-long/2addr v4, v6

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_1
    return-wide v4

    :cond_2
    move p3, v3

    :goto_2
    if-ge p3, p2, :cond_4

    shl-long/2addr v4, v2

    add-int v6, p1, p3

    .line 882
    array-length v7, p0

    if-ge v6, v7, :cond_3

    aget-byte v6, p0, v6

    goto :goto_3

    :cond_3
    move v6, v3

    :goto_3
    int-to-long v6, v6

    and-long/2addr v6, v0

    or-long/2addr v4, v6

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_4
    return-wide v4
.end method

.method private static readAll(Ljava/io/File;I)[B
    .locals 4

    const/4 v0, 0x0

    .line 866
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 867
    :try_start_1
    new-array p0, p1, [B

    move v2, v0

    :goto_0
    if-ge v2, p1, :cond_0

    sub-int v3, p1, v2

    .line 869
    invoke-virtual {v1, p0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    if-lez v3, :cond_0

    add-int/2addr v2, v3

    goto :goto_0

    :cond_0
    if-ge v2, p1, :cond_1

    .line 870
    new-array p1, v2, [B

    invoke-static {p0, v0, p1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 872
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    return-object p1

    :cond_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 866
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 873
    :catchall_2
    new-array p0, v0, [B

    return-object p0
.end method

.method private static readAt(Ljava/io/File;JI)[B
    .locals 3

    const/4 v0, 0x0

    .line 853
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 854
    :try_start_1
    invoke-virtual {v1, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 855
    new-array p0, p3, [B

    .line 856
    invoke-virtual {v1, p0}, Ljava/io/RandomAccessFile;->read([B)I

    move-result p1

    if-gez p1, :cond_1

    .line 857
    new-array p0, v0, [B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 860
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :cond_1
    if-ge p1, p3, :cond_0

    .line 858
    :try_start_3
    new-array p2, p1, [B

    invoke-static {p0, v0, p2, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 860
    :try_start_4
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-object p2

    :catchall_0
    move-exception p0

    .line 853
    :try_start_5
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 861
    :catchall_2
    new-array p0, v0, [B

    return-object p0
.end method

.method private static readAtStream(Ljava/io/InputStream;J)[B
    .locals 6

    .line 775
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/high16 v1, 0x10000

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 776
    new-array v1, v1, [B

    const-wide/16 v2, 0x0

    .line 779
    :cond_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    const/4 v5, 0x0

    .line 780
    invoke-virtual {v0, v1, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    int-to-long v4, v4

    add-long/2addr v2, v4

    cmp-long v4, v2, p1

    if-lez v4, :cond_0

    .line 784
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readChunkSmart(Ljava/io/File;I)[B
    .locals 7

    .line 686
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    int-to-long v2, p1

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    long-to-int p1, v0

    .line 687
    invoke-static {p0, p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readAll(Ljava/io/File;I)[B

    move-result-object p0

    return-object p0

    .line 688
    :cond_0
    div-int/lit8 p1, p1, 0x2

    const-wide/16 v2, 0x0

    .line 689
    invoke-static {p0, v2, v3, p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readAt(Ljava/io/File;JI)[B

    move-result-object v4

    int-to-long v5, p1

    sub-long/2addr v0, v5

    .line 690
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {p0, v0, v1, p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readAt(Ljava/io/File;JI)[B

    move-result-object p0

    .line 691
    array-length p1, v4

    array-length v0, p0

    add-int/2addr p1, v0

    new-array p1, p1, [B

    .line 692
    array-length v0, v4

    const/4 v1, 0x0

    invoke-static {v4, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 693
    array-length v0, v4

    array-length v2, p0

    invoke-static {p0, v1, p1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readHead(Ljava/io/File;I)[B
    .locals 2

    const-wide/16 v0, 0x0

    .line 849
    invoke-static {p0, v0, v1, p1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->readAt(Ljava/io/File;JI)[B

    move-result-object p0

    return-object p0
.end method

.method private static readNeeded(Ljava/io/RandomAccessFile;JIIZZ)Ljava/util/List;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "JIIZZ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p6

    .line 409
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v4, 0x0

    cmp-long v6, p1, v4

    if-lez v6, :cond_9

    if-gtz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    mul-int v6, v1, p4

    .line 412
    :try_start_0
    new-array v6, v6, [B

    .line 413
    invoke-virtual/range {p0 .. p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 414
    invoke-virtual {v0, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    const-wide/16 v8, -0x1

    move-wide v13, v4

    move-wide v15, v13

    move-wide v10, v8

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v1, :cond_5

    move-wide/from16 v17, v15

    mul-int v15, v12, p4

    const/4 v7, 0x4

    .line 418
    invoke-static {v6, v15, v7, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    add-int/lit8 v1, v15, 0x4

    .line 420
    invoke-static {v6, v1, v7, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v19

    if-eqz p5, :cond_1

    add-int/lit8 v1, v15, 0x18

    const/16 v7, 0x8

    .line 421
    invoke-static {v6, v1, v7, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v21

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v15, 0x10

    const/4 v7, 0x4

    invoke-static {v6, v1, v7, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v21

    :goto_1
    if-eqz p5, :cond_2

    add-int/lit8 v15, v15, 0x20

    const/16 v7, 0x8

    .line 422
    invoke-static {v6, v15, v7, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v15

    goto :goto_2

    :cond_2
    add-int/lit8 v15, v15, 0x14

    const/4 v7, 0x4

    invoke-static {v6, v15, v7, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v15

    :goto_2
    const-wide/16 v23, 0x6

    cmp-long v1, v19, v23

    if-nez v1, :cond_3

    cmp-long v1, v8, v17

    if-gez v1, :cond_3

    move-wide v13, v15

    move-wide/from16 v8, v21

    :cond_3
    const-wide/16 v23, 0x3

    cmp-long v1, v19, v23

    if-nez v1, :cond_4

    cmp-long v1, v10, v17

    if-gez v1, :cond_4

    move-wide v4, v15

    move-wide/from16 v10, v21

    :cond_4
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, p3

    move-wide/from16 v15, v17

    goto :goto_0

    :cond_5
    move-wide/from16 v17, v15

    cmp-long v1, v8, v17

    if-ltz v1, :cond_9

    cmp-long v1, v10, v17

    if-ltz v1, :cond_9

    cmp-long v1, v13, v17

    if-gtz v1, :cond_6

    goto :goto_4

    :cond_6
    const-wide/32 v6, 0x100000

    .line 427
    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v1, v12

    new-array v12, v1, [B

    .line 428
    invoke-virtual {v0, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 429
    invoke-virtual {v0, v12}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 430
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    new-array v4, v4, [B

    .line 431
    invoke-virtual {v0, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 432
    invoke-virtual {v0, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v7, 0x0

    :goto_3
    add-int/lit8 v0, v7, 0x10

    if-gt v0, v1, :cond_9

    const/16 v5, 0x8

    .line 434
    invoke-static {v12, v7, v5, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v8

    add-int/lit8 v7, v7, 0x8

    .line 435
    invoke-static {v12, v7, v5, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->rd([BIIZ)J

    move-result-wide v6

    cmp-long v10, v8, v17

    if-nez v10, :cond_7

    goto :goto_4

    :cond_7
    const-wide/16 v10, 0x1

    cmp-long v8, v8, v10

    if-nez v8, :cond_8

    long-to-int v6, v6

    .line 438
    invoke-static {v4, v6}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->cstr([BI)Ljava/lang/String;

    move-result-object v6

    .line 439
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    invoke-interface {v3, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    move v7, v0

    goto :goto_3

    :catchall_0
    :cond_9
    :goto_4
    return-object v3
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 917
    const-string p0, "entry"

    return-object p0

    :cond_0
    const/16 v0, 0x5c

    const/16 v1, 0x5f

    .line 918
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 919
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x50

    if-le v0, v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static selfHashHit(Ljava/io/File;[B)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "[B)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 557
    const-string v0, "SHA-256"

    const-string v1, "SHA-1"

    const-string v2, "MD5"

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 559
    :try_start_0
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    .line 560
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    .line 561
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    .line 562
    new-instance v7, Ljava/util/zip/CRC32;

    invoke-direct {v7}, Ljava/util/zip/CRC32;-><init>()V

    const/high16 v8, 0x10000

    .line 563
    new-array v9, v8, [B

    .line 564
    new-instance v10, Ljava/io/BufferedInputStream;

    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v10, v11, v8}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 566
    :goto_0
    :try_start_1
    invoke-virtual {v10, v9}, Ljava/io/InputStream;->read([B)I

    move-result p0

    const/4 v8, -0x1

    const/4 v11, 0x0

    if-eq p0, v8, :cond_0

    .line 567
    invoke-virtual {v4, v9, v11, p0}, Ljava/security/MessageDigest;->update([BII)V

    .line 568
    invoke-virtual {v5, v9, v11, p0}, Ljava/security/MessageDigest;->update([BII)V

    .line 569
    invoke-virtual {v6, v9, v11, p0}, Ljava/security/MessageDigest;->update([BII)V

    .line 570
    invoke-virtual {v7, v9, v11, p0}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 572
    :cond_0
    :try_start_2
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 573
    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p1, v2, p0, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->checkDigest([BLjava/lang/String;[BLjava/util/List;)V

    .line 574
    invoke-virtual {v5}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p1, v1, p0, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->checkDigest([BLjava/lang/String;[BLjava/util/List;)V

    .line 575
    invoke-virtual {v6}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p1, v0, p0, v3}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->checkDigest([BLjava/lang/String;[BLjava/util/List;)V

    .line 577
    invoke-virtual {v7}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    const-wide/16 v4, 0xff

    and-long v6, v0, v4

    long-to-int p0, v6

    int-to-byte p0, p0

    const/16 v2, 0x8

    shr-long v6, v0, v2

    and-long/2addr v6, v4

    long-to-int v2, v6

    int-to-byte v2, v2

    const/16 v6, 0x10

    shr-long v6, v0, v6

    and-long/2addr v6, v4

    long-to-int v6, v6

    int-to-byte v6, v6

    const/16 v7, 0x18

    shr-long/2addr v0, v7

    and-long/2addr v0, v4

    long-to-int v0, v0

    int-to-byte v0, v0

    const/4 v1, 0x4

    .line 578
    new-array v4, v1, [B

    aput-byte p0, v4, v11

    const/4 v5, 0x1

    aput-byte v2, v4, v5

    const/4 v7, 0x2

    aput-byte v6, v4, v7

    const/4 v8, 0x3

    aput-byte v0, v4, v8

    .line 580
    new-array v1, v1, [B

    aput-byte v0, v1, v11

    aput-byte v6, v1, v5

    aput-byte v2, v1, v7

    aput-byte p0, v1, v8

    .line 582
    invoke-static {p1, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result p0

    invoke-static {p1, v1}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->indexOf([B[B)I

    move-result p1

    if-ltz p0, :cond_1

    .line 583
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CRC32(\u81ea\u8eab) \u5c0f\u7aef\u5185\u5d4c @0x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p1, "\uff08\u5f31\u7ebf\u7d22\uff0c4 \u5b57\u8282\u6613\u5de7\u5408\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v3

    :cond_1
    if-ltz p1, :cond_2

    .line 584
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CRC32(\u81ea\u8eab) \u5927\u7aef\u5185\u5d4c @0x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p1, "\uff08\u5f31\u7ebf\u7d22\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object v3

    :catchall_0
    move-exception p0

    .line 564
    :try_start_3
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :cond_2
    return-object v3
.end method

.method private static skipFully(Ljava/io/InputStream;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    .line 735
    invoke-virtual {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-gtz v0, :cond_1

    .line 736
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v2, 0x1

    :cond_1
    sub-long/2addr p1, v2

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private static toHex([B)Ljava/lang/String;
    .locals 6

    .line 626
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 627
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    .line 628
    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 629
    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 631
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
