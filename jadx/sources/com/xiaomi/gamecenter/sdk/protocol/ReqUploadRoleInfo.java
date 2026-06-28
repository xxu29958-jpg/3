package com.xiaomi.gamecenter.sdk.protocol;

import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.account.MilinkAccountProps;
import com.xiaomi.gamecenter.sdk.entry.MiAccountInfo;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.entry.MiRoleInfo;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.milink.MilinkAccount;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import com.xiaomi.onetrack.c.y;
import java.net.URLEncoder;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ReqUploadRoleInfo {
    private static final String a = Logger.DEF_TAG + ".ReqUploadRoleInfo";
    private static final String b = "QiRxs2qwZKIgDabk";
    public static ChangeQuickRedirect changeQuickRedirect;
    private final String c = "UTF-8";
    private byte[] d;

    public ReqUploadRoleInfo(MiRoleInfo miRoleInfo, MiAppEntry miAppEntry) {
        String fuid;
        String uid;
        MilinkAccount milinkAccountA;
        this.d = null;
        ServiceToken serviceTokenA = ServiceToken.a(MiCommplatform.appInfo.getAppId());
        if (serviceTokenA != null) {
            fuid = serviceTokenA.d();
            uid = String.valueOf(serviceTokenA.h());
        } else {
            MiAccountInfo account = MiCommplatform.getInstance().getMiAppInfo().getAccount();
            fuid = ReporterUtils.getFuid();
            uid = account.getUid();
        }
        String appId = miAppEntry != null ? miAppEntry.getAppId() : null;
        MilinkAccountProps milinkAccountPropsK = b.b().k();
        String strC = milinkAccountPropsK != null ? milinkAccountPropsK.c() : null;
        if (TextUtils.isEmpty(strC) && (milinkAccountA = MilinkAccount.a(appId)) != null) {
            strC = milinkAccountA.d();
        }
        String str = a;
        Logger.d(str, "ReqUploadRoleInfo_init_uid:" + fuid);
        Logger.d(str, "ReqUploadRoleInfo_init_openId:" + uid);
        if (miRoleInfo != null) {
            try {
                JSONObject json = miRoleInfo.toJson();
                json.put(OneTrackParams.CommonParams.FUID, fuid);
                json.put("openId", uid);
                json.put(y.b, appId);
                json.put("sdkVersion", BuildConfig.m);
                json.put(OneTrackParams.CommonParams.UA, Client.g);
                json.put("oaid", Client.getOAID());
                json.put("reportTime", System.currentTimeMillis());
                json.put("gameVersion", Client.o);
                json.put("source", BuildConfig.j);
                json.put("token", strC);
                Logger.d(str, "ReqUploadRoleInfo_request_params_before:" + json);
                String str2 = "p=" + URLEncoder.encode(com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(json.toString(), b.getBytes())), "UTF-8");
                Logger.d(str, "ReqUploadRoleInfo_request_params_encode_after:" + str2);
                this.d = str2.getBytes("UTF-8");
            } catch (Exception e) {
                Logger.d(a, "ReqUploadRoleInfo_init_error:" + Logger.getStackTraceString(e));
            }
        }
    }

    public JSONObject a() {
        String str;
        StringBuilder sb;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1054, new Class[0], JSONObject.class);
        if (patchProxyResultProxy.isSupported) {
            return (JSONObject) patchProxyResultProxy.result;
        }
        try {
            QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(Constants.e(), QHttpRequest.RequestMethod.POST, this.d, null, true), false);
            Logger.d(a, "ReqUploadRoleInfo_uploadRole_response:" + qHttpResponseA);
            if (qHttpResponseA != null && qHttpResponseA.a() != null) {
                try {
                    return new JSONObject(new String(qHttpResponseA.a()));
                } catch (JSONException e) {
                    e = e;
                    str = a;
                    sb = new StringBuilder("ReqUploadRoleInfo_uploadRole_error1:");
                    sb.append(Logger.getStackTraceString(e));
                    Logger.d(str, sb.toString());
                    return null;
                }
            }
        } catch (Exception e2) {
            e = e2;
            str = a;
            sb = new StringBuilder("ReqUploadRoleInfo_uploadRole_error:");
        }
        return null;
    }
}
