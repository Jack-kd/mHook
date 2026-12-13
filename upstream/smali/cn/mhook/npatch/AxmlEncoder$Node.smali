.class final Lcn/mhook/npatch/AxmlEncoder$Node;
.super Ljava/lang/Object;
.source "AxmlEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/npatch/AxmlEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Node"
.end annotation


# instance fields
.field attrs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/npatch/AxmlEncoder$Attr;",
            ">;"
        }
    .end annotation
.end field

.field line:I

.field name:Ljava/lang/String;

.field ns:Ljava/lang/String;

.field prefix:Ljava/lang/String;

.field type:I

.field uri:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/npatch/AxmlEncoder$Node;-><init>()V

    return-void
.end method
