.class public final Lcn/mhook/sodump/core/DexDumper$DumpResult;
.super Ljava/lang/Object;
.source "DexDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/core/DexDumper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DumpResult"
.end annotation


# instance fields
.field public final directory:Ljava/io/File;

.field public final metadata:Ljava/io/File;

.field public final saved:I


# direct methods
.method constructor <init>(ILjava/io/File;Ljava/io/File;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput p1, p0, Lcn/mhook/sodump/core/DexDumper$DumpResult;->saved:I

    .line 83
    iput-object p2, p0, Lcn/mhook/sodump/core/DexDumper$DumpResult;->directory:Ljava/io/File;

    .line 84
    iput-object p3, p0, Lcn/mhook/sodump/core/DexDumper$DumpResult;->metadata:Ljava/io/File;

    return-void
.end method
