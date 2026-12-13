.class public final Lcn/mhook/protect/DexClassSplit$Result;
.super Ljava/lang/Object;
.source "DexClassSplit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/protect/DexClassSplit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public extracted:I

.field public keep:[B

.field public kept:I

.field public payload:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
