.class Lio/noties/markwon/editor/PunctuationSpan;
.super Landroid/text/style/CharacterStyle;
.source "PunctuationSpan.java"


# static fields
.field private static final DEF_PUNCTUATION_ALPHA:I = 0x4b


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V

    return-void
.end method


# virtual methods
.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 2

    .line 14
    invoke-virtual {p1}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    const/16 v1, 0x4b

    invoke-static {v0, v1}, Lio/noties/markwon/utils/ColorUtils;->applyAlpha(II)I

    move-result v0

    .line 15
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
