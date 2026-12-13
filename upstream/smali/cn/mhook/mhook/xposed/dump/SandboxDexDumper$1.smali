.class Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$1;
.super Ljava/lang/Object;
.source "SandboxDexDumper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->start(Ljava/io/File;Ljava/lang/ClassLoader;Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$outDir:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$1;->val$outDir:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 96
    const-string v0, "loop thread started"

    const-string v1, "SandboxDexDumper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :try_start_0
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsStartCl()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$smdumpAllLoadedDexes(Ljava/lang/ClassLoader;)Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;

    move-result-object v0

    .line 100
    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$smscanMapsForDex(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V

    .line 101
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsOutDir()Ljava/io/File;

    move-result-object v2

    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsStartCl()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-static {v2, v3}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sminstallLoadHooks(Ljava/io/File;Ljava/lang/ClassLoader;)V

    .line 102
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsOutDir()Ljava/io/File;

    move-result-object v2

    const-string/jumbo v3, "\u9996\u8f6e\u8865\u6293"

    invoke-virtual {v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->summary()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    :catchall_0
    :try_start_1
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsOutDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->consolidate(Ljava/io/File;)Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 111
    :catchall_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/16 v2, 0x8

    .line 112
    new-array v3, v2, [J

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v2, :cond_0

    aget-wide v6, v3, v5

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const-wide/32 v2, 0xfde8

    :goto_1
    const-wide/32 v5, 0x1d4c0

    cmp-long v5, v2, v5

    if-gtz v5, :cond_1

    .line 113
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide/16 v5, 0x2710

    add-long/2addr v2, v5

    goto :goto_1

    .line 114
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 116
    :catchall_2
    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_7

    .line 118
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v2

    .line 119
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    cmp-long v5, v5, v7

    if-ltz v5, :cond_6

    add-int/lit8 v4, v4, 0x1

    .line 123
    :try_start_3
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsStartCl()Ljava/lang/ClassLoader;

    move-result-object v5

    .line 124
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsApp()Landroid/app/Application;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v6, :cond_2

    .line 127
    :try_start_4
    invoke-virtual {v6}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v6, :cond_2

    move-object v5, v6

    .line 132
    :catchall_3
    :cond_2
    :try_start_5
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsOutDir()Ljava/io/File;

    move-result-object v6

    .line 133
    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$smdumpAllLoadedDexes(Ljava/lang/ClassLoader;)Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;

    move-result-object v5

    .line 134
    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$smscanMapsForDex(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V

    const/4 v7, 0x3

    if-lt v4, v7, :cond_3

    .line 135
    rem-int/lit8 v7, v4, 0x2

    const/4 v8, 0x1

    if-ne v7, v8, :cond_3

    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$smcarveAnonymousRegions(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V

    .line 136
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "\u5b9a\u65f6\u679a\u4e3e\u7b2c"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string/jumbo v8, "\u8f6e"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->summary()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v7, v8}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V

    .line 137
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dump round "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->summary()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 142
    :catchall_4
    :try_start_6
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$smredumpFilled()I

    move-result v5

    if-lez v5, :cond_4

    .line 143
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "redump round "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " filled="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :catchall_5
    :cond_4
    const/4 v5, 0x5

    if-lt v4, v5, :cond_5

    .line 150
    :try_start_7
    iget-object v5, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$1;->val$outDir:Ljava/io/File;

    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$sfgetsStartCl()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-static {v5, v6}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->backfillDir(Ljava/io/File;Ljava/lang/ClassLoader;)I

    move-result v5

    if-lez v5, :cond_5

    .line 151
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "codeitem backfill round "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " methods="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 157
    :catchall_6
    :cond_5
    :try_start_8
    iget-object v5, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$1;->val$outDir:Ljava/io/File;

    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->consolidate(Ljava/io/File;)Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    :catchall_7
    :cond_6
    const-wide/16 v5, 0x1f4

    .line 164
    :try_start_9
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto/16 :goto_2

    .line 168
    :cond_7
    const-string v0, "dump loop finished, exit"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :array_0
    .array-data 8
        0x3e8
        0xbb8
        0x1770
        0x2710
        0x3a98
        0x61a8
        0x9c40
        0xd6d8
    .end array-data
.end method
