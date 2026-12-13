.class public Lcn/mhook/mHookApplication;
.super Landroid/app/Application;
.source "mHookApplication.java"


# static fields
.field public static context:Landroid/content/Context;


# direct methods
.method static bridge synthetic -$$Nest$smdumpCrashToFile(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/mHookApplication;->dumpCrashToFile(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method private static dumpCrashToFile(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 8

    const-string v0, "pkg   = "

    const-string/jumbo v1, "thread= "

    const-string/jumbo v2, "time  = "

    const-string v3, "crash_"

    .line 152
    :try_start_0
    new-instance v4, Ljava/io/File;

    sget-object v5, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 153
    invoke-static {v5}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    const-string v6, "mhook_dump"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 155
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_2

    .line 158
    :cond_0
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string/jumbo v6, "yyyyMMdd_HHmmss"

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    .line 159
    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    .line 160
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ".txt"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 161
    new-instance v3, Ljava/io/PrintWriter;

    new-instance v4, Ljava/io/FileWriter;

    const/4 v5, 0x1

    invoke-direct {v4, v6, v5}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {v3, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 163
    :try_start_1
    const-string v4, "mHook Pro crash"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 164
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, "?"

    if-nez p0, :cond_1

    move-object p0, v1

    goto :goto_0

    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 166
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcn/mhook/mHookApplication;->context:Landroid/content/Context;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 167
    invoke-virtual {p1, v3}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 169
    :try_start_3
    invoke-virtual {v3}, Ljava/io/PrintWriter;->flush()V

    .line 170
    invoke-virtual {v3}, Ljava/io/PrintWriter;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 169
    invoke-virtual {v3}, Ljava/io/PrintWriter;->flush()V

    .line 170
    invoke-virtual {v3}, Ljava/io/PrintWriter;->close()V

    .line 171
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :goto_2
    return-void
.end method

.method private static installBuglyCrashForwarder()V
    .locals 2

    .line 128
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 129
    new-instance v1, Lcn/mhook/mHookApplication$4;

    invoke-direct {v1, v0}, Lcn/mhook/mHookApplication$4;-><init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private isMainProcess()Z
    .locals 6

    const/4 v0, 0x1

    .line 178
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    const-string v2, "/proc/self/cmdline"

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x80

    .line 179
    new-array v2, v2, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 182
    :try_start_1
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 184
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    const/4 v1, 0x0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_0

    .line 187
    aget-byte v5, v2, v4

    if-eqz v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 188
    :cond_0
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2, v1, v4}, Ljava/lang/String;-><init>([BII)V

    .line 189
    invoke-virtual {p0}, Lcn/mhook/mHookApplication;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    :cond_1
    return v1

    :catchall_0
    move-exception v2

    .line 184
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 185
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return v0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 2

    .line 31
    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    .line 34
    :try_start_0
    const-string v0, "3f0b2cfeba"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/tencent/bugly/crashreport/CrashReport;->initCrashReport(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    :catchall_0
    :try_start_1
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    new-instance v1, Lcn/mhook/mHookApplication$1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/mHookApplication$1;-><init>(Lcn/mhook/mHookApplication;Landroid/content/Context;)V

    invoke-virtual {v0, p1, v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->doAttachBaseContext(Landroid/content/Context;Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 51
    :catchall_1
    :try_start_2
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object p1

    new-instance v0, Lcn/mhook/mHookApplication$2;

    invoke-direct {v0, p0}, Lcn/mhook/mHookApplication$2;-><init>(Lcn/mhook/mHookApplication;)V

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->addAppLifecycleCallback(Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 197
    invoke-super {p0, p1}, Landroid/app/Application;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 198
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    const/4 v1, 0x2

    if-ne p1, v0, :cond_0

    .line 199
    invoke-static {v1}, Lcn/mhook/skin/QDSkinManager;->changeSkin(I)V

    return-void

    .line 200
    :cond_0
    invoke-static {}, Lcn/mhook/skin/QDSkinManager;->getCurrentSkin()I

    move-result p1

    if-ne p1, v1, :cond_1

    const/4 p1, 0x1

    .line 201
    invoke-static {p1}, Lcn/mhook/skin/QDSkinManager;->changeSkin(I)V

    :cond_1
    return-void
.end method

.method public onCreate()V
    .locals 1

    .line 87
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 90
    :try_start_0
    invoke-static {}, Lcom/chaquo/python/Python;->isStarted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 91
    new-instance v0, Lcom/chaquo/python/android/AndroidPlatform;

    invoke-direct {v0, p0}, Lcom/chaquo/python/android/AndroidPlatform;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/chaquo/python/Python;->start(Lcom/chaquo/python/Python$Platform;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    :catchall_0
    :cond_0
    :try_start_1
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->doCreate()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 102
    :catchall_1
    invoke-direct {p0}, Lcn/mhook/mHookApplication;->isMainProcess()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 105
    :cond_1
    new-instance v0, Lcn/mhook/mHookApplication$3;

    invoke-direct {v0, p0}, Lcn/mhook/mHookApplication$3;-><init>(Lcn/mhook/mHookApplication;)V

    .line 111
    invoke-virtual {v0}, Lcn/mhook/mHookApplication$3;->start()V

    .line 113
    invoke-virtual {p0}, Lcn/mhook/mHookApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcn/mhook/mHookApplication;->context:Landroid/content/Context;

    .line 114
    invoke-static {p0}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->init(Landroid/app/Application;)V

    .line 115
    invoke-static {p0}, Lcn/mhook/skin/QDSkinManager;->install(Landroid/content/Context;)V

    .line 116
    sput-object p0, Lcn/mhook/mhook/contentprovider/jsonCfg;->context:Landroid/content/Context;

    .line 117
    sput-object p0, Lcn/mhook/mhook/contentprovider/appCfg;->context:Landroid/content/Context;

    .line 118
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxTool;->init(Landroid/content/Context;)V

    .line 119
    invoke-static {p0}, Lcn/mhook/msu/su;->init(Landroid/content/Context;)V

    .line 123
    invoke-static {}, Lcn/mhook/mHookApplication;->installBuglyCrashForwarder()V

    return-void
.end method
