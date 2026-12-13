.class final Lcn/mhook/sodump/core/SoDumper$Group;
.super Ljava/lang/Object;
.source "SoDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/core/SoDumper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Group"
.end annotation


# instance fields
.field final maps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/sodump/core/MapsEntry;",
            ">;"
        }
    .end annotation
.end field

.field final path:Ljava/lang/String;

.field score:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/sodump/core/SoDumper$Group;->maps:Ljava/util/List;

    .line 70
    iput-object p1, p0, Lcn/mhook/sodump/core/SoDumper$Group;->path:Ljava/lang/String;

    .line 71
    iput p2, p0, Lcn/mhook/sodump/core/SoDumper$Group;->score:I

    return-void
.end method


# virtual methods
.method firstAddress()J
    .locals 5

    .line 76
    iget-object v0, p0, Lcn/mhook/sodump/core/SoDumper$Group;->maps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide v1, 0x7fffffffffffffffL

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/sodump/core/MapsEntry;

    iget-wide v3, v3, Lcn/mhook/sodump/core/MapsEntry;->start:J

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    goto :goto_0

    :cond_0
    return-wide v1
.end method
