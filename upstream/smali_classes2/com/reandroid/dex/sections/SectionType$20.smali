.class final Lcom/reandroid/dex/sections/SectionType$20;
.super Lcom/reandroid/dex/sections/SectionType;
.source "SectionType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/SectionType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/SectionType<",
        "Lcom/reandroid/dex/id/ClassId;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 494
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/sections/SectionType;-><init>(Ljava/lang/String;ILcom/reandroid/dex/sections/SectionType$1;)V

    return-void
.end method


# virtual methods
.method public createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/ClassIdSection;
    .locals 1

    .line 510
    new-instance v0, Lcom/reandroid/dex/sections/ClassIdSection;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/sections/ClassIdSection;-><init>(Lcom/reandroid/dex/base/IntegerPair;)V

    return-object v0
.end method

.method public bridge synthetic createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/Section;
    .locals 0

    .line 494
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionType$20;->createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/ClassIdSection;

    move-result-object p1

    return-object p1
.end method

.method public getReferenceType()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public isIdSection()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 1

    .line 494
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$20;->newInstance()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/dex/common/SectionItem;
    .locals 1

    .line 494
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$20;->newInstance()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    return-object v0
.end method

.method public newInstance()Lcom/reandroid/dex/id/ClassId;
    .locals 1

    .line 497
    new-instance v0, Lcom/reandroid/dex/id/ClassId;

    invoke-direct {v0}, Lcom/reandroid/dex/id/ClassId;-><init>()V

    return-object v0
.end method
