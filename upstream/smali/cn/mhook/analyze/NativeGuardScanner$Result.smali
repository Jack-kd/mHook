.class public final Lcn/mhook/analyze/NativeGuardScanner$Result;
.super Ljava/lang/Object;
.source "NativeGuardScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/NativeGuardScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public patternHits:I

.field public probeCallCount:I

.field public probeSymbolKinds:I

.field public report:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    return-void
.end method
