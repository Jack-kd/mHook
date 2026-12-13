.class Lcn/mhook/npatch/VmpLifecycleStubber$1$1;
.super Ljava/lang/Object;
.source "VmpLifecycleStubber.java"

# interfaces
.implements Lorg/jf/dexlib2/rewriter/Rewriter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/npatch/VmpLifecycleStubber$1;->getMethodRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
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
.field final synthetic this$0:Lcn/mhook/npatch/VmpLifecycleStubber$1;


# direct methods
.method constructor <init>(Lcn/mhook/npatch/VmpLifecycleStubber$1;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;->this$0:Lcn/mhook/npatch/VmpLifecycleStubber$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic rewrite(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 237
    check-cast p1, Lorg/jf/dexlib2/iface/Method;

    invoke-virtual {p0, p1}, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;->rewrite(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p1

    return-object p1
.end method

.method public rewrite(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 5

    .line 240
    invoke-static {p1}, Lcn/mhook/npatch/VmpLifecycleStubber;->-$$Nest$smisTarget(Lorg/jf/dexlib2/iface/Method;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 243
    :cond_0
    :try_start_0
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    .line 246
    iget-object v1, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;->this$0:Lcn/mhook/npatch/VmpLifecycleStubber$1;

    iget-object v1, v1, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$launcherType:Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;->this$0:Lcn/mhook/npatch/VmpLifecycleStubber$1;

    iget-object v1, v1, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$launcherType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    .line 247
    :goto_0
    iget-object v4, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;->this$0:Lcn/mhook/npatch/VmpLifecycleStubber$1;

    iget-boolean v4, v4, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$entrySplash:Z

    if-eqz v4, :cond_3

    if-nez v1, :cond_2

    invoke-static {v0}, Lcn/mhook/npatch/VmpLifecycleStubber;->-$$Nest$smlooksSplash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    move v0, v2

    goto :goto_1

    :cond_3
    move v0, v3

    .line 248
    :goto_1
    const-string v1, "onCreate"

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;->this$0:Lcn/mhook/npatch/VmpLifecycleStubber$1;

    iget-object v0, v0, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$mainType:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 249
    iget-object v0, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;->this$0:Lcn/mhook/npatch/VmpLifecycleStubber$1;

    iget-object v0, v0, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$mainType:Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/mhook/npatch/VmpLifecycleStubber;->-$$Nest$smsplashImpl(Lorg/jf/dexlib2/iface/Method;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    goto :goto_2

    .line 251
    :cond_4
    invoke-static {p1}, Lcn/mhook/npatch/VmpLifecycleStubber;->-$$Nest$smstubSuper(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    .line 253
    :goto_2
    iget-object v1, p0, Lcn/mhook/npatch/VmpLifecycleStubber$1$1;->this$0:Lcn/mhook/npatch/VmpLifecycleStubber$1;

    iget-object v1, v1, Lcn/mhook/npatch/VmpLifecycleStubber$1;->val$count:[I

    aget v4, v1, v3

    add-int/2addr v4, v2

    aput v4, v1, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :goto_3
    return-object p1
.end method
