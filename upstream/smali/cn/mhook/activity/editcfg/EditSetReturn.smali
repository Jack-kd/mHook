.class public Lcn/mhook/activity/editcfg/EditSetReturn;
.super Landroid/app/Activity;
.source "EditSetReturn.java"


# instance fields
.field className:Landroid/widget/EditText;

.field classNames:Ljava/lang/String;

.field hookJson:Lcom/alibaba/fastjson/JSONObject;

.field methodName:Landroid/widget/EditText;

.field methodNames:Ljava/lang/String;

.field paramsName:Landroid/widget/EditText;

.field paramsNames:Ljava/lang/String;

.field returnData:Landroid/widget/EditText;

.field returnDatas:Ljava/lang/String;

.field returnType:Landroid/widget/EditText;

.field returnTypes:Ljava/lang/String;

.field save:Landroid/view/View;

.field success:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$mputData(Lcn/mhook/activity/editcfg/EditSetReturn;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditSetReturn;->putData()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveData(Lcn/mhook/activity/editcfg/EditSetReturn;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditSetReturn;->saveData()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private classNameToClass(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 186
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 187
    const-string v0, "L"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 188
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 190
    :cond_0
    const-string v0, "/"

    const-string v1, "."

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 191
    const-string v0, ";"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private goneFun(Ljava/lang/String;)V
    .locals 5

    .line 142
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 143
    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 146
    :cond_0
    const-string v0, ".*\\(.*\\).*"

    invoke-static {v0, p1}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 150
    const-string v0, "(.*?)\\("

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 152
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 153
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, ""

    if-eqz v1, :cond_1

    .line 154
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v3

    .line 160
    :goto_0
    const-string v1, "\\((.*?)\\)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 162
    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 163
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 164
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v3

    .line 170
    :goto_1
    const-string v4, "\\)(.*);"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    .line 172
    invoke-virtual {v4, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 173
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 174
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    .line 178
    :cond_3
    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodNames:Ljava/lang/String;

    .line 179
    iput-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsNames:Ljava/lang/String;

    .line 180
    iput-object v3, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnTypes:Ljava/lang/String;

    :cond_4
    return-void
.end method

.method private initView()V
    .locals 3

    .line 47
    sget v0, Lcn/mhook/mhook/R$id;->success:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/editcfg/EditSetReturn;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->success:Landroid/view/View;

    .line 48
    sget v0, Lcn/mhook/mhook/R$id;->save:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/editcfg/EditSetReturn;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->save:Landroid/view/View;

    .line 49
    new-instance v0, Lcn/mhook/activity/editcfg/EditSetReturn$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/editcfg/EditSetReturn$2;-><init>(Lcn/mhook/activity/editcfg/EditSetReturn;)V

    .line 57
    sget v1, Lcn/mhook/mhook/R$id;->className:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/editcfg/EditSetReturn;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->className:Landroid/widget/EditText;

    .line 58
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 59
    sget v1, Lcn/mhook/mhook/R$id;->methodName:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/editcfg/EditSetReturn;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodName:Landroid/widget/EditText;

    .line 60
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 61
    sget v1, Lcn/mhook/mhook/R$id;->paramsName:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/editcfg/EditSetReturn;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsName:Landroid/widget/EditText;

    .line 62
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 63
    sget v1, Lcn/mhook/mhook/R$id;->returnType:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/editcfg/EditSetReturn;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnType:Landroid/widget/EditText;

    .line 64
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 65
    sget v1, Lcn/mhook/mhook/R$id;->returnData:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/editcfg/EditSetReturn;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnData:Landroid/widget/EditText;

    .line 66
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 68
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_1

    .line 69
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->className:Landroid/widget/EditText;

    const-string v2, "className"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 70
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodName:Landroid/widget/EditText;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "methodName"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsName:Landroid/widget/EditText;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "paramsName"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnType:Landroid/widget/EditText;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "returnType"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 73
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnData:Landroid/widget/EditText;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "returnData"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 76
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->success:Landroid/view/View;

    new-instance v1, Lcn/mhook/activity/editcfg/EditSetReturn$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/editcfg/EditSetReturn$3;-><init>(Lcn/mhook/activity/editcfg/EditSetReturn;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->save:Landroid/view/View;

    new-instance v1, Lcn/mhook/activity/editcfg/EditSetReturn$4;

    invoke-direct {v1, p0}, Lcn/mhook/activity/editcfg/EditSetReturn$4;-><init>(Lcn/mhook/activity/editcfg/EditSetReturn;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private parmsToArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;
    .locals 7

    .line 196
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 198
    :try_start_0
    invoke-static {p1}, Lcom/alibaba/fastjson/JSONArray;->parseArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 201
    :catchall_0
    const-string v1, "["

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "]"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 204
    :cond_0
    const-string v1, "("

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 205
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 207
    :cond_1
    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 208
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_2
    move v1, v3

    .line 210
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_4

    add-int/lit8 v4, v1, 0x1

    .line 211
    invoke-virtual {p1, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 212
    const-string v5, "L"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, ";"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 213
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 214
    invoke-virtual {v4, v6, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    .line 215
    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 216
    invoke-direct {p0, v4}, Lcn/mhook/activity/editcfg/EditSetReturn;->classNameToClass(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 217
    invoke-virtual {v0, v5}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 218
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v1, v4

    goto :goto_1

    .line 220
    :cond_3
    invoke-virtual {v0, v4}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/2addr v1, v2

    goto :goto_0

    :cond_4
    :goto_2
    return-object v0
.end method

.method private putData()V
    .locals 2

    .line 112
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->className:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->classNames:Ljava/lang/String;

    .line 113
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodName:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodNames:Ljava/lang/String;

    .line 114
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsName:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsNames:Ljava/lang/String;

    .line 115
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnType:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnTypes:Ljava/lang/String;

    .line 116
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnData:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnDatas:Ljava/lang/String;

    .line 117
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->classNames:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodNames:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnTypes:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnDatas:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 118
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodNames:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsNames:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnTypes:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 119
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodNames:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcn/mhook/activity/editcfg/EditSetReturn;->goneFun(Ljava/lang/String;)V

    .line 125
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsNames:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 126
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsNames:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcn/mhook/activity/editcfg/EditSetReturn;->parmsToArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    .line 127
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsName:Landroid/widget/EditText;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 129
    :cond_2
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->className:Landroid/widget/EditText;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->classNames:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcn/mhook/activity/editcfg/EditSetReturn;->classNameToClass(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 130
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodName:Landroid/widget/EditText;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodNames:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 131
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnType:Landroid/widget/EditText;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnTypes:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 132
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnDatas:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 133
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->save:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 135
    :cond_3
    const-string/jumbo v0, "\u683c\u5f0f\u5316\u6210\u529f"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 121
    :cond_4
    const-string/jumbo v0, "\u586b\u5199\u4e0d\u5b8c\u6574"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private saveData()V
    .locals 4

    .line 91
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->className:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->classNames:Ljava/lang/String;

    .line 92
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodName:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodNames:Ljava/lang/String;

    .line 93
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsName:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsNames:Ljava/lang/String;

    .line 94
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnType:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnTypes:Ljava/lang/String;

    .line 95
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnData:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnDatas:Ljava/lang/String;

    .line 96
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "className"

    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->classNames:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "methodName"

    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->methodNames:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->paramsNames:Ljava/lang/String;

    invoke-static {v1}, Lcom/alibaba/fastjson/JSONArray;->parseArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    const-string v2, "paramsName"

    invoke-virtual {v0, v2, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "returnType"

    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnTypes:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "returnData"

    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->returnDatas:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "hookType"

    const-string/jumbo v2, "setRet"

    invoke-virtual {v0, v1, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 104
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 105
    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v2}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "data"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/4 v1, 0x2

    .line 107
    invoke-virtual {p0, v1, v0}, Lcn/mhook/activity/editcfg/EditSetReturn;->setResult(ILandroid/content/Intent;)V

    .line 108
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditSetReturn;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 28
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 29
    sget p1, Lcn/mhook/mhook/R$layout;->activity_edit_set_return:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/editcfg/EditSetReturn;->setContentView(I)V

    .line 30
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/editcfg/EditSetReturn;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/editcfg/EditSetReturn$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/editcfg/EditSetReturn$1;-><init>(Lcn/mhook/activity/editcfg/EditSetReturn;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 36
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditSetReturn;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 37
    const-string v0, "data"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 38
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    .line 40
    :cond_0
    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditSetReturn;->initView()V

    .line 41
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    if-nez p1, :cond_1

    .line 42
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn;->hookJson:Lcom/alibaba/fastjson/JSONObject;

    :cond_1
    return-void
.end method
