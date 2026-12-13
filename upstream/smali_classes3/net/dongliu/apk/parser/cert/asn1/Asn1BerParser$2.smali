.class synthetic Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;
.super Ljava/lang/Object;
.source "Asn1BerParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 116
    invoke-static {}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->values()[Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    :try_start_0
    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->INTEGER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OBJECT_IDENTIFIER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method
