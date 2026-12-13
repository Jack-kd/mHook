.class Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StringResourceValue"
.end annotation


# instance fields
.field private final stringPool:Lnet/dongliu/apk/parser/struct/StringPool;


# direct methods
.method private constructor <init>(ILnet/dongliu/apk/parser/struct/StringPool;)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    .line 108
    iput-object p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-void
.end method

.method synthetic constructor <init>(ILnet/dongliu/apk/parser/struct/StringPool;Lnet/dongliu/apk/parser/struct/ResourceValue$1;)V
    .locals 0

    .line 103
    invoke-direct {p0, p1, p2}, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;-><init>(ILnet/dongliu/apk/parser/struct/StringPool;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->value:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    iget v2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->value:I

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 113
    iget p1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->value:I

    if-ltz p1, :cond_0

    .line 114
    iget-object p1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    iget p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->value:I

    invoke-virtual {p1, p2}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
