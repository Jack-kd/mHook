.class public final Lcn/mhook/sodump/SoDumpRunner$Outcome;
.super Ljava/lang/Object;
.source "SoDumpRunner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/SoDumpRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Outcome"
.end annotation


# instance fields
.field public dexCount:I

.field public dir:Ljava/io/File;

.field public pid:I

.field public soCount:I

.field public zip:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
