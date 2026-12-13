.class public final synthetic Lcn/mhook/npatch/AxmlEncoder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/npatch/AxmlEncoder$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lcn/mhook/npatch/AxmlEncoder$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    check-cast p1, Lcn/mhook/npatch/AxmlEncoder$Attr;

    check-cast p2, Lcn/mhook/npatch/AxmlEncoder$Attr;

    invoke-static {v0, p1, p2}, Lcn/mhook/npatch/AxmlEncoder;->lambda$sortAttrs$0(Ljava/util/Map;Lcn/mhook/npatch/AxmlEncoder$Attr;Lcn/mhook/npatch/AxmlEncoder$Attr;)I

    move-result p1

    return p1
.end method
