.class public Lcom/reandroid/dex/smali/model/SmaliParamSet;
.super Lcom/reandroid/dex/smali/model/SmaliSet;
.source "SmaliParamSet.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSet<",
        "Lcom/reandroid/dex/smali/model/SmaliMethodParameter;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    return-void
.end method


# virtual methods
.method bridge synthetic createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    move-result-object p1

    return-object p1
.end method

.method createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliMethodParameter;
    .locals 1

    const/4 v0, 0x0

    .line 89
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p1

    .line 90
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p1, v0, :cond_0

    .line 91
    new-instance p1, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    invoke-direct {p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;-><init>()V

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getParameterAnnotations()Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    .line 54
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->getParameterAnnotations(Lcom/reandroid/dex/smali/model/SmaliMethod;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object v0

    return-object v0
.end method

.method public getParameterAnnotations(Lcom/reandroid/dex/smali/model/SmaliMethod;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 6

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p1

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    .line 61
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p1

    return-object p1

    .line 63
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ProtoKey;->getParametersCount()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 67
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isStatic()Z

    move-result p1

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    .line 70
    :cond_3
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 71
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    .line 72
    invoke-virtual {v3, p1, v0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getDefinitionIndex(ZLcom/reandroid/dex/key/ProtoKey;)I

    move-result v4

    if-gez v4, :cond_4

    .line 74
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p1

    return-object p1

    .line 76
    :cond_4
    invoke-virtual {v3}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v3

    .line 77
    invoke-virtual {v3}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    if-nez v2, :cond_5

    .line 79
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ProtoKey;->getParametersCount()I

    move-result v2

    new-array v2, v2, [Lcom/reandroid/dex/key/AnnotationSetKey;

    .line 81
    :cond_5
    aput-object v3, v2, v4

    goto :goto_0

    .line 84
    :cond_6
    invoke-static {v2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->of([Lcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p1

    return-object p1

    .line 65
    :cond_7
    :goto_1
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p1

    return-object p1
.end method

.method public hasParameterAnnotations()Z
    .locals 4

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 46
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    invoke-virtual {v3}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->hasAnnotations()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public isDuplicateRegister(Lcom/reandroid/dex/smali/model/SmaliMethodParameter;)Z
    .locals 5

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->size()I

    move-result v0

    .line 34
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getRegister()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 36
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    if-eq v4, p1, :cond_0

    .line 37
    invoke-virtual {v4}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getRegister()I

    move-result v4

    if-ne v1, v4, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method
