.class public final Lcn/mhook/sodump/core/ElfImage$Result;
.super Ljava/lang/Object;
.source "ElfImage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/core/ElfImage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final capturedBytes:J

.field public final repaired:Z

.field public final size:J

.field public final truncated:Z


# direct methods
.method public constructor <init>(ZZJJ)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-boolean p1, p0, Lcn/mhook/sodump/core/ElfImage$Result;->truncated:Z

    .line 34
    iput-boolean p2, p0, Lcn/mhook/sodump/core/ElfImage$Result;->repaired:Z

    .line 35
    iput-wide p3, p0, Lcn/mhook/sodump/core/ElfImage$Result;->size:J

    .line 36
    iput-wide p5, p0, Lcn/mhook/sodump/core/ElfImage$Result;->capturedBytes:J

    return-void
.end method
