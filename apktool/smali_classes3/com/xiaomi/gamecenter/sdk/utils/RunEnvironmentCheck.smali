.class public Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;
.super Ljava/lang/Object;


# static fields
.field public static a:Z = true

.field public static final b:[Ljava/lang/String;

.field public static final c:[Ljava/lang/String;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field public static final d:[Ljava/lang/String;

.field public static final e:[Ljava/lang/String;

.field public static final f:[Ljava/lang/String;

.field public static final g:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 45

    const-string v0, "com.xiaomi.sdk.permission.PAYMENT"

    const-string v1, "android.permission.INTERNET"

    const-string v2, "android.permission.ACCESS_NETWORK_STATE"

    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->b:[Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->c:[Ljava/lang/String;

    const-string v7, "com.xiaomi.gamecenter.sdk.ui.MiPayAntiActivity"

    const-string v8, "com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity"

    const-string v1, "com.xiaomi.gamecenter.sdk.ui.MiActivity"

    const-string v2, "com.xiaomi.gamecenter.sdk.ui.PayListActivity"

    const-string v3, "com.xiaomi.gamecenter.sdk.hy.dj.HyDjActivity"

    const-string v4, "com.xiaomi.gamecenter.sdk.ui.notice.NoticeActivity"

    const-string v5, "com.xiaomi.gamecenter.sdk.ui.fault.ViewFaultNoticeActivity"

    const-string v6, "com.xiaomi.gamecenter.sdk.anti.ui.MiAntiAlertActivity"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->d:[Ljava/lang/String;

    const-string v43, "mio_wechat_disable"

    const-string v44, "mio_weibo_disable"

    const-string v1, "mio_selector_dialog_cancel_blue"

    const-string v2, "mio_selector_dialog_cancel_white"

    const-string v3, "mio_selector_login_item"

    const-string v4, "mio_selector_mipayment_item"

    const-string v5, "mio_shape_alert_background"

    const-string v6, "mio_shape_auto_login_dialog_bg"

    const-string v7, "mio_shape_auto_login_dialog_change_button"

    const-string v8, "mio_shape_dialog_cancel_blue_nor"

    const-string v9, "mio_shape_dialog_cancel_blue_press"

    const-string v10, "mio_shape_dialog_cancel_white_nor"

    const-string v11, "mio_shape_dialog_cancel_white_press"

    const-string v12, "mio_shape_last_login_tip"

    const-string v13, "mio_shape_login_normal"

    const-string v14, "mio_shape_login_press"

    const-string v15, "mio_shape_simple_dialog_left_btn"

    const-string v16, "mio_shape_simple_dialog_right_btn"

    const-string v17, "mio_auto_login_icon"

    const-string v18, "mio_close_button"

    const-string v19, "mio_close"

    const-string v20, "mio_connect_failure"

    const-string v21, "mio_icon_login_wait"

    const-string v22, "mio_img_title"

    const-string v23, "mio_install"

    const-string v24, "mio_list_item_single_bg_60_n"

    const-string v25, "mio_list_item_single_bg_60_p"

    const-string v26, "mio_login_failure"

    const-string v27, "mio_login_msg_back"

    const-string v28, "mio_login_third_account_mi"

    const-string v29, "mio_login_third_account_mi_pure"

    const-string v30, "mio_login_third_account_qq"

    const-string v31, "mio_login_third_account_qq_pure"

    const-string v32, "mio_login_third_account_wb"

    const-string v33, "mio_login_third_account_wechat_disable"

    const-string v34, "mio_login_third_account_wechat"

    const-string v35, "mio_login_third_account_weibo_disable"

    const-string v36, "mio_login_third_account_weibo"

    const-string v37, "mio_login_third_account_wx"

    const-string v38, "mio_login_wait_default_icon"

    const-string v39, "mio_mipay_payment_alipay"

    const-string v40, "mio_mipay_payment_arrow"

    const-string v41, "mio_mipay_payment_wx"

    const-string v42, "mio_time_out"

    filled-new-array/range {v1 .. v44}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->e:[Ljava/lang/String;

    const-string v5, "ll_container"

    const-string v6, "lv_pay"

    const-string v1, "iv_logo"

    const-string v2, "tv_name"

    const-string v3, "tv_purchase_name"

    const-string v4, "tv_price"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->f:[Ljava/lang/String;

    const-string v15, "mio_float_window_close"

    const-string v16, "mio_float_window_hide"

    const-string v1, "mio_item_pay"

    const-string v2, "mio_auto_login"

    const-string v3, "mio_dialog_cancel_login"

    const-string v4, "mio_dialog_login_error"

    const-string v5, "mio_dialog_login_failure"

    const-string v6, "mio_dialog_login_time_out"

    const-string v7, "mio_login"

    const-string v8, "mio_activity_paylist"

    const-string v9, "mio_notice_image_dialog"

    const-string v10, "mio_notice_text_dialog"

    const-string v11, "mio_layout_float_view"

    const-string v12, "mio_mifloat_menu_layout"

    const-string v13, "mio_mifloat_meun_icon_item"

    const-string v14, "mio_float_new_msg_layout"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->g:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    aput-object p1, v1, p0

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, p0

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x7af

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p0

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "no "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x7ad

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->a:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->b:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/CheckApkElementUtil;->a(Landroid/content/Context;[Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->c:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/CheckApkElementUtil;->a(Landroid/content/Context;[Ljava/lang/String;)V

    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->d:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/CheckApkElementUtil;->b(Landroid/content/Context;[Ljava/lang/String;)V

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/utils/CheckApkElementUtil;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x7ae

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->e:[Ljava/lang/String;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->f:[Ljava/lang/String;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/utils/RunEnvironmentCheck;->g:[Ljava/lang/String;

    invoke-static {p0, v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/utils/CheckApkElementUtil;->a(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method
