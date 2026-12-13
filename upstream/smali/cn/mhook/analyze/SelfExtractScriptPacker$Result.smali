.class public Lcn/mhook/analyze/SelfExtractScriptPacker$Result;
.super Ljava/lang/Object;
.source "SelfExtractScriptPacker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/SelfExtractScriptPacker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public log:Ljava/lang/String;

.field public ok:Z

.field public outputFile:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
