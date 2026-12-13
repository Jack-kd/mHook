.class public Lbin/zip/DataMultiplexing;
.super Ljava/lang/Object;
.source "DataMultiplexing.java"


# static fields
.field private static final df:Ljava/text/DecimalFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 187
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "#.00"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lbin/zip/DataMultiplexing;->df:Ljava/text/DecimalFormat;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static collectChildren(Lbin/zip/ZipFile;Lbin/zip/ZipEntry;Ljava/util/Set;)Lbin/zip/ZipFile;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbin/zip/ZipFile;",
            "Lbin/zip/ZipEntry;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lbin/zip/ZipFile;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-static {p0, p1}, Lbin/zip/DataMultiplexing;->openEntryAsZipFile(Lbin/zip/ZipFile;Lbin/zip/ZipEntry;)Lbin/zip/ZipFile;

    move-result-object v0

    .line 114
    :try_start_0
    invoke-virtual {p0}, Lbin/zip/ZipFile;->getEntries()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbin/zip/ZipEntry;

    if-eq v2, p1, :cond_0

    .line 115
    invoke-virtual {v2}, Lbin/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 118
    :cond_1
    invoke-virtual {v2}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lbin/zip/ZipFile;->getEntry(Ljava/lang/String;)Lbin/zip/ZipEntry;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 122
    :cond_2
    invoke-virtual {v2}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v5

    if-eq v4, v5, :cond_3

    goto :goto_0

    .line 125
    :cond_3
    invoke-virtual {v2}, Lbin/zip/ZipEntry;->getCrc()I

    move-result v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getCrc()I

    move-result v5

    if-eq v4, v5, :cond_4

    goto :goto_0

    .line 128
    :cond_4
    invoke-virtual {v2}, Lbin/zip/ZipEntry;->getSize()J

    move-result-wide v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getSize()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-eqz v4, :cond_5

    goto :goto_0

    .line 131
    :cond_5
    invoke-virtual {v2}, Lbin/zip/ZipEntry;->getCommentData()[B

    move-result-object v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getCommentData()[B

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_0

    .line 135
    :cond_6
    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v4

    if-nez v4, :cond_8

    .line 136
    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    .line 137
    const-string v5, "resources.arsc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_7

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getDataOffset()J

    move-result-wide v8

    const-wide/16 v10, 0x4

    rem-long/2addr v8, v10

    cmp-long v5, v8, v6

    if-eqz v5, :cond_7

    goto :goto_0

    .line 140
    :cond_7
    const-string v5, ".so"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getDataOffset()J

    move-result-wide v4

    const-wide/16 v8, 0x1000

    rem-long/2addr v4, v8

    cmp-long v4, v4, v6

    if-eqz v4, :cond_8

    goto/16 :goto_0

    .line 144
    :cond_8
    invoke-virtual {v2}, Lbin/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_9

    .line 145
    invoke-virtual {v0, v3}, Lbin/zip/ZipFile;->getRawInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    invoke-virtual {p0, v2}, Lbin/zip/ZipFile;->getRawInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v4, v5}, Lbin/zip/DataMultiplexing;->isInputStreamContentEquals(Ljava/io/InputStream;Ljava/io/InputStream;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 146
    :cond_9
    invoke-virtual {v0, v3}, Lbin/zip/ZipFile;->getInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    invoke-virtual {p0, v2}, Lbin/zip/ZipFile;->getInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v4, v2}, Lbin/zip/DataMultiplexing;->isInputStreamContentEquals(Ljava/io/InputStream;Ljava/io/InputStream;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 148
    :cond_a
    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 151
    :cond_b
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_c

    const/4 p0, 0x0

    goto :goto_1

    :cond_c
    move-object p0, v0

    :goto_1
    if-eqz v0, :cond_d

    .line 152
    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    :cond_d
    return-object p0

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_e

    .line 113
    :try_start_1
    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_2
    throw p0
.end method

.method private static formatFileSize(J)Ljava/lang/String;
    .locals 4

    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_1

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lbin/zip/DataMultiplexing;->df:Ljava/text/DecimalFormat;

    long-to-double p0, p0

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v2

    invoke-virtual {v1, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "KB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-wide/32 v0, 0x40000000

    cmp-long v0, p0, v0

    if-gez v0, :cond_2

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lbin/zip/DataMultiplexing;->df:Ljava/text/DecimalFormat;

    long-to-double p0, p0

    const-wide/high16 v2, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v2

    invoke-virtual {v1, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "MB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 197
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lbin/zip/DataMultiplexing;->df:Ljava/text/DecimalFormat;

    long-to-double p0, p0

    const-wide/high16 v2, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v2

    invoke-virtual {v1, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "GB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isInputStreamContentEquals(Ljava/io/InputStream;Ljava/io/InputStream;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 167
    :cond_0
    instance-of v1, p0, Ljava/io/BufferedInputStream;

    if-nez v1, :cond_1

    .line 168
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object p0, v1

    .line 170
    :cond_1
    instance-of v1, p1, Ljava/io/BufferedInputStream;

    if-nez v1, :cond_2

    .line 171
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object p1, v1

    .line 174
    :cond_2
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    :goto_0
    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v3, v1, :cond_4

    .line 176
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v3

    if-eq v1, v3, :cond_3

    return v2

    .line 180
    :cond_3
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    goto :goto_0

    .line 183
    :cond_4
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p0

    if-ne p0, v3, :cond_5

    return v0

    :cond_5
    return v2
.end method

.method public static isZipFileContentEquals(Ljava/io/File;Ljava/io/File;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    new-instance v0, Lbin/zip/ZipFile;

    invoke-direct {v0, p0}, Lbin/zip/ZipFile;-><init>(Ljava/io/File;)V

    :try_start_0
    new-instance p0, Lbin/zip/ZipFile;

    invoke-direct {p0, p1}, Lbin/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 81
    :try_start_1
    invoke-virtual {v0}, Lbin/zip/ZipFile;->getEntrySize()I

    move-result p1

    invoke-virtual {p0}, Lbin/zip/ZipFile;->getEntrySize()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x0

    if-eq p1, v1, :cond_0

    .line 109
    :try_start_2
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    return v2

    .line 84
    :cond_0
    :try_start_3
    invoke-virtual {v0}, Lbin/zip/ZipFile;->getEntries()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbin/zip/ZipEntry;

    .line 85
    invoke-virtual {v1}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lbin/zip/ZipFile;->getEntry(Ljava/lang/String;)Lbin/zip/ZipEntry;

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v3, :cond_2

    .line 109
    :try_start_4
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    return v2

    .line 89
    :cond_2
    :try_start_5
    invoke-virtual {v1}, Lbin/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    .line 92
    :cond_3
    invoke-virtual {v1}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eq v4, v5, :cond_4

    .line 109
    :try_start_6
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    return v2

    .line 95
    :cond_4
    :try_start_7
    invoke-virtual {v1}, Lbin/zip/ZipEntry;->getCrc()I

    move-result v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getCrc()I

    move-result v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eq v4, v5, :cond_5

    .line 109
    :try_start_8
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    return v2

    .line 98
    :cond_5
    :try_start_9
    invoke-virtual {v1}, Lbin/zip/ZipEntry;->getSize()J

    move-result-wide v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getSize()J

    move-result-wide v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_6

    .line 109
    :try_start_a
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    return v2

    .line 101
    :cond_6
    :try_start_b
    invoke-virtual {v1}, Lbin/zip/ZipEntry;->getCommentData()[B

    move-result-object v4

    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getCommentData()[B

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    if-nez v4, :cond_7

    .line 109
    :try_start_c
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    return v2

    .line 104
    :cond_7
    :try_start_d
    invoke-virtual {v0, v1}, Lbin/zip/ZipFile;->getInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {p0, v3}, Lbin/zip/ZipFile;->getInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v1, v3}, Lbin/zip/DataMultiplexing;->isInputStreamContentEquals(Ljava/io/InputStream;Ljava/io/InputStream;)Z

    move-result v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    if-nez v1, :cond_1

    .line 109
    :try_start_e
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    return v2

    :cond_8
    :try_start_f
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    .line 80
    :try_start_10
    invoke-virtual {p0}, Lbin/zip/ZipFile;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_11
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_12
    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    new-instance p0, Ljava/io/File;

    const-string/jumbo v0, "test.apk"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 17
    new-instance v0, Ljava/io/File;

    const-string v1, "output.apk"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 18
    const-string v1, "assets/base.apk"

    const/4 v2, 0x1

    invoke-static {p0, v0, v1, v2}, Lbin/zip/DataMultiplexing;->optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)V

    .line 19
    new-instance v1, Lbin/mt/apksign/key/JksSignatureKey;

    const-string/jumbo v3, "test.jks"

    const-string v4, "123456"

    invoke-direct {v1, v3, v4, v4, v4}, Lbin/mt/apksign/key/JksSignatureKey;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1, v2, v2}, Lbin/mt/apksign/V2V3SchemeSigner;->sign(Ljava/io/File;Lbin/mt/apksign/key/SignatureKey;ZZ)V

    .line 20
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Check "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lbin/zip/DataMultiplexing;->isZipFileContentEquals(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static openEntryAsZipFile(Lbin/zip/ZipFile;Lbin/zip/ZipEntry;)Lbin/zip/ZipFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v0

    if-nez v0, :cond_0

    .line 157
    invoke-virtual {p0, p1}, Lbin/zip/ZipFile;->openEntryAsZipFile(Lbin/zip/ZipEntry;)Lbin/zip/ZipFile;

    move-result-object p0

    return-object p0

    .line 159
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry must be packaged with the stored method: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Lbin/zip/ZipFile;

    invoke-direct {v0, p0}, Lbin/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 41
    :try_start_0
    invoke-virtual {v0, p2}, Lbin/zip/ZipFile;->getEntryNonNull(Ljava/lang/String;)Lbin/zip/ZipEntry;

    move-result-object p2

    .line 42
    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    .line 44
    invoke-static {v0, p2, v1}, Lbin/zip/DataMultiplexing;->collectChildren(Lbin/zip/ZipFile;Lbin/zip/ZipEntry;Ljava/util/Set;)Lbin/zip/ZipFile;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 48
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 49
    invoke-virtual {v0}, Lbin/zip/ZipFile;->getEntries()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbin/zip/ZipEntry;

    if-eq v5, p2, :cond_0

    .line 50
    invoke-virtual {v5}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 51
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 54
    :cond_1
    new-instance v4, Lbin/zip/ZipMaker;

    invoke-direct {v4, p1}, Lbin/zip/ZipMaker;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 55
    :try_start_1
    invoke-virtual {p2}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Lbin/zip/ZipMaker;->putNextHostEntry(Ljava/lang/String;Lbin/zip/ZipFile;)Lbin/zip/ZipMaker$HostEntryHolder;

    move-result-object v2

    .line 56
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "%0"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p2}, Lbin/zip/ZipEntry;->getSize()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x9

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v6, "x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz p3, :cond_2

    .line 58
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v7, " >> offset=0x"

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {v2}, Lbin/zip/ZipMaker$HostEntryHolder;->getHostEntryHeaderOffset()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v6, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 60
    :cond_2
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 61
    invoke-virtual {v2, v1}, Lbin/zip/ZipMaker$HostEntryHolder;->putNextVirtualEntry(Ljava/lang/String;)J

    move-result-wide v6

    if-eqz p3, :cond_3

    .line 63
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "  +0x"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 66
    :cond_4
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lbin/zip/ZipEntry;

    .line 67
    invoke-virtual {v4, p3, v0}, Lbin/zip/ZipMaker;->copyZipEntry(Lbin/zip/ZipEntry;Lbin/zip/ZipFile;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 69
    :cond_5
    :try_start_2
    invoke-virtual {v4}, Lbin/zip/ZipMaker;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 70
    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V

    .line 71
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide p2

    .line 72
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 73
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p3}, Lbin/zip/DataMultiplexing;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1}, Lbin/zip/DataMultiplexing;->formatFileSize(J)Ljava/lang/String;

    move-result-object v4

    sub-long/2addr v0, p2

    long-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    long-to-float p2, p2

    div-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p0, v3, p1, v4, p2}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Data multiplexing optimize: %s (%s) -> %s (%s)  [%.2f%%]\n"

    invoke-virtual {v2, p1, p0}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    return-void

    :catchall_0
    move-exception p0

    .line 54
    :try_start_3
    invoke-virtual {v4}, Lbin/zip/ZipMaker;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0

    .line 46
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No multiplexable data found"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    .line 40
    :try_start_5
    invoke-virtual {v0}, Lbin/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
.end method

.method public static optimize(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p0, p2, p3}, Lbin/zip/DataMultiplexing;->optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)V

    return-void
.end method
