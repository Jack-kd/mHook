.class Lcn/mhook/sodump/core/SoDumper$1;
.super Ljava/lang/Object;
.source "SoDumper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/sodump/core/SoDumper;->collectGroups(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcn/mhook/sodump/core/SoDumper$Group;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcn/mhook/sodump/core/SoDumper$Group;Lcn/mhook/sodump/core/SoDumper$Group;)I
    .locals 2

    .line 354
    iget v0, p2, Lcn/mhook/sodump/core/SoDumper$Group;->score:I

    iget v1, p1, Lcn/mhook/sodump/core/SoDumper$Group;->score:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 355
    :cond_0
    invoke-virtual {p1}, Lcn/mhook/sodump/core/SoDumper$Group;->firstAddress()J

    move-result-wide v0

    invoke-virtual {p2}, Lcn/mhook/sodump/core/SoDumper$Group;->firstAddress()J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 351
    check-cast p1, Lcn/mhook/sodump/core/SoDumper$Group;

    check-cast p2, Lcn/mhook/sodump/core/SoDumper$Group;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/sodump/core/SoDumper$1;->compare(Lcn/mhook/sodump/core/SoDumper$Group;Lcn/mhook/sodump/core/SoDumper$Group;)I

    move-result p1

    return p1
.end method
