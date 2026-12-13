.class public final Lcn/mhook/sodump/core/SoDumper;
.super Ljava/lang/Object;
.source "SoDumper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/sodump/core/SoDumper$DumpResult;,
        Lcn/mhook/sodump/core/SoDumper$Group;,
        Lcn/mhook/sodump/core/SoDumper$Saved;
    }
.end annotation


# static fields
.field private static final HEADER_CAPTURE:I = 0x10000

.field public static final MAX_CANDIDATES:I = 0x40

.field public static final MAX_FILE:J = 0x10000000L

.field public static final MAX_TOTAL:J = 0x40000000L

.field public static final METADATA_NAME:Ljava/lang/String; = "metadata.tsv"

.field private static volatile enabled:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 532
    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0x9

    const/16 v1, 0x20

    .line 533
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static cleanPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 451
    const-string p0, ""

    return-object p0

    .line 452
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 453
    const-string v0, " (deleted)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0xa

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static collectGroups(Ljava/util/List;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/sodump/core/MapsEntry;",
            ">;)",
            "Ljava/util/List<",
            "Lcn/mhook/sodump/core/SoDumper$Group;",
            ">;"
        }
    .end annotation

    .line 314
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 315
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/sodump/core/MapsEntry;

    .line 316
    invoke-virtual {v1}, Lcn/mhook/sodump/core/MapsEntry;->readable()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcn/mhook/sodump/core/MapsEntry;->size()J

    move-result-wide v2

    const-wide/16 v4, 0x1000

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    invoke-virtual {v1}, Lcn/mhook/sodump/core/MapsEntry;->size()J

    move-result-wide v2

    const-wide/32 v4, 0x10000000

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    goto :goto_0

    .line 317
    :cond_1
    iget-object v2, v1, Lcn/mhook/sodump/core/MapsEntry;->path:Ljava/lang/String;

    invoke-static {v2}, Lcn/mhook/sodump/core/SoDumper;->cleanPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 318
    invoke-static {v2}, Lcn/mhook/sodump/core/SoDumper;->isSystemPath(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 320
    :cond_2
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 321
    const-string v4, ".so"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    .line 322
    const-string v5, "memfd"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    .line 323
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_4

    const-string v5, "["

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    :cond_3
    move v5, v6

    goto :goto_2

    :cond_4
    :goto_1
    move v5, v7

    .line 324
    :goto_2
    invoke-static {v2}, Lcn/mhook/sodump/core/SoDumper;->isAppPath(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-virtual {v1}, Lcn/mhook/sodump/core/MapsEntry;->executable()Z

    move-result v8

    if-eqz v8, :cond_5

    move v6, v7

    :cond_5
    if-nez v4, :cond_6

    if-nez v3, :cond_6

    if-nez v6, :cond_6

    if-eqz v5, :cond_0

    .line 325
    invoke-virtual {v1}, Lcn/mhook/sodump/core/MapsEntry;->executable()Z

    move-result v7

    if-nez v7, :cond_6

    goto :goto_0

    :cond_6
    if-eqz v4, :cond_7

    const/16 v4, 0x64

    goto :goto_3

    :cond_7
    if-eqz v3, :cond_8

    const/16 v4, 0x5a

    goto :goto_3

    :cond_8
    if-eqz v6, :cond_9

    const/16 v4, 0x32

    goto :goto_3

    :cond_9
    const/16 v4, 0x14

    .line 328
    :goto_3
    invoke-virtual {v1}, Lcn/mhook/sodump/core/MapsEntry;->writable()Z

    move-result v6

    if-eqz v6, :cond_a

    add-int/lit8 v4, v4, 0x5

    :cond_a
    if-eqz v5, :cond_b

    .line 333
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "anon@"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, v1, Lcn/mhook/sodump/core/MapsEntry;->start:J

    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_b
    if-eqz v3, :cond_c

    .line 335
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "memfd:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    .line 337
    :cond_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v5, "|"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v1, Lcn/mhook/sodump/core/MapsEntry;->dev:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v5, v1, Lcn/mhook/sodump/core/MapsEntry;->inode:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 340
    :goto_4
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/sodump/core/SoDumper$Group;

    if-nez v5, :cond_d

    .line 342
    new-instance v5, Lcn/mhook/sodump/core/SoDumper$Group;

    invoke-direct {v5, v2, v4}, Lcn/mhook/sodump/core/SoDumper$Group;-><init>(Ljava/lang/String;I)V

    .line 343
    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 345
    :cond_d
    iget v2, v5, Lcn/mhook/sodump/core/SoDumper$Group;->score:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v5, Lcn/mhook/sodump/core/SoDumper$Group;->score:I

    .line 347
    :goto_5
    iget-object v2, v5, Lcn/mhook/sodump/core/SoDumper$Group;->maps:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 350
    :cond_e
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 351
    new-instance v0, Lcn/mhook/sodump/core/SoDumper$1;

    invoke-direct {v0}, Lcn/mhook/sodump/core/SoDumper$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p0
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 501
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 502
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 p1, 0x10000

    .line 504
    :try_start_0
    new-array p1, p1, [B

    .line 506
    :cond_0
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    if-ltz v1, :cond_1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 507
    invoke-virtual {p0, p1, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    .line 511
    :cond_1
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 513
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 514
    throw p1

    :catchall_1
    move-exception p1

    .line 511
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 513
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 515
    throw p1

    :catchall_2
    move-exception p1

    .line 513
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 514
    throw p1
.end method

.method private static copyFileBacked(Ljava/lang/String;Ljava/io/File;ILcn/mhook/sodump/core/RootShell;)Lcn/mhook/sodump/core/SoDumper$Saved;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 375
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    const-string v0, "["

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "!/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, ".so"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 378
    :cond_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "disk_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 379
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "cp "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/mhook/sodump/core/SoDumper;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/sodump/core/SoDumper;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " 2>/dev/null && chmod 0644 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 380
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/sodump/core/SoDumper;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-wide/32 p1, 0xea60

    .line 381
    invoke-interface {p3, p0, p1, p2}, Lcn/mhook/sodump/core/RootShell;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    move-result-object p0

    .line 382
    invoke-virtual {p0}, Lcn/mhook/sodump/core/RootShell$Result;->ok()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide p0

    const-wide/16 p2, 0x34

    cmp-long p0, p0, p2

    if-ltz p0, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide p0

    const-wide/32 p2, 0x10000000

    cmp-long p0, p0, p2

    if-lez p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p0, 0x4

    .line 386
    new-array p1, p0, [B

    .line 387
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 389
    :try_start_0
    invoke-virtual {p2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result p3

    if-lt p3, p0, :cond_3

    .line 390
    invoke-static {p1, p3}, Lcn/mhook/sodump/core/SoDumper;->isElf([BI)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_2

    goto :goto_0

    .line 395
    :cond_2
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V

    .line 397
    new-instance p0, Lcn/mhook/sodump/core/SoDumper$Saved;

    invoke-direct {p0, v1}, Lcn/mhook/sodump/core/SoDumper$Saved;-><init>(Lcn/mhook/sodump/core/SoDumper-IA;)V

    .line 398
    iput-object v2, p0, Lcn/mhook/sodump/core/SoDumper$Saved;->file:Ljava/io/File;

    return-object p0

    .line 391
    :cond_3
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 395
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_0
    move-exception p0

    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V

    .line 396
    throw p0

    .line 383
    :cond_4
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_5
    :goto_2
    return-object v1
.end method

.method private static deleteRecursively(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 519
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 520
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 522
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/sodump/core/SoDumper;->deleteRecursively(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 524
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method public static dump(Ljava/lang/String;ILjava/io/File;Lcn/mhook/sodump/core/RootShell;)Lcn/mhook/sodump/core/SoDumper$DumpResult;
    .locals 37

    .line 95
    const-string v14, "file"

    .line 0
    const-string v0, "cannot read maps: "

    const-string v1, "cat /proc/"

    .line 95
    new-instance v15, Ljava/io/File;

    const-string/jumbo v2, "so"

    move-object/from16 v3, p2

    invoke-direct {v15, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    new-instance v2, Ljava/io/File;

    const-string v3, ".tmp"

    invoke-direct {v2, v15, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 97
    new-instance v3, Ljava/io/File;

    const-string v4, "metadata.tsv"

    invoke-direct {v3, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 98
    sget-boolean v4, Lcn/mhook/sodump/core/SoDumper;->enabled:Z

    const/4 v5, 0x0

    if-nez v4, :cond_0

    new-instance v0, Lcn/mhook/sodump/core/SoDumper$DumpResult;

    invoke-direct {v0, v5, v15, v3}, Lcn/mhook/sodump/core/SoDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object v0

    :cond_0
    if-nez p3, :cond_1

    .line 99
    new-instance v4, Lcn/mhook/sodump/core/RootShell$Su;

    invoke-direct {v4}, Lcn/mhook/sodump/core/RootShell$Su;-><init>()V

    move-object v8, v4

    goto :goto_0

    :cond_1
    move-object/from16 v8, p3

    .line 100
    :goto_0
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v15}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_2

    .line 101
    new-instance v0, Lcn/mhook/sodump/core/SoDumper$DumpResult;

    invoke-direct {v0, v5, v15, v3}, Lcn/mhook/sodump/core/SoDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object v0

    .line 103
    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_3

    .line 104
    new-instance v0, Lcn/mhook/sodump/core/SoDumper$DumpResult;

    invoke-direct {v0, v5, v15, v3}, Lcn/mhook/sodump/core/SoDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object v0

    .line 110
    :cond_3
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 112
    :try_start_0
    new-instance v4, Ljava/io/OutputStreamWriter;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v7, "UTF-8"

    invoke-direct {v4, v6, v7}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3f
    .catchall {:try_start_0 .. :try_end_0} :catchall_14

    .line 113
    :try_start_1
    const-string v6, "package\tpid\tfile\tsource_path\tmap_range\telf_class\tmachine\torigin\tsize\tsha256\ttruncated\trepaired\terror\n"

    invoke-virtual {v4, v6}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 115
    invoke-virtual {v4}, Ljava/io/Writer;->flush()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3e
    .catchall {:try_start_1 .. :try_end_1} :catchall_13

    if-gtz p1, :cond_4

    move-object v6, v3

    .line 118
    :try_start_2
    const-string v3, ""
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_c
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v1, v4

    :try_start_3
    const-string v4, ""
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_b
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move v7, v5

    :try_start_4
    const-string v5, ""
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_a
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object v8, v6

    :try_start_5
    const-string v6, ""
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_9
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move v9, v7

    :try_start_6
    const-string v7, ""
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_8
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-object v10, v8

    :try_start_7
    const-string v8, "error"
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move v11, v9

    :try_start_8
    const-string v9, "0"
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    move-object v12, v10

    :try_start_9
    const-string v10, ""
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move v13, v11

    :try_start_a
    const-string v11, "false"
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    move-object v14, v12

    :try_start_b
    const-string v12, "false"
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    move/from16 v16, v13

    :try_start_c
    const-string v13, "invalid pid"
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    move-object/from16 p2, v2

    move-object/from16 v17, v14

    move/from16 v2, p1

    move-object v14, v1

    move-object/from16 v1, p0

    :try_start_d
    invoke-static/range {v1 .. v13}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 120
    new-instance v0, Lcn/mhook/sodump/core/SoDumper$DumpResult;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1
    .catchall {:try_start_d .. :try_end_d} :catchall_12

    move-object/from16 v3, v17

    const/4 v13, 0x0

    :try_start_e
    invoke-direct {v0, v13, v15, v3}, Lcn/mhook/sodump/core/SoDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3d
    .catchall {:try_start_e .. :try_end_e} :catchall_12

    .line 249
    :try_start_f
    invoke-virtual {v14}, Ljava/io/Writer;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_0

    .line 253
    :catch_0
    invoke-static/range {p2 .. p2}, Lcn/mhook/sodump/core/SoDumper;->deleteRecursively(Ljava/io/File;)V

    return-object v0

    :catch_1
    move-exception v0

    move-object/from16 v3, v17

    const/4 v13, 0x0

    goto/16 :goto_38

    :catch_2
    move-exception v0

    move-object/from16 p2, v2

    move-object v3, v14

    move/from16 v13, v16

    goto :goto_1

    :catch_3
    move-exception v0

    move-object/from16 p2, v2

    move-object v3, v14

    :goto_1
    move/from16 v2, p1

    move-object v14, v1

    goto/16 :goto_38

    :catch_4
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    goto :goto_2

    :catch_5
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    move v13, v11

    :goto_2
    move-object v3, v12

    goto :goto_4

    :catch_6
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    move-object v3, v10

    move v13, v11

    goto :goto_4

    :catch_7
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    move v13, v9

    move-object v3, v10

    goto :goto_4

    :catch_8
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    move-object v3, v8

    move v13, v9

    goto :goto_4

    :catch_9
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    move v13, v7

    move-object v3, v8

    goto :goto_4

    :catch_a
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    move-object v3, v6

    move v13, v7

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    goto/16 :goto_37

    :catch_b
    move-exception v0

    move-object v14, v1

    move-object/from16 p2, v2

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object/from16 p2, v2

    move-object v14, v4

    goto/16 :goto_37

    :catch_c
    move-exception v0

    move-object/from16 p2, v2

    move-object v14, v4

    :goto_3
    move v13, v5

    move-object v3, v6

    :goto_4
    move/from16 v2, p1

    goto/16 :goto_38

    :cond_4
    move-object/from16 p2, v2

    move v13, v5

    move-object v11, v14

    move/from16 v2, p1

    move-object v14, v4

    .line 123
    :try_start_10
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/maps 2>/dev/null"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v4, 0x3a98

    invoke-interface {v8, v1, v4, v5}, Lcn/mhook/sodump/core/RootShell;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    move-result-object v1

    .line 124
    iget-object v4, v1, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    invoke-static {v4}, Lcn/mhook/sodump/core/MapsEntry;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 125
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_3d
    .catchall {:try_start_10 .. :try_end_10} :catchall_12

    if-eqz v5, :cond_5

    move-object v12, v3

    .line 126
    :try_start_11
    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    const-string v8, "error"

    const-string v9, "0"

    const-string v10, ""

    const-string v11, "false"
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_3c
    .catchall {:try_start_11 .. :try_end_11} :catchall_12

    move-object/from16 v17, v12

    :try_start_12
    const-string v12, "false"
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_10
    .catchall {:try_start_12 .. :try_end_12} :catchall_12

    :try_start_13
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    .line 127
    invoke-static {v0}, Lcn/mhook/sodump/core/SoDumper;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_f
    .catchall {:try_start_13 .. :try_end_13} :catchall_12

    move-object/from16 v1, p0

    move-object/from16 v18, v17

    .line 126
    :try_start_14
    invoke-static/range {v1 .. v13}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 128
    new-instance v0, Lcn/mhook/sodump/core/SoDumper$DumpResult;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_e
    .catchall {:try_start_14 .. :try_end_14} :catchall_12

    move-object/from16 v12, v18

    const/4 v13, 0x0

    :try_start_15
    invoke-direct {v0, v13, v15, v12}, Lcn/mhook/sodump/core/SoDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_3c
    .catchall {:try_start_15 .. :try_end_15} :catchall_12

    .line 249
    :try_start_16
    invoke-virtual {v14}, Ljava/io/Writer;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_d

    .line 253
    :catch_d
    invoke-static/range {p2 .. p2}, Lcn/mhook/sodump/core/SoDumper;->deleteRecursively(Ljava/io/File;)V

    return-object v0

    :catch_e
    move-exception v0

    move-object/from16 v12, v18

    goto :goto_5

    :catch_f
    move-exception v0

    move-object/from16 v12, v17

    :goto_5
    const/4 v13, 0x0

    goto/16 :goto_35

    :catch_10
    move-exception v0

    move-object/from16 v12, v17

    goto/16 :goto_35

    :cond_5
    move-object v12, v3

    .line 131
    :try_start_17
    invoke-static {v4}, Lcn/mhook/sodump/core/SoDumper;->collectGroups(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 132
    new-instance v1, Lcn/mhook/sodump/core/ProcessMemory;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_3c
    .catchall {:try_start_17 .. :try_end_17} :catchall_12

    move-object/from16 v3, p2

    :try_start_18
    invoke-direct {v1, v2, v3, v8}, Lcn/mhook/sodump/core/ProcessMemory;-><init>(ILjava/io/File;Lcn/mhook/sodump/core/RootShell;)V

    .line 135
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    .line 136
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v22
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_3b
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    move v7, v13

    const-wide/16 v23, 0x0

    :goto_6
    :try_start_19
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v0
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_3a
    .catchall {:try_start_19 .. :try_end_19} :catchall_11

    if-eqz v0, :cond_16

    :try_start_1a
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcn/mhook/sodump/core/SoDumper$Group;

    .line 137
    invoke-static {}, Lcn/mhook/sodump/SoDumpHook;->cancelled()Z

    move-result v0

    if-eqz v0, :cond_6

    goto/16 :goto_31

    :cond_6
    const/16 v0, 0x40

    if-ge v13, v0, :cond_16

    const-wide/32 v25, 0x40000000

    cmp-long v16, v23, v25

    if-ltz v16, :cond_7

    goto/16 :goto_31

    :cond_7
    add-int/lit8 v5, v13, 0x1

    .line 140
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v13, v0}, Lcn/mhook/sodump/SoDumpHook;->progress(II)V

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[so] "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "/"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v10, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V

    .line 145
    iget-object v0, v10, Lcn/mhook/sodump/core/SoDumper$Group;->maps:Ljava/util/List;

    invoke-static {v0}, Lcn/mhook/sodump/core/SoDumper;->sortedByOffset(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_33
    .catchall {:try_start_1a .. :try_end_1a} :catchall_10

    if-eqz v6, :cond_b

    :try_start_1b
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcn/mhook/sodump/core/MapsEntry;

    move-object/from16 p3, v0

    move-object/from16 v16, v1

    .line 146
    invoke-virtual {v6}, Lcn/mhook/sodump/core/MapsEntry;->size()J

    move-result-wide v0

    move/from16 v29, v4

    move/from16 v30, v5

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/32 v4, 0x10000

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/16 v1, 0x34

    if-ge v0, v1, :cond_8

    :goto_8
    move-object/from16 v0, p3

    move-object/from16 v1, v16

    move/from16 v4, v29

    move/from16 v5, v30

    goto :goto_7

    .line 148
    :cond_8
    new-array v4, v0, [B

    .line 149
    iget-wide v1, v6, Lcn/mhook/sodump/core/MapsEntry;->start:J

    const/16 v20, 0x0

    move/from16 v21, v0

    move-wide/from16 v17, v1

    move-object/from16 v19, v4

    invoke-virtual/range {v16 .. v21}, Lcn/mhook/sodump/core/ProcessMemory;->read(J[BII)I

    move-result v0

    move-object/from16 v1, v19

    const/16 v5, 0x34

    if-lt v0, v5, :cond_a

    .line 150
    invoke-static {v1, v0}, Lcn/mhook/sodump/core/SoDumper;->isElf([BI)Z

    move-result v2
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_12
    .catchall {:try_start_1b .. :try_end_1b} :catchall_11

    if-nez v2, :cond_9

    goto :goto_9

    .line 152
    :cond_9
    :try_start_1c
    invoke-static {v1, v0}, Lcn/mhook/sodump/core/ElfImage;->parse([BI)Lcn/mhook/sodump/core/ElfImage;

    move-result-object v0

    .line 153
    iget-wide v1, v6, Lcn/mhook/sodump/core/MapsEntry;->start:J

    invoke-virtual {v0, v1, v2}, Lcn/mhook/sodump/core/ElfImage;->findLoadBias(J)J
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_11
    .catchall {:try_start_1c .. :try_end_1c} :catchall_11

    move-object v1, v0

    move-object v4, v6

    goto :goto_a

    :catch_11
    :cond_a
    :goto_9
    move/from16 v2, p1

    goto :goto_8

    :catch_12
    move-exception v0

    move-object/from16 v20, v3

    move-object v1, v12

    move-object v10, v14

    move v14, v7

    goto/16 :goto_3a

    :cond_b
    move-object/from16 v16, v1

    move/from16 v29, v4

    move/from16 v30, v5

    const/4 v1, 0x0

    const/4 v4, 0x0

    :goto_a
    if-eqz v1, :cond_15

    if-nez v4, :cond_c

    goto/16 :goto_2a

    .line 168
    :cond_c
    :try_start_1d
    invoke-virtual {v1}, Lcn/mhook/sodump/core/ElfImage;->getElfClass()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    .line 169
    invoke-virtual {v1}, Lcn/mhook/sodump/core/ElfImage;->getMachine()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_33
    .catchall {:try_start_1d .. :try_end_1d} :catchall_10

    .line 173
    :try_start_1e
    iget-object v0, v10, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    invoke-static {v0, v3, v13, v8}, Lcn/mhook/sodump/core/SoDumper;->copyFileBacked(Ljava/lang/String;Ljava/io/File;ILcn/mhook/sodump/core/RootShell;)Lcn/mhook/sodump/core/SoDumper$Saved;

    move-result-object v5
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_23
    .catchall {:try_start_1e .. :try_end_1e} :catchall_7

    if-eqz v5, :cond_f

    .line 175
    :try_start_1f
    iget-object v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->file:Ljava/io/File;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_22
    .catchall {:try_start_1f .. :try_end_1f} :catchall_7

    move-object/from16 p3, v1

    :try_start_20
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->size:J

    .line 176
    iget-object v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->file:Ljava/io/File;

    invoke-static {v0}, Lcn/mhook/sodump/core/SoDumper;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->sha256:Ljava/lang/String;

    .line 177
    iget-wide v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->size:J
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_21
    .catchall {:try_start_20 .. :try_end_20} :catchall_7

    const-wide/32 v17, 0x10000000

    cmp-long v0, v0, v17

    if-gtz v0, :cond_e

    :try_start_21
    iget-wide v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->size:J

    add-long v0, v23, v0

    cmp-long v0, v0, v25

    if-lez v0, :cond_d

    goto/16 :goto_e

    .line 184
    :cond_d
    iget-object v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->file:Ljava/io/File;

    iget-object v1, v10, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_16
    .catchall {:try_start_21 .. :try_end_21} :catchall_3

    move-object/from16 v17, v2

    :try_start_22
    iget-object v2, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->sha256:Ljava/lang/String;

    invoke-static {v0, v1, v11, v2, v15}, Lcn/mhook/sodump/core/SoDumper;->finishRename(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->file:Ljava/io/File;

    .line 185
    iput-object v11, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->origin:Ljava/lang/String;

    .line 186
    iget-wide v0, v5, Lcn/mhook/sodump/core/SoDumper$Saved;->size:J
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_15
    .catchall {:try_start_22 .. :try_end_22} :catchall_3

    add-long v23, v23, v0

    add-int/lit8 v18, v7, 0x1

    move-object v1, v10

    move-object v10, v3

    move-object v3, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v15

    move-object v15, v1

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object v7, v5

    move-object v5, v6

    move-object/from16 v6, v17

    const-wide/16 v27, 0x0

    .line 188
    :try_start_23
    invoke-static/range {v1 .. v7}, Lcn/mhook/sodump/core/SoDumper;->savedRow(Ljava/lang/String;ILcn/mhook/sodump/core/SoDumper$Group;Lcn/mhook/sodump/core/MapsEntry;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/sodump/core/SoDumper$Saved;)Ljava/lang/String;

    move-result-object v0
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_14
    .catchall {:try_start_23 .. :try_end_23} :catchall_2

    move-object v1, v3

    move-object v2, v7

    move-object v6, v5

    :try_start_24
    invoke-virtual {v14, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 189
    invoke-virtual {v14}, Ljava/io/Writer;->flush()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_13
    .catchall {:try_start_24 .. :try_end_24} :catchall_2

    move-object/from16 v21, v4

    move-object/from16 v19, v8

    move-object/from16 v20, v10

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v7, v17

    move/from16 v33, v18

    move-object v10, v2

    move-object/from16 v17, v14

    move-object/from16 v18, v15

    move-object v14, v1

    move-object v15, v9

    goto/16 :goto_17

    :catch_13
    move-exception v0

    goto :goto_b

    :catchall_2
    move-exception v0

    goto :goto_c

    :catch_14
    move-exception v0

    move-object v1, v3

    move-object/from16 v17, v6

    move-object v2, v7

    move-object v6, v5

    :goto_b
    move-object/from16 v31, v2

    move-object/from16 v21, v4

    move-object/from16 v19, v8

    move-object/from16 v20, v10

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v7, v17

    move/from16 v33, v18

    goto/16 :goto_12

    :catch_15
    move-exception v0

    move-object/from16 v1, v16

    move-object/from16 v16, v15

    move-object v15, v1

    goto :goto_d

    :catchall_3
    move-exception v0

    move-object v10, v3

    :goto_c
    move-object/from16 v20, v10

    goto/16 :goto_3c

    :catch_16
    move-exception v0

    move-object/from16 v1, v16

    move-object/from16 v16, v15

    move-object v15, v1

    move-object/from16 v17, v2

    :goto_d
    move-object v2, v5

    move-object v1, v10

    const-wide/16 v27, 0x0

    move-object v10, v3

    goto/16 :goto_13

    :cond_e
    :goto_e
    move-object/from16 v1, v16

    move-object/from16 v16, v15

    move-object v15, v1

    move-object/from16 v17, v2

    move-object v2, v5

    move-object v1, v10

    const-wide/16 v27, 0x0

    move-object v10, v3

    .line 178
    :try_start_25
    iget-object v0, v2, Lcn/mhook/sodump/core/SoDumper$Saved;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 179
    const-string v3, ""
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_20
    .catchall {:try_start_25 .. :try_end_25} :catchall_6

    move-object v5, v4

    :try_start_26
    iget-object v4, v1, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_1f
    .catchall {:try_start_26 .. :try_end_26} :catchall_6

    move-object/from16 v18, v5

    :try_start_27
    invoke-virtual/range {v18 .. v18}, Lcn/mhook/sodump/core/MapsEntry;->range()Ljava/lang/String;

    move-result-object v5
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_1e
    .catchall {:try_start_27 .. :try_end_27} :catchall_6

    move-object/from16 v19, v8

    :try_start_28
    const-string v8, "error"
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_1d
    .catchall {:try_start_28 .. :try_end_28} :catchall_6

    move-object/from16 v20, v1

    :try_start_29
    iget-wide v0, v2, Lcn/mhook/sodump/core/SoDumper$Saved;->size:J

    .line 180
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_1c
    .catchall {:try_start_29 .. :try_end_29} :catchall_6

    move-object v1, v10

    :try_start_2a
    const-string v10, ""
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_1b
    .catchall {:try_start_2a .. :try_end_2a} :catchall_5

    move-object/from16 v21, v11

    :try_start_2b
    const-string v11, "false"
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_1a
    .catchall {:try_start_2b .. :try_end_2b} :catchall_5

    move-object/from16 v31, v12

    :try_start_2c
    const-string v12, "false"
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_19
    .catchall {:try_start_2c .. :try_end_2c} :catchall_5

    move/from16 v32, v13

    :try_start_2d
    const-string/jumbo v13, "size budget exceeded"
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_18
    .catchall {:try_start_2d .. :try_end_2d} :catchall_5

    move/from16 v33, v7

    move-object/from16 v7, v17

    move-object/from16 v34, v31

    move/from16 v35, v32

    move-object/from16 v31, v2

    move-object/from16 v17, v14

    move-object/from16 v14, v20

    move-object/from16 v32, v21

    move/from16 v2, p1

    move-object/from16 v20, v1

    move-object/from16 v21, v18

    move-object/from16 v1, p0

    move-object/from16 v18, v15

    move-object v15, v9

    move-object v9, v0

    .line 179
    :try_start_2e
    invoke-static/range {v1 .. v13}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_17
    .catchall {:try_start_2e .. :try_end_2e} :catchall_4

    const/4 v10, 0x0

    goto/16 :goto_17

    :catchall_4
    move-exception v0

    goto/16 :goto_19

    :catch_17
    move-exception v0

    goto/16 :goto_1a

    :catch_18
    move-exception v0

    move/from16 v33, v7

    move-object/from16 v7, v17

    move-object/from16 v34, v31

    move/from16 v35, v32

    move-object/from16 v31, v2

    move-object/from16 v17, v14

    move-object/from16 v14, v20

    move-object/from16 v32, v21

    move-object/from16 v20, v1

    move-object/from16 v21, v18

    goto :goto_10

    :catch_19
    move-exception v0

    move/from16 v33, v7

    move/from16 v35, v13

    move-object/from16 v7, v17

    move-object/from16 v32, v21

    move-object/from16 v34, v31

    move-object/from16 v31, v2

    goto :goto_f

    :catch_1a
    move-exception v0

    move-object/from16 v31, v2

    move/from16 v33, v7

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v7, v17

    move-object/from16 v32, v21

    :goto_f
    move-object/from16 v17, v14

    move-object/from16 v21, v18

    move-object/from16 v14, v20

    move-object/from16 v20, v1

    :goto_10
    move-object/from16 v18, v15

    goto/16 :goto_16

    :catchall_5
    move-exception v0

    move-object/from16 v20, v1

    goto/16 :goto_18

    :catch_1b
    move-exception v0

    move-object/from16 v31, v2

    move/from16 v33, v7

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v7, v17

    move-object/from16 v21, v18

    move-object/from16 v17, v14

    move-object/from16 v18, v15

    move-object/from16 v14, v20

    move-object/from16 v20, v1

    goto/16 :goto_16

    :catch_1c
    move-exception v0

    move-object/from16 v31, v2

    move/from16 v33, v7

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v7, v17

    move-object/from16 v21, v18

    move-object/from16 v17, v14

    move-object/from16 v18, v15

    move-object/from16 v14, v20

    move-object v15, v9

    move-object/from16 v20, v10

    goto/16 :goto_1a

    :catch_1d
    move-exception v0

    move-object/from16 v31, v2

    move/from16 v33, v7

    goto :goto_11

    :catch_1e
    move-exception v0

    move-object/from16 v31, v2

    move/from16 v33, v7

    move-object/from16 v19, v8

    :goto_11
    move-object/from16 v20, v10

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v7, v17

    move-object/from16 v21, v18

    :goto_12
    move-object/from16 v17, v14

    move-object/from16 v18, v15

    move-object v14, v1

    goto :goto_16

    :catch_1f
    move-exception v0

    move-object/from16 v31, v2

    move-object/from16 v21, v5

    goto :goto_14

    :catchall_6
    move-exception v0

    move-object/from16 v20, v10

    goto/16 :goto_18

    :catch_20
    move-exception v0

    :goto_13
    move-object/from16 v31, v2

    move-object/from16 v21, v4

    :goto_14
    move/from16 v33, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v10

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v18, v15

    move-object/from16 v7, v17

    move-object v15, v9

    move-object/from16 v17, v14

    move-object v14, v1

    goto/16 :goto_1a

    :catch_21
    move-exception v0

    goto :goto_15

    :catch_22
    move-exception v0

    move-object/from16 p3, v1

    :goto_15
    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move-object/from16 v31, v5

    move/from16 v33, v7

    move-object/from16 v19, v8

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v17, v14

    move-object/from16 v18, v16

    const-wide/16 v27, 0x0

    move-object v7, v2

    move-object v14, v10

    move-object/from16 v16, v15

    :goto_16
    move-object v15, v9

    goto :goto_1a

    :cond_f
    move-object/from16 p3, v1

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move-object/from16 v31, v5

    move/from16 v33, v7

    move-object/from16 v19, v8

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v17, v14

    move-object/from16 v18, v16

    const-wide/16 v27, 0x0

    move-object v7, v2

    move-object v14, v10

    move-object/from16 v16, v15

    move-object v15, v9

    move-object/from16 v10, v31

    :goto_17
    move/from16 v2, p1

    move-object v8, v10

    goto :goto_1b

    :catchall_7
    move-exception v0

    move-object/from16 v20, v3

    :goto_18
    move-object/from16 v17, v14

    :goto_19
    move-object/from16 v10, v17

    goto/16 :goto_3d

    :catch_23
    move-exception v0

    move-object/from16 p3, v1

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move/from16 v33, v7

    move-object/from16 v19, v8

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v17, v14

    move-object/from16 v18, v16

    const-wide/16 v27, 0x0

    move-object v7, v2

    move-object v14, v10

    move-object/from16 v16, v15

    move-object v15, v9

    const/16 v31, 0x0

    .line 193
    :goto_1a
    :try_start_2f
    const-string v3, ""

    iget-object v4, v14, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    invoke-virtual/range {v21 .. v21}, Lcn/mhook/sodump/core/MapsEntry;->range()Ljava/lang/String;

    move-result-object v5

    const-string v8, "error"

    const-string v9, "0"

    const-string v10, ""

    const-string v11, "false"

    const-string v12, "false"

    .line 194
    invoke-static {v0}, Lcn/mhook/sodump/core/SoDumper;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v1, p0

    move/from16 v2, p1

    .line 193
    invoke-static/range {v1 .. v13}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v8, v31

    .line 197
    :goto_1b
    new-instance v9, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "memory_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, v35

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_31
    .catchall {:try_start_2f .. :try_end_2f} :catchall_e

    move-object/from16 v10, v20

    :try_start_30
    invoke-direct {v9, v10, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_d

    cmp-long v0, v23, v25

    if-gez v0, :cond_13

    .line 199
    :try_start_31
    invoke-virtual/range {p3 .. p3}, Lcn/mhook/sodump/core/ElfImage;->getLayoutSize()J

    move-result-wide v0
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_2a
    .catchall {:try_start_31 .. :try_end_31} :catchall_a

    sub-long v25, v25, v23

    cmp-long v0, v0, v25

    if-lez v0, :cond_10

    move-object/from16 v4, p3

    move-object v1, v14

    move-object/from16 v14, v16

    move-object/from16 v2, v17

    move-object/from16 v11, v18

    move-object/from16 v18, v21

    goto/16 :goto_20

    :cond_10
    move-object/from16 v4, v21

    .line 205
    :try_start_32
    iget-wide v0, v4, Lcn/mhook/sodump/core/MapsEntry;->start:J

    move-object/from16 v3, p3

    invoke-virtual {v3, v0, v1}, Lcn/mhook/sodump/core/ElfImage;->findLoadBias(J)J

    move-result-wide v0
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_29
    .catchall {:try_start_32 .. :try_end_32} :catchall_a

    move-object/from16 v11, v18

    .line 206
    :try_start_33
    invoke-virtual {v3, v9, v11, v0, v1}, Lcn/mhook/sodump/core/ElfImage;->rebuild(Ljava/io/File;Lcn/mhook/sodump/core/ElfImage$MemoryReader;J)Lcn/mhook/sodump/core/ElfImage$Result;

    move-result-object v0

    .line 207
    iget-wide v12, v0, Lcn/mhook/sodump/core/ElfImage$Result;->capturedBytes:J

    const-wide/16 v20, 0x34

    cmp-long v1, v12, v20

    if-ltz v1, :cond_12

    .line 208
    invoke-static {v9}, Lcn/mhook/sodump/core/SoDumper;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_33} :catch_28
    .catchall {:try_start_33 .. :try_end_33} :catchall_a

    if-eqz v8, :cond_11

    .line 209
    :try_start_34
    iget-object v3, v8, Lcn/mhook/sodump/core/SoDumper$Saved;->sha256:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 210
    invoke-virtual {v9}, Ljava/io/File;->delete()Z
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_24
    .catchall {:try_start_34 .. :try_end_34} :catchall_8

    move-object/from16 v14, v16

    move-object/from16 v2, v17

    goto :goto_1c

    :catchall_8
    move-exception v0

    move-object/from16 v20, v10

    goto/16 :goto_19

    :catch_24
    move-exception v0

    move-object/from16 v18, v4

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    move-object/from16 v20, v10

    move-object/from16 v21, v17

    const/16 v26, 0x0

    move-object/from16 v17, v11

    goto/16 :goto_26

    :cond_11
    move-object v5, v6

    move-object v6, v7

    .line 212
    :try_start_35
    new-instance v7, Lcn/mhook/sodump/core/SoDumper$Saved;

    const/4 v12, 0x0

    invoke-direct {v7, v12}, Lcn/mhook/sodump/core/SoDumper$Saved;-><init>(Lcn/mhook/sodump/core/SoDumper-IA;)V

    .line 213
    iget-object v3, v14, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    const-string v13, "mem"
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_35} :catch_27
    .catchall {:try_start_35 .. :try_end_35} :catchall_a

    move-object/from16 v20, v14

    move-object/from16 v14, v16

    :try_start_36
    invoke-static {v9, v3, v13, v1, v14}, Lcn/mhook/sodump/core/SoDumper;->finishRename(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    iput-object v3, v7, Lcn/mhook/sodump/core/SoDumper$Saved;->file:Ljava/io/File;

    .line 214
    iget-wide v12, v0, Lcn/mhook/sodump/core/ElfImage$Result;->size:J

    iput-wide v12, v7, Lcn/mhook/sodump/core/SoDumper$Saved;->size:J

    .line 215
    iput-object v1, v7, Lcn/mhook/sodump/core/SoDumper$Saved;->sha256:Ljava/lang/String;

    .line 216
    iget-boolean v1, v0, Lcn/mhook/sodump/core/ElfImage$Result;->truncated:Z

    iput-boolean v1, v7, Lcn/mhook/sodump/core/SoDumper$Saved;->truncated:Z

    .line 217
    iget-boolean v0, v0, Lcn/mhook/sodump/core/ElfImage$Result;->repaired:Z

    iput-boolean v0, v7, Lcn/mhook/sodump/core/SoDumper$Saved;->repaired:Z

    .line 218
    const-string v0, "memory"

    iput-object v0, v7, Lcn/mhook/sodump/core/SoDumper$Saved;->origin:Ljava/lang/String;

    .line 219
    iget-wide v0, v7, Lcn/mhook/sodump/core/SoDumper$Saved;->size:J
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_26
    .catchall {:try_start_36 .. :try_end_36} :catchall_a

    add-long v23, v23, v0

    add-int/lit8 v33, v33, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, v20

    .line 221
    :try_start_37
    invoke-static/range {v1 .. v7}, Lcn/mhook/sodump/core/SoDumper;->savedRow(Ljava/lang/String;ILcn/mhook/sodump/core/SoDumper$Group;Lcn/mhook/sodump/core/MapsEntry;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/sodump/core/SoDumper$Saved;)Ljava/lang/String;

    move-result-object v0
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_37} :catch_25
    .catchall {:try_start_37 .. :try_end_37} :catchall_a

    move-object v1, v3

    move-object/from16 v18, v4

    move-object v7, v6

    move-object v6, v5

    move-object/from16 v2, v17

    :try_start_38
    invoke-virtual {v2, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 222
    invoke-virtual {v2}, Ljava/io/Writer;->flush()V

    :goto_1c
    move-object/from16 v21, v2

    move-object/from16 v20, v10

    move-object/from16 v17, v11

    move-object/from16 v16, v14

    const/16 v26, 0x0

    goto/16 :goto_27

    :catch_25
    move-exception v0

    move-object v1, v3

    move-object/from16 v18, v4

    move-object v7, v6

    move-object/from16 v2, v17

    goto :goto_1d

    :catch_26
    move-exception v0

    move-object/from16 v18, v4

    move-object v7, v6

    move-object/from16 v2, v17

    move-object/from16 v1, v20

    :goto_1d
    move-object v6, v5

    goto/16 :goto_21

    :catch_27
    move-exception v0

    move-object/from16 v18, v4

    move-object v7, v6

    move-object v1, v14

    move-object/from16 v14, v16

    move-object/from16 v2, v17

    move-object v6, v5

    goto :goto_1f

    :cond_12
    move-object/from16 v18, v4

    move-object v1, v14

    move-object/from16 v14, v16

    move-object/from16 v2, v17

    .line 207
    new-instance v0, Ljava/io/IOException;

    const-string v3, "no PT_LOAD data captured"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_38} :catch_2f
    .catchall {:try_start_38 .. :try_end_38} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_1e

    :catch_28
    move-exception v0

    move-object/from16 v18, v4

    move-object v1, v14

    move-object/from16 v14, v16

    move-object/from16 v2, v17

    goto :goto_1f

    :catch_29
    move-exception v0

    move-object v1, v14

    move-object/from16 v14, v16

    move-object/from16 v2, v17

    move-object/from16 v11, v18

    move-object/from16 v18, v4

    goto :goto_1f

    :catchall_a
    move-exception v0

    move-object/from16 v2, v17

    :goto_1e
    move-object/from16 v20, v10

    move-object v10, v2

    goto/16 :goto_3d

    :catch_2a
    move-exception v0

    move-object v1, v14

    move-object/from16 v14, v16

    move-object/from16 v2, v17

    move-object/from16 v11, v18

    move-object/from16 v18, v21

    :goto_1f
    move-object/from16 v21, v2

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    move-object/from16 v20, v10

    move-object/from16 v17, v11

    goto/16 :goto_24

    :cond_13
    move-object v1, v14

    move-object/from16 v14, v16

    move-object/from16 v2, v17

    move-object/from16 v11, v18

    move-object/from16 v18, v21

    move-object/from16 v4, p3

    .line 200
    :goto_20
    :try_start_39
    const-string v3, ""

    move-object v5, v4

    iget-object v4, v1, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    move-object v12, v5

    invoke-virtual/range {v18 .. v18}, Lcn/mhook/sodump/core/MapsEntry;->range()Ljava/lang/String;

    move-result-object v5
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_39} :catch_2f
    .catchall {:try_start_39 .. :try_end_39} :catchall_c

    move-object/from16 v31, v8

    :try_start_3a
    const-string v8, "error"

    .line 201
    invoke-virtual {v12}, Lcn/mhook/sodump/core/ElfImage;->getLayoutSize()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3a} :catch_2e
    .catchall {:try_start_3a .. :try_end_3a} :catchall_c

    move-object/from16 v20, v10

    :try_start_3b
    const-string v10, ""
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3b} :catch_2d
    .catchall {:try_start_3b .. :try_end_3b} :catchall_b

    move-object/from16 v16, v11

    :try_start_3c
    const-string/jumbo v11, "true"

    const-string v12, "false"

    const-string/jumbo v13, "size budget exceeded"
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3c} :catch_2c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_b

    move-object/from16 v21, v2

    move-object/from16 v25, v9

    move-object/from16 v17, v16

    const/16 v26, 0x0

    move/from16 v2, p1

    move-object v9, v0

    move-object/from16 v16, v14

    move-object v14, v1

    move-object/from16 v1, p0

    .line 200
    :try_start_3d
    invoke-static/range {v1 .. v13}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_3d} :catch_2b
    .catchall {:try_start_3d .. :try_end_3d} :catchall_f

    goto/16 :goto_2b

    :catch_2b
    move-exception v0

    goto :goto_26

    :catch_2c
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v25, v9

    move-object/from16 v17, v16

    const/16 v26, 0x0

    move-object/from16 v16, v14

    goto :goto_25

    :catchall_b
    move-exception v0

    move-object/from16 v21, v2

    goto/16 :goto_2e

    :catch_2d
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v25, v9

    goto :goto_23

    :catch_2e
    move-exception v0

    move-object/from16 v21, v2

    goto :goto_22

    :catchall_c
    move-exception v0

    move-object/from16 v21, v2

    move-object/from16 v20, v10

    goto/16 :goto_2e

    :catch_2f
    move-exception v0

    :goto_21
    move-object/from16 v21, v2

    move-object/from16 v31, v8

    :goto_22
    move-object/from16 v25, v9

    move-object/from16 v20, v10

    :goto_23
    move-object/from16 v17, v11

    move-object/from16 v16, v14

    :goto_24
    const/16 v26, 0x0

    :goto_25
    move-object v14, v1

    .line 225
    :goto_26
    :try_start_3e
    invoke-virtual/range {v25 .. v25}, Ljava/io/File;->delete()Z

    if-nez v31, :cond_14

    .line 227
    const-string v3, ""

    iget-object v4, v14, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    invoke-virtual/range {v18 .. v18}, Lcn/mhook/sodump/core/MapsEntry;->range()Ljava/lang/String;

    move-result-object v5

    const-string v8, "error"

    const-string v9, "0"

    const-string v10, ""

    const-string/jumbo v11, "true"

    const-string v12, "false"

    .line 228
    invoke-static {v0}, Lcn/mhook/sodump/core/SoDumper;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v1, p0

    move/from16 v2, p1

    .line 227
    invoke-static/range {v1 .. v13}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14
    :goto_27
    move/from16 v7, v33

    move/from16 v2, p1

    move-object v9, v15

    move-object/from16 v15, v16

    move-object/from16 v1, v17

    move-object/from16 v8, v19

    move-object/from16 v3, v20

    move-object/from16 v14, v21

    move/from16 v4, v29

    move/from16 v13, v30

    move-object/from16 v11, v32

    goto/16 :goto_2c

    :catchall_d
    move-exception v0

    move-object/from16 v20, v10

    goto :goto_28

    :catch_30
    move-exception v0

    move-object/from16 v20, v10

    goto :goto_29

    :catchall_e
    move-exception v0

    :goto_28
    move-object/from16 v21, v17

    goto/16 :goto_2e

    :catch_31
    move-exception v0

    :goto_29
    move-object/from16 v21, v17

    goto :goto_2d

    :cond_15
    :goto_2a
    move-object/from16 v20, v3

    move/from16 v33, v7

    move-object/from16 v19, v8

    move-object/from16 v32, v11

    move-object/from16 v34, v12

    move-object/from16 v21, v14

    move-object/from16 v17, v16

    const/16 v26, 0x0

    const-wide/16 v27, 0x0

    move-object v14, v10

    move-object/from16 v16, v15

    move-object v15, v9

    .line 163
    const-string v3, ""

    iget-object v4, v14, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    invoke-static {v14}, Lcn/mhook/sodump/core/SoDumper;->range(Lcn/mhook/sodump/core/SoDumper$Group;)Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const-string v7, ""

    const-string v8, "error"

    const-string v9, "0"

    const-string v10, ""

    const-string/jumbo v11, "true"

    const-string v12, "false"

    const-string v13, "no valid ELF header/program table"

    move-object/from16 v1, p0

    move/from16 v2, p1

    invoke-static/range {v1 .. v13}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_3e} :catch_32
    .catchall {:try_start_3e .. :try_end_3e} :catchall_f

    :goto_2b
    move/from16 v2, p1

    move-object v9, v15

    move-object/from16 v15, v16

    move-object/from16 v1, v17

    move-object/from16 v8, v19

    move-object/from16 v3, v20

    move-object/from16 v14, v21

    move/from16 v4, v29

    move/from16 v13, v30

    move-object/from16 v11, v32

    move/from16 v7, v33

    :goto_2c
    move-object/from16 v12, v34

    goto/16 :goto_6

    :catchall_f
    move-exception v0

    goto :goto_2e

    :catch_32
    move-exception v0

    :goto_2d
    move-object/from16 v15, v16

    goto :goto_2f

    :catchall_10
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v21, v14

    :goto_2e
    move-object/from16 v10, v21

    goto/16 :goto_3d

    :catch_33
    move-exception v0

    move-object/from16 v20, v3

    move/from16 v33, v7

    move-object/from16 v34, v12

    move-object/from16 v21, v14

    move-object/from16 v16, v15

    :goto_2f
    move-object/from16 v10, v21

    :goto_30
    move/from16 v14, v33

    move-object/from16 v1, v34

    goto/16 :goto_3a

    :cond_16
    :goto_31
    move-object/from16 v20, v3

    move/from16 v33, v7

    move-object/from16 v34, v12

    move-object/from16 v21, v14

    move-object/from16 v16, v15

    move-object v15, v9

    .line 233
    :try_start_3f
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_32
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_3f} :catch_39
    .catchall {:try_start_3f .. :try_end_3f} :catchall_15

    if-eqz v1, :cond_17

    :try_start_40
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_40} :catch_35
    .catchall {:try_start_40 .. :try_end_40} :catchall_15

    move-object/from16 v14, v21

    :try_start_41
    invoke-virtual {v14, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_41} :catch_34
    .catchall {:try_start_41 .. :try_end_41} :catchall_17

    move-object/from16 v21, v14

    goto :goto_32

    :catch_34
    move-exception v0

    goto :goto_33

    :catch_35
    move-exception v0

    move-object/from16 v14, v21

    :goto_33
    move-object v10, v14

    move-object/from16 v15, v16

    goto :goto_30

    :cond_17
    move-object/from16 v14, v21

    .line 234
    :try_start_42
    invoke-virtual {v14}, Ljava/io/Writer;->flush()V

    .line 235
    new-instance v0, Lcn/mhook/sodump/core/SoDumper$DumpResult;
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_42} :catch_38
    .catchall {:try_start_42 .. :try_end_42} :catchall_17

    move-object/from16 v15, v16

    move/from16 v13, v33

    move-object/from16 v1, v34

    :try_start_43
    invoke-direct {v0, v13, v15, v1}, Lcn/mhook/sodump/core/SoDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_43} :catch_37
    .catchall {:try_start_43 .. :try_end_43} :catchall_17

    .line 249
    :try_start_44
    invoke-virtual {v14}, Ljava/io/Writer;->close()V
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_44} :catch_36

    .line 253
    :catch_36
    invoke-static/range {v20 .. v20}, Lcn/mhook/sodump/core/SoDumper;->deleteRecursively(Ljava/io/File;)V

    return-object v0

    :catch_37
    move-exception v0

    goto :goto_39

    :catch_38
    move-exception v0

    move-object/from16 v15, v16

    goto :goto_34

    :catch_39
    move-exception v0

    move-object/from16 v15, v16

    move-object/from16 v14, v21

    :goto_34
    move/from16 v13, v33

    move-object/from16 v1, v34

    goto :goto_39

    :catch_3a
    move-exception v0

    move-object/from16 v20, v3

    move v13, v7

    goto :goto_36

    :catchall_11
    move-exception v0

    move-object/from16 v20, v3

    goto/16 :goto_3c

    :catch_3b
    move-exception v0

    move-object/from16 v20, v3

    goto :goto_36

    :catch_3c
    move-exception v0

    :goto_35
    move-object/from16 v20, p2

    :goto_36
    move-object v1, v12

    goto :goto_39

    :catchall_12
    move-exception v0

    :goto_37
    move-object/from16 v20, p2

    goto/16 :goto_3c

    :catch_3d
    move-exception v0

    :goto_38
    move-object/from16 v20, p2

    move-object v1, v3

    goto :goto_39

    :catchall_13
    move-exception v0

    move-object/from16 v20, v2

    move-object v14, v4

    goto/16 :goto_3c

    :catch_3e
    move-exception v0

    move-object/from16 v20, v2

    move-object v1, v3

    move-object v14, v4

    move v13, v5

    :goto_39
    move-object v10, v14

    move v14, v13

    goto :goto_3a

    :catchall_14
    move-exception v0

    move-object/from16 v20, v2

    const/16 v26, 0x0

    move-object/from16 v10, v26

    goto/16 :goto_3d

    :catch_3f
    move-exception v0

    move-object/from16 v20, v2

    move-object v1, v3

    move v13, v5

    const/16 v26, 0x0

    move v14, v13

    move-object/from16 v10, v26

    :goto_3a
    if-eqz v10, :cond_18

    .line 239
    :try_start_45
    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    const-string v8, "error"

    const-string v9, "0"
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_45} :catch_41
    .catchall {:try_start_45 .. :try_end_45} :catchall_16

    move-object/from16 v21, v10

    :try_start_46
    const-string v10, ""

    const-string v11, "false"

    const-string v12, "false"

    .line 240
    invoke-static {v0}, Lcn/mhook/sodump/core/SoDumper;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v13
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_46} :catch_40
    .catchall {:try_start_46 .. :try_end_46} :catchall_15

    move/from16 v2, p1

    move-object/from16 v36, v1

    move v0, v14

    move-object/from16 v14, v21

    move-object/from16 v1, p0

    .line 239
    :try_start_47
    invoke-static/range {v1 .. v13}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 241
    invoke-virtual {v14}, Ljava/io/Writer;->flush()V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_47} :catch_42
    .catchall {:try_start_47 .. :try_end_47} :catchall_17

    goto :goto_3b

    :catchall_15
    move-exception v0

    move-object/from16 v14, v21

    goto :goto_3c

    :catch_40
    move-object/from16 v36, v1

    move v0, v14

    move-object/from16 v14, v21

    goto :goto_3b

    :catchall_16
    move-exception v0

    move-object v14, v10

    goto :goto_3d

    :catch_41
    :cond_18
    move-object/from16 v36, v1

    move v0, v14

    move-object v14, v10

    .line 245
    :catch_42
    :goto_3b
    :try_start_48
    new-instance v1, Lcn/mhook/sodump/core/SoDumper$DumpResult;

    move-object/from16 v12, v36

    invoke-direct {v1, v0, v15, v12}, Lcn/mhook/sodump/core/SoDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V
    :try_end_48
    .catchall {:try_start_48 .. :try_end_48} :catchall_17

    if-eqz v14, :cond_19

    .line 249
    :try_start_49
    invoke-virtual {v14}, Ljava/io/Writer;->close()V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_49} :catch_43

    .line 253
    :catch_43
    :cond_19
    invoke-static/range {v20 .. v20}, Lcn/mhook/sodump/core/SoDumper;->deleteRecursively(Ljava/io/File;)V

    return-object v1

    :catchall_17
    move-exception v0

    :goto_3c
    move-object v10, v14

    :goto_3d
    if-eqz v10, :cond_1a

    .line 249
    :try_start_4a
    invoke-virtual {v10}, Ljava/io/Writer;->close()V
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4a} :catch_44

    .line 253
    :catch_44
    :cond_1a
    invoke-static/range {v20 .. v20}, Lcn/mhook/sodump/core/SoDumper;->deleteRecursively(Ljava/io/File;)V

    .line 254
    throw v0
.end method

.method public static exportTo(Ljava/io/File;Ljava/io/File;)I
    .locals 6

    .line 294
    new-instance v0, Ljava/io/File;

    const-string/jumbo v1, "so"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 295
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    const/4 v2, 0x0

    if-nez p0, :cond_0

    return v2

    .line 296
    :cond_0
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 297
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-nez p1, :cond_1

    return v2

    .line 300
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    return v2

    .line 302
    :cond_2
    array-length v0, p1

    move v1, v2

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p1, v2

    .line 303
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    .line 305
    :cond_3
    :try_start_0
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcn/mhook/sodump/core/SoDumper;->copy(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    :catch_0
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v1
.end method

.method public static findPid(Ljava/lang/String;Lcn/mhook/sodump/core/RootShell;)I
    .locals 7

    const/4 v0, -0x1

    if-eqz p0, :cond_5

    .line 259
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    if-nez p1, :cond_1

    .line 260
    new-instance p1, Lcn/mhook/sodump/core/RootShell$Su;

    invoke-direct {p1}, Lcn/mhook/sodump/core/RootShell$Su;-><init>()V

    .line 262
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pidof "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/mhook/sodump/core/SoDumper;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " 2>/dev/null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x2710

    invoke-interface {p1, v1, v2, v3}, Lcn/mhook/sodump/core/RootShell;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    move-result-object v1

    .line 263
    iget-object v1, v1, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    invoke-static {v1}, Lcn/mhook/sodump/core/SoDumper;->firstPid(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_2

    return v1

    .line 266
    :cond_2
    const-string v1, "ps -A -o PID,NAME 2>/dev/null || ps 2>/dev/null"

    const-wide/16 v2, 0x3a98

    invoke-interface {p1, v1, v2, v3}, Lcn/mhook/sodump/core/RootShell;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    move-result-object p1

    .line 267
    iget-object p1, p1, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 268
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_5

    aget-object v4, p1, v3

    .line 269
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, "\\s+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 270
    array-length v5, v4

    const/4 v6, 0x2

    if-ge v5, v6, :cond_3

    goto :goto_1

    .line 271
    :cond_3
    array-length v5, v4

    add-int/lit8 v5, v5, -0x1

    aget-object v5, v4, v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_1

    .line 273
    :cond_4
    :try_start_0
    aget-object v4, v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return v0
.end method

.method private static finishRename(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2f

    .line 405
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/16 v1, 0x21

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 406
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 408
    :cond_0
    const-string v0, "[^A-Za-z0-9._-]"

    const-string v1, "_"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 409
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x50

    if-le v0, v1, :cond_2

    :cond_1
    const-string p1, "library"

    .line 410
    :cond_2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".so"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 411
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 414
    :cond_3
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "."

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 p2, 0xc

    invoke-virtual {p3, v2, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 415
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide p1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide p3

    cmp-long p1, p1, p3

    if-nez p1, :cond_4

    .line 416
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-object v0

    .line 419
    :cond_4
    invoke-virtual {p0, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 420
    invoke-static {p0, v0}, Lcn/mhook/sodump/core/SoDumper;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 421
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_5
    return-object v0
.end method

.method private static firstPid(Ljava/lang/String;)I
    .locals 4

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 282
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 284
    :try_start_0
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v3, :cond_1

    return v3

    :catch_0
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static isAppPath(Ljava/lang/String;)Z
    .locals 1

    .line 464
    const-string v0, "/data/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/mnt/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/storage/"

    .line 465
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/sdcard/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isElf([BI)Z
    .locals 3

    const/4 v0, 0x4

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    .line 446
    aget-byte p1, p0, v1

    and-int/lit16 p1, p1, 0xff

    const/16 v0, 0x7f

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    aget-byte v0, p0, p1

    const/16 v2, 0x45

    if-ne v0, v2, :cond_0

    const/4 v0, 0x2

    aget-byte v0, p0, v0

    const/16 v2, 0x4c

    if-ne v0, v2, :cond_0

    const/4 v0, 0x3

    aget-byte p0, p0, v0

    const/16 v0, 0x46

    if-ne p0, v0, :cond_0

    return p1

    :cond_0
    return v1
.end method

.method public static isEnabled()Z
    .locals 1

    .line 48
    sget-boolean v0, Lcn/mhook/sodump/core/SoDumper;->enabled:Z

    return v0
.end method

.method private static isSystemPath(Ljava/lang/String;)Z
    .locals 1

    .line 458
    const-string v0, "/system/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/apex/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/vendor/"

    .line 459
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/product/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/system_ext/"

    .line 460
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/odm/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static message(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 2

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/sodump/core/SoDumper;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 528
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\'\\\'\'"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static range(Lcn/mhook/sodump/core/SoDumper$Group;)Ljava/lang/String;
    .locals 7

    .line 471
    iget-object p0, p0, Lcn/mhook/sodump/core/SoDumper$Group;->maps:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide v0, 0x7fffffffffffffffL

    const-wide/16 v2, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/sodump/core/MapsEntry;

    .line 472
    iget-wide v5, v4, Lcn/mhook/sodump/core/MapsEntry;->start:J

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 473
    iget-wide v4, v4, Lcn/mhook/sodump/core/MapsEntry;->end:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    goto :goto_0

    .line 475
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0xd

    .line 437
    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, v2, p1

    const/4 p0, 0x2

    aput-object p2, v2, p0

    const/4 p0, 0x3

    aput-object p3, v2, p0

    const/4 p0, 0x4

    aput-object p4, v2, p0

    const/4 p0, 0x5

    aput-object p5, v2, p0

    const/4 p0, 0x6

    aput-object p6, v2, p0

    const/4 p0, 0x7

    aput-object p7, v2, p0

    const/16 p0, 0x8

    aput-object p8, v2, p0

    const/16 p0, 0x9

    aput-object p9, v2, p0

    const/16 p2, 0xa

    aput-object p10, v2, p2

    const/16 p3, 0xb

    aput-object p11, v2, p3

    const/16 p3, 0xc

    aput-object p12, v2, p3

    :goto_0
    if-ge v3, v1, :cond_0

    .line 439
    aget-object p3, v2, v3

    invoke-static {p3}, Lcn/mhook/sodump/core/SoDumper;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 440
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    sub-int/2addr p0, p1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 441
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 442
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static savedRow(Ljava/lang/String;ILcn/mhook/sodump/core/SoDumper$Group;Lcn/mhook/sodump/core/MapsEntry;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/sodump/core/SoDumper$Saved;)Ljava/lang/String;
    .locals 15

    move-object/from16 v0, p6

    .line 428
    iget-object v1, v0, Lcn/mhook/sodump/core/SoDumper$Saved;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v1, p2

    iget-object v5, v1, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    invoke-virtual/range {p3 .. p3}, Lcn/mhook/sodump/core/MapsEntry;->range()Ljava/lang/String;

    move-result-object v6

    iget-object v9, v0, Lcn/mhook/sodump/core/SoDumper$Saved;->origin:Ljava/lang/String;

    iget-wide v1, v0, Lcn/mhook/sodump/core/SoDumper$Saved;->size:J

    .line 429
    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    iget-object v11, v0, Lcn/mhook/sodump/core/SoDumper$Saved;->sha256:Ljava/lang/String;

    iget-boolean v1, v0, Lcn/mhook/sodump/core/SoDumper$Saved;->truncated:Z

    .line 430
    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v12

    iget-boolean v0, v0, Lcn/mhook/sodump/core/SoDumper$Saved;->repaired:Z

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v13

    const-string v14, ""

    move-object v2, p0

    move/from16 v3, p1

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    .line 428
    invoke-static/range {v2 .. v14}, Lcn/mhook/sodump/core/SoDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setEnabled(Z)V
    .locals 0

    .line 44
    sput-boolean p0, Lcn/mhook/sodump/core/SoDumper;->enabled:Z

    return-void
.end method

.method private static sha256(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 480
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 481
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 p0, 0x10000

    .line 483
    :try_start_1
    new-array p0, p0, [B

    .line 485
    :cond_0
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_1

    if-lez v2, :cond_0

    .line 486
    invoke-virtual {v0, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 489
    :cond_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 491
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 492
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 493
    array-length v1, p0

    :goto_1
    if-ge v3, v1, :cond_2

    aget-byte v2, p0, v3

    const-string v4, "%02x"

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 494
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 489
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 490
    throw p0
    :try_end_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p0

    .line 496
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static sortedByOffset(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/sodump/core/MapsEntry;",
            ">;)",
            "Ljava/util/List<",
            "Lcn/mhook/sodump/core/MapsEntry;",
            ">;"
        }
    .end annotation

    .line 362
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 363
    new-instance p0, Lcn/mhook/sodump/core/SoDumper$2;

    invoke-direct {p0}, Lcn/mhook/sodump/core/SoDumper$2;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method
