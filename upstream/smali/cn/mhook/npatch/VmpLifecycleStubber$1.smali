.class Lcn/mhook/npatch/VmpLifecycleStubber$1;
.super Lorg/jf/dexlib2/rewriter/RewriterModule;
.source "VmpLifecycleStubber.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/npatch/VmpLifecycleStubber;->patchFromBytes([BLjava/io/File;Ljava/lang/String;Ljava/lang/String;Z)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$count:[I

.field final synthetic val$entrySplash:Z

.field final synthetic val$launcherType:Ljava/lang/String;

.field final synthetic val$mainType:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ZLjava/lang/String;[I)V
    .locals 0

    .line 234
    iput-object p1, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$launcherType:Ljava/lang/String;

    iput-boolean p2, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$entrySplash:Z

    iput-object p3, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$mainType:Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$count:[I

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

    .line 237
    new-instance p1, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;

    invoke-direct {p1, p0}, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;-><init>(Lcn/mhook/npatch/VmpLifecycleStubber$1;)V

    return-object p1
.end method
