.class public abstract Lio/noties/markwon/image/MediaDecoder;
.super Ljava/lang/Object;
.source "MediaDecoder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract decode(Ljava/lang/String;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;
.end method

.method public abstract supportedTypes()Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method
