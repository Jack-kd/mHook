.class Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$1;
.super Ljava/lang/Object;
.source "MemoryDexDumper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->scheduleDumpAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const/4 v0, 0x6

    .line 85
    new-array v1, v0, [J

    fill-array-data v1, :array_0

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    .line 90
    :catchall_0
    :goto_0
    :try_start_0
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcn/mhook/mhook/xposed/utils/mHookCfg;->mDir:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "dump_now"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    const-string/jumbo v7, "\u6574\u7406"

    if-eqz v6, :cond_1

    .line 92
    :try_start_1
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 94
    :catchall_1
    :try_start_2
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smdumpAllLoadedDexes()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 96
    :catchall_2
    :try_start_3
    new-instance v5, Ljava/io/File;

    sget-object v6, Lcn/mhook/mhook/xposed/utils/mHookCfg;->dumpDir:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->consolidate(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 97
    invoke-static {v7, v5}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :cond_0
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smscanAndWriteRealApp()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    .line 99
    :try_start_4
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smactiveCallOnce()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 101
    :catchall_3
    :try_start_5
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smredumpFilled()I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    .line 105
    :cond_1
    :try_start_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v2

    if-ge v4, v0, :cond_3

    .line 106
    aget-wide v8, v1, v4

    cmp-long v5, v5, v8

    if-ltz v5, :cond_3

    add-int/lit8 v4, v4, 0x1

    .line 108
    const-string/jumbo v5, "\u679a\u4e3e"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "\u7b2c"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string/jumbo v8, "\u8f6e\u5b9a\u65f6\u679a\u4e3e\u5f00\u59cb"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    .line 109
    :try_start_7
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smdumpAllLoadedDexes()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 111
    :catchall_4
    :try_start_8
    new-instance v5, Ljava/io/File;

    sget-object v6, Lcn/mhook/mhook/xposed/utils/mHookCfg;->dumpDir:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/DexConsolidator;->consolidate(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 112
    invoke-static {v7, v5}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    :cond_2
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smscanAndWriteRealApp()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 114
    :try_start_9
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smactiveCallOnce()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 116
    :catchall_5
    :try_start_a
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smredumpFilled()I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 118
    :catchall_6
    :try_start_b
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->writeSummary()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :catchall_7
    :cond_3
    const-wide/16 v5, 0x3e8

    .line 123
    :try_start_c
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto/16 :goto_0

    :array_0
    .array-data 8
        0xbb8
        0x1f40
        0x3a98
        0x61a8
        0x9c40
        0xea60
    .end array-data
.end method
