.class Lcom/reandroid/dex/dexopt/ProfileVersion$2;
.super Ljava/lang/Object;
.source "ProfileVersion.java"

# interfaces
.implements Lcom/reandroid/arsc/item/BooleanReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/dexopt/ProfileVersion;->isMetadataV001()Lcom/reandroid/arsc/item/BooleanReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dexopt/ProfileVersion;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileVersion$2;->this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Z
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileVersion$2;->this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result v0

    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public set(Z)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion$2;->get()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
