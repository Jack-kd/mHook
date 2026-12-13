.class public final Lcn/mhook/sodump/SoDumpRunner;
.super Ljava/lang/Object;
.source "SoDumpRunner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/sodump/SoDumpRunner$Config;,
        Lcn/mhook/sodump/SoDumpRunner$Outcome;
    }
.end annotation


# static fields
.field private static final PKG:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const-string v0, "^[a-zA-Z][a-zA-Z0-9_]*(\\.[a-zA-Z0-9_]+)+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/mhook/sodump/SoDumpRunner;->PKG:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static pickPid(Ljava/lang/String;Lcn/mhook/sodump/core/RootShell;)I
    .locals 7

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pidof "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " 2>/dev/null"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-wide/16 v0, 0x2710

    invoke-interface {p1, p0, v0, v1}, Lcn/mhook/sodump/core/RootShell;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    move-result-object p0

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 124
    iget-object p0, p0, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 126
    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_0

    .line 128
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 133
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, -0x1

    return p0

    .line 136
    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 138
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, -0x1

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 139
    invoke-static {p1, v3}, Lcn/mhook/sodump/SoDumpRunner;->rss(Lcn/mhook/sodump/core/RootShell;I)J

    move-result-wide v4

    cmp-long v6, v4, v1

    if-lez v6, :cond_3

    move p0, v3

    move-wide v1, v4

    goto :goto_1

    :cond_4
    return p0
.end method

.method private static rss(Lcn/mhook/sodump/core/RootShell;I)J
    .locals 2

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cat /proc/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/status 2>/dev/null | grep VmRSS"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x1388

    invoke-interface {p0, p1, v0, v1}, Lcn/mhook/sodump/core/RootShell;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    move-result-object p0

    .line 150
    iget-object p0, p0, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string p1, "[^0-9]"

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide/16 v0, 0x0

    .line 152
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    return-wide v0

    :cond_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    :catchall_0
    return-wide v0
.end method

