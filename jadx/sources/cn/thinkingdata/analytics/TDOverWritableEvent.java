package cn.thinkingdata.analytics;

import cn.thinkingdata.analytics.utils.j;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class TDOverWritableEvent extends d {
    private final String mEventId;

    public TDOverWritableEvent(String str, JSONObject jSONObject, String str2) {
        super(str, jSONObject);
        this.mEventId = str2;
    }

    @Override // cn.thinkingdata.analytics.ThinkingAnalyticsEvent
    j getDataType() {
        return j.TRACK_OVERWRITE;
    }

    @Override // cn.thinkingdata.analytics.ThinkingAnalyticsEvent
    String getExtraField() {
        return "#event_id";
    }

    @Override // cn.thinkingdata.analytics.ThinkingAnalyticsEvent
    String getExtraValue() {
        return this.mEventId;
    }
}
