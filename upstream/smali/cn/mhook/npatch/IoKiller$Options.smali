.class public Lcn/mhook/npatch/IoKiller$Options;
.super Ljava/lang/Object;
.source "IoKiller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/npatch/IoKiller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Options"
.end annotation


# instance fields
.field public creator:Z

.field public ibinder:Z

.field public io:Z

.field public reuse:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lcn/mhook/npatch/IoKiller$Options;->creator:Z

    .line 38
    iput-boolean v0, p0, Lcn/mhook/npatch/IoKiller$Options;->io:Z

    .line 39
    iput-boolean v0, p0, Lcn/mhook/npatch/IoKiller$Options;->ibinder:Z

    .line 40
    iput-boolean v0, p0, Lcn/mhook/npatch/IoKiller$Options;->reuse:Z

    return-void
.end method
