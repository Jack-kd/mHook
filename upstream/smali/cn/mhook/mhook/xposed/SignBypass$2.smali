.class Lcn/mhook/mhook/xposed/SignBypass$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SignBypass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/SignBypass;->hookGetPackageArchiveInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 107
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 110
    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->-$$Nest$smensureFakeSig()Landroid/content/pm/Signature;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 112
    :cond_0
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    .line 113
    instance-of v2, v1, Landroid/content/pm/PackageInfo;

    if-nez v2, :cond_1

    goto :goto_1

    .line 114
    :cond_1
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-static {v2}, Lcn/mhook/mhook/xposed/SignBypass;->-$$Nest$smargString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 115
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 117
    :cond_2
    sget-object v4, Lcn/mhook/mhook/xposed/utils/H;->loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    if-eqz v4, :cond_3

    sget-object v4, Lcn/mhook/mhook/xposed/utils/H;->loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    iget-object v4, v4, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->appInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v4, :cond_3

    .line 118
    sget-object v4, Lcn/mhook/mhook/xposed/utils/H;->loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    iget-object v4, v4, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_5

    .line 120
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    .line 123
    :cond_4
    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 124
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v2, v2

    const/4 v4, 0x1

    if-le v2, v4, :cond_5

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object p1, p1, v4

    const-wide/16 v5, 0x40

    invoke-static {p1, v5, v6}, Lcn/mhook/mhook/xposed/SignBypass;->-$$Nest$smhasFlag(Ljava/lang/Object;J)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 125
    new-array p1, v4, [Landroid/content/pm/Signature;

    aput-object v0, p1, v3

    iput-object p1, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    :cond_5
    :goto_1
    return-void
.end method
