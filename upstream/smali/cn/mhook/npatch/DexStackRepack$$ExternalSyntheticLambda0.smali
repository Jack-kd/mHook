.class public final synthetic Lcn/mhook/npatch/DexStackRepack$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Ljava/io/File;

    invoke-static {p1}, Lcn/mhook/npatch/DexStackRepack;->$r8$lambda$Q-zNMWX1wOA0Hj0bDCHeOl8VNFQ(Ljava/io/File;)I

    move-result p1

    return p1
.end method
