.class Lbin/zip/ZipFile$EocdRecord;
.super Ljava/lang/Object;
.source "ZipFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbin/zip/ZipFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EocdRecord"
.end annotation


# instance fields
.field final centralDirOffset:J

.field final commentLength:I

.field final numEntries:J

.field final zip64:Z


# direct methods
.method constructor <init>(JJIZ)V
    .locals 0

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 336
    iput-wide p1, p0, Lbin/zip/ZipFile$EocdRecord;->numEntries:J

    .line 337
    iput-wide p3, p0, Lbin/zip/ZipFile$EocdRecord;->centralDirOffset:J

    .line 338
    iput p5, p0, Lbin/zip/ZipFile$EocdRecord;->commentLength:I

    .line 339
    iput-boolean p6, p0, Lbin/zip/ZipFile$EocdRecord;->zip64:Z

    return-void
.end method
