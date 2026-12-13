.class Lcn/mhook/protect/DexStringEncrypt$1;
.super Lorg/jf/dexlib2/rewriter/RewriterModule;
.source "DexStringEncrypt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/protect/DexStringEncrypt;->obfuscateDex([BZZZZLjava/lang/String;Ljava/lang/String;[I[I)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$arith:Z

.field final synthetic val$cc:[I

.field final synthetic val$cflow:Z

.field final synthetic val$ec:[I

.field final synthetic val$encrypt:Z

.field final synthetic val$exc:Ljava/util/List;

.field final synthetic val$inc:Ljava/util/List;

.field final synthetic val$scopeAll:Z


# direct methods
.method constructor <init>(ZLjava/util/List;Ljava/util/List;ZZZ[I[I)V
    .locals 0

    .line 181
    iput-boolean p1, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$scopeAll:Z

    iput-object p2, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$inc:Ljava/util/List;

    iput-object p3, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$exc:Ljava/util/List;

    iput-boolean p4, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$encrypt:Z

    iput-boolean p5, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$cflow:Z

    iput-boolean p6, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$arith:Z

    iput-object p7, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$ec:[I

    iput-object p8, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$cc:[I

    invoke-direct {p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;-><init>()V

    return-void
.end method

.method static synthetic lambda$getMethodRewriter$0(ZLjava/util/List;Ljava/util/List;ZZZ[I[ILorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 1

    .line 184
    invoke-interface {p8}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0, p1, p2}, Lcn/mhook/protect/DexStringEncrypt;->-$$Nest$smclassAllowed(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p2, p3

    move p3, p4

    move p4, p5

    move-object p5, p6

    move-object p6, p7

    move-object p1, p8

    .line 185
    invoke-static/range {p1 .. p6}, Lcn/mhook/protect/DexStringEncrypt;->-$$Nest$smrewriteMethod(Lorg/jf/dexlib2/iface/Method;ZZZ[I[I)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0

    :cond_0
    move-object p1, p8

    return-object p1
.end method


# virtual methods
.method public getMethodRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/rewriter/Rewriters;",
            ")",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 184
    iget-boolean v1, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$scopeAll:Z

    iget-object v2, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$inc:Ljava/util/List;

    iget-object v3, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$exc:Ljava/util/List;

    iget-boolean v4, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$encrypt:Z

    iget-boolean v5, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$cflow:Z

    iget-boolean v6, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$arith:Z

    iget-object v7, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$ec:[I

    iget-object v8, p0, Lcn/mhook/protect/DexStringEncrypt$1;->val$cc:[I

    new-instance v0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;

    invoke-direct/range {v0 .. v8}, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;-><init>(ZLjava/util/List;Ljava/util/List;ZZZ[I[I)V

    return-object v0
.end method
