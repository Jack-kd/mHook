.class Lcn/mhook/protect/DexRename$1;
.super Lorg/jf/dexlib2/rewriter/RewriterModule;
.source "DexRename.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;Ljava/io/File;)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$eff:Ljava/util/Map;

.field final synthetic val$fieldNames:Ljava/util/Map;

.field final synthetic val$methodNames:Ljava/util/Map;

.field final synthetic val$methodRenamable:Ljava/util/Set;


# direct methods
.method constructor <init>(Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcn/mhook/protect/DexRename$1;->val$eff:Ljava/util/Map;

    iput-object p2, p0, Lcn/mhook/protect/DexRename$1;->val$methodRenamable:Ljava/util/Set;

    iput-object p3, p0, Lcn/mhook/protect/DexRename$1;->val$methodNames:Ljava/util/Map;

    iput-object p4, p0, Lcn/mhook/protect/DexRename$1;->val$fieldNames:Ljava/util/Map;

    invoke-direct {p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;-><init>()V

    return-void
.end method

.method static synthetic lambda$getFieldReferenceRewriter$1(Lorg/jf/dexlib2/rewriter/Rewriter;Ljava/util/Set;Ljava/util/Map;Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/iface/reference/FieldReference;
    .locals 3

    .line 92
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 93
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v1

    .line 94
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 95
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    .line 97
    :cond_0
    new-instance p1, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-direct {p1, v0, v1, p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method static synthetic lambda$getMethodReferenceRewriter$0(Lorg/jf/dexlib2/rewriter/Rewriter;Ljava/util/Set;Ljava/util/Map;Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/iface/reference/MethodReference;
    .locals 3

    .line 77
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 78
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v1

    .line 79
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 80
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    .line 82
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 83
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 84
    :cond_1
    new-instance p2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    invoke-interface {p3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p0, p3}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-direct {p2, v0, v1, p1, p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    return-object p2
.end method


# virtual methods
.method public getFieldReferenceRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/rewriter/Rewriters;",
            ")",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            ">;"
        }
    .end annotation

    .line 90
    invoke-interface {p1}, Lorg/jf/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object p1

    .line 91
    iget-object v0, p0, Lcn/mhook/protect/DexRename$1;->val$methodRenamable:Ljava/util/Set;

    iget-object v1, p0, Lcn/mhook/protect/DexRename$1;->val$fieldNames:Ljava/util/Map;

    new-instance v2, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, v0, v1}, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda1;-><init>(Lorg/jf/dexlib2/rewriter/Rewriter;Ljava/util/Set;Ljava/util/Map;)V

    return-object v2
.end method

.method public getMethodReferenceRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/rewriter/Rewriters;",
            ")",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/reference/MethodReference;",
            ">;"
        }
    .end annotation

    .line 75
    invoke-interface {p1}, Lorg/jf/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object p1

    .line 76
    iget-object v0, p0, Lcn/mhook/protect/DexRename$1;->val$methodRenamable:Ljava/util/Set;

    iget-object v1, p0, Lcn/mhook/protect/DexRename$1;->val$methodNames:Ljava/util/Map;

    new-instance v2, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v0, v1}, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;-><init>(Lorg/jf/dexlib2/rewriter/Rewriter;Ljava/util/Set;Ljava/util/Map;)V

    return-object v2
.end method

.method public getTypeRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/rewriter/Rewriters;",
            ")",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 64
    new-instance p1, Lcn/mhook/protect/DexRename$1$1;

    invoke-direct {p1, p0}, Lcn/mhook/protect/DexRename$1$1;-><init>(Lcn/mhook/protect/DexRename$1;)V

    return-object p1
.end method
