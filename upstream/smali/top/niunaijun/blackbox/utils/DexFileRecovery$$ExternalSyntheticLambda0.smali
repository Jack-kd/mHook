.class public final synthetic Ltop/niunaijun/blackbox/utils/DexFileRecovery$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Ltop/niunaijun/blackbox/utils/DexFileRecovery$RecoveryStrategy;

    check-cast p2, Ltop/niunaijun/blackbox/utils/DexFileRecovery$RecoveryStrategy;

    invoke-static {p1, p2}, Ltop/niunaijun/blackbox/utils/DexFileRecovery;->lambda$initializeRecoveryStrategies$0(Ltop/niunaijun/blackbox/utils/DexFileRecovery$RecoveryStrategy;Ltop/niunaijun/blackbox/utils/DexFileRecovery$RecoveryStrategy;)I

    move-result p1

    return p1
.end method
