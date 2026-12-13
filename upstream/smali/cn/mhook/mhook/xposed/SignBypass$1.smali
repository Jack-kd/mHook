.class Lcn/mhook/mhook/xposed/SignBypass$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SignBypass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/SignBypass;->hookGetPackageInfo(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$level:I

.field final synthetic val$selfPkg:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 77
    iput p1, p0, Lcn/mhook/mhook/xposed/SignBypass$1;->val$level:I

    iput-object p2, p0, Lcn/mhook/mhook/xposed/SignBypass$1;->val$selfPkg:Ljava/lang/String;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 80
    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->-$$Nest$smensureFakeSig()Landroid/content/pm/Signature;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 82
    :cond_0
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    .line 83
    instance-of v2, v1, Landroid/content/pm/PackageInfo;

    if-nez v2, :cond_1

    goto :goto_0

    .line 84
    :cond_1
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-static {v2}, Lcn/mhook/mhook/xposed/SignBypass;->-$$Nest$smargString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 85
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 86
    :cond_2
    iget v4, p0, Lcn/mhook/mhook/xposed/SignBypass$1;->val$level:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3

    iget-object v4, p0, Lcn/mhook/mhook/xposed/SignBypass$1;->val$selfPkg:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 87
    :cond_3
    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 88
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v2, v2

    if-le v2, v5, :cond_4

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object p1, p1, v5

    const-wide/16 v6, 0x40

    invoke-static {p1, v6, v7}, Lcn/mhook/mhook/xposed/SignBypass;->-$$Nest$smhasFlag(Ljava/lang/Object;J)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 89
    new-array p1, v5, [Landroid/content/pm/Signature;

    aput-object v0, p1, v3

    iput-object p1, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    :cond_4
    :goto_0
    return-void
.end method
