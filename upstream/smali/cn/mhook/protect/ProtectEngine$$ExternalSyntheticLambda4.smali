.class public final synthetic Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcn/mhook/protect/ProtectEngine$Throwing;


# instance fields
.field public final synthetic f$0:[B


# direct methods
.method public synthetic constructor <init>([B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda4;->f$0:[B

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda4;->f$0:[B

    invoke-static {v0}, Lcn/mhook/protect/ProtectEngine;->lambda$process$1([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
