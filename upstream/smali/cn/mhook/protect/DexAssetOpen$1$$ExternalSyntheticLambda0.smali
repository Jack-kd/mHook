.class public final synthetic Lcn/mhook/protect/DexAssetOpen$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/jf/dexlib2/rewriter/Rewriter;


# instance fields
.field public final synthetic f$0:[I


# direct methods
.method public synthetic constructor <init>([I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/protect/DexAssetOpen$1$$ExternalSyntheticLambda0;->f$0:[I

    return-void
.end method


# virtual methods
.method public final rewrite(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcn/mhook/protect/DexAssetOpen$1$$ExternalSyntheticLambda0;->f$0:[I

    check-cast p1, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v0, p1}, Lcn/mhook/protect/DexAssetOpen$1;->lambda$getInstructionRewriter$0([ILorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/dexlib2/iface/instruction/Instruction;

    move-result-object p1

    return-object p1
.end method
