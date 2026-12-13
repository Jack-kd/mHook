.class public Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;
.super Lorg/jf/dexlib2/base/value/BaseTypeEncodedValue;
.source "ImmutableTypeEncodedValue.java"

# interfaces
.implements Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;


# instance fields
.field protected final value:Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param

    .line 42
    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseTypeEncodedValue;-><init>()V

    .line 43
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;->value:Ljava/lang/String;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/value/TypeEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;
    .locals 1
    .param p0    # Lorg/jf/dexlib2/iface/value/TypeEncodedValue;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param

    .line 47
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;

    if-eqz v0, :cond_0

    .line 48
    check-cast p0, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;

    return-object p0

    .line 50
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/value/TypeEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 53
    iget-object v0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;->value:Ljava/lang/String;

    return-object v0
.end method
