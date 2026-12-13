.class final Lcn/mhook/analyze/DexAnalyzer$Val;
.super Ljava/lang/Object;
.source "DexAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/DexAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Val"
.end annotation


# instance fields
.field data:Ljava/lang/Object;

.field kind:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    iput-object p2, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    return-void
.end method

.method static CLASS(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 2

    .line 77
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string v1, "class"

    invoke-direct {v0, v1, p0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method static CLS(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 2

    .line 76
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string v1, "cls"

    invoke-direct {v0, v1, p0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method static INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 1

    .line 73
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "int"

    invoke-direct {v0, p1, p0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method static LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 2

    .line 74
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string v1, "long"

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method static NONE()Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 3

    .line 80
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string v1, "null"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method static STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 2

    .line 75
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string/jumbo v1, "str"

    invoke-direct {v0, v1, p0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method static SYMC()Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 3

    .line 78
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string/jumbo v1, "symc"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method static UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 3

    .line 79
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string/jumbo v1, "unknown"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method
