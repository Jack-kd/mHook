.class public final Lcn/mhook/rpgmv/RpgmvDetector;
.super Ljava/lang/Object;
.source "RpgmvDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/rpgmv/RpgmvDetector$Result;
    }
.end annotation


# static fields
.field public static final ENGINE_MV:I = 0x1

.field public static final ENGINE_MZ:I = 0x2

.field public static final ENGINE_UNKNOWN:I = 0x0

.field public static final MARKER:Ljava/lang/String; = "rpgmv-cheat-allinone.js"

.field private static final PKG_NAME:Ljava/util/regex/Pattern;

.field private static final RMMV_HINTS:[Ljava/lang/String;

.field private static final RMMZ_HINTS:[Ljava/lang/String;

.field private static final RUNTIME_GLOBALS:[Ljava/lang/String;

.field private static final SCRIPT_SRC:Ljava/util/regex/Pattern;

.field private static final TN_HOOK:Ljava/util/regex/Pattern;


# direct methods
.method static bridge synthetic -$$Nest$smjoin(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/rpgmv/RpgmvDetector;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 8

    .line 228
    const-string v0, "\"name\"\\s*:\\s*\"([^\"]{1,40})\""

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->PKG_NAME:Ljava/util/regex/Pattern;

    .line 259
    const-string v0, "<script[^>]*\\ssrc\\s*=\\s*[\"\']([^\"\']+)[\"\']"

    .line 260
    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->SCRIPT_SRC:Ljava/util/regex/Pattern;

    .line 261
    const-string v0, "mvzhookScript\\s*[:=]"

    .line 262
    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->TN_HOOK:Ljava/util/regex/Pattern;

    const/16 v0, 0x14

    .line 265
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "SceneManager"

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v2, "DataManager"

    const/4 v4, 0x1

    aput-object v2, v0, v4

    const-string v2, "Graphics"

    aput-object v2, v0, v1

    const-string v2, "$dataSystem"

    const/4 v5, 0x3

    aput-object v2, v0, v5

    const-string v2, "$gameParty"

    const/4 v6, 0x4

    aput-object v2, v0, v6

    const/4 v2, 0x5

    const-string v7, "Scene_Boot"

    aput-object v7, v0, v2

    const/4 v2, 0x6

    const-string v7, "Scene_Map"

    aput-object v7, v0, v2

    const/4 v2, 0x7

    const-string v7, "Scene_Base"

    aput-object v7, v0, v2

    const/16 v2, 0x8

    const-string v7, "Game_Interpreter"

    aput-object v7, v0, v2

    const/16 v2, 0x9

    const-string v7, "BattleManager"

    aput-object v7, v0, v2

    const/16 v2, 0xa

    const-string v7, "Window_Base"

    aput-object v7, v0, v2

    const/16 v2, 0xb

    const-string v7, "Game_Actor"

    aput-object v7, v0, v2

    const/16 v2, 0xc

    const-string v7, "Game_Party"

    aput-object v7, v0, v2

    const/16 v2, 0xd

    const-string v7, "Game_Map"

    aput-object v7, v0, v2

    const/16 v2, 0xe

    const-string v7, "StorageManager"

    aput-object v7, v0, v2

    const/16 v2, 0xf

    const-string v7, "JsonEx"

    aput-object v7, v0, v2

    const/16 v2, 0x10

    const-string v7, "PluginManager"

    aput-object v7, v0, v2

    const/16 v2, 0x11

    const-string v7, "TouchInput"

    aput-object v7, v0, v2

    const/16 v2, 0x12

    const-string v7, "AudioManager"

    aput-object v7, v0, v2

    const/16 v2, 0x13

    const-string v7, "ImageManager"

    aput-object v7, v0, v2

    sput-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->RUNTIME_GLOBALS:[Ljava/lang/String;

    .line 271
    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "rmmz"

    aput-object v2, v0, v3

    const-string v2, "RPGMZ"

    aput-object v2, v0, v4

    const-string v2, "RPG Maker MZ"

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->RMMZ_HINTS:[Ljava/lang/String;

    .line 272
    new-array v0, v6, [Ljava/lang/String;

    const-string v2, "rmmv"

    aput-object v2, v0, v3

    const-string v2, "rpg_core"

    aput-object v2, v0, v4

    const-string v2, "rpg_managers"

    aput-object v2, v0, v1

    const-string v1, "RPG Maker MV"

    aput-object v1, v0, v5

    sput-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->RMMV_HINTS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addOnce(Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 222
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static decide(Lcn/mhook/rpgmv/RpgmvDetector$Result;)V
    .locals 8

    .line 378
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->coreScripts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 379
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 380
    const-string v5, "rmmz_core.js"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    const-string/jumbo v6, "\u6838\u5fc3\u811a\u672c "

    if-nez v5, :cond_3

    const-string v5, "rmmz_managers.js"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 384
    :cond_1
    const-string v2, "rpg_core.js"

    invoke-virtual {v4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "rpg_managers.js"

    invoke-virtual {v4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 385
    :cond_2
    iget v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    if-nez v2, :cond_0

    iput v3, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    goto :goto_0

    .line 381
    :cond_3
    :goto_1
    iget v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    if-eq v0, v2, :cond_4

    iput v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    .line 388
    :cond_4
    iget v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    if-ne v0, v2, :cond_5

    const-string v0, "RPG Maker MZ"

    goto :goto_2

    .line 389
    :cond_5
    iget v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    if-ne v0, v3, :cond_6

    const-string v0, "RPG Maker MV"

    goto :goto_2

    :cond_6
    const-string/jumbo v0, "\u672a\u77e5"

    :goto_2
    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineName:Ljava/lang/String;

    .line 392
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move v0, v3

    goto :goto_3

    :cond_7
    move v0, v1

    .line 393
    :goto_3
    iget-object v4, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->runtimeSignals:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 394
    iget-object v5, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->coreScripts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    .line 395
    iget-object v6, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->packageJsonEntry:Ljava/lang/String;

    if-eqz v6, :cond_8

    iget v6, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    if-eqz v6, :cond_8

    move v6, v3

    goto :goto_4

    :cond_8
    move v6, v1

    .line 396
    :goto_4
    iget v7, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsCount:I

    if-ge v7, v2, :cond_a

    iget v7, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsonCount:I

    if-lt v7, v3, :cond_9

    goto :goto_5

    :cond_9
    move v7, v1

    goto :goto_6

    :cond_a
    :goto_5
    move v7, v3

    :goto_6
    if-eqz v0, :cond_d

    if-eqz v5, :cond_c

    if-nez v6, :cond_c

    if-ge v4, v2, :cond_c

    if-lt v4, v3, :cond_b

    if-nez v7, :cond_c

    .line 398
    :cond_b
    iget-boolean v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->tnWrapped:Z

    if-eqz v2, :cond_d

    iget v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsCount:I

    if-lez v2, :cond_d

    :cond_c
    move v1, v3

    :cond_d
    iput-boolean v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->isRpgmv:Z

    .line 401
    iget-boolean v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->isRpgmv:Z

    if-nez v1, :cond_e

    if-eqz v0, :cond_e

    if-lez v4, :cond_e

    iget v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->totalEntries:I

    const/16 v1, 0x32

    if-le v0, v1, :cond_e

    .line 403
    iput-boolean v3, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->isRpgmv:Z

    .line 404
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    const-string/jumbo v1, "\u6309\u7ed3\u6784\u5bbd\u5224\u5b9a\u4e3a RPG Maker \u7c7b\u6e38\u620f\uff08\u4fe1\u53f7\u8f83\u5c11\uff0c\u8bf7\u4eba\u5de5\u786e\u8ba4\uff09"

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 407
    :cond_e
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5171\u6761\u76ee "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->totalEntries:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff08html "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / js "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / json "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsonCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 409
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    iget-boolean v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->isRpgmv:Z

    if-eqz v1, :cond_f

    const-string/jumbo v1, "\u662f RPG Maker \u6e38\u620f"

    goto :goto_7

    :cond_f
    const-string/jumbo v1, "\u975e RPG Maker \u6e38\u620f"

    :goto_7
    const-string/jumbo v3, "\u5224\u5b9a: "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 410
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5f15\u64ce: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 411
    iget-object v3, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_10

    const-string p0, ""

    goto :goto_8

    :cond_10
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\uff08"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_8
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 410
    invoke-static {v0, p0}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static detect(Ljava/io/File;)Lcn/mhook/rpgmv/RpgmvDetector$Result;
    .locals 4

    .line 105
    new-instance v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;

    invoke-direct {v0}, Lcn/mhook/rpgmv/RpgmvDetector$Result;-><init>()V

    if-eqz p0, :cond_3

    .line 106
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 110
    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 111
    :try_start_1
    invoke-static {v1, v0}, Lcn/mhook/rpgmv/RpgmvDetector;->scanEntries(Ljava/util/zip/ZipFile;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V

    .line 112
    iget-object p0, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->packageJsonEntry:Ljava/lang/String;

    if-eqz p0, :cond_1

    invoke-static {v1, v0}, Lcn/mhook/rpgmv/RpgmvDetector;->inspectPackageJson(Ljava/util/zip/ZipFile;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V

    .line 113
    :cond_1
    iget-object p0, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    if-eqz p0, :cond_2

    invoke-static {v1, v0}, Lcn/mhook/rpgmv/RpgmvDetector;->inspectHtml(Ljava/util/zip/ZipFile;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V

    .line 114
    :cond_2
    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvDetector;->decide(Lcn/mhook/rpgmv/RpgmvDetector$Result;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 115
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object v0

    :catchall_0
    move-exception p0

    .line 110
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    .line 116
    iget-object v1, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u8bfb\u53d6\u5931\u8d25: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 107
    :cond_3
    :goto_1
    iget-object p0, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    const-string/jumbo v1, "\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static injectionTarget(Lcn/mhook/rpgmv/RpgmvDetector$Result;)Ljava/lang/String;
    .locals 1

    .line 417
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string p0, "(\u672a\u627e\u5230\u5165\u53e3)"

    return-object p0

    .line 418
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n  \u2192 \u5199\u5165 rpgmv-cheat-allinone.js\uff08\u8d44\u6e90\u76ee\u5f55\u5185\uff09\n  \u2192 \u5e76\u628a mvzhookScript \u6307\u5411\u5b83\uff08TN \u6ce8\u5165 iframe \u7684\u5165\u53e3\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static inspectHtml(Ljava/util/zip/ZipFile;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V
    .locals 9

    .line 275
    iget-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    const/high16 v1, 0x800000

    invoke-static {p0, v0, v1}, Lcn/mhook/rpgmv/RpgmvDetector;->readText(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    .line 277
    iget-object p0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    const-string p1, "HTML \u8bfb\u53d6\u5931\u8d25"

    invoke-static {p0, p1}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    return-void

    .line 280
    :cond_0
    const-string v0, "rpgmv-cheat-allinone.js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 281
    iput-boolean v1, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->alreadyInjected:Z

    .line 282
    iget-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    const-string/jumbo v2, "\u5df2\u5b58\u5728\u6ce8\u5165: rpgmv-cheat-allinone.js"

    invoke-static {v0, v2}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 284
    :cond_1
    sget-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->TN_HOOK:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 285
    iput-boolean v1, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->tnWrapped:Z

    .line 286
    iget-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    const-string v2, "HTML \u5185\u5d4c mvzhookScript\uff08TN \u5e73\u53f0\uff09"

    invoke-static {v0, v2}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 290
    :cond_2
    sget-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->RUNTIME_GLOBALS:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v0, v4

    .line 291
    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->runtimeSignals:Ljava/util/List;

    invoke-static {v6, v5}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 295
    :cond_4
    iget v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    if-nez v0, :cond_8

    .line 296
    sget-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->RMMZ_HINTS:[Ljava/lang/String;

    array-length v2, v0

    move v4, v3

    :goto_1
    const-string v5, "HTML \u542b "

    if-ge v4, v2, :cond_6

    aget-object v6, v0, v4

    .line 297
    invoke-virtual {p0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_5

    const/4 v0, 0x2

    iput v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    goto :goto_2

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 299
    :cond_6
    :goto_2
    iget v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    if-nez v0, :cond_8

    .line 300
    sget-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->RMMV_HINTS:[Ljava/lang/String;

    array-length v2, v0

    move v4, v3

    :goto_3
    if-ge v4, v2, :cond_8

    aget-object v6, v0, v4

    .line 301
    invoke-virtual {p0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7

    iput v1, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    goto :goto_4

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 307
    :cond_8
    :goto_4
    sget-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->SCRIPT_SRC:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 308
    iget-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlDir:Ljava/lang/String;

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_5

    :cond_9
    iget-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlDir:Ljava/lang/String;

    :goto_5
    move v2, v3

    .line 310
    :cond_a
    :goto_6
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_d

    const/16 v4, 0x50

    if-ge v2, v4, :cond_d

    add-int/lit8 v2, v2, 0x1

    .line 312
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcn/mhook/rpgmv/RpgmvDetector;->resolveRelative(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 313
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 314
    invoke-static {v5}, Lcn/mhook/rpgmv/RpgmvDetector;->isCoreScript(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 315
    iget-object v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->coreScripts:Ljava/util/List;

    invoke-static {v6, v4}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 316
    iget-object v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "HTML \u5f15\u7528\u6838\u5fc3: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 318
    :cond_b
    const-string/jumbo v6, "tnwdata"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 319
    iput-boolean v1, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->tnWrapped:Z

    .line 320
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 321
    iget-object v7, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->gameRoot:Ljava/lang/String;

    if-nez v7, :cond_c

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->gameRoot:Ljava/lang/String;

    .line 322
    :cond_c
    iget-object v4, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->dataDir:Ljava/lang/String;

    if-nez v4, :cond_a

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->gameRoot:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "data/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->dataDir:Ljava/lang/String;

    goto/16 :goto_6

    :cond_d
    return-void
.end method

.method private static inspectPackageJson(Ljava/util/zip/ZipFile;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V
    .locals 10

    .line 232
    iget-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->packageJsonEntry:Ljava/lang/String;

    const/high16 v1, 0x40000

    invoke-static {p0, v0, v1}, Lcn/mhook/rpgmv/RpgmvDetector;->readText(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    .line 234
    :cond_0
    iget-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package.json: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->packageJsonEntry:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 235
    sget-object v0, Lcn/mhook/rpgmv/RpgmvDetector;->PKG_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 236
    :cond_1
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v3, 0x2

    const-string v4, "rmmv"

    const-string v5, "rmmz"

    const/4 v6, 0x1

    if-eqz v1, :cond_4

    .line 237
    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 238
    iget-object v7, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "package.json name = \""

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    .line 239
    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 240
    iput v3, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    .line 241
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    return-void

    .line 244
    :cond_2
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "rpgmv"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 245
    :cond_3
    iput v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    .line 246
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    return-void

    .line 251
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 252
    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    iput v3, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    const-string p0, "package.json \u542b rmmz"

    iput-object p0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    return-void

    .line 253
    :cond_5
    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_6

    iput v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    const-string p0, "package.json \u542b rmmv"

    iput-object p0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    :cond_6
    :goto_0
    return-void
.end method

.method private static isCoreScript(Ljava/lang/String;)Z
    .locals 2

    const/16 v0, 0x2f

    .line 215
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 216
    const-string v0, "rpg_core.js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "rmmz_core.js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "rpg_managers.js"

    .line 217
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "rmmz_managers.js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "rpg_objects.js"

    .line 218
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "rmmz_objects.js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    return v1
.end method

.method private static join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 95
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 96
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    :cond_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 99
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;I)[B
    .locals 11

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 352
    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v0

    .line 354
    :cond_1
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 355
    :try_start_1
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    const/high16 v1, 0x10000

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {p1, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const v1, 0x8000

    .line 356
    new-array v1, v1, [B

    const-wide/16 v2, 0x0

    .line 359
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_3

    int-to-long v5, v4

    add-long/2addr v2, v5

    int-to-long v7, p2

    cmp-long v9, v2, v7

    const/4 v10, 0x0

    if-lez v9, :cond_2

    sub-long/2addr v2, v7

    sub-long/2addr v5, v2

    long-to-int p2, v5

    if-lez p2, :cond_3

    .line 363
    invoke-virtual {p1, v1, v10, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 366
    :cond_2
    invoke-virtual {p1, v1, v10, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 368
    :cond_3
    :goto_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_4

    .line 369
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_4
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_5

    .line 354
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v0
.end method

.method private static readText(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 346
    invoke-static {p0, p1, p2}, Lcn/mhook/rpgmv/RpgmvDetector;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;I)[B

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 347
    :cond_0
    new-instance p1, Ljava/lang/String;

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1
.end method

.method static resolveRelative(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-nez p1, :cond_0

    .line 328
    const-string p0, ""

    return-object p0

    .line 329
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 330
    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "//"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "data:"

    .line 331
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_3

    :cond_1
    const/16 v0, 0x3f

    .line 332
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_2

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_2
    const/16 v0, 0x23

    .line 333
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_3

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 335
    :cond_3
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 336
    :goto_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 337
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    :goto_1
    if-ge v1, v2, :cond_8

    aget-object v4, p0, v1

    .line 338
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_2

    .line 339
    :cond_5
    const-string v5, ".."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-interface {p1, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 340
    :cond_6
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 342
    :cond_8
    invoke-static {p1, v0}, Lcn/mhook/rpgmv/RpgmvDetector;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    :goto_3
    return-object p1
.end method

.method private static scanEntries(Ljava/util/zip/ZipFile;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V
    .locals 14

    .line 130
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x0

    move v3, v1

    move v4, v3

    move v5, v2

    move-object v1, v0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    const/16 v7, 0x2f

    const/4 v8, 0x1

    if-eqz v6, :cond_a

    .line 131
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/zip/ZipEntry;

    .line 132
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_1

    goto :goto_0

    .line 133
    :cond_1
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    .line 134
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    .line 135
    iget v11, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->totalEntries:I

    add-int/2addr v11, v8

    iput v11, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->totalEntries:I

    .line 137
    const-string v11, ".html"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_9

    const-string v11, ".htm"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto/16 :goto_1

    .line 143
    :cond_2
    const-string v11, ".js"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 144
    iget v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsCount:I

    add-int/2addr v6, v8

    iput v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsCount:I

    .line 145
    invoke-static {v10}, Lcn/mhook/rpgmv/RpgmvDetector;->isCoreScript(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 146
    iget-object v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->coreScripts:Ljava/util/List;

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    iget-object v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "\u6838\u5fc3\u811a\u672c: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_0

    .line 151
    :cond_3
    const-string v11, ".json"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 152
    iget v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsonCount:I

    add-int/2addr v6, v8

    iput v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->jsonCount:I

    .line 153
    const-string v6, "package.json"

    invoke-virtual {v10, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 154
    invoke-static {v9}, Lcn/mhook/rpgmv/RpgmvDetector;->scorePackageJson(Ljava/lang/String;)I

    move-result v6

    if-le v6, v4, :cond_4

    move v4, v6

    move-object v1, v9

    .line 157
    :cond_4
    const-string v6, "/data/system.json"

    invoke-virtual {v10, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "/data/actors.json"

    invoke-virtual {v10, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 158
    :cond_5
    invoke-virtual {v9, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/2addr v6, v8

    invoke-virtual {v9, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 159
    iget-object v7, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->dataDir:Ljava/lang/String;

    if-eqz v7, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    iget-object v8, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->dataDir:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_0

    :cond_6
    iput-object v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->dataDir:Ljava/lang/String;

    goto/16 :goto_0

    .line 163
    :cond_7
    const-string/jumbo v11, "tnwdata"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_8

    .line 164
    iput-boolean v8, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->tnWrapped:Z

    .line 165
    iget-object v12, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->gameRoot:Ljava/lang/String;

    if-nez v12, :cond_8

    .line 166
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12

    .line 167
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v12, v11

    invoke-virtual {v9, v2, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "/"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->gameRoot:Ljava/lang/String;

    .line 170
    :cond_8
    invoke-virtual {v10, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    add-int/2addr v7, v8

    invoke-virtual {v10, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 171
    const-string v8, "[0-9a-f]{16,80}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v6

    const-wide/16 v8, 0x400

    cmp-long v6, v6, v8

    if-lez v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 138
    :cond_9
    :goto_1
    iget v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlCount:I

    add-int/2addr v6, v8

    iput v6, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlCount:I

    .line 139
    invoke-static {v9}, Lcn/mhook/rpgmv/RpgmvDetector;->scoreHtml(Ljava/lang/String;)I

    move-result v6

    if-le v6, v3, :cond_0

    move v3, v6

    move-object v0, v9

    goto/16 :goto_0

    .line 176
    :cond_a
    iput-object v0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    .line 177
    iput-object v1, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->packageJsonEntry:Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 179
    invoke-virtual {v0, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    add-int/2addr p0, v8

    invoke-virtual {v0, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlDir:Ljava/lang/String;

    :cond_b
    const/16 p0, 0x32

    if-lt v5, p0, :cond_c

    .line 182
    iget-object p0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->dataDir:Ljava/lang/String;

    if-nez p0, :cond_c

    iput-boolean v8, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->dataEncrypted:Z

    :cond_c
    if-lez v5, :cond_d

    .line 184
    iget-object p0, p1, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u54c8\u5e0c\u540d\u6570\u636e\u6587\u4ef6: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u4e2a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/rpgmv/RpgmvDetector;->addOnce(Ljava/util/List;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method private static scoreHtml(Ljava/lang/String;)I
    .locals 5

    .line 189
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 191
    const-string v0, "offline_black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0x64

    goto :goto_0

    :cond_0
    move v0, v1

    .line 192
    :goto_0
    const-string v2, "/index.html"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v0, v0, 0x28

    goto :goto_1

    .line 193
    :cond_1
    const-string v2, "/index.htm"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    add-int/lit8 v0, v0, 0x23

    .line 194
    :cond_2
    :goto_1
    const-string v2, "assets/www/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    add-int/lit8 v0, v0, 0x1e

    .line 195
    :cond_3
    const-string/jumbo v2, "www/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    add-int/lit8 v0, v0, 0x1e

    .line 196
    :cond_4
    const-string v2, "index.html"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    add-int/lit8 v0, v0, 0x14

    .line 197
    :cond_5
    const-string v2, "/www/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    add-int/lit8 v0, v0, 0xf

    .line 198
    :cond_6
    const-string v2, "assets/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    add-int/lit8 v0, v0, 0x5

    :cond_7
    move v2, v1

    .line 200
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_9

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2f

    if-ne v3, v4, :cond_8

    add-int/lit8 v2, v2, 0x1

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_9
    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    return v0
.end method

.method private static scorePackageJson(Ljava/lang/String;)I
    .locals 2

    .line 206
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 208
    const-string/jumbo v0, "tnwdata"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x32

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 209
    :goto_0
    const-string/jumbo v1, "www"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1e

    .line 210
    :cond_1
    const-string v1, "package.json"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    add-int/lit8 v0, v0, 0xa

    :cond_2
    return v0
.end method
