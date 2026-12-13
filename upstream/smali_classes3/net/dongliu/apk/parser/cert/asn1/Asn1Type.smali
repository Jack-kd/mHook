.class public final enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.super Ljava/lang/Enum;
.source "Asn1Type.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field public static final enum ANY:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field public static final enum CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field public static final enum INTEGER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field public static final enum OBJECT_IDENTIFIER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field public static final enum OCTET_STRING:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field public static final enum SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field public static final enum SEQUENCE_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field public static final enum SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 20
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    const-string v1, "ANY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ANY:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 21
    new-instance v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    const-string v2, "CHOICE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 22
    new-instance v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    const-string v3, "INTEGER"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->INTEGER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 23
    new-instance v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    const-string v4, "OBJECT_IDENTIFIER"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OBJECT_IDENTIFIER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 24
    new-instance v4, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    const-string v5, "OCTET_STRING"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OCTET_STRING:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 25
    new-instance v5, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    const-string v6, "SEQUENCE"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 26
    new-instance v6, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    const-string v7, "SEQUENCE_OF"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 27
    new-instance v7, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    const-string v8, "SET_OF"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 19
    filled-new-array/range {v0 .. v7}, [Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->$VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .locals 1

    .line 19
    const-class v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    return-object p0
.end method

.method public static values()[Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .locals 1

    .line 19
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->$VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-virtual {v0}, [Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    return-object v0
.end method
