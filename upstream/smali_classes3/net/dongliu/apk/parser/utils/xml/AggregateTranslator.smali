.class Lnet/dongliu/apk/parser/utils/xml/AggregateTranslator;
.super Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;
.source "AggregateTranslator.java"


# instance fields
.field private final translators:[Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;


# direct methods
.method public varargs constructor <init>([Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;-><init>()V

    .line 37
    iput-object p1, p0, Lnet/dongliu/apk/parser/utils/xml/AggregateTranslator;->translators:[Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;

    return-void
.end method


# virtual methods
.method public translate(Ljava/lang/CharSequence;ILjava/io/Writer;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lnet/dongliu/apk/parser/utils/xml/AggregateTranslator;->translators:[Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 48
    invoke-virtual {v4, p1, p2, p3}, Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;->translate(Ljava/lang/CharSequence;ILjava/io/Writer;)I

    move-result v4

    if-eqz v4, :cond_0

    return v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method
