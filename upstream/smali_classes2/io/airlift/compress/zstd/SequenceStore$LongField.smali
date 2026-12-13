.class public final enum Lio/airlift/compress/zstd/SequenceStore$LongField;
.super Ljava/lang/Enum;
.source "SequenceStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/zstd/SequenceStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LongField"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/airlift/compress/zstd/SequenceStore$LongField;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/airlift/compress/zstd/SequenceStore$LongField;

.field public static final enum LITERAL:Lio/airlift/compress/zstd/SequenceStore$LongField;

.field public static final enum MATCH:Lio/airlift/compress/zstd/SequenceStore$LongField;


# direct methods
.method private static synthetic $values()[Lio/airlift/compress/zstd/SequenceStore$LongField;
    .locals 2

    .line 37
    sget-object v0, Lio/airlift/compress/zstd/SequenceStore$LongField;->LITERAL:Lio/airlift/compress/zstd/SequenceStore$LongField;

    sget-object v1, Lio/airlift/compress/zstd/SequenceStore$LongField;->MATCH:Lio/airlift/compress/zstd/SequenceStore$LongField;

    filled-new-array {v0, v1}, [Lio/airlift/compress/zstd/SequenceStore$LongField;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 39
    new-instance v0, Lio/airlift/compress/zstd/SequenceStore$LongField;

    const-string v1, "LITERAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/SequenceStore$LongField;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/SequenceStore$LongField;->LITERAL:Lio/airlift/compress/zstd/SequenceStore$LongField;

    new-instance v0, Lio/airlift/compress/zstd/SequenceStore$LongField;

    const-string v1, "MATCH"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/SequenceStore$LongField;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/zstd/SequenceStore$LongField;->MATCH:Lio/airlift/compress/zstd/SequenceStore$LongField;

    .line 37
    invoke-static {}, Lio/airlift/compress/zstd/SequenceStore$LongField;->$values()[Lio/airlift/compress/zstd/SequenceStore$LongField;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/zstd/SequenceStore$LongField;->$VALUES:[Lio/airlift/compress/zstd/SequenceStore$LongField;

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

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/airlift/compress/zstd/SequenceStore$LongField;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 37
    const-class v0, Lio/airlift/compress/zstd/SequenceStore$LongField;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/airlift/compress/zstd/SequenceStore$LongField;

    return-object p0
.end method

.method public static values()[Lio/airlift/compress/zstd/SequenceStore$LongField;
    .locals 1

    .line 37
    sget-object v0, Lio/airlift/compress/zstd/SequenceStore$LongField;->$VALUES:[Lio/airlift/compress/zstd/SequenceStore$LongField;

    invoke-virtual {v0}, [Lio/airlift/compress/zstd/SequenceStore$LongField;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/airlift/compress/zstd/SequenceStore$LongField;

    return-object v0
.end method
