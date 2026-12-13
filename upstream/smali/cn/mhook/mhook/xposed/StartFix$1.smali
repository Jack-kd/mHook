.class Lcn/mhook/mhook/xposed/StartFix$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "StartFix.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/StartFix;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 33
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast p1, Landroid/app/Application;

    sput-object p1, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    .line 34
    sget-object p1, Lcn/mhook/mhook/xposed/utils/mHookCfg;->fixDir:Ljava/lang/String;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxFileTool;->isFileExists(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 35
    :cond_0
    sget-object p1, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    invoke-static {p1}, Lme/weishu/reflection/Reflection;->unseal(Landroid/content/Context;)I

    .line 36
    sget-object p1, Lcn/mhook/mhook/xposed/utils/H;->pkg:Ljava/lang/String;

    invoke-static {p1}, Lcn/mhook/activity/mkfix/MK;->getCheck(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x3

    .line 38
    const-string v1, ""

    const-string/jumbo v2, "\u8f93\u51fa\u65e5\u5fd7"

    if-ne p1, v0, :cond_1

    .line 40
    :try_start_0
    new-instance p1, Lnet/lingala/zip4j/ZipFile;

    sget-object v0, Lcn/mhook/mhook/xposed/utils/mHookCfg;->fixDir:Ljava/lang/String;

    invoke-direct {p1, v0}, Lnet/lingala/zip4j/ZipFile;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    sget-object v3, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "project"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcn/mhook/mhook/xposed/StartFix;->-$$Nest$smcopyAutoJsAssets(Lnet/lingala/zip4j/ZipFile;Ljava/io/File;)V

    .line 41
    const-string p1, "AutoJS\u811a\u672c\u8986\u76d6\u6210\u529f"

    invoke-static {v2, p1, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 43
    :catchall_0
    const-string p1, "AutoJS\u811a\u672c\u8986\u76d6\u5931\u8d25"

    invoke-static {v2, p1, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    return-void

    .line 47
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/.dexCache/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {v0}, Lcom/tamsiree/rxkit/RxFileTool;->deleteDir(Ljava/lang/String;)Z

    .line 49
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    invoke-virtual {v5}, Landroid/app/Application;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/optimize"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 50
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    .line 51
    invoke-virtual {v3}, Ljava/io/File;->mkdir()Z

    .line 53
    :cond_2
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 54
    new-instance v5, Lnet/lingala/zip4j/ZipFile;

    sget-object v6, Lcn/mhook/mhook/xposed/utils/mHookCfg;->fixDir:Ljava/lang/String;

    invoke-direct {v5, v6}, Lnet/lingala/zip4j/ZipFile;-><init>(Ljava/lang/String;)V

    .line 55
    invoke-virtual {v5}, Lnet/lingala/zip4j/ZipFile;->getFileHeaders()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lnet/lingala/zip4j/model/FileHeader;

    .line 56
    invoke-virtual {v7}, Lnet/lingala/zip4j/model/FileHeader;->getFileName()Ljava/lang/String;

    move-result-object v7

    .line 57
    const-string v8, ".dex"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 58
    invoke-virtual {v5, v7, v0}, Lnet/lingala/zip4j/ZipFile;->extractFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v8, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v8}, Ljava/io/File;->setReadOnly()Z

    .line 62
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    if-eqz p1, :cond_7

    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    const/4 v0, 0x2

    if-eq p1, v0, :cond_5

    goto :goto_1

    .line 74
    :cond_5
    :try_start_1
    sget-object p1, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    invoke-static {p1, v3, v4}, Lcn/mhook/mhook/xposed/fix/HotfixHelper;->applyPatch(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)V

    goto :goto_1

    .line 71
    :cond_6
    sget-object p1, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    sget-object v6, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    invoke-virtual {v6}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-static {p1, v6, v3, v4, v0}, Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder;->installDexes(Landroid/app/Application;Ljava/lang/ClassLoader;Ljava/io/File;Ljava/util/List;Z)V

    goto :goto_1

    .line 68
    :cond_7
    sget-object p1, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    sget-object v0, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v6, 0x0

    invoke-static {p1, v0, v3, v4, v6}, Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder;->installDexes(Landroid/app/Application;Ljava/lang/ClassLoader;Ljava/io/File;Ljava/util/List;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 78
    :catchall_1
    const-string p1, "dex\u70ed\u4fee\u590d\u5931\u8d25"

    invoke-static {v2, p1, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    .line 81
    :goto_1
    const-string p1, "resources.arsc"

    invoke-virtual {v5, p1}, Lnet/lingala/zip4j/ZipFile;->getFileHeader(Ljava/lang/String;)Lnet/lingala/zip4j/model/FileHeader;

    move-result-object p1

    if-nez p1, :cond_8

    :goto_2
    return-void

    .line 83
    :cond_8
    sget-object p1, Lcn/mhook/mhook/xposed/StartFix;->application:Landroid/app/Application;

    sget-object v0, Lcn/mhook/mhook/xposed/utils/mHookCfg;->fixDir:Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader;->loadTinkerResources(Landroid/app/Application;Ljava/lang/String;)Z

    return-void
.end method
