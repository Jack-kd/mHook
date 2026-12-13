.class Lcn/mhook/npatch/AntiTamperPatch$1;
.super Lorg/jf/dexlib2/rewriter/RewriterModule;
.source "AntiTamperPatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/npatch/AntiTamperPatch;->patchFromBytes([BLjava/io/File;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$count:[I


# direct methods
.method constructor <init>([I)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcn/mhook/npatch/AntiTamperPatch$1;->val$count:[I

    invoke-direct {p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;-><init>()V

    return-void
.end method


# virtual methods
.method public getMethodRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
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

    .line 111
    new-instance p1, Lcn/mhook/npatch/AntiTamperPatch$1$1;

    invoke-direct {p1, p0}, Lcn/mhook/npatch/AntiTamperPatch$1$1;-><init>(Lcn/mhook/npatch/AntiTamperPatch$1;)V

    return-object p1
.end method
