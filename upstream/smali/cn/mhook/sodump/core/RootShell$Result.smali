.class public final Lcn/mhook/sodump/core/RootShell$Result;
.super Ljava/lang/Object;
.source "RootShell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/core/RootShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final code:I

.field public final out:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcn/mhook/sodump/core/RootShell$Result;->code:I

    if-nez p2, :cond_0

    .line 23
    const-string p2, ""

    :cond_0
    iput-object p2, p0, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public ok()Z
    .locals 1

    .line 27
    iget v0, p0, Lcn/mhook/sodump/core/RootShell$Result;->code:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
