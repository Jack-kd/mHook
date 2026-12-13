.class public final Lcom/tamsiree/rxkit/RxBeepTool;
.super Ljava/lang/Object;
.source "RxBeepTool.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\t\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\nH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxBeepTool;",
        "",
        "()V",
        "BEEP_VOLUME",
        "",
        "VIBRATE_DURATION",
        "",
        "mediaPlayer",
        "Landroid/media/MediaPlayer;",
        "playBeep",
        "",
        "",
        "mContext",
        "Landroid/app/Activity;",
        "vibrate",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field private static final BEEP_VOLUME:F = 0.5f

.field public static final INSTANCE:Lcom/tamsiree/rxkit/RxBeepTool;

.field private static final VIBRATE_DURATION:I = 0xc8

.field private static mediaPlayer:Landroid/media/MediaPlayer;

.field private static playBeep:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Lcom/tamsiree/rxkit/RxBeepTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxBeepTool;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/RxBeepTool;->INSTANCE:Lcom/tamsiree/rxkit/RxBeepTool;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final playBeep(Landroid/app/Activity;Z)V
    .locals 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mContext"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 23
    sput-boolean v0, Lcom/tamsiree/rxkit/RxBeepTool;->playBeep:Z

    .line 24
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_8

    check-cast v0, Landroid/media/AudioManager;

    .line 25
    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    .line 26
    sput-boolean v0, Lcom/tamsiree/rxkit/RxBeepTool;->playBeep:Z

    .line 28
    :cond_0
    sget-boolean v0, Lcom/tamsiree/rxkit/RxBeepTool;->playBeep:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/tamsiree/rxkit/RxBeepTool;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    if-nez v0, :cond_1

    .line 29
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    .line 31
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setVolumeControlStream(I)V

    .line 32
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    sput-object v1, Lcom/tamsiree/rxkit/RxBeepTool;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 33
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 34
    sget-object v0, Lcom/tamsiree/rxkit/RxBeepTool;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_3

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_3
    sget-object v1, Lcom/tamsiree/rxkit/RxBeepTool$playBeep$1;->INSTANCE:Lcom/tamsiree/rxkit/RxBeepTool$playBeep$1;

    check-cast v1, Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 35
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxkit/R$raw;->beep:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .line 37
    :try_start_0
    sget-object v1, Lcom/tamsiree/rxkit/RxBeepTool;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v1, :cond_4

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    const-string v2, "file"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v3

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v5

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 38
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 39
    sget-object v0, Lcom/tamsiree/rxkit/RxBeepTool;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_5

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_5
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 40
    sget-object v0, Lcom/tamsiree/rxkit/RxBeepTool;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_6

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_6
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 42
    move-object v1, v0

    check-cast v1, Landroid/media/MediaPlayer;

    sput-object v0, Lcom/tamsiree/rxkit/RxBeepTool;->mediaPlayer:Landroid/media/MediaPlayer;

    :goto_0
    if-eqz p1, :cond_7

    .line 46
    check-cast p0, Landroid/content/Context;

    const/16 p1, 0xc8

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxVibrateTool;->vibrateOnce(Landroid/content/Context;I)V

    :cond_7
    return-void

    .line 24
    :cond_8
    new-instance p0, Lkotlin/TypeCastException;

    const-string p1, "null cannot be cast to non-null type android.media.AudioManager"

    invoke-direct {p0, p1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
