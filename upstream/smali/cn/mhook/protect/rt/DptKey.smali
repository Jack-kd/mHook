.class public Lcn/mhook/protect/rt/DptKey;
.super Ljava/lang/Object;
.source "DptKey.java"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    const-string v0, "dpt"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeKey([B)[B
.end method
