.class public Lcn/mhook/analyze/SelfExtractScriptPacker$Info;
.super Ljava/lang/Object;
.source "SelfExtractScriptPacker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/SelfExtractScriptPacker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Info"
.end annotation


# instance fields
.field public decompressor:Ljava/lang/String;

.field public headerText:Ljava/lang/String;

.field public payloadMagic:Ljava/lang/String;

.field public payloadOffset:I

.field public tailLine:I

.field public tailLineText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    .line 35
    iput v0, p0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLine:I

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->decompressor:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLineText:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->headerText:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadMagic:Ljava/lang/String;

    return-void
.end method
