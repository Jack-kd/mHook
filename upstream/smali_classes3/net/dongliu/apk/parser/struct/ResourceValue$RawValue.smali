.class Lnet/dongliu/apk/parser/struct/ResourceValue$RawValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RawValue"
.end annotation


# instance fields
.field private final dataType:S


# direct methods
.method private constructor <init>(IS)V
    .locals 0

    .line 292
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    .line 293
    iput-short p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$RawValue;->dataType:S

    return-void
.end method

.method synthetic constructor <init>(ISLnet/dongliu/apk/parser/struct/ResourceValue$1;)V
    .locals 0

    .line 288
    invoke-direct {p0, p1, p2}, Lnet/dongliu/apk/parser/struct/ResourceValue$RawValue;-><init>(IS)V

    return-void
.end method


# virtual methods
.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 4

    .line 298
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "{"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$RawValue;->dataType:S

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$RawValue;->value:I

    int-to-long v0, p2

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
