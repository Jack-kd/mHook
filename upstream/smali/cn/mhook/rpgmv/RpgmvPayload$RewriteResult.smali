.class final Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;
.super Ljava/lang/Object;
.source "RpgmvPayload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/rpgmv/RpgmvPayload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RewriteResult"
.end annotation


# instance fields
.field final html:Ljava/lang/String;

.field final newValue:Ljava/lang/String;

.field final oldValue:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 257
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;->html:Ljava/lang/String;

    .line 258
    iput-object p2, p0, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;->oldValue:Ljava/lang/String;

    .line 259
    iput-object p3, p0, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;->newValue:Ljava/lang/String;

    return-void
.end method
