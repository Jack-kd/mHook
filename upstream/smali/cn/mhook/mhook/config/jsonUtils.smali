.class public Lcn/mhook/mhook/config/jsonUtils;
.super Ljava/lang/Object;
.source "jsonUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static syncCfg(Landroid/content/Context;)V
    .locals 2

    .line 18
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/mhook/config/jsonUtils$1;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/config/jsonUtils$1;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 31
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
