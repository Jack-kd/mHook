.class public final synthetic Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/jf/dexlib2/rewriter/Rewriter;


# instance fields
.field public final synthetic f$0:Lorg/jf/dexlib2/rewriter/Rewriter;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lorg/jf/dexlib2/rewriter/Rewriter;Ljava/util/Set;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;->f$0:Lorg/jf/dexlib2/rewriter/Rewriter;

    iput-object p2, p0, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;->f$1:Ljava/util/Set;

    iput-object p3, p0, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final rewrite(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;->f$0:Lorg/jf/dexlib2/rewriter/Rewriter;

    iget-object v1, p0, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;->f$1:Ljava/util/Set;

    iget-object v2, p0, Lcn/mhook/protect/DexRename$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-static {v0, v1, v2, p1}, Lcn/mhook/protect/DexRename$1;->lambda$getMethodReferenceRewriter$0(Lorg/jf/dexlib2/rewriter/Rewriter;Ljava/util/Set;Ljava/util/Map;Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    return-object p1
.end method
