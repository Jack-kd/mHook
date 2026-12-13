.class Lnet/dongliu/apk/parser/struct/ResourceValue$FractionValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FractionValue"
.end annotation


# direct methods
.method private constructor <init>(I)V
    .locals 0

    .line 265
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    return-void
.end method

.method synthetic constructor <init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V
    .locals 0

    .line 262
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue$FractionValue;-><init>(I)V

    return-void
.end method


# virtual methods
.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 1

    .line 271
    iget p1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$FractionValue;->value:I

    and-int/lit8 p1, p1, 0xf

    int-to-short p1, p1

    if-eqz p1, :cond_1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    .line 281
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "unknown type:0x"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 279
    :cond_0
    const-string p1, "%p"

    goto :goto_0

    .line 276
    :cond_1
    const-string p1, "%"

    .line 283
    :goto_0
    iget p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$FractionValue;->value:I

    shr-int/lit8 p2, p2, 0x4

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    .line 284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
