.class public final enum Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;
.super Ljava/lang/Enum;
.source "CBZip2InputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/bzip2/CBZip2InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "STATE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum EOF:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum NO_PROCESS_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum NO_RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum NO_RAND_PART_B_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum NO_RAND_PART_C_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum RAND_PART_B_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum RAND_PART_C_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field public static final enum START_BLOCK_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;


# direct methods
.method private static synthetic $values()[Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;
    .locals 9

    .line 131
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->EOF:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    sget-object v1, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->START_BLOCK_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    sget-object v2, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    sget-object v3, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_B_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    sget-object v4, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_C_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    sget-object v5, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    sget-object v6, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_B_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    sget-object v7, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_C_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    sget-object v8, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_PROCESS_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    filled-new-array/range {v0 .. v8}, [Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 133
    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "EOF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->EOF:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "START_BLOCK_STATE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->START_BLOCK_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "RAND_PART_A_STATE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "RAND_PART_B_STATE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_B_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "RAND_PART_C_STATE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_C_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "NO_RAND_PART_A_STATE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "NO_RAND_PART_B_STATE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_B_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "NO_RAND_PART_C_STATE"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_C_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const-string v1, "NO_PROCESS_STATE"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_PROCESS_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 131
    invoke-static {}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->$values()[Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->$VALUES:[Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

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

    .line 131
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 131
    const-class v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    return-object p0
.end method

.method public static values()[Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;
    .locals 1

    .line 131
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->$VALUES:[Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    invoke-virtual {v0}, [Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    return-object v0
.end method
