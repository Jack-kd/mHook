.class public interface abstract Lcom/reandroid/dex/key/Key;
.super Ljava/lang/Object;
.source "Key.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/Object;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# static fields
.field public static final DALVIK_accessFlags:Ljava/lang/String;

.field public static final DALVIK_name:Ljava/lang/String;

.field public static final DALVIK_names:Ljava/lang/String;

.field public static final DALVIK_value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 93
    const-string v0, "accessFlags"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    .line 94
    const-string v0, "name"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_name:Ljava/lang/String;

    .line 95
    const-string v0, "value"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    .line 96
    const-string v0, "names"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_names:Ljava/lang/String;

    return-void
.end method

.method public static parseBasic(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 5

    .line 52
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 55
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_1

    .line 57
    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->parseQuotedString(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v1, 0x3a

    const/16 v2, 0x4c

    const/16 v3, 0x28

    if-eq v0, v2, :cond_b

    const/16 v4, 0x5b

    if-ne v0, v4, :cond_2

    goto :goto_1

    :cond_2
    if-ne v0, v3, :cond_4

    const/16 v0, 0x2c

    .line 69
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_3

    .line 70
    invoke-static {p0}, Lcom/reandroid/dex/key/CallSiteKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0

    .line 72
    :cond_3
    invoke-static {p0}, Lcom/reandroid/dex/key/ProtoKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0

    :cond_4
    const/16 v2, 0x7b

    if-ne v0, v2, :cond_5

    .line 75
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0

    .line 77
    :cond_5
    const-string v0, ".annotation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, ".subannotation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    .line 80
    :cond_6
    const-string v0, ".enum"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 81
    invoke-static {p0}, Lcom/reandroid/dex/key/EnumKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0

    .line 83
    :cond_7
    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_8

    .line 85
    invoke-static {p0}, Lcom/reandroid/dex/key/MethodKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    .line 87
    :cond_8
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_9

    .line 89
    invoke-static {p0}, Lcom/reandroid/dex/key/FieldKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    .line 91
    :cond_9
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 78
    :cond_a
    :goto_0
    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_b
    :goto_1
    if-ne v0, v2, :cond_c

    .line 60
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_c

    .line 61
    invoke-static {p0}, Lcom/reandroid/dex/key/FieldKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    .line 63
    :cond_c
    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_d

    .line 64
    invoke-static {p0}, Lcom/reandroid/dex/key/MethodKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    .line 66
    :cond_d
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public asObject()Ljava/lang/Object;
    .locals 1

    .line 39
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract compareTo(Ljava/lang/Object;)I
.end method

.method public contents()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 36
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Method \'mentionedKeys()\' Not implemented for: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 30
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p0}, Lcom/reandroid/dex/key/Key;->contents()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/collection/CollectionUtil;->contains(Ljava/util/Iterator;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
