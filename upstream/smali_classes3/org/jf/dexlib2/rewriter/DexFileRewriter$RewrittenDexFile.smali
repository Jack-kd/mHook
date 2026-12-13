.class public Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;
.super Ljava/lang/Object;
.source "DexFileRewriter.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/DexFile;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/rewriter/DexFileRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RewrittenDexFile"
.end annotation


# instance fields
.field protected final dexFile:Lorg/jf/dexlib2/iface/DexFile;
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation
.end field

.field final synthetic this$0:Lorg/jf/dexlib2/rewriter/DexFileRewriter;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/DexFileRewriter;Lorg/jf/dexlib2/iface/DexFile;)V
    .locals 0
    .param p1    # Lorg/jf/dexlib2/rewriter/DexFileRewriter;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param

    .line 55
    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->this$0:Lorg/jf/dexlib2/rewriter/DexFileRewriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p2, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lorg/jf/dexlib2/iface/DexFile;

    return-void
.end method


# virtual methods
.method public getClasses()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 60
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->this$0:Lorg/jf/dexlib2/rewriter/DexFileRewriter;

    iget-object v0, v0, Lorg/jf/dexlib2/rewriter/DexFileRewriter;->rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lorg/jf/dexlib2/rewriter/Rewriters;->getClassDefRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lorg/jf/dexlib2/iface/DexFile;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jf/dexlib2/rewriter/RewriterUtils;->rewriteSet(Lorg/jf/dexlib2/rewriter/Rewriter;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getOpcodes()Lorg/jf/dexlib2/Opcodes;
    .locals 1
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lorg/jf/dexlib2/iface/DexFile;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object v0

    return-object v0
.end method
