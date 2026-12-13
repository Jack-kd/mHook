.class public Leu/darken/rxshell/root/SuApp$Builder;
.super Ljava/lang/Object;
.source "SuApp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/root/SuApp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field public static final SUAPPS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Leu/darken/rxshell/root/SuBinary$Type;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final TAG:Ljava/lang/String; = "RXS:Root:SuApp"


# instance fields
.field private final packageManager:Landroid/content/pm/PackageManager;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 88
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Leu/darken/rxshell/root/SuApp$Builder;->SUAPPS:Ljava/util/Map;

    .line 89
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->CHAINFIRE_SUPERSU:Leu/darken/rxshell/root/SuBinary$Type;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "eu.chainfire.supersu"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->KOUSH_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "com.koushikdutta.superuser"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->CHAINSDD_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "com.noshufou.android.su"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->KINGUSER:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "com.kingroot.kinguser"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->VROOT:Leu/darken/rxshell/root/SuBinary$Type;

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/String;

    const-string v6, "com.mgyun.shua.su"

    aput-object v6, v4, v5

    const-string v6, "com.mgyun.superuser"

    aput-object v6, v4, v2

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->VENOMSU:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v4, v2, [Ljava/lang/String;

    const-string v6, "com.m0narx.su"

    aput-object v6, v4, v5

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->KINGOUSER:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v4, v2, [Ljava/lang/String;

    const-string v6, "com.kingouser.com"

    aput-object v6, v4, v5

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->MIUI:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v4, v3, [Ljava/lang/String;

    const-string v6, "com.miui.uac"

    aput-object v6, v4, v5

    const-string v6, "com.lbe.security.miui"

    aput-object v6, v4, v2

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->CYANOGENMOD:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v4, v2, [Ljava/lang/String;

    const-string v6, "com.android.settings"

    aput-object v6, v4, v5

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->QIHOO_360:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "com.qihoo.permmgr"

    aput-object v4, v3, v5

    const-string v4, "com.qihoo.permroot"

    aput-object v4, v3, v2

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->BAIDU_EASYROOT:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "com.baidu.easyroot"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->DIANXINOSSUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "com.dianxinos.superuser"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->BAIYI_MOBILE_EASYROOT:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "com.baiyi_mobile.easyroot"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->TENCENT_APPMANAGER:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "com.tencent.qrom.appmanager"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->SE_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "me.phh.superuser"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->MAGISKSU:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "com.topjohnwu.magisk"

    aput-object v4, v3, v5

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v1, Leu/darken/rxshell/root/SuBinary$Type;->GENYMOTION:Leu/darken/rxshell/root/SuBinary$Type;

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "com.genymotion.superuser"

    aput-object v3, v2, v5

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput-object p1, p0, Leu/darken/rxshell/root/SuApp$Builder;->packageManager:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public build(Leu/darken/rxshell/root/SuBinary;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leu/darken/rxshell/root/SuBinary;",
            ")",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/root/SuApp;",
            ">;"
        }
    .end annotation

    .line 115
    new-instance v0, Leu/darken/rxshell/root/SuApp$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Leu/darken/rxshell/root/SuApp$Builder$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/root/SuApp$Builder;Leu/darken/rxshell/root/SuBinary;)V

    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$build$0$eu-darken-rxshell-root-SuApp$Builder(Leu/darken/rxshell/root/SuBinary;Lio/reactivex/SingleEmitter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    invoke-virtual {p1}, Leu/darken/rxshell/root/SuBinary;->getType()Leu/darken/rxshell/root/SuBinary$Type;

    move-result-object v1

    .line 122
    sget-object p1, Leu/darken/rxshell/root/SuBinary$Type;->UNKNOWN:Leu/darken/rxshell/root/SuBinary$Type;

    const/4 v0, 0x0

    const/4 v2, 0x0

    if-eq v1, p1, :cond_3

    sget-object p1, Leu/darken/rxshell/root/SuBinary$Type;->NONE:Leu/darken/rxshell/root/SuBinary$Type;

    if-ne v1, p1, :cond_0

    goto :goto_2

    .line 125
    :cond_0
    sget-object p1, Leu/darken/rxshell/root/SuApp$Builder;->SUAPPS:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 128
    array-length v3, p1

    :goto_0
    if-ge v0, v3, :cond_1

    aget-object v4, p1, v0

    .line 130
    :try_start_0
    iget-object v5, p0, Leu/darken/rxshell/root/SuApp$Builder;->packageManager:Landroid/content/pm/PackageManager;

    const/16 v6, 0x2000

    invoke-virtual {v5, v4, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move-object p1, v2

    :goto_1
    if-eqz p1, :cond_4

    .line 136
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 137
    iget-object v3, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 138
    iget v4, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 139
    iget-object v5, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v5, :cond_2

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    :cond_2
    move-object v5, v2

    move-object v2, v0

    goto :goto_3

    .line 123
    :cond_3
    :goto_2
    const-string p1, "RXS:Root:SuApp"

    invoke-static {p1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p1

    const-string v3, "Unknown or non existent su binary. Can\'t determine SuApp."

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v3, v0}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    .line 143
    :goto_3
    new-instance v0, Leu/darken/rxshell/root/SuApp;

    invoke-direct/range {v0 .. v5}, Leu/darken/rxshell/root/SuApp;-><init>(Leu/darken/rxshell/root/SuBinary$Type;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    invoke-interface {p2, v0}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method
