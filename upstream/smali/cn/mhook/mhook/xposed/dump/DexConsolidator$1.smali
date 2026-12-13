.class Lcn/mhook/mhook/xposed/dump/DexConsolidator$1;
.super Ljava/lang/Object;
.source "DexConsolidator.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/dump/DexConsolidator;->consolidate(Ljava/io/File;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;)I
    .locals 2

    .line 176
    iget v0, p2, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->classes:I

    iget v1, p1, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->classes:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 178
    :cond_0
    iget-object p2, p2, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->data:[B

    array-length p2, p2

    int-to-long v0, p2

    iget-object p1, p1, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->data:[B

    array-length p1, p1

    int-to-long p1, p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 173
    check-cast p1, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    check-cast p2, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/mhook/xposed/dump/DexConsolidator$1;->compare(Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;)I

    move-result p1

    return p1
.end method
