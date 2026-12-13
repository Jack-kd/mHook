.class final Lcn/mhook/sodump/core/ElfImage$Segment;
.super Ljava/lang/Object;
.source "ElfImage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/core/ElfImage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Segment"
.end annotation


# instance fields
.field address:J

.field fileSize:J

.field memorySize:J

.field offset:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/sodump/core/ElfImage-IA;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/sodump/core/ElfImage$Segment;-><init>()V

    return-void
.end method
