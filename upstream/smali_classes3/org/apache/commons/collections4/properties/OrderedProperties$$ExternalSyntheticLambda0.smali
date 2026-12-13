.class public final synthetic Lorg/apache/commons/collections4/properties/OrderedProperties$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/collections4/properties/OrderedProperties;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/collections4/properties/OrderedProperties;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/properties/OrderedProperties$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/collections4/properties/OrderedProperties;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/properties/OrderedProperties$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/collections4/properties/OrderedProperties;

    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/properties/OrderedProperties;->lambda$entrySet$0$org-apache-commons-collections4-properties-OrderedProperties(Ljava/lang/Object;)Ljava/util/AbstractMap$SimpleEntry;

    move-result-object p1

    return-object p1
.end method
