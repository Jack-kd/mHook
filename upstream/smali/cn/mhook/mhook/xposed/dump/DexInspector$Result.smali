.class public Lcn/mhook/mhook/xposed/dump/DexInspector$Result;
.super Ljava/lang/Object;
.source "DexInspector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/dump/DexInspector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public emptyMethods:I

.field public isSkeleton:Z

.field public summary:Ljava/lang/String;

.field public totalClasses:I

.field public totalMethods:I

.field public truncated:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public emptyRatePercent()I
    .locals 5

    .line 19
    iget v0, p0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->totalMethods:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 20
    :cond_0
    iget v1, p0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->emptyMethods:I

    int-to-long v1, v1

    const-wide/16 v3, 0x64

    mul-long/2addr v1, v3

    int-to-long v3, v0

    div-long/2addr v1, v3

    long-to-int v0, v1

    return v0
.end method
