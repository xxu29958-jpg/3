package com.xinyue.sdk.quick;

import android.util.Log;
import com.bantuxiaomi.Payment;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;
import com.bantuxiaomi.notifier.PayNotifier;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class XinyuePayV2 {
    public static final String CHANNEL_GOOGLE = "CHANNEL_GOOGLE";
    public static final String CHANNEL_HUAWEI = "CHANNEL_HUAWEI";
    public static final String CHANNEL_QUICK = "CHANNEL_QUICK";
    public static final String CHANNEL_XINYUE = "CHANNEL_XINYUE";
    public static final String TAG = "[xinyue]";
    public static final int XinyuePayStatusChannelError = -1;
    public static final int XinyuePayStatusError = 1;
    public static final int XinyuePayStatusJsonError = 6;
    public static final int XinyuePayStatusListIsEmpty = 8;
    public static final int XinyuePayStatusServerError = 7;
    public static final int XinyuePayStatusSuccess = 0;
    private static XinyuePayV2Listener mPayCallback;
    private static List<XinyuePayV2Product> mProductList;

    public static void Buy(final XinyuePayV2BuyParam xinyuePayV2BuyParam) {
        final XinyuePayV2BuyResult xinyuePayV2BuyResult = new XinyuePayV2BuyResult();
        if (productInCache(xinyuePayV2BuyParam)) {
            XinyueSDK.sdkPay(xinyuePayV2BuyParam, new XinyueHttpListener() { // from class: com.xinyue.sdk.quick.XinyuePayV2$$ExternalSyntheticLambda0
                @Override // com.xinyue.sdk.quick.XinyueHttpListener
                public final void OnResponse(XinyueResponse xinyueResponse) {
                    XinyuePayV2.lambda$Buy$3(xinyuePayV2BuyResult, xinyuePayV2BuyParam, xinyueResponse);
                }
            });
            return;
        }
        xinyuePayV2BuyResult.code = 1;
        xinyuePayV2BuyResult.message = "商品不存在,请尝试重新获取商品列表";
        xinyuePayV2BuyResult.ext = xinyuePayV2BuyParam.ext;
        mPayCallback.BuyProductCallback(xinyuePayV2BuyResult);
    }

    public static void GetProductList() {
        XinyueSDK.getProductList(new XinyueHttpListener() { // from class: com.xinyue.sdk.quick.XinyuePayV2$$ExternalSyntheticLambda3
            @Override // com.xinyue.sdk.quick.XinyueHttpListener
            public final void OnResponse(XinyueResponse xinyueResponse) {
                XinyuePayV2.lambda$GetProductList$1(xinyueResponse);
            }
        });
    }

    public static void Init(XinyuePayV2Listener xinyuePayV2Listener) {
        if (xinyuePayV2Listener == null) {
            Log.e(TAG, "未设置支付回调。");
            return;
        }
        mPayCallback = xinyuePayV2Listener;
        mProductList = new ArrayList();
        Platform.getInstance().setPayNotifier(new PayNotifier() { // from class: com.xinyue.sdk.quick.XinyuePayV2.1
            @Override // com.bantuxiaomi.notifier.PayNotifier
            public void onCancel(String str) {
                Log.d(XinyuePayV2.TAG, "Quick 支付取消, cpOrderID = " + str);
                List<XinyuePaySQLParam> listQueryParam = XinyuePaySQLTools.getInstance(XinyueUser.getContext()).queryParam(str);
                XinyuePaySQLParam xinyuePaySQLParam = new XinyuePaySQLParam();
                if (listQueryParam.size() == 1) {
                    xinyuePaySQLParam = listQueryParam.get(0);
                }
                XinyuePayV2BuyResult xinyuePayV2BuyResult = new XinyuePayV2BuyResult();
                xinyuePayV2BuyResult.code = 1;
                xinyuePayV2BuyResult.message = "支付取消";
                xinyuePayV2BuyResult.orderId = str;
                xinyuePayV2BuyResult.ext = xinyuePaySQLParam.ext;
                XinyuePayV2.mPayCallback.BuyProductCallback(xinyuePayV2BuyResult);
            }

            @Override // com.bantuxiaomi.notifier.PayNotifier
            public void onFailed(String str, String str2, String str3) {
                Log.d(XinyuePayV2.TAG, "Quick 支付失败回调, cpOrderID = " + str);
                Log.d(XinyuePayV2.TAG, "Quick 支付失败回调, message = " + str2);
                Log.d(XinyuePayV2.TAG, "Quick 支付失败回调, trace = " + str3);
                List<XinyuePaySQLParam> listQueryParam = XinyuePaySQLTools.getInstance(XinyueUser.getContext()).queryParam(str);
                XinyuePaySQLParam xinyuePaySQLParam = new XinyuePaySQLParam();
                if (listQueryParam.size() == 1) {
                    xinyuePaySQLParam = listQueryParam.get(0);
                }
                XinyuePayV2BuyResult xinyuePayV2BuyResult = new XinyuePayV2BuyResult();
                xinyuePayV2BuyResult.code = 2;
                xinyuePayV2BuyResult.message = "支付失败";
                xinyuePayV2BuyResult.orderId = str;
                xinyuePayV2BuyResult.ext = xinyuePaySQLParam.ext;
                XinyuePayV2.mPayCallback.BuyProductCallback(xinyuePayV2BuyResult);
            }

            @Override // com.bantuxiaomi.notifier.PayNotifier
            public void onSuccess(String str, String str2, String str3) {
                List<XinyuePaySQLParam> listQueryParam = XinyuePaySQLTools.getInstance(XinyueUser.getContext()).queryParam(str2);
                XinyuePaySQLParam xinyuePaySQLParam = new XinyuePaySQLParam();
                if (listQueryParam.size() == 1) {
                    xinyuePaySQLParam = listQueryParam.get(0);
                }
                XinyuePayV2BuyResult xinyuePayV2BuyResult = new XinyuePayV2BuyResult();
                xinyuePayV2BuyResult.code = 0;
                xinyuePayV2BuyResult.message = "支付成功";
                xinyuePayV2BuyResult.orderId = str2;
                xinyuePayV2BuyResult.ext = xinyuePaySQLParam.ext;
                XinyuePayV2.mPayCallback.BuyProductCallback(xinyuePayV2BuyResult);
            }
        });
        mPayCallback.InitCallback(0, "初始化成功");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void doQuickBuy(XinyuePayV2BuyParam xinyuePayV2BuyParam, XinyueResponse xinyueResponse) {
        double dDoubleValue;
        Log.d(TAG, "发起 quick 支付.");
        String string = xinyueResponse.data.get("orderId").toString();
        Object obj = xinyueResponse.data.get("price");
        if (obj instanceof Number) {
            dDoubleValue = ((Number) obj).doubleValue();
        } else if (obj instanceof String) {
            try {
                dDoubleValue = Double.parseDouble((String) obj);
            } catch (NumberFormatException unused) {
                dDoubleValue = 0.0d;
            }
        } else {
            dDoubleValue = 0.0d;
        }
        if (dDoubleValue <= 0.0d) {
            XinyuePayV2BuyResult xinyuePayV2BuyResult = new XinyuePayV2BuyResult();
            xinyuePayV2BuyResult.code = 2;
            xinyuePayV2BuyResult.message = "支付价格错误！";
            xinyuePayV2BuyResult.orderId = string;
            xinyuePayV2BuyResult.ext = "";
            mPayCallback.BuyProductCallback(xinyuePayV2BuyResult);
            return;
        }
        OrderInfo orderInfo = new OrderInfo();
        orderInfo.setCpOrderID(string);
        orderInfo.setGoodsName(xinyuePayV2BuyParam.xinyueProduct.productName);
        orderInfo.setGoodsID(xinyuePayV2BuyParam.xinyueProduct.xinyueProductId);
        orderInfo.setGoodsDesc(xinyuePayV2BuyParam.xinyueProduct.productDes);
        orderInfo.setCount(1);
        orderInfo.setAmount(dDoubleValue);
        orderInfo.setExtrasParams(string);
        XinyuePaySQLParam xinyuePaySQLParam = new XinyuePaySQLParam();
        xinyuePaySQLParam.xinyueOrderId = string;
        xinyuePaySQLParam.xinyueProductId = xinyuePayV2BuyParam.xinyueProduct.xinyueProductId;
        xinyuePaySQLParam.ext = xinyuePayV2BuyParam.ext;
        XinyuePaySQLTools.getInstance(XinyueUser.getContext()).insert(xinyuePaySQLParam);
        Payment.getInstance().pay(XinyueUser.mActivity, orderInfo, getGameRoleInfo(xinyuePayV2BuyParam));
    }

    private static GameRoleInfo getGameRoleInfo(XinyuePayV2BuyParam xinyuePayV2BuyParam) {
        GameRoleInfo gameRoleInfo = xinyuePayV2BuyParam.roleInfo;
        if (gameRoleInfo != null) {
            return gameRoleInfo;
        }
        GameRoleInfo gameRoleInfo2 = new GameRoleInfo();
        gameRoleInfo2.setServerID("1");
        gameRoleInfo2.setServerName("决战天下");
        gameRoleInfo2.setGameRoleName("石头");
        gameRoleInfo2.setGameRoleID("xinyue8895");
        gameRoleInfo2.setRoleCreateTime("1473141432");
        gameRoleInfo2.setGameUserLevel("12");
        gameRoleInfo2.setVipLevel("9");
        gameRoleInfo2.setGameBalance("5000");
        gameRoleInfo2.setPartyName("无敌联盟");
        return gameRoleInfo2;
    }

    static /* synthetic */ void lambda$Buy$3(XinyuePayV2BuyResult xinyuePayV2BuyResult, final XinyuePayV2BuyParam xinyuePayV2BuyParam, final XinyueResponse xinyueResponse) {
        int i = xinyueResponse.code;
        if (i == 0) {
            XinyueUser.mActivity.runOnUiThread(new Runnable() { // from class: com.xinyue.sdk.quick.XinyuePayV2$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    XinyuePayV2.doQuickBuy(xinyuePayV2BuyParam, xinyueResponse);
                }
            });
            return;
        }
        xinyuePayV2BuyResult.code = i;
        xinyuePayV2BuyResult.message = xinyueResponse.message;
        xinyuePayV2BuyResult.ext = xinyuePayV2BuyParam.ext;
        mPayCallback.BuyProductCallback(xinyuePayV2BuyResult);
        Log.d(TAG, "Buy: " + xinyueResponse.data);
    }

    static /* synthetic */ void lambda$GetProductList$1(final XinyueResponse xinyueResponse) {
        if (xinyueResponse.code == 0) {
            mProductList.clear();
            try {
                JSONArray jSONArray = (JSONArray) xinyueResponse.data.get("list");
                jSONArray.length();
                for (int i = 0; i < jSONArray.length(); i++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i);
                    XinyuePayV2Product xinyuePayV2Product = new XinyuePayV2Product();
                    xinyuePayV2Product.setInfoWithJsonString(jSONObject.toString());
                    mProductList.add(xinyuePayV2Product);
                }
            } catch (JSONException e) {
                xinyueResponse.code = 1;
                xinyueResponse.message = e.getMessage();
            }
        } else {
            Log.e(TAG, a.a("GetProductList Error ").append(xinyueResponse.toString()).toString());
        }
        XinyueUser.mActivity.runOnUiThread(new Runnable() { // from class: com.xinyue.sdk.quick.XinyuePayV2$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                XinyueResponse xinyueResponse2 = xinyueResponse;
                XinyuePayV2.mPayCallback.GetProductListCallback(xinyueResponse2.code, xinyueResponse2.message, XinyuePayV2.mProductList);
            }
        });
    }

    private static boolean productInCache(XinyuePayV2BuyParam xinyuePayV2BuyParam) {
        Iterator<XinyuePayV2Product> it = mProductList.iterator();
        while (it.hasNext()) {
            if (it.next().xinyueProductId == xinyuePayV2BuyParam.xinyueProduct.xinyueProductId) {
                return true;
            }
        }
        return false;
    }
}
