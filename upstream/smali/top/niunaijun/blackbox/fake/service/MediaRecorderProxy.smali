.class public Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy;
.super Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetOnInfoListener;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetOnErrorListener;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetMaxFileSize;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetMaxDuration;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetAudioEncodingBitRate;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetAudioChannels;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetAudioSamplingRate;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$Reset;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$Release;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$Stop;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$Start;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$Prepare;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetOutputFile;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetAudioEncoder;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetOutputFormat;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$SetAudioSource;,
        Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy$Constructor;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "MediaRecorderProxy"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;-><init>()V

    return-void
.end method


# virtual methods
.method public getWho()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public isBadEnv()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
