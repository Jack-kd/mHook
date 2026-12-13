.class public Lcn/mhook/mhook/xposed/StartHook;
.super Ljava/lang/Object;
.source "StartHook.java"


# direct methods
.method static bridge synthetic -$$Nest$mstartHook(Lcn/mhook/mhook/xposed/StartHook;Ljava/lang/ClassLoader;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/mhook/xposed/StartHook;->startHook(Ljava/lang/ClassLoader;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private AppCfg()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 57
    const-string v0, "hook+"

    invoke-static {v0}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    const-string/jumbo v0, "\u542f\u7528HOOK+"

    const-string v1, ""

    const-string/jumbo v2, "\u8f93\u51fa\u65e5\u5fd7"

    invoke-static {v2, v0, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    .line 59
    invoke-direct {p0}, Lcn/mhook/mhook/xposed/StartHook;->initHookPro()V

    return-void

    .line 61
    :cond_0
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    iget-object v0, v0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-direct {p0, v0}, Lcn/mhook/mhook/xposed/StartHook;->startHook(Ljava/lang/ClassLoader;)V

    return-void
.end method

.method private h(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Method;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 171
    array-length v0, p3

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 172
    array-length v1, p3

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 173
    :goto_0
    array-length v2, p3

    if-ge v1, v2, :cond_0

    .line 174
    aget-object v2, p3, v1

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 177
    :cond_0
    array-length p3, p3

    aput-object p4, v0, p3

    .line 178
    sget-object p3, Lcn/mhook/mhook/xposed/utils/H;->loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    iget-object p3, p3, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p3, p1, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    return-void
.end method

.method private initHookPro()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 72
    new-instance v0, Ldalvik/system/DexFile;

    sget-object v1, Lcn/mhook/mhook/xposed/utils/H;->loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    iget-object v1, v1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ldalvik/system/DexFile;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {v0}, Ldalvik/system/DexFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    .line 74
    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 75
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 76
    sget-object v2, Lcn/mhook/mhook/xposed/utils/H;->loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    iget-object v2, v2, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 77
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v4, v2

    :goto_0
    if-ge v3, v4, :cond_0

    aget-object v5, v2, v3

    .line 78
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isNative(I)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isInterface(I)Z

    move-result v6

    if-nez v6, :cond_1

    .line 79
    invoke-direct {p0, v5, v1}, Lcn/mhook/mhook/xposed/StartHook;->t(Ljava/lang/reflect/Method;Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private startHook(Ljava/lang/ClassLoader;)V
    .locals 1

    .line 66
    new-instance v0, Lcn/mhook/mhook/xposed/doJsonHook;

    invoke-direct {v0, p1}, Lcn/mhook/mhook/xposed/doJsonHook;-><init>(Ljava/lang/ClassLoader;)V

    .line 67
    new-instance v0, Lcn/mhook/mhook/xposed/appFun;

    invoke-direct {v0, p1}, Lcn/mhook/mhook/xposed/appFun;-><init>(Ljava/lang/ClassLoader;)V

    return-void
.end method

.method private t(Ljava/lang/reflect/Method;Ljava/lang/String;)V
    .locals 6

    .line 87
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    .line 88
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 89
    const-class v2, Landroid/content/Context;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 90
    const-class v3, Landroid/app/Application;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 91
    const-class v4, Ljava/lang/ClassLoader;

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_2

    .line 92
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 93
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 94
    new-instance v2, Lcn/mhook/mhook/xposed/StartHook$1;

    invoke-direct {v2, p0}, Lcn/mhook/mhook/xposed/StartHook$1;-><init>(Lcn/mhook/mhook/xposed/StartHook;)V

    .line 103
    invoke-direct {p0, p1, p2, v0, v2}, Lcn/mhook/mhook/xposed/StartHook;->h(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    .line 105
    :cond_0
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 106
    new-instance v2, Lcn/mhook/mhook/xposed/StartHook$2;

    invoke-direct {v2, p0}, Lcn/mhook/mhook/xposed/StartHook$2;-><init>(Lcn/mhook/mhook/xposed/StartHook;)V

    .line 115
    invoke-direct {p0, p1, p2, v0, v2}, Lcn/mhook/mhook/xposed/StartHook;->h(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    .line 117
    :cond_1
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 118
    new-instance v1, Lcn/mhook/mhook/xposed/StartHook$3;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/StartHook$3;-><init>(Lcn/mhook/mhook/xposed/StartHook;)V

    .line 126
    invoke-direct {p0, p1, p2, v0, v1}, Lcn/mhook/mhook/xposed/StartHook;->h(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    :cond_2
    if-eqz v0, :cond_5

    .line 130
    array-length v1, v0

    if-lez v1, :cond_5

    .line 131
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 132
    const-class v2, Landroid/content/Context;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 133
    new-instance v2, Lcn/mhook/mhook/xposed/StartHook$4;

    invoke-direct {v2, p0, v1}, Lcn/mhook/mhook/xposed/StartHook$4;-><init>(Lcn/mhook/mhook/xposed/StartHook;Ljava/util/List;)V

    .line 142
    invoke-direct {p0, p1, p2, v0, v2}, Lcn/mhook/mhook/xposed/StartHook;->h(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    .line 144
    :cond_3
    const-class v2, Landroid/app/Application;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 145
    new-instance v2, Lcn/mhook/mhook/xposed/StartHook$5;

    invoke-direct {v2, p0, v1}, Lcn/mhook/mhook/xposed/StartHook$5;-><init>(Lcn/mhook/mhook/xposed/StartHook;Ljava/util/List;)V

    .line 154
    invoke-direct {p0, p1, p2, v0, v2}, Lcn/mhook/mhook/xposed/StartHook;->h(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    .line 156
    :cond_4
    const-class v2, Ljava/lang/ClassLoader;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 157
    new-instance v2, Lcn/mhook/mhook/xposed/StartHook$6;

    invoke-direct {v2, p0, v1}, Lcn/mhook/mhook/xposed/StartHook$6;-><init>(Lcn/mhook/mhook/xposed/StartHook;Ljava/util/List;)V

    .line 165
    invoke-direct {p0, p1, p2, v0, v2}, Lcn/mhook/mhook/xposed/StartHook;->h(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    :cond_5
    return-void
.end method


# virtual methods
.method public init()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Lcn/mhook/mhook/xposed/StartHook;->AppCfg()V

    return-void
.end method
