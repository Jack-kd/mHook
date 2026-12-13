.class public final synthetic Ltop/niunaijun/blackbox/BlackBoxCore$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltop/niunaijun/blackbox/BlackBoxCore$LogSendListener;


# direct methods
.method public synthetic constructor <init>(Ltop/niunaijun/blackbox/BlackBoxCore$LogSendListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$$ExternalSyntheticLambda3;->f$0:Ltop/niunaijun/blackbox/BlackBoxCore$LogSendListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ltop/niunaijun/blackbox/BlackBoxCore$$ExternalSyntheticLambda3;->f$0:Ltop/niunaijun/blackbox/BlackBoxCore$LogSendListener;

    invoke-static {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->lambda$sendLogs$2(Ltop/niunaijun/blackbox/BlackBoxCore$LogSendListener;)V

    return-void
.end method
