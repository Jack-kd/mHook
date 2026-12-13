.class final Lcn/mhook/npatch/AxmlEncoder$Attr;
.super Ljava/lang/Object;
.source "AxmlEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/npatch/AxmlEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Attr"
.end annotation


# instance fields
.field data:I

.field name:Ljava/lang/String;

.field ns:Ljava/lang/String;

.field raw:Ljava/lang/String;

.field type:I

.field value:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/npatch/AxmlEncoder$Attr;-><init>()V

    return-void
.end method


# virtual methods
.method copy()Lcn/mhook/npatch/AxmlEncoder$Attr;
    .locals 2

    .line 70
    new-instance v0, Lcn/mhook/npatch/AxmlEncoder$Attr;

    invoke-direct {v0}, Lcn/mhook/npatch/AxmlEncoder$Attr;-><init>()V

    .line 71
    iget-object v1, p0, Lcn/mhook/npatch/AxmlEncoder$Attr;->ns:Ljava/lang/String;

    iput-object v1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->ns:Ljava/lang/String;

    .line 72
    iget-object v1, p0, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    iput-object v1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    .line 73
    iget-object v1, p0, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;

    iput-object v1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;

    .line 74
    iget v1, p0, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    iput v1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    .line 75
    iget v1, p0, Lcn/mhook/npatch/AxmlEncoder$Attr;->data:I

    iput v1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->data:I

    .line 76
    iget-object v1, p0, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    iput-object v1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    return-object v0
.end method
