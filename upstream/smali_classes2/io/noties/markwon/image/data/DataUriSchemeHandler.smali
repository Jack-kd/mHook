.class public Lio/noties/markwon/image/data/DataUriSchemeHandler;
.super Lio/noties/markwon/image/SchemeHandler;
.source "DataUriSchemeHandler.java"


# static fields
.field public static final SCHEME:Ljava/lang/String; = "data"

.field private static final START:Ljava/lang/String; = "data:"


# instance fields
.field private final uriDecoder:Lio/noties/markwon/image/data/DataUriDecoder;

.field private final uriParser:Lio/noties/markwon/image/data/DataUriParser;


# direct methods
.method constructor <init>(Lio/noties/markwon/image/data/DataUriParser;Lio/noties/markwon/image/data/DataUriDecoder;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lio/noties/markwon/image/SchemeHandler;-><init>()V

    .line 32
    iput-object p1, p0, Lio/noties/markwon/image/data/DataUriSchemeHandler;->uriParser:Lio/noties/markwon/image/data/DataUriParser;

    .line 33
    iput-object p2, p0, Lio/noties/markwon/image/data/DataUriSchemeHandler;->uriDecoder:Lio/noties/markwon/image/data/DataUriDecoder;

    return-void
.end method

.method public static create()Lio/noties/markwon/image/data/DataUriSchemeHandler;
    .locals 3

    .line 22
    new-instance v0, Lio/noties/markwon/image/data/DataUriSchemeHandler;

    invoke-static {}, Lio/noties/markwon/image/data/DataUriParser;->create()Lio/noties/markwon/image/data/DataUriParser;

    move-result-object v1

    invoke-static {}, Lio/noties/markwon/image/data/DataUriDecoder;->create()Lio/noties/markwon/image/data/DataUriDecoder;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lio/noties/markwon/image/data/DataUriSchemeHandler;-><init>(Lio/noties/markwon/image/data/DataUriParser;Lio/noties/markwon/image/data/DataUriDecoder;)V

    return-object v0
.end method


# virtual methods
.method public handle(Ljava/lang/String;Landroid/net/Uri;)Lio/noties/markwon/image/ImageItem;
    .locals 3

    .line 40
    const-string p2, "data:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "Invalid data-uri: "

    if-eqz v0, :cond_2

    .line 44
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 46
    iget-object v0, p0, Lio/noties/markwon/image/data/DataUriSchemeHandler;->uriParser:Lio/noties/markwon/image/data/DataUriParser;

    invoke-virtual {v0, p2}, Lio/noties/markwon/image/data/DataUriParser;->parse(Ljava/lang/String;)Lio/noties/markwon/image/data/DataUri;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 53
    :try_start_0
    iget-object v0, p0, Lio/noties/markwon/image/data/DataUriSchemeHandler;->uriDecoder:Lio/noties/markwon/image/data/DataUriDecoder;

    invoke-virtual {v0, p2}, Lio/noties/markwon/image/data/DataUriDecoder;->decode(Lio/noties/markwon/image/data/DataUri;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p2}, Lio/noties/markwon/image/data/DataUri;->contentType()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/io/ByteArrayInputStream;

    invoke-direct {p2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 62
    invoke-static {p1, p2}, Lio/noties/markwon/image/ImageItem;->withDecodingNeeded(Ljava/lang/String;Ljava/io/InputStream;)Lio/noties/markwon/image/ImageItem;

    move-result-object p1

    return-object p1

    .line 59
    :cond_0
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Decoding data-uri failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :catchall_0
    move-exception p2

    .line 55
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot decode data-uri: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 48
    :cond_1
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 41
    :cond_2
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public supportedSchemes()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 70
    const-string v0, "data"

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
