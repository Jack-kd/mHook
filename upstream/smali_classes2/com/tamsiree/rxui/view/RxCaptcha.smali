.class public Lcom/tamsiree/rxui/view/RxCaptcha;
.super Ljava/lang/Object;
.source "RxCaptcha.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;
    }
.end annotation


# static fields
.field private static final BASE_PADDING_LEFT:I = 0x14

.field private static final BASE_PADDING_TOP:I = 0x2a

.field private static final CHARS_ALL:[C

.field private static final CHARS_LETTER:[C

.field private static final CHARS_NUMBER:[C

.field private static final DEFAULT_CODE_LENGTH:I = 0x4

.field private static final DEFAULT_FONT_SIZE:I = 0x3c

.field private static DEFAULT_HEIGHT:I = 0x0

.field private static final DEFAULT_LINE_NUMBER:I = 0x0

.field private static DEFAULT_WIDTH:I = 0x0

.field private static final RANGE_PADDING_LEFT:I = 0x14

.field private static final RANGE_PADDING_TOP:I = 0xf

.field private static rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;


# instance fields
.field private basePaddingLeft:I

.field private basePaddingTop:I

.field private code:Ljava/lang/String;

.field private codeLength:I

.field private defaultColor:I

.field private fontSize:I

.field private height:I

.field private lineNumber:I

.field private mBitmapCode:Landroid/graphics/Bitmap;

.field private paddingLeft:I

.field private paddingTop:I

.field private random:Ljava/util/Random;

.field private rangePaddingLeft:I

.field private rangePaddingTop:I

.field private type:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xa

    .line 37
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/tamsiree/rxui/view/RxCaptcha;->CHARS_NUMBER:[C

    const/16 v0, 0x34

    .line 39
    new-array v0, v0, [C

    fill-array-data v0, :array_1

    sput-object v0, Lcom/tamsiree/rxui/view/RxCaptcha;->CHARS_LETTER:[C

    const/16 v0, 0x3e

    .line 45
    new-array v0, v0, [C

    fill-array-data v0, :array_2

    sput-object v0, Lcom/tamsiree/rxui/view/RxCaptcha;->CHARS_ALL:[C

    const/16 v0, 0xc8

    .line 96
    sput v0, Lcom/tamsiree/rxui/view/RxCaptcha;->DEFAULT_WIDTH:I

    const/16 v0, 0x46

    .line 98
    sput v0, Lcom/tamsiree/rxui/view/RxCaptcha;->DEFAULT_HEIGHT:I

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
    .end array-data

    :array_1
    .array-data 2
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
        0x67s
        0x68s
        0x69s
        0x6as
        0x6bs
        0x6cs
        0x6ds
        0x6es
        0x6fs
        0x70s
        0x71s
        0x72s
        0x73s
        0x74s
        0x75s
        0x76s
        0x77s
        0x78s
        0x79s
        0x7as
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
        0x47s
        0x48s
        0x49s
        0x4as
        0x4bs
        0x4cs
        0x4ds
        0x4es
        0x4fs
        0x50s
        0x51s
        0x52s
        0x53s
        0x54s
        0x55s
        0x56s
        0x57s
        0x58s
        0x59s
        0x5as
    .end array-data

    :array_2
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
        0x67s
        0x68s
        0x69s
        0x6as
        0x6bs
        0x6cs
        0x6ds
        0x6es
        0x6fs
        0x70s
        0x71s
        0x72s
        0x73s
        0x74s
        0x75s
        0x76s
        0x77s
        0x78s
        0x79s
        0x7as
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
        0x47s
        0x48s
        0x49s
        0x4as
        0x4bs
        0x4cs
        0x4ds
        0x4es
        0x4fs
        0x50s
        0x51s
        0x52s
        0x53s
        0x54s
        0x55s
        0x56s
        0x57s
        0x58s
        0x59s
        0x5as
    .end array-data
.end method

.method private constructor <init>()V
    .locals 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    sget-object v0, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->CHARS:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->type:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    const/16 v0, 0xdf

    .line 100
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->defaultColor:I

    .line 104
    sget v0, Lcom/tamsiree/rxui/view/RxCaptcha;->DEFAULT_WIDTH:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->width:I

    .line 105
    sget v0, Lcom/tamsiree/rxui/view/RxCaptcha;->DEFAULT_HEIGHT:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->height:I

    const/16 v0, 0x14

    .line 108
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->basePaddingLeft:I

    .line 109
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->rangePaddingLeft:I

    const/16 v0, 0x2a

    .line 110
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->basePaddingTop:I

    const/16 v0, 0xf

    .line 111
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->rangePaddingTop:I

    const/4 v0, 0x4

    .line 114
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->codeLength:I

    const/4 v0, 0x0

    .line 115
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->lineNumber:I

    const/16 v0, 0x3c

    .line 116
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->fontSize:I

    .line 122
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    return-void
.end method

.method private constructor <init>(Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;)V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    sget-object v0, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->CHARS:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->type:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    const/16 v0, 0xdf

    .line 100
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->defaultColor:I

    .line 104
    sget v0, Lcom/tamsiree/rxui/view/RxCaptcha;->DEFAULT_WIDTH:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->width:I

    .line 105
    sget v0, Lcom/tamsiree/rxui/view/RxCaptcha;->DEFAULT_HEIGHT:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->height:I

    const/16 v0, 0x14

    .line 108
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->basePaddingLeft:I

    .line 109
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->rangePaddingLeft:I

    const/16 v0, 0x2a

    .line 110
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->basePaddingTop:I

    const/16 v0, 0xf

    .line 111
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->rangePaddingTop:I

    const/4 v0, 0x4

    .line 114
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->codeLength:I

    const/4 v0, 0x0

    .line 115
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->lineNumber:I

    const/16 v0, 0x3c

    .line 116
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->fontSize:I

    .line 122
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    .line 70
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->type:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    return-void
.end method

.method public static build()Lcom/tamsiree/rxui/view/RxCaptcha;
    .locals 1

    .line 31
    sget-object v0, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    if-nez v0, :cond_0

    .line 32
    new-instance v0, Lcom/tamsiree/rxui/view/RxCaptcha;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/RxCaptcha;-><init>()V

    sput-object v0, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    .line 34
    :cond_0
    sget-object v0, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    return-object v0
.end method

.method private drawLine(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 12

    .line 250
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCaptcha;->randomColor()I

    move-result v0

    .line 251
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->width:I

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 252
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->height:I

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 253
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    iget v4, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->width:I

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    .line 254
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    iget v5, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->height:I

    invoke-virtual {v4, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    .line 255
    invoke-virtual {p2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 256
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v7, v1

    int-to-float v8, v2

    int-to-float v9, v3

    int-to-float v10, v4

    move-object v6, p1

    move-object v11, p2

    .line 257
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static getInstance(Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;)Lcom/tamsiree/rxui/view/RxCaptcha;
    .locals 1

    .line 74
    sget-object v0, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Lcom/tamsiree/rxui/view/RxCaptcha;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxCaptcha;-><init>(Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;)V

    sput-object v0, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    .line 77
    :cond_0
    sget-object p0, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    return-object p0
.end method

.method private makeBitmap()Landroid/graphics/Bitmap;
    .locals 8

    const/4 v0, 0x0

    .line 171
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->paddingLeft:I

    .line 173
    iget v1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->width:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->height:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 174
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 176
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCaptcha;->makeCode()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->code:Ljava/lang/String;

    .line 178
    iget v3, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->defaultColor:I

    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 179
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 180
    iget v4, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->fontSize:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    move v4, v0

    .line 182
    :goto_0
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->code:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 183
    invoke-direct {p0, v3}, Lcom/tamsiree/rxui/view/RxCaptcha;->randomTextStyle(Landroid/graphics/Paint;)V

    .line 184
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCaptcha;->randomPadding()V

    .line 185
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->code:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->paddingLeft:I

    int-to-float v6, v6

    iget v7, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->paddingTop:I

    int-to-float v7, v7

    invoke-virtual {v2, v5, v6, v7, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 188
    :cond_0
    :goto_1
    iget v4, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->lineNumber:I

    if-ge v0, v4, :cond_1

    .line 189
    invoke-direct {p0, v2, v3}, Lcom/tamsiree/rxui/view/RxCaptcha;->drawLine(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 193
    :cond_1
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 194
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    return-object v1
.end method

.method private makeCode()Ljava/lang/String;
    .locals 5

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 223
    sget-object v1, Lcom/tamsiree/rxui/view/RxCaptcha$1;->$SwitchMap$com$tamsiree$rxui$view$RxCaptcha$TYPE:[I

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->type:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    .line 240
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->codeLength:I

    if-ge v3, v1, :cond_3

    .line 241
    sget-object v1, Lcom/tamsiree/rxui/view/RxCaptcha;->CHARS_ALL:[C

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    array-length v4, v1

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget-char v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 235
    :cond_0
    :goto_1
    iget v1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->codeLength:I

    if-ge v3, v1, :cond_3

    .line 236
    sget-object v1, Lcom/tamsiree/rxui/view/RxCaptcha;->CHARS_ALL:[C

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    array-length v4, v1

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget-char v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 230
    :cond_1
    :goto_2
    iget v1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->codeLength:I

    if-ge v3, v1, :cond_3

    .line 231
    sget-object v1, Lcom/tamsiree/rxui/view/RxCaptcha;->CHARS_LETTER:[C

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    array-length v4, v1

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget-char v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 225
    :cond_2
    :goto_3
    iget v1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->codeLength:I

    if-ge v3, v1, :cond_3

    .line 226
    sget-object v1, Lcom/tamsiree/rxui/view/RxCaptcha;->CHARS_NUMBER:[C

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    array-length v4, v1

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget-char v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 246
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private randomColor()I
    .locals 1

    const/4 v0, 0x1

    .line 261
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/RxCaptcha;->randomColor(I)I

    move-result v0

    return v0
.end method

.method private randomColor(I)I
    .locals 4

    .line 265
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    const/16 v1, 0x100

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    div-int/2addr v0, p1

    .line 266
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    invoke-virtual {v2, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    div-int/2addr v2, p1

    .line 267
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    invoke-virtual {v3, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    div-int/2addr v1, p1

    .line 268
    invoke-static {v0, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    return p1
.end method

.method private randomPadding()V
    .locals 4

    .line 284
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->paddingLeft:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->basePaddingLeft:I

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->rangePaddingLeft:I

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->paddingLeft:I

    .line 285
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->basePaddingTop:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->rangePaddingTop:I

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->paddingTop:I

    return-void
.end method

.method private randomTextStyle(Landroid/graphics/Paint;)V
    .locals 1

    .line 272
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCaptcha;->randomColor()I

    move-result v0

    .line 273
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 275
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextBoolean()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 276
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    div-int/lit8 p1, p1, 0xa

    .line 277
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->random:Ljava/util/Random;

    invoke-virtual {p1}, Ljava/util/Random;->nextBoolean()Z

    return-void
.end method


# virtual methods
.method public backColor(I)Lcom/tamsiree/rxui/view/RxCaptcha;
    .locals 0

    .line 155
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->defaultColor:I

    .line 156
    sget-object p1, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    return-object p1
.end method

.method public codeLength(I)Lcom/tamsiree/rxui/view/RxCaptcha;
    .locals 0

    .line 129
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->codeLength:I

    .line 130
    sget-object p1, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    return-object p1
.end method

.method public createBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 217
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCaptcha;->makeBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->mBitmapCode:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public createCode()Ljava/lang/String;
    .locals 1

    .line 211
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCaptcha;->makeCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public fontSize(I)Lcom/tamsiree/rxui/view/RxCaptcha;
    .locals 0

    .line 138
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->fontSize:I

    .line 139
    sget-object p1, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    return-object p1
.end method

.method public getCode()Ljava/lang/String;
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->code:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public into(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;
    .locals 1

    .line 203
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCaptcha;->createBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 205
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-object v0
.end method

.method public lineNumber(I)Lcom/tamsiree/rxui/view/RxCaptcha;
    .locals 0

    .line 147
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->lineNumber:I

    .line 148
    sget-object p1, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    return-object p1
.end method

.method public size(II)Lcom/tamsiree/rxui/view/RxCaptcha;
    .locals 0

    .line 165
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->width:I

    .line 166
    iput p2, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->height:I

    .line 167
    sget-object p1, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    return-object p1
.end method

.method public type(Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;)Lcom/tamsiree/rxui/view/RxCaptcha;
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxCaptcha;->type:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    .line 161
    sget-object p1, Lcom/tamsiree/rxui/view/RxCaptcha;->rxCaptcha:Lcom/tamsiree/rxui/view/RxCaptcha;

    return-object p1
.end method
