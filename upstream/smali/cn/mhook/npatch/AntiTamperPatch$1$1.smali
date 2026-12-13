.class Lcn/mhook/npatch/AntiTamperPatch$1$1;
.super Ljava/lang/Object;
.source "AntiTamperPatch.java"

# interfaces
.implements Lorg/jf/dexlib2/rewriter/Rewriter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/npatch/AntiTamperPatch$1;->getMethodRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/jf/dexlib2/rewriter/Rewriter<",
        "Lorg/jf/dexlib2/iface/Method;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/npatch/AntiTamperPatch$1;


# direct methods
.method constructor <init>(Lcn/mhook/npatch/AntiTamperPatch$1;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcn/mhook/npatch/AntiTamperPatch$1$1;->this$0:Lcn/mhook/npatch/AntiTamperPatch$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic rewrite(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 111
    check-cast p1, Lorg/jf/dexlib2/iface/Method;

    invoke-virtual {p0, p1}, Lcn/mhook/npatch/AntiTamperPatch$1$1;->rewrite(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p1

    return-object p1
.end method

.method public rewrite(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 3

    .line 114
    invoke-static {p1}, Lcn/mhook/npatch/AntiTamperPatch;->-$$Nest$smisLaunchExitVerifier(Lorg/jf/dexlib2/iface/Method;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcn/mhook/npatch/AntiTamperPatch$1$1;->this$0:Lcn/mhook/npatch/AntiTamperPatch$1;

    iget-object v0, v0, Lcn/mhook/npatch/AntiTamperPatch$1;->val$count:[I

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 116
    invoke-static {p1}, Lcn/mhook/npatch/AntiTamperPatch;->-$$Nest$smemptyVoid(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p1

    return-object p1

    .line 118
    :cond_0
    invoke-static {p1}, Lcn/mhook/npatch/AntiTamperPatch;->-$$Nest$smisFjOnCreate(Lorg/jf/dexlib2/iface/Method;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 119
    iget-object v0, p0, Lcn/mhook/npatch/AntiTamperPatch$1$1;->this$0:Lcn/mhook/npatch/AntiTamperPatch$1;

    iget-object v0, v0, Lcn/mhook/npatch/AntiTamperPatch$1;->val$count:[I

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 120
    invoke-static {p1}, Lcn/mhook/npatch/AntiTamperPatch;->-$$Nest$smrebuildFjOnCreate(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p1

    return-object p1

    .line 122
    :cond_1
    invoke-static {p1}, Lcn/mhook/npatch/AntiTamperPatch;->-$$Nest$smisAntiTamper(Lorg/jf/dexlib2/iface/Method;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 123
    iget-object v0, p0, Lcn/mhook/npatch/AntiTamperPatch$1$1;->this$0:Lcn/mhook/npatch/AntiTamperPatch$1;

    iget-object v0, v0, Lcn/mhook/npatch/AntiTamperPatch$1;->val$count:[I

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 124
    invoke-static {p1}, Lcn/mhook/npatch/AntiTamperPatch;->-$$Nest$smreturnTrue(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p1

    :cond_2
    return-object p1
.end method
