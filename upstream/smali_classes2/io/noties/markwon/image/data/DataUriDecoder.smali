.class public abstract Lio/noties/markwon/image/data/DataUriDecoder;
.super Ljava/lang/Object;
.source "DataUriDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/image/data/DataUriDecoder$Impl;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create()Lio/noties/markwon/image/data/DataUriDecoder;
    .locals 1

    .line 15
    new-instance v0, Lio/noties/markwon/image/data/DataUriDecoder$Impl;

    invoke-direct {v0}, Lio/noties/markwon/image/data/DataUriDecoder$Impl;-><init>()V

    return-object v0
.end method


# virtual methods
.method public abstract decode(Lio/noties/markwon/image/data/DataUri;)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method
