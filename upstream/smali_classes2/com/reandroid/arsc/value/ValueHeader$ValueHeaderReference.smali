.class Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;
.super Ljava/lang/Object;
.source "ValueHeader.java"

# interfaces
.implements Lcom/reandroid/arsc/item/ReferenceItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ValueHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ValueHeaderReference"
.end annotation


# instance fields
.field private final valueHeader:Lcom/reandroid/arsc/value/ValueHeader;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/value/ValueHeader;)V
    .locals 0

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 321
    iput-object p1, p0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;->valueHeader:Lcom/reandroid/arsc/value/ValueHeader;

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;->valueHeader:Lcom/reandroid/arsc/value/ValueHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result v0

    return v0
.end method

.method public getReferredParent(Ljava/lang/Class;)Lcom/reandroid/arsc/base/Block;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/arsc/base/Block;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)TT1;"
        }
    .end annotation

    .line 334
    iget-object v0, p0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;->valueHeader:Lcom/reandroid/arsc/value/ValueHeader;

    .line 335
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 338
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/base/Block;

    return-object p1
.end method

.method public set(I)V
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;->valueHeader:Lcom/reandroid/arsc/value/ValueHeader;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->writeKey(I)V

    return-void
.end method
