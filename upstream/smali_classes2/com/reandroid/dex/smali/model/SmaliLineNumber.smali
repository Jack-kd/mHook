.class public Lcom/reandroid/dex/smali/model/SmaliLineNumber;
.super Lcom/reandroid/dex/smali/model/SmaliDebugElement;
.source "SmaliLineNumber.java"

# interfaces
.implements Lcom/reandroid/dex/program/DebugLineNumber;
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# instance fields
.field private number:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;-><init>()V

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

    .line 56
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLineNumber;->getLineNumber()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    return-void
.end method

.method public getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugLineNumberBlock;",
            ">;"
        }
    .end annotation

    .line 47
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->LINE_NUMBER:Lcom/reandroid/dex/debug/DebugElementType;

    return-object v0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 1

    .line 52
    sget-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->LINE:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object v0
.end method

.method public getLineNumber()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/reandroid/dex/smali/model/SmaliLineNumber;->number:I

    return v0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLineNumber;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 63
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 64
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readInteger()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLineNumber;->setLineNumber(I)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliLineNumber;->number:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 69
    invoke-static {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->formatToString(Lcom/reandroid/dex/program/DebugLineNumber;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
