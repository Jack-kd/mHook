.class Lcn/mhook/sodump/core/SoDumper$2;
.super Ljava/lang/Object;
.source "SoDumper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/sodump/core/SoDumper;->sortedByOffset(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcn/mhook/sodump/core/MapsEntry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcn/mhook/sodump/core/MapsEntry;Lcn/mhook/sodump/core/MapsEntry;)I
    .locals 4

    .line 366
    iget-wide v0, p1, Lcn/mhook/sodump/core/MapsEntry;->offset:J

    iget-wide v2, p2, Lcn/mhook/sodump/core/MapsEntry;->offset:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 367
    :cond_0
    iget-wide v0, p1, Lcn/mhook/sodump/core/MapsEntry;->start:J

    iget-wide p1, p2, Lcn/mhook/sodump/core/MapsEntry;->start:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 363
    check-cast p1, Lcn/mhook/sodump/core/MapsEntry;

    check-cast p2, Lcn/mhook/sodump/core/MapsEntry;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/sodump/core/SoDumper$2;->compare(Lcn/mhook/sodump/core/MapsEntry;Lcn/mhook/sodump/core/MapsEntry;)I

    move-result p1

    return p1
.end method
