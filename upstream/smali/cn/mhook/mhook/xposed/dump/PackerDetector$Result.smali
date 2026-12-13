.class public Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;
.super Ljava/lang/Object;
.source "PackerDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/dump/PackerDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public final gen:I

.field public final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;->name:Ljava/lang/String;

    iput p2, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;->gen:I

    return-void
.end method


# virtual methods
.method public genName()Ljava/lang/String;
    .locals 2

    .line 206
    iget v0, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;->gen:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 211
    const-string/jumbo v0, "\u672a\u8bc6\u522b"

    return-object v0

    .line 210
    :cond_0
    const-string/jumbo v0, "\u56db\u4ee3\u00b7VMP/Java2C"

    return-object v0

    .line 209
    :cond_1
    const-string/jumbo v0, "\u4e09\u4ee3\u00b7\u51fd\u6570\u62bd\u53d6"

    return-object v0

    .line 208
    :cond_2
    const-string/jumbo v0, "\u4e8c\u4ee3\u00b7\u5185\u5b58\u52a0\u8f7d"

    return-object v0

    .line 207
    :cond_3
    const-string/jumbo v0, "\u4e00\u4ee3\u00b7\u843d\u5730\u52a0\u8f7d"

    return-object v0
.end method
