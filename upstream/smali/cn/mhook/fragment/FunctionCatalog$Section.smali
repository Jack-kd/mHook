.class public Lcn/mhook/fragment/FunctionCatalog$Section;
.super Ljava/lang/Object;
.source "FunctionCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/fragment/FunctionCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Section"
.end annotation


# instance fields
.field public final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/fragment/NavEntry;",
            ">;"
        }
    .end annotation
.end field

.field public final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    .line 28
    iput-object p1, p0, Lcn/mhook/fragment/FunctionCatalog$Section;->title:Ljava/lang/String;

    return-void
.end method
