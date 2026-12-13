.class final Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;
.super Ljava/lang/Object;
.source "SandboxDexDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EnumStats"
.end annotation


# instance fields
.field loaders:I

.field mapsSaved:I

.field mapsScanned:I

.field newCookies:I

.field readFail:I

.field saved:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper-IA;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;-><init>()V

    return-void
.end method


# virtual methods
.method summary()Ljava/lang/String;
    .locals 3

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u65b0cookie="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 184
    iget v1, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->newCookies:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u8bfb\u5931\u8d25="

    .line 185
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->readFail:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u843d\u76d8="

    .line 186
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->saved:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u904d\u5386CL="

    .line 187
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->loaders:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 188
    iget v1, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsScanned:I

    if-lez v1, :cond_0

    .line 189
    const-string v1, " maps\u626b\u63cf="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsScanned:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " maps\u843d\u76d8="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsSaved:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 191
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
