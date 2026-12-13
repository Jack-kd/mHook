.class public final Lcn/mhook/cloud/CloudApi$CloudException;
.super Ljava/lang/Exception;
.source "CloudApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/cloud/CloudApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CloudException"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 692
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string/jumbo p1, "\u8bf7\u6c42\u5931\u8d25"

    :cond_1
    invoke-static {p1}, Lcn/mhook/cloud/NetGuard;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-void
.end method