.method public static run(Lcn/mhook/sodump/SoDumpRunner$Config;)Lcn/mhook/sodump/SoDumpRunner$Outcome;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 50
    const-string v1, "kill -CONT "

    .line 0
    const-string v2, "Dex \u5b8c\u6210\uff1a\u5bfc\u51fa "

    const-string/jumbo v3, "\u5df2\u751f\u6210 "

    const-string/jumbo v4, "\u6a21\u5f0f\uff1a\u8131 Dex"

    const-string v5, "SO \u5b8c\u6210\uff1a\u5bfc\u51fa "

    const-string v6, "kill -STOP "

    const-string/jumbo v7, "sodump_"

    const-string/jumbo v8, "\u5df2\u9501\u5b9a\u8fdb\u7a0b pid="

    const-string/jumbo v9, "\u67e5\u627e\u8fdb\u7a0b "

    if-eqz v0, :cond_e

    .line 50
    iget-object v10, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    if-eqz v10, :cond_e

    sget-object v10, Lcn/mhook/sodump/SoDumpRunner;->PKG:Ljava/util/regex/Pattern;

    iget-object v11, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_e

    .line 53
    iget-boolean v10, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->so:Z

    if-nez v10, :cond_1

    iget-boolean v10, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->dex:Z

    if-eqz v10, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "\u81f3\u5c11\u5f00\u542f\u4e00\u4e2a\u6a21\u5f0f"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 56
    :cond_1
    :goto_0
    new-instance v10, Lcn/mhook/sodump/SoDumpRunner$Outcome;

    invoke-direct {v10}, Lcn/mhook/sodump/SoDumpRunner$Outcome;-><init>()V

    .line 57
    new-instance v11, Lcn/mhook/sodump/core/PersistentSu;

    invoke-direct {v11}, Lcn/mhook/sodump/core/PersistentSu;-><init>()V

    const/4 v15, -0x1

    .line 61
    :try_start_0
    invoke-virtual {v11}, Lcn/mhook/sodump/core/PersistentSu;->available()Z

    move-result v16

    if-eqz v16, :cond_c

    .line 64
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V

    .line 65
    iget-object v9, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    invoke-static {v9, v11}, Lcn/mhook/sodump/SoDumpRunner;->pickPid(Ljava/lang/String;Lcn/mhook/sodump/core/RootShell;)I

    move-result v15

    if-lez v15, :cond_b

    .line 69
    iput v15, v10, Lcn/mhook/sodump/SoDumpRunner$Outcome;->pid:I

    .line 70
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V

    .line 72
    new-instance v8, Ljava/io/File;

    sget-object v9, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v9}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    const-string v12, "mhook_dump"

    invoke-direct {v8, v9, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const-string/jumbo v12, "\u65e0\u6cd5\u521b\u5efa\u8f93\u51fa\u76ee\u5f55"

    if-nez v9, :cond_3

    :try_start_1
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_1

    .line 75
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v12}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :cond_3
    :goto_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v13, "_"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    new-instance v13, Ljava/text/SimpleDateFormat;

    const-string v14, "MMdd_HHmmss"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move-object/from16 v17, v1

    :try_start_2
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v13, v14, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 78
    invoke-virtual {v13, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 79
    new-instance v9, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v9, v8, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_2

    .line 81
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v12}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_5
    :goto_2
    iput-object v9, v10, Lcn/mhook/sodump/SoDumpRunner$Outcome;->dir:Ljava/io/File;

    .line 86
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-wide/16 v12, 0x1388

    invoke-virtual {v11, v6, v12, v13}, Lcn/mhook/sodump/core/PersistentSu;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v6, 0x1

    .line 88
    :try_start_3
    const-string/jumbo v7, "\u5df2\u6682\u505c\u76ee\u6807\u8fdb\u7a0b\uff0c\u5f00\u59cb\u5bfc\u51fa"

    invoke-static {v7}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V

    .line 90
    iget-boolean v7, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->so:Z

    invoke-static {v7}, Lcn/mhook/sodump/core/SoDumper;->setEnabled(Z)V

    .line 91
    iget-boolean v7, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->dex:Z

    invoke-static {v7}, Lcn/mhook/sodump/core/DexDumper;->setEnabled(Z)V

    .line 92
    iget-boolean v7, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->repair:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v7, :cond_6

    :try_start_4
    iget-boolean v7, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->dex:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v7, :cond_6

    move v12, v6

    goto :goto_3

    :catchall_0
    move-exception v0

    move v12, v6

    move-object/from16 v1, v17

    goto/16 :goto_6

    :cond_6
    const/4 v12, 0x0

    :goto_3
    :try_start_5
    invoke-static {v12}, Lcn/mhook/sodump/core/DexDumper;->setRepair(Z)V

    .line 94
    iget-boolean v7, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->so:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const-string v12, " \u4e2a"

    if-eqz v7, :cond_7

    .line 95
    :try_start_6
    const-string/jumbo v7, "\u6a21\u5f0f\uff1adump SO"

    invoke-static {v7}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V

    .line 96
    iget-object v7, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    invoke-static {v7, v15, v9, v11}, Lcn/mhook/sodump/core/SoDumper;->dump(Ljava/lang/String;ILjava/io/File;Lcn/mhook/sodump/core/RootShell;)Lcn/mhook/sodump/core/SoDumper$DumpResult;

    move-result-object v7

    .line 97
    iget v13, v7, Lcn/mhook/sodump/core/SoDumper$DumpResult;->saved:I

    iput v13, v10, Lcn/mhook/sodump/SoDumpRunner$Outcome;->soCount:I

    .line 98
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v7, Lcn/mhook/sodump/core/SoDumper$DumpResult;->saved:I

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 100
    :cond_7
    :try_start_7
    iget-boolean v5, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->dex:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz v5, :cond_9

    .line 101
    :try_start_8
    iget-boolean v5, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->repair:Z

    if-eqz v5, :cond_8

    const-string/jumbo v5, "\uff08\u4fee\u590d\u5934\uff09"

    goto :goto_4

    :cond_8
    const-string v5, ""

    :goto_4
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V

    .line 102
    iget-object v4, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    invoke-static {v4, v15, v9, v11}, Lcn/mhook/sodump/core/DexDumper;->dump(Ljava/lang/String;ILjava/io/File;Lcn/mhook/sodump/core/RootShell;)Lcn/mhook/sodump/core/DexDumper$DumpResult;

    move-result-object v4

    .line 103
    iget v5, v4, Lcn/mhook/sodump/core/DexDumper$DumpResult;->saved:I

    iput v5, v10, Lcn/mhook/sodump/SoDumpRunner$Outcome;->dexCount:I

    .line 104
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v4, Lcn/mhook/sodump/core/DexDumper$DumpResult;->saved:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 107
    :cond_9
    :try_start_9
    invoke-static {v9, v0, v10}, Lcn/mhook/sodump/SoDumpRunner;->writeSummary(Ljava/io/File;Lcn/mhook/sodump/SoDumpRunner$Config;Lcn/mhook/sodump/SoDumpRunner$Outcome;)V

    .line 108
    const-string/jumbo v0, "\u6253\u5305\u8f93\u51fa\u2026"

    invoke-static {v0}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V

    .line 109
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_sodump.zip"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v8, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v9, v0}, Lcn/mhook/sodump/SoDumpRunner;->zip(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, v10, Lcn/mhook/sodump/SoDumpRunner$Outcome;->zip:Ljava/io/File;

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v10, Lcn/mhook/sodump/SoDumpRunner$Outcome;->zip:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    if-lez v15, :cond_a

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v12, 0x1388

    invoke-virtual {v11, v0, v12, v13}, Lcn/mhook/sodump/core/PersistentSu;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    .line 116
    :cond_a
    invoke-virtual {v11}, Lcn/mhook/sodump/core/PersistentSu;->close()V

    return-object v10

    :catchall_1
    move-exception v0

    move-object/from16 v1, v17

    move v12, v6

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object/from16 v1, v17

    goto :goto_5

    .line 67
    :cond_b
    :try_start_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v2, "\u5e94\u7528\u672a\u8fd0\u884c\uff0c\u8bf7\u5148\u542f\u52a8\u76ee\u6807\u5e94\u7528"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 62
    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v2, "\u672a\u83b7\u5f97 root \u6743\u9650\uff0c\u8bf7\u5148\u6388\u6743"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    move-exception v0

    :goto_5
    const/4 v12, 0x0

    :goto_6
    if-eqz v12, :cond_d

    if-lez v15, :cond_d

    .line 114
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v12, 0x1388

    invoke-virtual {v11, v1, v12, v13}, Lcn/mhook/sodump/core/PersistentSu;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    .line 116
    :cond_d
    invoke-virtual {v11}, Lcn/mhook/sodump/core/PersistentSu;->close()V

    .line 117
    throw v0

    .line 51
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "\u5305\u540d\u4e0d\u5408\u6cd5"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static writeSummary(Ljava/io/File;Lcn/mhook/sodump/SoDumpRunner$Config;Lcn/mhook/sodump/SoDumpRunner$Outcome;)V
    .locals 10

    .line 159
    const-string v0, "\n"

    .line 0
    const-string/jumbo v1, "time: "

    const-string v2, "modes: so="

    const-string v3, "dex_exported: "

    const-string/jumbo v4, "so_exported: "

    const-string v5, "pid: "

    const-string v6, "package: "

    .line 159
    :try_start_0
    new-instance v7, Ljava/io/FileWriter;

    new-instance v8, Ljava/io/File;

    const-string/jumbo v9, "summary.txt"

    invoke-direct {v8, p0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v7, v8}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 160
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p1, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 161
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p2, Lcn/mhook/sodump/SoDumpRunner$Outcome;->pid:I

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 162
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p2, Lcn/mhook/sodump/SoDumpRunner$Outcome;->soCount:I

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 163
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p2, Lcn/mhook/sodump/SoDumpRunner$Outcome;->dexCount:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 164
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p2, p1, Lcn/mhook/sodump/SoDumpRunner$Config;->so:Z

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " dex="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-boolean p2, p1, Lcn/mhook/sodump/SoDumpRunner$Config;->dex:Z

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " repair="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-boolean p1, p1, Lcn/mhook/sodump/SoDumpRunner$Config;->repair:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 165
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string/jumbo p2, "yyyy-MM-dd HH:mm:ss"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, p2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance p2, Ljava/util/Date;

    invoke-direct {p2}, Ljava/util/Date;-><init>()V

    .line 166
    invoke-virtual {p1, p2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 165
    invoke-virtual {v7, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 167
    :try_start_2
    invoke-virtual {v7}, Ljava/io/FileWriter;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-void

    :catchall_0
    move-exception p0

    .line 159
    :try_start_3
    invoke-virtual {v7}, Ljava/io/FileWriter;->close()V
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
    return-void
.end method

.method private static zip(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 173
    :try_start_0
    invoke-static {p0, p0, v0}, Lcn/mhook/sodump/SoDumpRunner;->zipDir(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    return-object p1

    :catchall_0
    move-exception p0

    .line 172
    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static zipDir(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_4

    .line 183
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p1, v2

    .line 184
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 185
    invoke-static {p0, v3, p2}, Lcn/mhook/sodump/SoDumpRunner;->zipDir(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)V

    goto :goto_2

    .line 188
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 189
    new-instance v5, Ljava/util/zip/ZipEntry;

    invoke-direct {v5, v4}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 190
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v3, 0x10000

    .line 191
    :try_start_0
    new-array v3, v3, [B

    .line 193
    :goto_1
    invoke-virtual {v4, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    .line 194
    invoke-virtual {p2, v3, v1, v5}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 196
    :cond_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 197
    invoke-virtual {p2}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 190
    :try_start_1
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0

    :cond_3
    :goto_4
    return-void
.end method
