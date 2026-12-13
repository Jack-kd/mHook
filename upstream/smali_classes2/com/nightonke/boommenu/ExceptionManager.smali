.class Lcom/nightonke/boommenu/ExceptionManager;
.super Ljava/lang/Object;
.source "ExceptionManager.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static judge(Lcom/nightonke/boommenu/BoomMenuButton;Ljava/util/ArrayList;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/nightonke/boommenu/BoomMenuButton;",
            "Ljava/util/ArrayList<",
            "Lcom/nightonke/boommenu/BoomButtons/BoomButtonBuilder;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonEnum()Lcom/nightonke/boommenu/ButtonEnum;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonEnum()Lcom/nightonke/boommenu/ButtonEnum;

    move-result-object v0

    sget-object v1, Lcom/nightonke/boommenu/ButtonEnum;->Unknown:Lcom/nightonke/boommenu/ButtonEnum;

    invoke-virtual {v0, v1}, Lcom/nightonke/boommenu/ButtonEnum;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 22
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getPiecePlaceEnum()Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getPiecePlaceEnum()Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    move-result-object v0

    sget-object v1, Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;->Unknown:Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    invoke-virtual {v0, v1}, Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 24
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonPlaceEnum()Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    move-result-object v0

    if-eqz v0, :cond_15

    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonPlaceEnum()Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    move-result-object v0

    sget-object v1, Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;->Unknown:Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    invoke-virtual {v0, v1}, Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 26
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getBoomEnum()Lcom/nightonke/boommenu/Animation/BoomEnum;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getBoomEnum()Lcom/nightonke/boommenu/Animation/BoomEnum;

    move-result-object v0

    sget-object v1, Lcom/nightonke/boommenu/Animation/BoomEnum;->Unknown:Lcom/nightonke/boommenu/Animation/BoomEnum;

    invoke-virtual {v0, v1}, Lcom/nightonke/boommenu/Animation/BoomEnum;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    if-eqz p1, :cond_13

    .line 28
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_13

    .line 31
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getPiecePlaceEnum()Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;->pieceNumber()I

    move-result v0

    .line 32
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getPiecePlaceEnum()Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    move-result-object v1

    invoke-virtual {v1}, Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;->minPieceNumber()I

    move-result v1

    .line 33
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getPiecePlaceEnum()Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    move-result-object v2

    invoke-virtual {v2}, Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;->maxPieceNumber()I

    move-result v2

    .line 34
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getCustomPiecePlacePositions()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 36
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonPlaceEnum()Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    move-result-object v4

    invoke-virtual {v4}, Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;->buttonNumber()I

    move-result v4

    .line 37
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonPlaceEnum()Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    move-result-object v5

    invoke-virtual {v5}, Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;->minButtonNumber()I

    move-result v5

    .line 38
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonPlaceEnum()Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    move-result-object v6

    invoke-virtual {v6}, Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;->maxButtonNumber()I

    move-result v6

    .line 39
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getCustomButtonPlacePositions()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 41
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 43
    const-string v9, ") is not equal to buttons\'("

    const-string v10, ") is not equal to builders\'("

    const-string v11, ", "

    const-string v12, "The number of piece("

    const/4 v13, -0x1

    const-string v14, ")"

    if-ne v0, v13, :cond_3

    .line 45
    const-string v15, "]) of the piece-place-enum("

    move/from16 v16, v7

    const-string v7, ") is not in the range(["

    if-eq v4, v13, :cond_1

    if-gt v1, v4, :cond_0

    if-gt v4, v2, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "The number("

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") of buttons of button-place-enum("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 48
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonPlaceEnum()Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 50
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getPiecePlaceEnum()Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    if-gt v1, v8, :cond_2

    if-gt v8, v2, :cond_2

    goto/16 :goto_1

    .line 54
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "The number of builders("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 56
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getPiecePlaceEnum()Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move/from16 v16, v7

    if-eq v4, v13, :cond_6

    if-ne v0, v4, :cond_5

    if-ne v0, v8, :cond_4

    goto :goto_1

    .line 66
    :cond_4
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 62
    :cond_5
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 72
    :cond_6
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getPiecePlaceEnum()Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    move-result-object v7

    sget-object v15, Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;->Custom:Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;

    invoke-virtual {v7, v15}, Lcom/nightonke/boommenu/Piece/PiecePlaceEnum;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v15, "])"

    if-eqz v7, :cond_c

    if-lez v3, :cond_b

    if-ne v4, v13, :cond_8

    if-gt v5, v3, :cond_7

    if-gt v3, v6, :cond_7

    goto :goto_2

    .line 80
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "When the positions of pieces is customized, the length("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") of custom-piece-place-positions array is not in the range(["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    if-ne v3, v4, :cond_a

    :goto_2
    if-ne v3, v8, :cond_9

    goto :goto_3

    .line 92
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_a
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :cond_b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "When the positions of pieces are customized, the custom-piece-place-positions array is empty"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_c
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/nightonke/boommenu/BoomMenuButton;->getButtonPlaceEnum()Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    move-result-object v3

    sget-object v4, Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;->Custom:Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;

    invoke-virtual {v3, v4}, Lcom/nightonke/boommenu/BoomButtons/ButtonPlaceEnum;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    if-lez v16, :cond_11

    .line 102
    const-string v3, "The number of button("

    if-ne v0, v13, :cond_e

    move/from16 v4, v16

    if-gt v1, v4, :cond_d

    if-gt v4, v2, :cond_d

    goto :goto_4

    .line 105
    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "When the positions of buttons is customized, the length("

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") of custom-button-place-positions array is not in the range(["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    move/from16 v4, v16

    if-ne v4, v0, :cond_10

    :goto_4
    if-ne v4, v8, :cond_f

    goto :goto_5

    .line 117
    :cond_f
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 112
    :cond_10
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") is not equal to pieces\'("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 99
    :cond_11
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "When the positions of buttons are customized, the custom-button-place-positions array is empty"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    :goto_5
    return-void

    .line 29
    :cond_13
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Empty builders!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 27
    :cond_14
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unknown boom-enum!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :cond_15
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unknown button-place-enum!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 23
    :cond_16
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unknown piece-place-enum!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 21
    :cond_17
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unknown button-enum!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
