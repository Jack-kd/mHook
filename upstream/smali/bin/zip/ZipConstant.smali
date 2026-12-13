.class interface abstract Lbin/zip/ZipConstant;
.super Ljava/lang/Object;
.source "ZipConstant.java"


# static fields
.field public static final BUFF_SIZE:I = 0x1000

.field public static final CFD_LOCATOR_OFFSET:I = 0x10

.field public static final CFH_SIG:I = 0x2014b50

.field public static final EOCD_SIG:I = 0x6054b50

.field public static final EXTRA_HEADER_UNICODE_COMMENT:I = 0x6375

.field public static final EXTRA_HEADER_UNICODE_NAME:I = 0x7075

.field public static final EXT_SIG:I = 0x8074b50

.field public static final LFH_OFFSET_FOR_FILENAME_LENGTH:I = 0x1a

.field public static final LFH_SIG:I = 0x4034b50

.field public static final MAX_EOCD_SIZE:I = 0x10015

.field public static final MAX_ZIP_ENTRY_AND_ARCHIVE_SIZE:J = 0xffffffffL

.field public static final METHOD_DEFLATED:I = 0x8

.field public static final METHOD_STORED:I = 0x0

.field public static final MIN_EOCD_SIZE:I = 0x16

.field public static final PLATFORM_FAT:I = 0x0

.field public static final SHORT:I = 0x2

.field public static final UFT8_NAMES_FLAG:I = 0x800

.field public static final UTF_8:Ljava/nio/charset/Charset;

.field public static final WORD:I = 0x4

.field public static final ZIP64_EOCD_RECORD_EFFECTIVE_SIZE:I = 0x28

.field public static final ZIP64_EOCD_RECORD_SIGNATURE:I = 0x6064b50

.field public static final ZIP64_EXTENDED_INFO_HEADER_ID:S = 0x1s

.field public static final ZIP64_LOCATOR_SIGNATURE:I = 0x7064b50

.field public static final ZIP64_LOCATOR_SIZE:I = 0x14


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lbin/zip/ZipConstant;->UTF_8:Ljava/nio/charset/Charset;

    return-void
.end method
