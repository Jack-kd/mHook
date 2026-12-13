.class public final Lorg/apache/commons/codec/digest/Crc16;
.super Ljava/lang/Object;
.source "Crc16.java"

# interfaces
.implements Ljava/util/zip/Checksum;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/digest/Crc16$Builder;
    }
.end annotation


# static fields
.field private static final ARC:[I

.field private static final ARC_INIT:I = 0x0

.field private static final CCITT:[I

.field private static final CCITT_INIT:I = 0x0

.field private static final DNP:[I

.field private static final DNP_INIT:I = 0x0

.field private static final DNP_XOROUT:I = 0xffff

.field private static final IBM_SDLC:[I

.field private static final IBM_SDLC_INIT:I = 0xffff

.field private static final IBM_SDLC_XOROUT:I = 0xffff

.field private static final MAXIM:[I

.field private static final MAXIM_INIT:I = 0x0

.field private static final MAXIM_XOROUT:I = 0xffff

.field private static final MCRF4XX:[I

.field private static final MCRF4XX_INIT:I = 0xffff

.field private static final MODBUS:[I

.field private static final MODBUS_INIT:I = 0xffff

.field private static final NRSC5:[I

.field private static final NRSC5_INIT:I = 0xffff

.field private static final USB:[I

.field private static final USB_INIT:I = 0xffff

.field private static final USB_XOROUT:I = 0xffff


# instance fields
.field private crc:I

.field private final init:I

.field private final table:[I

.field private final xorOut:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x100

    .line 114
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lorg/apache/commons/codec/digest/Crc16;->ARC:[I

    .line 149
    new-array v2, v0, [I

    fill-array-data v2, :array_1

    sput-object v2, Lorg/apache/commons/codec/digest/Crc16;->CCITT:[I

    .line 184
    new-array v3, v0, [I

    fill-array-data v3, :array_2

    sput-object v3, Lorg/apache/commons/codec/digest/Crc16;->DNP:[I

    .line 220
    sput-object v2, Lorg/apache/commons/codec/digest/Crc16;->IBM_SDLC:[I

    .line 223
    sput-object v1, Lorg/apache/commons/codec/digest/Crc16;->MAXIM:[I

    .line 226
    sput-object v2, Lorg/apache/commons/codec/digest/Crc16;->MCRF4XX:[I

    .line 228
    sput-object v1, Lorg/apache/commons/codec/digest/Crc16;->MODBUS:[I

    .line 230
    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lorg/apache/commons/codec/digest/Crc16;->NRSC5:[I

    .line 266
    sput-object v1, Lorg/apache/commons/codec/digest/Crc16;->USB:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0xc0c1
        0xc181
        0x140
        0xc301
        0x3c0
        0x280
        0xc241
        0xc601
        0x6c0
        0x780
        0xc741
        0x500
        0xc5c1
        0xc481
        0x440
        0xcc01
        0xcc0
        0xd80
        0xcd41
        0xf00
        0xcfc1
        0xce81
        0xe40
        0xa00
        0xcac1
        0xcb81
        0xb40
        0xc901
        0x9c0
        0x880
        0xc841
        0xd801
        0x18c0
        0x1980
        0xd941
        0x1b00
        0xdbc1
        0xda81
        0x1a40
        0x1e00
        0xdec1
        0xdf81
        0x1f40
        0xdd01
        0x1dc0
        0x1c80
        0xdc41
        0x1400
        0xd4c1
        0xd581
        0x1540
        0xd701
        0x17c0
        0x1680
        0xd641
        0xd201
        0x12c0
        0x1380
        0xd341
        0x1100
        0xd1c1
        0xd081
        0x1040
        0xf001
        0x30c0
        0x3180
        0xf141
        0x3300
        0xf3c1
        0xf281
        0x3240
        0x3600
        0xf6c1
        0xf781
        0x3740
        0xf501
        0x35c0
        0x3480
        0xf441
        0x3c00
        0xfcc1
        0xfd81
        0x3d40
        0xff01
        0x3fc0
        0x3e80
        0xfe41
        0xfa01
        0x3ac0
        0x3b80
        0xfb41
        0x3900
        0xf9c1
        0xf881
        0x3840
        0x2800
        0xe8c1
        0xe981
        0x2940
        0xeb01
        0x2bc0
        0x2a80
        0xea41
        0xee01
        0x2ec0
        0x2f80
        0xef41
        0x2d00
        0xedc1
        0xec81
        0x2c40
        0xe401
        0x24c0
        0x2580
        0xe541
        0x2700
        0xe7c1
        0xe681
        0x2640
        0x2200
        0xe2c1
        0xe381
        0x2340
        0xe101
        0x21c0
        0x2080
        0xe041
        0xa001
        0x60c0
        0x6180
        0xa141
        0x6300
        0xa3c1
        0xa281
        0x6240
        0x6600
        0xa6c1
        0xa781
        0x6740
        0xa501
        0x65c0
        0x6480
        0xa441
        0x6c00
        0xacc1
        0xad81
        0x6d40
        0xaf01
        0x6fc0
        0x6e80
        0xae41
        0xaa01
        0x6ac0
        0x6b80
        0xab41
        0x6900
        0xa9c1
        0xa881
        0x6840
        0x7800
        0xb8c1
        0xb981
        0x7940
        0xbb01
        0x7bc0
        0x7a80
        0xba41
        0xbe01
        0x7ec0
        0x7f80
        0xbf41
        0x7d00
        0xbdc1
        0xbc81
        0x7c40
        0xb401
        0x74c0
        0x7580
        0xb541
        0x7700
        0xb7c1
        0xb681
        0x7640
        0x7200
        0xb2c1
        0xb381
        0x7340
        0xb101
        0x71c0
        0x7080
        0xb041
        0x5000
        0x90c1
        0x9181
        0x5140
        0x9301
        0x53c0
        0x5280
        0x9241
        0x9601
        0x56c0
        0x5780
        0x9741
        0x5500
        0x95c1
        0x9481
        0x5440
        0x9c01
        0x5cc0
        0x5d80
        0x9d41
        0x5f00
        0x9fc1
        0x9e81
        0x5e40
        0x5a00
        0x9ac1
        0x9b81
        0x5b40
        0x9901
        0x59c0
        0x5880
        0x9841
        0x8801
        0x48c0
        0x4980
        0x8941
        0x4b00
        0x8bc1
        0x8a81
        0x4a40
        0x4e00
        0x8ec1
        0x8f81
        0x4f40
        0x8d01
        0x4dc0
        0x4c80
        0x8c41
        0x4400
        0x84c1
        0x8581
        0x4540
        0x8701
        0x47c0
        0x4680
        0x8641
        0x8201
        0x42c0
        0x4380
        0x8341
        0x4100
        0x81c1
        0x8081
        0x4040
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1189
        0x2312
        0x329b
        0x4624
        0x57ad
        0x6536
        0x74bf
        0x8c48
        0x9dc1
        0xaf5a
        0xbed3
        0xca6c
        0xdbe5
        0xe97e
        0xf8f7
        0x1081
        0x108
        0x3393
        0x221a
        0x56a5
        0x472c
        0x75b7
        0x643e
        0x9cc9
        0x8d40
        0xbfdb
        0xae52
        0xdaed
        0xcb64
        0xf9ff
        0xe876
        0x2102
        0x308b
        0x210
        0x1399
        0x6726
        0x76af
        0x4434
        0x55bd
        0xad4a
        0xbcc3
        0x8e58
        0x9fd1
        0xeb6e
        0xfae7    # 9.0007E-41f
        0xc87c
        0xd9f5
        0x3183
        0x200a
        0x1291
        0x318
        0x77a7
        0x662e
        0x54b5
        0x453c
        0xbdcb
        0xac42
        0x9ed9
        0x8f50
        0xfbef
        0xea66
        0xd8fd
        0xc974
        0x4204
        0x538d
        0x6116
        0x709f
        0x420
        0x15a9
        0x2732
        0x36bb
        0xce4c
        0xdfc5
        0xed5e
        0xfcd7
        0x8868
        0x99e1
        0xab7a
        0xbaf3
        0x5285
        0x430c
        0x7197
        0x601e
        0x14a1
        0x528
        0x37b3
        0x263a
        0xdecd
        0xcf44
        0xfddf
        0xec56
        0x98e9
        0x8960
        0xbbfb
        0xaa72
        0x6306
        0x728f
        0x4014
        0x519d
        0x2522
        0x34ab
        0x630
        0x17b9
        0xef4e
        0xfec7
        0xcc5c
        0xddd5
        0xa96a
        0xb8e3
        0x8a78
        0x9bf1
        0x7387
        0x620e
        0x5095
        0x411c
        0x35a3
        0x242a
        0x16b1
        0x738
        0xffcf
        0xee46
        0xdcdd
        0xcd54
        0xb9eb
        0xa862
        0x9af9
        0x8b70
        0x8408
        0x9581
        0xa71a
        0xb693
        0xc22c
        0xd3a5
        0xe13e
        0xf0b7
        0x840
        0x19c9
        0x2b52
        0x3adb
        0x4e64
        0x5fed
        0x6d76
        0x7cff
        0x9489
        0x8500
        0xb79b
        0xa612
        0xd2ad
        0xc324    # 7.0003E-41f
        0xf1bf
        0xe036
        0x18c1
        0x948
        0x3bd3
        0x2a5a
        0x5ee5
        0x4f6c
        0x7df7
        0x6c7e
        0xa50a
        0xb483
        0x8618
        0x9791
        0xe32e
        0xf2a7
        0xc03c
        0xd1b5
        0x2942
        0x38cb
        0xa50
        0x1bd9
        0x6f66
        0x7eef
        0x4c74
        0x5dfd
        0xb58b
        0xa402
        0x9699
        0x8710
        0xf3af
        0xe226
        0xd0bd
        0xc134
        0x39c3
        0x284a
        0x1ad1
        0xb58
        0x7fe7
        0x6e6e
        0x5cf5
        0x4d7c
        0xc60c
        0xd785
        0xe51e
        0xf497
        0x8028
        0x91a1
        0xa33a
        0xb2b3
        0x4a44
        0x5bcd
        0x6956
        0x78df
        0xc60
        0x1de9
        0x2f72
        0x3efb
        0xd68d
        0xc704
        0xf59f
        0xe416
        0x90a9
        0x8120
        0xb3bb
        0xa232
        0x5ac5
        0x4b4c
        0x79d7
        0x685e
        0x1ce1
        0xd68
        0x3ff3
        0x2e7a
        0xe70e
        0xf687
        0xc41c
        0xd595
        0xa12a
        0xb0a3
        0x8238
        0x93b1
        0x6b46
        0x7acf
        0x4854
        0x59dd
        0x2d62
        0x3ceb
        0xe70
        0x1ff9
        0xf78f
        0xe606
        0xd49d
        0xc514
        0xb1ab
        0xa022
        0x92b9
        0x8330
        0x7bc7
        0x6a4e
        0x58d5
        0x495c
        0x3de3
        0x2c6a
        0x1ef1
        0xf78
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x365e
        0x6cbc
        0x5ae2
        0xd978
        0xef26
        0xb5c4
        0x839a
        0xff89
        0xc9d7
        0x9335
        0xa56b
        0x26f1
        0x10af
        0x4a4d
        0x7c13
        0xb26b
        0x8435
        0xded7
        0xe889
        0x6b13
        0x5d4d
        0x7af
        0x31f1
        0x4de2
        0x7bbc
        0x215e
        0x1700
        0x949a
        0xa2c4
        0xf826
        0xce78
        0x29af
        0x1ff1
        0x4513
        0x734d
        0xf0d7
        0xc689
        0x9c6b
        0xaa35
        0xd626
        0xe078
        0xba9a
        0x8cc4
        0xf5e
        0x3900
        0x63e2
        0x55bc
        0x9bc4
        0xad9a
        0xf778
        0xc126
        0x42bc
        0x74e2
        0x2e00
        0x185e
        0x644d
        0x5213
        0x8f1
        0x3eaf
        0xbd35
        0x8b6b
        0xd189
        0xe7d7
        0x535e
        0x6500
        0x3fe2
        0x9bc
        0x8a26
        0xbc78
        0xe69a
        0xd0c4
        0xacd7
        0x9a89
        0xc06b
        0xf635
        0x75af
        0x43f1
        0x1913
        0x2f4d
        0xe135
        0xd76b
        0x8d89
        0xbbd7
        0x384d
        0xe13
        0x54f1
        0x62af
        0x1ebc
        0x28e2
        0x7200
        0x445e
        0xc7c4
        0xf19a
        0xab78
        0x9d26
        0x7af1
        0x4caf
        0x164d    # 8.0E-42f
        0x2013
        0xa389
        0x95d7
        0xcf35
        0xf96b
        0x8578
        0xb326
        0xe9c4
        0xdf9a
        0x5c00
        0x6a5e
        0x30bc
        0x6e2
        0xc89a
        0xfec4
        0xa426
        0x9278
        0x11e2
        0x27bc
        0x7d5e
        0x4b00
        0x3713
        0x14d
        0x5baf
        0x6df1
        0xee6b
        0xd835
        0x82d7
        0xb489
        0xa6bc
        0x90e2
        0xca00
        0xfc5e
        0x7fc4
        0x499a
        0x1378
        0x2526
        0x5935
        0x6f6b
        0x3589
        0x3d7
        0x804d
        0xb613
        0xecf1
        0xdaaf
        0x14d7
        0x2289
        0x786b
        0x4e35
        0xcdaf
        0xfbf1
        0xa113
        0x974d
        0xeb5e
        0xdd00
        0x87e2
        0xb1bc
        0x3226
        0x478
        0x5e9a
        0x68c4
        0x8f13
        0xb94d
        0xe3af
        0xd5f1
        0x566b    # 3.1001E-41f
        0x6035
        0x3ad7
        0xc89
        0x709a
        0x46c4
        0x1c26
        0x2a78
        0xa9e2
        0x9fbc
        0xc55e
        0xf300
        0x3d78
        0xb26    # 4.0E-42f
        0x51c4
        0x679a
        0xe400
        0xd25e
        0x88bc
        0xbee2
        0xc2f1
        0xf4af
        0xae4d
        0x9813
        0x1b89
        0x2dd7
        0x7735
        0x416b
        0xf5e2
        0xc3bc
        0x995e
        0xaf00
        0x2c9a    # 1.6E-41f
        0x1ac4
        0x4026
        0x7678
        0xa6b
        0x3c35
        0x66d7
        0x5089
        0xd313
        0xe54d
        0xbfaf
        0x89f1
        0x4789
        0x71d7
        0x2b35
        0x1d6b
        0x9ef1
        0xa8af
        0xf24d
        0xc413
        0xb800
        0x8e5e
        0xd4bc
        0xe2e2
        0x6178
        0x5726
        0xdc4
        0x3b9a
        0xdc4d
        0xea13
        0xb0f1
        0x86af
        0x535
        0x336b
        0x6989
        0x5fd7
        0x23c4
        0x159a
        0x4f78
        0x7926
        0xfabc
        0xcce2
        0x9600
        0xa05e
        0x6e26
        0x5878
        0x29a
        0x34c4
        0xb75e
        0x8100
        0xdbe2
        0xedbc
        0x91af
        0xa7f1
        0xfd13
        0xcb4d
        0x48d7
        0x7e89
        0x246b
        0x1235
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x35a4
        0x6b48
        0x5eec
        0xd690
        0xe334
        0xbdd8
        0x887c
        0xd01
        0x38a5
        0x6649
        0x53ed
        0xdb91
        0xee35
        0xb0d9
        0x857d
        0x1a02
        0x2fa6
        0x714a
        0x44ee
        0xcc92
        0xf936
        0xa7da
        0x927e
        0x1703
        0x22a7
        0x7c4b
        0x49ef
        0xc193
        0xf437
        0xaadb
        0x9f7f
        0x3404
        0x1a0
        0x5f4c
        0x6ae8
        0xe294
        0xd730
        0x89dc
        0xbc78
        0x3905
        0xca1
        0x524d
        0x67e9
        0xef95
        0xda31
        0x84dd
        0xb179
        0x2e06
        0x1ba2
        0x454e
        0x70ea
        0xf896
        0xcd32
        0x93de
        0xa67a
        0x2307
        0x16a3
        0x484f
        0x7deb
        0xf597
        0xc033
        0x9edf
        0xab7b
        0x6808
        0x5dac
        0x340
        0x36e4
        0xbe98
        0x8b3c
        0xd5d0
        0xe074
        0x6509
        0x50ad
        0xe41
        0x3be5
        0xb399
        0x863d
        0xd8d1
        0xed75
        0x720a
        0x47ae
        0x1942
        0x2ce6
        0xa49a
        0x913e
        0xcfd2
        0xfa76
        0x7f0b
        0x4aaf
        0x1443
        0x21e7
        0xa99b
        0x9c3f
        0xc2d3
        0xf777
        0x5c0c
        0x69a8
        0x3744
        0x2e0
        0x8a9c
        0xbf38
        0xe1d4
        0xd470
        0x510d
        0x64a9
        0x3a45
        0xfe1
        0x879d
        0xb239
        0xecd5
        0xd971
        0x460e
        0x73aa
        0x2d46
        0x18e2
        0x909e
        0xa53a
        0xfbd6
        0xce72
        0x4b0f
        0x7eab
        0x2047
        0x15e3
        0x9d9f
        0xa83b
        0xf6d7
        0xc373
        0xd010
        0xe5b4
        0xbb58
        0x8efc
        0x680
        0x3324
        0x6dc8
        0x586c
        0xdd11
        0xe8b5
        0xb659
        0x83fd
        0xb81
        0x3e25
        0x60c9
        0x556d
        0xca12
        0xffb6
        0xa15a
        0x94fe
        0x1c82
        0x2926
        0x77ca
        0x426e
        0xc713
        0xf2b7
        0xac5b
        0x99ff
        0x1183
        0x2427
        0x7acb
        0x4f6f
        0xe414
        0xd1b0
        0x8f5c
        0xbaf8
        0x3284
        0x720
        0x59cc
        0x6c68
        0xe915
        0xdcb1
        0x825d
        0xb7f9
        0x3f85
        0xa21
        0x54cd
        0x6169
        0xfe16
        0xcbb2
        0x955e
        0xa0fa
        0x2886
        0x1d22
        0x43ce
        0x766a
        0xf317
        0xc6b3
        0x985f
        0xadfb
        0x2587
        0x1023
        0x4ecf
        0x7b6b
        0xb818
        0x8dbc
        0xd350
        0xe6f4
        0x6e88
        0x5b2c
        0x5c0
        0x3064
        0xb519
        0x80bd
        0xde51
        0xebf5
        0x6389
        0x562d
        0x8c1
        0x3d65
        0xa21a
        0x97be
        0xc952
        0xfcf6
        0x748a
        0x412e
        0x1fc2
        0x2a66
        0xaf1b
        0x9abf
        0xc453
        0xf1f7
        0x798b
        0x4c2f
        0x12c3
        0x2767
        0x8c1c
        0xb9b8
        0xe754
        0xd2f0
        0x5a8c
        0x6f28
        0x31c4
        0x460
        0x811d
        0xb4b9
        0xea55
        0xdff1
        0x578d
        0x6229
        0x3cc5
        0x961
        0x961e
        0xa3ba
        0xfd56
        0xc8f2
        0x408e
        0x752a
        0x2bc6
        0x1e62
        0x9b1f
        0xaebb
        0xf057
        0xc5f3
        0x4d8f
        0x782b
        0x26c7
        0x1363
    .end array-data
.end method

.method private constructor <init>(Lorg/apache/commons/codec/digest/Crc16$Builder;)V
    .locals 1

    .line 543
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 544
    invoke-static {p1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$200(Lorg/apache/commons/codec/digest/Crc16$Builder;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/codec/digest/Crc16;->init:I

    .line 545
    invoke-static {p1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$300(Lorg/apache/commons/codec/digest/Crc16$Builder;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/codec/digest/Crc16;->xorOut:I

    .line 546
    invoke-static {p1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$200(Lorg/apache/commons/codec/digest/Crc16$Builder;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/codec/digest/Crc16;->crc:I

    .line 547
    invoke-static {p1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$400(Lorg/apache/commons/codec/digest/Crc16$Builder;)[I

    move-result-object p1

    const-string v0, "table"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lorg/apache/commons/codec/digest/Crc16;->table:[I

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/codec/digest/Crc16$Builder;Lorg/apache/commons/codec/digest/Crc16$1;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/digest/Crc16;-><init>(Lorg/apache/commons/codec/digest/Crc16$Builder;)V

    return-void
.end method

.method public static arc()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 291
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->ARC:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public static builder()Lorg/apache/commons/codec/digest/Crc16$Builder;
    .locals 1

    .line 304
    new-instance v0, Lorg/apache/commons/codec/digest/Crc16$Builder;

    invoke-direct {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;-><init>()V

    return-object v0
.end method

.method public static ccitt()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 329
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->CCITT:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public static dnp()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 343
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const v1, 0xffff

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setXorOut(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->DNP:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public static getArcTable()[I
    .locals 1

    .line 352
    sget-object v0, Lorg/apache/commons/codec/digest/Crc16;->ARC:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public static getCcittTable()[I
    .locals 1

    .line 361
    sget-object v0, Lorg/apache/commons/codec/digest/Crc16;->CCITT:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public static getDnpTable()[I
    .locals 1

    .line 370
    sget-object v0, Lorg/apache/commons/codec/digest/Crc16;->DNP:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public static getIbmSdlcTable()[I
    .locals 1

    .line 379
    sget-object v0, Lorg/apache/commons/codec/digest/Crc16;->IBM_SDLC:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public static getMaximTable()[I
    .locals 1

    .line 388
    sget-object v0, Lorg/apache/commons/codec/digest/Crc16;->MAXIM:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public static getMcrf4xxTable()[I
    .locals 1

    .line 397
    sget-object v0, Lorg/apache/commons/codec/digest/Crc16;->MCRF4XX:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public static getModbusTable()[I
    .locals 1

    .line 406
    sget-object v0, Lorg/apache/commons/codec/digest/Crc16;->MODBUS:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public static getNrsc5Table()[I
    .locals 1

    .line 415
    sget-object v0, Lorg/apache/commons/codec/digest/Crc16;->NRSC5:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public static ibmSdlc()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 440
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const v1, 0xffff

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setXorOut(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->IBM_SDLC:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public static maxim()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 463
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const v1, 0xffff

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setXorOut(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->MAXIM:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public static mcrf4xx()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 477
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const v1, 0xffff

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->MCRF4XX:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public static modbus()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 501
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const v1, 0xffff

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->MODBUS:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public static nrsc5()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 515
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const v1, 0xffff

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->NRSC5:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public static usb()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 529
    invoke-static {}, Lorg/apache/commons/codec/digest/Crc16;->builder()Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    const v1, 0xffff

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->setXorOut(I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/codec/digest/Crc16;->USB:[I

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getValue()J
    .locals 2

    .line 552
    iget v0, p0, Lorg/apache/commons/codec/digest/Crc16;->crc:I

    iget v1, p0, Lorg/apache/commons/codec/digest/Crc16;->xorOut:I

    xor-int/2addr v0, v1

    int-to-long v0, v0

    return-wide v0
.end method

.method public reset()V
    .locals 1

    .line 557
    iget v0, p0, Lorg/apache/commons/codec/digest/Crc16;->init:I

    iput v0, p0, Lorg/apache/commons/codec/digest/Crc16;->crc:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 562
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lorg/apache/commons/codec/digest/Crc16;->init:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lorg/apache/commons/codec/digest/Crc16;->crc:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lorg/apache/commons/codec/digest/Crc16;->xorOut:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0}, Lorg/apache/commons/codec/digest/Crc16;->getValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s [init=0x%04X, crc=0x%04X, xorOut=0x%04X, crc^xorOut=0x%04X]"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public update(I)V
    .locals 3

    .line 575
    iget v0, p0, Lorg/apache/commons/codec/digest/Crc16;->crc:I

    ushr-int/lit8 v1, v0, 0x8

    iget-object v2, p0, Lorg/apache/commons/codec/digest/Crc16;->table:[I

    xor-int/2addr p1, v0

    and-int/lit16 p1, p1, 0xff

    aget p1, v2, p1

    xor-int/2addr p1, v1

    iput p1, p0, Lorg/apache/commons/codec/digest/Crc16;->crc:I

    return-void
.end method

.method public update([BII)V
    .locals 1

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    .line 569
    aget-byte v0, p1, p2

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/digest/Crc16;->update(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
