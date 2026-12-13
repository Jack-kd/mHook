.class Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NullResourceValue"
.end annotation


# static fields
.field private static final instance:Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 196
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;-><init>()V

    sput-object v0, Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;->instance:Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, -0x1

    .line 199
    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    return-void
.end method

.method static synthetic access$500()Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;
    .locals 1

    .line 195
    sget-object v0, Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;->instance:Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;

    return-object v0
.end method


# virtual methods
.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 204
    const-string p1, ""

    return-object p1
.end method
