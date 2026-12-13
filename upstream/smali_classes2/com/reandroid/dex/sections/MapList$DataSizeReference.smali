.class Lcom/reandroid/dex/sections/MapList$DataSizeReference;
.super Ljava/lang/Object;
.source "MapList.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/MapList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DataSizeReference"
.end annotation


# instance fields
.field private final mapList:Lcom/reandroid/dex/sections/MapList;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/sections/MapList;)V
    .locals 0

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 242
    iput-object p1, p0, Lcom/reandroid/dex/sections/MapList$DataSizeReference;->mapList:Lcom/reandroid/dex/sections/MapList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/dex/sections/MapList;Lcom/reandroid/dex/sections/MapList$1;)V
    .locals 0

    .line 237
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/MapList$DataSizeReference;-><init>(Lcom/reandroid/dex/sections/MapList;)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 3

    .line 247
    iget-object v0, p0, Lcom/reandroid/dex/sections/MapList$DataSizeReference;->mapList:Lcom/reandroid/dex/sections/MapList;

    .line 248
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/MapList;->hasMultiLayoutVersion()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 251
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/MapList;->getDataStartItem()Lcom/reandroid/dex/sections/MapItem;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 253
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/MapList;->getFileSize()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/base/ParallelReference;->get()I

    move-result v0

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/MapItem;->getOffset()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/base/ParallelReference;->get()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    :cond_1
    return v2
.end method

.method public set(I)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList$DataSizeReference;->get()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
