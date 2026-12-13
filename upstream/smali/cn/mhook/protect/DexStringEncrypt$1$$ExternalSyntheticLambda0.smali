.class public final synthetic Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/jf/dexlib2/rewriter/Rewriter;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Z

.field public final synthetic f$5:Z

.field public final synthetic f$6:[I

.field public final synthetic f$7:[I


# direct methods
.method public synthetic constructor <init>(ZLjava/util/List;Ljava/util/List;ZZZ[I[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$0:Z

    iput-object p2, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iput-boolean p4, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$3:Z

    iput-boolean p5, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$4:Z

    iput-boolean p6, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$5:Z

    iput-object p7, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$6:[I

    iput-object p8, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$7:[I

    return-void
.end method


# virtual methods
.method public final rewrite(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 0
    iget-boolean v0, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$0:Z

    iget-object v1, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iget-boolean v3, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$3:Z

    iget-boolean v4, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$4:Z

    iget-boolean v5, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$5:Z

    iget-object v6, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$6:[I

    iget-object v7, p0, Lcn/mhook/protect/DexStringEncrypt$1$$ExternalSyntheticLambda0;->f$7:[I

    move-object v8, p1

    check-cast v8, Lorg/jf/dexlib2/iface/Method;

    invoke-static/range {v0 .. v8}, Lcn/mhook/protect/DexStringEncrypt$1;->lambda$getMethodRewriter$0(ZLjava/util/List;Ljava/util/List;ZZZ[I[ILorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p1

    return-object p1
.end method
