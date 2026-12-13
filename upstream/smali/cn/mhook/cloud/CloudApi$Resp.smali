.class public final Lcn/mhook/cloud/CloudApi$Resp;
.super Ljava/lang/Object;
.source "CloudApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/cloud/CloudApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Resp"
.end annotation


# instance fields
.field code:I

.field error:Ljava/lang/String;

.field etag:Ljava/lang/String;

.field headerAhead:I

.field headerEta:I

.field json:Lcom/alibaba/fastjson/JSONObject;

.field ok:Z

.field sid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 708
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
