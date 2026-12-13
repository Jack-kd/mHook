.class final Lcom/reandroid/dex/sections/SectionType$1;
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
        "Lcom/reandroid/dex/header/DexHeader;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 103
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/sections/SectionType;-><init>(Ljava/lang/String;ILcom/reandroid/dex/sections/SectionType$1;)V

    return-void
.end method


# virtual methods
.method public createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            ")",
            "Lcom/reandroid/dex/sections/Section<",
            "Lcom/reandroid/dex/header/DexHeader;",
            ">;"
        }
    .end annotation

    .line 115
    new-instance v0, Lcom/reandroid/dex/sections/SpecialSection;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/sections/SpecialSection;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method public bridge synthetic createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/Section;
    .locals 0

    .line 103
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionType$1;->createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/SpecialSection;

    move-result-object p1

    return-object p1
.end method

.method public createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/SpecialSection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ")",
            "Lcom/reandroid/dex/sections/SpecialSection<",
            "Lcom/reandroid/dex/header/DexHeader;",
            ">;"
        }
    .end annotation

    .line 119
    new-instance v0, Lcom/reandroid/dex/sections/SpecialSection;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/sections/SpecialSection;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method public isSpecialSection()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 1

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$1;->newInstance()Lcom/reandroid/dex/header/DexHeader;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/dex/common/SectionItem;
    .locals 1

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$1;->newInstance()Lcom/reandroid/dex/header/DexHeader;

    move-result-object v0

    return-object v0
.end method

.method public newInstance()Lcom/reandroid/dex/header/DexHeader;
    .locals 1

    .line 106
    new-instance v0, Lcom/reandroid/dex/header/DexHeader;

    invoke-direct {v0}, Lcom/reandroid/dex/header/DexHeader;-><init>()V

    return-object v0
.end method

.method public sectionAlignment()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method
