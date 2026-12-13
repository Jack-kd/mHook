.class final enum Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;
.super Ljava/lang/Enum;
.source "SnappyFramedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/snappy/SnappyFramedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "FrameAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

.field public static final enum RAW:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

.field public static final enum SKIP:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

.field public static final enum UNCOMPRESS:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;


# direct methods
.method private static synthetic $values()[Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;
    .locals 3

    .line 308
    sget-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->RAW:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    sget-object v1, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->SKIP:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    sget-object v2, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->UNCOMPRESS:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    filled-new-array {v0, v1, v2}, [Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 310
    new-instance v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    const-string v1, "RAW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->RAW:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    new-instance v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    const-string v1, "SKIP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->SKIP:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    new-instance v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    const-string v1, "UNCOMPRESS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->UNCOMPRESS:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    .line 308
    invoke-static {}, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->$values()[Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->$VALUES:[Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "$enum$name",
            "$enum$ordinal"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 308
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 308
    const-class v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    return-object p0
.end method

.method public static values()[Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;
    .locals 1

    .line 308
    sget-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->$VALUES:[Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    invoke-virtual {v0}, [Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    return-object v0
.end method
