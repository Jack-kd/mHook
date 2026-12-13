.class public final Lcn/mhook/sodump/SoDumpRunner$Config;
.super Ljava/lang/Object;
.source "SoDumpRunner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/SoDumpRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Config"
.end annotation


# instance fields
.field public dex:Z

.field public pkg:Ljava/lang/String;

.field public repair:Z

.field public so:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lcn/mhook/sodump/SoDumpRunner$Config;->so:Z

    .line 34
    iput-boolean v0, p0, Lcn/mhook/sodump/SoDumpRunner$Config;->dex:Z

    .line 35
    iput-boolean v0, p0, Lcn/mhook/sodump/SoDumpRunner$Config;->repair:Z

    return-void
.end method
