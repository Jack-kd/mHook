.class final Lcn/mhook/cloud/CloudApi$Slice;
.super Ljava/lang/Object;
.source "CloudApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/cloud/CloudApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Slice"
.end annotation


# instance fields
.field final data:[B

.field final len:I

.field final off:I


# direct methods
.method constructor <init>([BII)V
    .locals 0

    .line 701
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 702
    iput-object p1, p0, Lcn/mhook/cloud/CloudApi$Slice;->data:[B

    .line 703
    iput p2, p0, Lcn/mhook/cloud/CloudApi$Slice;->off:I

    .line 704
    iput p3, p0, Lcn/mhook/cloud/CloudApi$Slice;->len:I

    return-void
.end method
