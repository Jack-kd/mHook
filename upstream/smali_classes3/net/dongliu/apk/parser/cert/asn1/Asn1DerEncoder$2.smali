.class synthetic Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;
.super Ljava/lang/Object;
.source "Asn1DerEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Tagging:[I

.field static final synthetic $SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 375
    invoke-static {}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->values()[Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Tagging:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->NORMAL:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Tagging:[I

    sget-object v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->EXPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    invoke-virtual {v3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Tagging:[I

    sget-object v4, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    invoke-virtual {v4}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    .line 63
    :catch_2
    invoke-static {}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->values()[Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    :try_start_3
    sget-object v4, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v4}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v3

    aput v0, v1, v3
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OCTET_STRING:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->INTEGER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OBJECT_IDENTIFIER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    return-void
.end method
