.class final Lcn/mhook/sodump/core/SoDumper$Saved;
.super Ljava/lang/Object;
.source "SoDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/core/SoDumper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Saved"
.end annotation


# instance fields
.field file:Ljava/io/File;

.field origin:Ljava/lang/String;

.field repaired:Z

.field sha256:Ljava/lang/String;

.field size:J

.field truncated:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/sodump/core/SoDumper$Saved;->sha256:Ljava/lang/String;

    .line 87
    iput-object v0, p0, Lcn/mhook/sodump/core/SoDumper$Saved;->origin:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/sodump/core/SoDumper-IA;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/sodump/core/SoDumper$Saved;-><init>()V

    return-void
.end method
