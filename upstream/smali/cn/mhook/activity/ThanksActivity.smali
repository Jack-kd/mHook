.class public Lcn/mhook/activity/ThanksActivity;
.super Landroid/app/Activity;
.source "ThanksActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static buildThanks()Ljava/lang/String;
    .locals 1

    .line 32
    const-string/jumbo v0, "\u672c\u5e94\u7528\u57fa\u4e8e\u4ee5\u4e0b\u5f00\u6e90\u9879\u76ee\u6784\u5efa\uff0c\u611f\u8c22\u6240\u6709\u5f00\u6e90\u4f5c\u8005\u7684\u8d21\u732e\uff1a\n\n\u3010\u6838\u5fc3\u6846\u67b6\u3011\nBlackBox \u865a\u62df\u6c99\u7bb1\u5f15\u64ce\uff08top.niunaijun / BlackBoxReborn\uff09\nVirtualApp\uff08Lody\uff09\u865a\u62df\u5bb9\u5668\u5960\u57fa\nXposed API\uff08rovo89\uff09\nhiddenApiBypass\uff08LSPosed\uff09\nFreeReflection\uff08tiann\uff09\n\n\u3010\u8fc7\u7b7e / \u52a0\u56fa\u5904\u7406\u3011\nSRPatch-X \u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u5f15\u64ce\nNPatch\uff087723mod\uff0c\u57fa\u4e8e LSPatch\uff09\nZenPatch \u539f\u751f IO \u91cd\u5b9a\u5411\u601d\u8def\nSolab DPatch\uff08pandora AppFactory\uff09\nApkDataMultiplexing\uff08L-JINBIN\uff09\u8fc7\u7b7e\u5305\u6570\u636e\u590d\u7528\nApkCheckPack \u52a0\u56fa\u7279\u5f81\u5e93\n\n\u3010\u8131\u58f3 / \u52a8\u6001\u5206\u6790\u53c2\u8003\u3011\nBlackDex\uff08CodingGay\uff09\nYoupk\uff08ROM \u7ea7\u8131\u58f3 + dexfixer\uff09\nFART\uff08hanbinglengyue\uff09\nfrida\uff08oleavr\uff09\nunicorn / unidbg\uff08\u6a21\u62df\u6267\u884c\uff09\n\n\u3010Native / Hook\u3011\nDobby inline Hook\uff08jmpews\uff09\nshadow3aaa/dobby-api\n\n\u3010Dex / \u6587\u4ef6\u5904\u7406\u3011\ndexlib2 / smali / baksmali\uff08JesusFreke\uff09\napk-parser\uff08hsiafan\uff09\nzip4j\uff08srikanth-lingala\uff09\nGuava\uff08Google\uff09\nApache Commons\uff08Codec / Collections / IO\uff09\nantlr-runtime\u3001slf4j\u3001XZ Utils\n\n\u3010UI / \u57fa\u7840\u5e93\u3011\nQMUI\uff08Tencent\uff09\nRxTool\uff08tamsiree\uff09\nBaseRecyclerViewAdapterHelper\uff08CymChad\uff09\nFloatingSearchView\uff08arimorty\uff09\nBoomMenu\uff08nightonke\uff09\nMaterialEditText\uff08rengwuxian\uff09\nMaterial Intro Screen\uff08dreierf\uff09\nXPopup\uff08li-xiaojun\uff09\nEasyFloat\uff08princekin-f\uff09\nAndroidDonate\uff08didikee\uff09\nEventBus\uff08greenrobot\uff09\nfastjson\uff08alibaba\uff09\nRxShell\uff08darken\uff09\nBugly\uff08Tencent\uff09\nAndroidX \u7cfb\u5217\u7ec4\u4ef6\uff08Google\uff09\nKotlin\uff08JetBrains\uff09\n\n\u3010\u77e5\u8bc6\u4e0e\u6587\u6863\u3011\n\u7384\u661f\u9006\u6838\uff08XuanXing/NieHe\uff09\u9006\u5411\u6280\u80fd\u6587\u6863\uff08AGPL-3.0\uff09\n\n\u4ee5\u4e0a\u9879\u76ee\u7684\u8be6\u7ec6\u8bb8\u53ef\u89c1\u5404\u81ea\u5f00\u6e90\u4ed3\u5e93\u3002"

    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 17
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 18
    sget p1, Lcn/mhook/mhook/R$layout;->activity_text_page:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ThanksActivity;->setContentView(I)V

    .line 20
    sget p1, Lcn/mhook/mhook/R$id;->page_title:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ThanksActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const-string/jumbo v0, "\u611f\u8c22\u5f00\u6e90\u9879\u76ee"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    sget p1, Lcn/mhook/mhook/R$id;->page_content:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ThanksActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-static {}, Lcn/mhook/activity/ThanksActivity;->buildThanks()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 23
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ThanksActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ThanksActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ThanksActivity$1;-><init>(Lcn/mhook/activity/ThanksActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
