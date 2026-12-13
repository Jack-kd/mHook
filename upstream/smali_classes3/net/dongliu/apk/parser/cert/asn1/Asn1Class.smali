.class public interface abstract annotation Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;
.super Ljava/lang/Object;
.source "Asn1Class.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.end method
