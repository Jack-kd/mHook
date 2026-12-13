.class public Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;
.super Lcom/reandroid/dex/key/PrimitiveKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BooleanKey"
.end annotation


# instance fields
.field private final value:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 120
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey;-><init>()V

    .line 121
    iput-boolean p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value:Z

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "true"

    goto :goto_0

    :cond_0
    const-string v0, "false"

    :goto_0
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public asObject()Ljava/lang/Boolean;
    .locals 1

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 1

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->asObject()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 159
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 162
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result v2

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p1

    if-ne v2, p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x1

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result v0

    return v0
.end method

.method public isBoolean()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "true"

    return-object v0

    :cond_0
    const-string v0, "false"

    return-object v0
.end method

.method public value()Z
    .locals 1

    .line 125
    iget-boolean v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value:Z

    return v0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 147
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    return-object v0
.end method

.method public width()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
