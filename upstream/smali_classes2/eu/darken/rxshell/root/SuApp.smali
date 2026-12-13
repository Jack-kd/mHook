.class public Leu/darken/rxshell/root/SuApp;
.super Ljava/lang/Object;
.source "SuApp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/root/SuApp$Builder;
    }
.end annotation


# instance fields
.field private final apkPath:Ljava/lang/String;

.field private final packageName:Ljava/lang/String;

.field private final type:Leu/darken/rxshell/root/SuBinary$Type;

.field private final versionCode:Ljava/lang/Integer;

.field private final versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Leu/darken/rxshell/root/SuBinary$Type;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Leu/darken/rxshell/root/SuApp;->type:Leu/darken/rxshell/root/SuBinary$Type;

    .line 24
    iput-object p2, p0, Leu/darken/rxshell/root/SuApp;->packageName:Ljava/lang/String;

    .line 25
    iput-object p3, p0, Leu/darken/rxshell/root/SuApp;->versionName:Ljava/lang/String;

    .line 26
    iput-object p4, p0, Leu/darken/rxshell/root/SuApp;->versionCode:Ljava/lang/Integer;

    .line 27
    iput-object p5, p0, Leu/darken/rxshell/root/SuApp;->apkPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_a

    .line 57
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_3

    .line 59
    :cond_1
    check-cast p1, Leu/darken/rxshell/root/SuApp;

    .line 61
    iget-object v2, p0, Leu/darken/rxshell/root/SuApp;->type:Leu/darken/rxshell/root/SuBinary$Type;

    iget-object v3, p1, Leu/darken/rxshell/root/SuApp;->type:Leu/darken/rxshell/root/SuBinary$Type;

    if-eq v2, v3, :cond_2

    return v1

    .line 62
    :cond_2
    iget-object v2, p0, Leu/darken/rxshell/root/SuApp;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v3, p1, Leu/darken/rxshell/root/SuApp;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_0

    :cond_3
    iget-object v2, p1, Leu/darken/rxshell/root/SuApp;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_4

    :goto_0
    return v1

    .line 63
    :cond_4
    iget-object v2, p0, Leu/darken/rxshell/root/SuApp;->versionName:Ljava/lang/String;

    if-eqz v2, :cond_5

    iget-object v3, p1, Leu/darken/rxshell/root/SuApp;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_1

    :cond_5
    iget-object v2, p1, Leu/darken/rxshell/root/SuApp;->versionName:Ljava/lang/String;

    if-eqz v2, :cond_6

    :goto_1
    return v1

    .line 64
    :cond_6
    iget-object v2, p0, Leu/darken/rxshell/root/SuApp;->versionCode:Ljava/lang/Integer;

    if-eqz v2, :cond_7

    iget-object v3, p1, Leu/darken/rxshell/root/SuApp;->versionCode:Ljava/lang/Integer;

    invoke-virtual {v2, v3}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_2

    :cond_7
    iget-object v2, p1, Leu/darken/rxshell/root/SuApp;->versionCode:Ljava/lang/Integer;

    if-eqz v2, :cond_8

    :goto_2
    return v1

    .line 65
    :cond_8
    iget-object v2, p0, Leu/darken/rxshell/root/SuApp;->apkPath:Ljava/lang/String;

    iget-object p1, p1, Leu/darken/rxshell/root/SuApp;->apkPath:Ljava/lang/String;

    if-eqz v2, :cond_9

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_9
    if-nez p1, :cond_a

    return v0

    :cond_a
    :goto_3
    return v1
.end method

.method public getApkPath()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Leu/darken/rxshell/root/SuApp;->apkPath:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Leu/darken/rxshell/root/SuApp;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Leu/darken/rxshell/root/SuBinary$Type;
    .locals 1

    .line 31
    iget-object v0, p0, Leu/darken/rxshell/root/SuApp;->type:Leu/darken/rxshell/root/SuBinary$Type;

    return-object v0
.end method

.method public getVersionCode()Ljava/lang/Integer;
    .locals 1

    .line 46
    iget-object v0, p0, Leu/darken/rxshell/root/SuApp;->versionCode:Ljava/lang/Integer;

    return-object v0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Leu/darken/rxshell/root/SuApp;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 70
    iget-object v0, p0, Leu/darken/rxshell/root/SuApp;->type:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-virtual {v0}, Leu/darken/rxshell/root/SuBinary$Type;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 71
    iget-object v1, p0, Leu/darken/rxshell/root/SuApp;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 72
    iget-object v1, p0, Leu/darken/rxshell/root/SuApp;->versionName:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 73
    iget-object v1, p0, Leu/darken/rxshell/root/SuApp;->versionCode:Ljava/lang/Integer;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->hashCode()I

    move-result v1

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 74
    iget-object v1, p0, Leu/darken/rxshell/root/SuApp;->apkPath:Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :cond_3
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 80
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v1, p0, Leu/darken/rxshell/root/SuApp;->packageName:Ljava/lang/String;

    iget-object v2, p0, Leu/darken/rxshell/root/SuApp;->versionName:Ljava/lang/String;

    iget-object v3, p0, Leu/darken/rxshell/root/SuApp;->versionCode:Ljava/lang/Integer;

    iget-object v4, p0, Leu/darken/rxshell/root/SuApp;->apkPath:Ljava/lang/String;

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "SuApp(packageName=%s, versionName=%s, versionCode=%d, path=%s)"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
