.class public Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;
.super Ljava/lang/Object;
.source "SelfExtractScriptAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/SelfExtractScriptAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public exportDir:Ljava/io/File;

.field public innerPayload:Ljava/io/File;

.field public report:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
