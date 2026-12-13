.class public final synthetic Lbin/zip/ZipFile$$ExternalSyntheticLambda0;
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
    check-cast p1, Lbin/zip/ZipEntry;

    check-cast p2, Lbin/zip/ZipEntry;

    invoke-static {p1, p2}, Lbin/zip/ZipFile;->lambda$readEntries$0(Lbin/zip/ZipEntry;Lbin/zip/ZipEntry;)I

    move-result p1

    return p1
.end method
