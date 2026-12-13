.class public Ltop/niunaijun/blackbox/fake/FakeCore;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 1

    .line 1
    const-class v0, Landroid/app/ActivityThread;

    invoke-static {v0}, Ltop/niunaijun/jnihook/ReflectCore;->set(Ljava/lang/Class;)V

    return-void
.end method
