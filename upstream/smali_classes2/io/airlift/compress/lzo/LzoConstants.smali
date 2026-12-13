.class final Lio/airlift/compress/lzo/LzoConstants;
.super Ljava/lang/Object;
.source "LzoConstants.java"


# static fields
.field public static final LZOP_MAGIC:[B

.field public static final LZO_1X_VARIANT:B = 0x1t

.field public static final SIZE_OF_INT:I = 0x4

.field public static final SIZE_OF_LONG:I = 0x8

.field public static final SIZE_OF_SHORT:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x9

    .line 18
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lio/airlift/compress/lzo/LzoConstants;->LZOP_MAGIC:[B

    return-void

    :array_0
    .array-data 1
        -0x77t
        0x4ct
        0x5at
        0x4ft
        0x0t
        0xdt
        0xat
        0x1at
        0xat
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
