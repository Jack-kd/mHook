.class public Lorg/jf/smali/smaliParser$instruction_format31i_return;
.super Lorg/antlr/runtime/ParserRuleReturnScope;
.source "smaliParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "instruction_format31i_return"
.end annotation


# instance fields
.field tree:Lorg/antlr/runtime/tree/CommonTree;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10208
    invoke-direct {p0}, Lorg/antlr/runtime/ParserRuleReturnScope;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getTree()Ljava/lang/Object;
    .locals 1

    .line 10208
    invoke-virtual {p0}, Lorg/jf/smali/smaliParser$instruction_format31i_return;->getTree()Lorg/antlr/runtime/tree/CommonTree;

    move-result-object v0

    return-object v0
.end method

.method public getTree()Lorg/antlr/runtime/tree/CommonTree;
    .locals 1

    .line 10211
    iget-object v0, p0, Lorg/jf/smali/smaliParser$instruction_format31i_return;->tree:Lorg/antlr/runtime/tree/CommonTree;

    return-object v0
.end method
