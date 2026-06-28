package com.xiaomi.gamecenter.sdk.ui.mifloat.message;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.onetrack.a.a;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MiMsgEntity {
    public static ChangeQuickRedirect changeQuickRedirect;
    private boolean giftPackPoint;
    private boolean giftPoint;
    private MarqueeMsg marqueeMsg;
    private boolean messagePoint;
    private boolean mifloatPoint;

    public static class MarqueeMsg {
        public static ChangeQuickRedirect changeQuickRedirect;
        private String color;
        private boolean hideIcon;
        private String icon;
        private String id;
        private String notice;
        private int time;
        private String url;

        public String getColor() {
            return this.color;
        }

        public String getIcon() {
            return this.icon;
        }

        public String getId() {
            return this.id;
        }

        public String getNotice() {
            return this.notice;
        }

        public int getTime() {
            return this.time;
        }

        public String getUrl() {
            return this.url;
        }

        public boolean isHideIcon() {
            return this.hideIcon;
        }

        public void setColor(String str) {
            this.color = str;
        }

        public void setHideIcon(boolean z) {
            this.hideIcon = z;
        }

        public void setIcon(String str) {
            this.icon = str;
        }

        public void setId(String str) {
            this.id = str;
        }

        public void setNotice(String str) {
            this.notice = str;
        }

        public void setTime(int i) {
            this.time = i;
        }

        public void setUrl(String str) {
            this.url = str;
        }

        public String toString() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1555, new Class[0], String.class);
            if (patchProxyResultProxy.isSupported) {
                return (String) patchProxyResultProxy.result;
            }
            return "MarqueeMsg{color='" + this.color + "', icon='" + this.icon + "', id='" + this.id + "', notice='" + this.notice + "', time=" + this.time + ", url='" + this.url + "', hideIcon=" + this.hideIcon + '}';
        }
    }

    public MarqueeMsg getMarqueeMsg() {
        return this.marqueeMsg;
    }

    public boolean isGiftPackPoint() {
        return this.giftPackPoint;
    }

    public boolean isGiftPoint() {
        return this.giftPoint;
    }

    public boolean isMessagePoint() {
        return this.messagePoint;
    }

    public boolean isMifloatPoint() {
        return this.mifloatPoint;
    }

    public void parseJson(String str) throws JSONException {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1554, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        JSONObject jSONObject = new JSONObject(str);
        this.mifloatPoint = jSONObject.optBoolean("mifloatPoint");
        this.giftPoint = jSONObject.optBoolean("giftPoint");
        this.giftPackPoint = jSONObject.optBoolean("giftPackPoint");
        this.messagePoint = jSONObject.optBoolean("messagePoint");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("marqueeMsg");
        if (jSONObjectOptJSONObject != null) {
            MarqueeMsg marqueeMsg = new MarqueeMsg();
            this.marqueeMsg = marqueeMsg;
            marqueeMsg.setColor(jSONObjectOptJSONObject.optString("color"));
            this.marqueeMsg.setIcon(jSONObjectOptJSONObject.optString("icon"));
            this.marqueeMsg.setId(jSONObjectOptJSONObject.optString("id"));
            this.marqueeMsg.setNotice(jSONObjectOptJSONObject.optString("notice"));
            this.marqueeMsg.setTime(jSONObjectOptJSONObject.optInt("time"));
            this.marqueeMsg.setUrl(jSONObjectOptJSONObject.optString(a.C0079a.g));
            this.marqueeMsg.setHideIcon(jSONObjectOptJSONObject.optBoolean("hideIcon"));
        }
    }

    public void setGiftPackPoint(boolean z) {
        this.giftPackPoint = z;
    }

    public void setGiftPoint(boolean z) {
        this.giftPoint = z;
    }

    public void setMarqueeMsg(MarqueeMsg marqueeMsg) {
        this.marqueeMsg = marqueeMsg;
    }

    public void setMessagePoint(boolean z) {
        this.messagePoint = z;
    }

    public void setMifloatPoint(boolean z) {
        this.mifloatPoint = z;
    }

    public String toString() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1553, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return "MiMsgEntity{mifloatPoint=" + this.mifloatPoint + ", giftPoint=" + this.giftPoint + ", giftPackPoint=" + this.giftPackPoint + ", messagePoint=" + this.messagePoint + ", marqueeMsg=" + this.marqueeMsg + '}';
    }
}
