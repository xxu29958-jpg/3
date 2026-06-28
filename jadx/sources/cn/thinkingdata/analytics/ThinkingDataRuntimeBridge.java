package cn.thinkingdata.analytics;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.text.TextUtils;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Adapter;
import android.widget.AdapterView;
import android.widget.ExpandableListAdapter;
import android.widget.ExpandableListView;
import android.widget.GridView;
import android.widget.ListView;
import android.widget.Spinner;
import android.widget.TabHost;
import android.widget.TextView;
import cn.thinkingdata.analytics.ThinkingAnalyticsSDK;
import cn.thinkingdata.analytics.utils.p;
import cn.thinkingdata.core.utils.TDLog;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ThinkingDataRuntimeBridge {
    private static final String TAG = "ThinkingAnalytics.ThinkingDataRuntimeBridge";

    static class a implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ Object a;

        a(Object obj) {
            this.a = obj;
        }

        /* JADX WARN: Removed duplicated region for block: B:32:0x0090 A[Catch: JSONException -> 0x011d, TRY_ENTER, TryCatch #1 {JSONException -> 0x011d, blocks: (B:18:0x005a, B:21:0x006c, B:29:0x0089, B:32:0x0090, B:34:0x0098, B:36:0x009d, B:40:0x00bf, B:42:0x00c5, B:44:0x00d1, B:55:0x010d, B:45:0x00db, B:47:0x00e9, B:49:0x00f3, B:51:0x0101, B:56:0x0111, B:58:0x0117, B:37:0x00b4, B:39:0x00bc, B:25:0x0077, B:27:0x0081), top: B:64:0x005a }] */
        /* JADX WARN: Removed duplicated region for block: B:37:0x00b4 A[Catch: JSONException -> 0x011d, TryCatch #1 {JSONException -> 0x011d, blocks: (B:18:0x005a, B:21:0x006c, B:29:0x0089, B:32:0x0090, B:34:0x0098, B:36:0x009d, B:40:0x00bf, B:42:0x00c5, B:44:0x00d1, B:55:0x010d, B:45:0x00db, B:47:0x00e9, B:49:0x00f3, B:51:0x0101, B:56:0x0111, B:58:0x0117, B:37:0x00b4, B:39:0x00bc, B:25:0x0077, B:27:0x0081), top: B:64:0x005a }] */
        /* JADX WARN: Removed duplicated region for block: B:42:0x00c5 A[Catch: JSONException -> 0x011d, TryCatch #1 {JSONException -> 0x011d, blocks: (B:18:0x005a, B:21:0x006c, B:29:0x0089, B:32:0x0090, B:34:0x0098, B:36:0x009d, B:40:0x00bf, B:42:0x00c5, B:44:0x00d1, B:55:0x010d, B:45:0x00db, B:47:0x00e9, B:49:0x00f3, B:51:0x0101, B:56:0x0111, B:58:0x0117, B:37:0x00b4, B:39:0x00bc, B:25:0x0077, B:27:0x0081), top: B:64:0x005a }] */
        /* JADX WARN: Removed duplicated region for block: B:45:0x00db A[Catch: JSONException -> 0x011d, TryCatch #1 {JSONException -> 0x011d, blocks: (B:18:0x005a, B:21:0x006c, B:29:0x0089, B:32:0x0090, B:34:0x0098, B:36:0x009d, B:40:0x00bf, B:42:0x00c5, B:44:0x00d1, B:55:0x010d, B:45:0x00db, B:47:0x00e9, B:49:0x00f3, B:51:0x0101, B:56:0x0111, B:58:0x0117, B:37:0x00b4, B:39:0x00bc, B:25:0x0077, B:27:0x0081), top: B:64:0x005a }] */
        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void process(cn.thinkingdata.analytics.ThinkingAnalyticsSDK r9) {
            /*
                Method dump skipped, instruction units count: 293
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.ThinkingDataRuntimeBridge.a.process(cn.thinkingdata.analytics.ThinkingAnalyticsSDK):void");
        }
    }

    static class b implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ String a;
        final /* synthetic */ String b;
        final /* synthetic */ JSONObject c;

        b(String str, String str2, JSONObject jSONObject) {
            this.a = str;
            this.b = str2;
            this.c = jSONObject;
        }

        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        public void process(ThinkingAnalyticsSDK thinkingAnalyticsSDK) {
            if (thinkingAnalyticsSDK.isAutoTrackEnabled()) {
                if (TextUtils.isEmpty(this.a) || thinkingAnalyticsSDK.getToken().equals(this.a)) {
                    thinkingAnalyticsSDK.track(this.b, this.c);
                }
            }
        }
    }

    static class c implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ String a;
        final /* synthetic */ String b;
        final /* synthetic */ JSONObject c;

        c(String str, String str2, JSONObject jSONObject) {
            this.a = str;
            this.b = str2;
            this.c = jSONObject;
        }

        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        public void process(ThinkingAnalyticsSDK thinkingAnalyticsSDK) {
            if (thinkingAnalyticsSDK.isAutoTrackEnabled()) {
                if (TextUtils.isEmpty(this.a) || thinkingAnalyticsSDK.getToken().equals(this.a)) {
                    thinkingAnalyticsSDK.track(this.b, this.c);
                }
            }
        }
    }

    static class d implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ Object a;
        final /* synthetic */ View b;

        d(Object obj, View view) {
            this.a = obj;
            this.b = view;
        }

        /* JADX WARN: Removed duplicated region for block: B:231:0x0432 A[Catch: Exception -> 0x0459, TryCatch #5 {Exception -> 0x0459, blocks: (B:3:0x0016, B:6:0x001d, B:9:0x0026, B:11:0x002a, B:13:0x002e, B:15:0x003a, B:18:0x0049, B:20:0x004d, B:22:0x0059, B:25:0x0068, B:27:0x006c, B:29:0x0074, B:31:0x007b, B:33:0x0087, B:35:0x008d, B:38:0x0098, B:40:0x00a0, B:42:0x00a6, B:45:0x00b1, B:53:0x00df, B:55:0x00fa, B:58:0x0105, B:61:0x010e, B:63:0x0128, B:65:0x0130, B:67:0x0135, B:69:0x013d, B:71:0x0152, B:73:0x015a, B:85:0x0176, B:87:0x0186, B:224:0x0415, B:226:0x041b, B:228:0x0423, B:229:0x042a, B:231:0x0432, B:232:0x0435, B:234:0x044a, B:235:0x0453, B:92:0x0195, B:94:0x019b, B:96:0x01a5, B:98:0x01ad, B:102:0x01c2, B:99:0x01b4, B:101:0x01bc, B:106:0x01d4, B:127:0x024f, B:128:0x0254, B:130:0x025a, B:132:0x0262, B:134:0x026b, B:136:0x0271, B:133:0x0267, B:138:0x027a, B:140:0x027e, B:151:0x02a7, B:153:0x02ab, B:155:0x02b5, B:157:0x02b9, B:160:0x02c3, B:161:0x02c9, B:162:0x02cf, B:164:0x02d3, B:166:0x02dd, B:168:0x02e1, B:170:0x02eb, B:172:0x02ef, B:174:0x02f9, B:176:0x02fd, B:179:0x030b, B:186:0x0326, B:180:0x0310, B:182:0x0314, B:185:0x0322, B:187:0x032c, B:189:0x0330, B:191:0x033e, B:193:0x0342, B:195:0x0350, B:207:0x038f, B:209:0x0393, B:215:0x03e6, B:211:0x03b9, B:213:0x03bd, B:216:0x03ec, B:52:0x00dc, B:47:0x00c9, B:49:0x00d5), top: B:252:0x0016, inners: #3 }] */
        /* JADX WARN: Removed duplicated region for block: B:234:0x044a A[Catch: Exception -> 0x0459, TryCatch #5 {Exception -> 0x0459, blocks: (B:3:0x0016, B:6:0x001d, B:9:0x0026, B:11:0x002a, B:13:0x002e, B:15:0x003a, B:18:0x0049, B:20:0x004d, B:22:0x0059, B:25:0x0068, B:27:0x006c, B:29:0x0074, B:31:0x007b, B:33:0x0087, B:35:0x008d, B:38:0x0098, B:40:0x00a0, B:42:0x00a6, B:45:0x00b1, B:53:0x00df, B:55:0x00fa, B:58:0x0105, B:61:0x010e, B:63:0x0128, B:65:0x0130, B:67:0x0135, B:69:0x013d, B:71:0x0152, B:73:0x015a, B:85:0x0176, B:87:0x0186, B:224:0x0415, B:226:0x041b, B:228:0x0423, B:229:0x042a, B:231:0x0432, B:232:0x0435, B:234:0x044a, B:235:0x0453, B:92:0x0195, B:94:0x019b, B:96:0x01a5, B:98:0x01ad, B:102:0x01c2, B:99:0x01b4, B:101:0x01bc, B:106:0x01d4, B:127:0x024f, B:128:0x0254, B:130:0x025a, B:132:0x0262, B:134:0x026b, B:136:0x0271, B:133:0x0267, B:138:0x027a, B:140:0x027e, B:151:0x02a7, B:153:0x02ab, B:155:0x02b5, B:157:0x02b9, B:160:0x02c3, B:161:0x02c9, B:162:0x02cf, B:164:0x02d3, B:166:0x02dd, B:168:0x02e1, B:170:0x02eb, B:172:0x02ef, B:174:0x02f9, B:176:0x02fd, B:179:0x030b, B:186:0x0326, B:180:0x0310, B:182:0x0314, B:185:0x0322, B:187:0x032c, B:189:0x0330, B:191:0x033e, B:193:0x0342, B:195:0x0350, B:207:0x038f, B:209:0x0393, B:215:0x03e6, B:211:0x03b9, B:213:0x03bd, B:216:0x03ec, B:52:0x00dc, B:47:0x00c9, B:49:0x00d5), top: B:252:0x0016, inners: #3 }] */
        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void process(cn.thinkingdata.analytics.ThinkingAnalyticsSDK r19) {
            /*
                Method dump skipped, instruction units count: 1140
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.ThinkingDataRuntimeBridge.d.process(cn.thinkingdata.analytics.ThinkingAnalyticsSDK):void");
        }
    }

    static class e implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ Context a;
        final /* synthetic */ View b;
        final /* synthetic */ View c;
        final /* synthetic */ int d;
        final /* synthetic */ int e;

        e(Context context, View view, View view2, int i, int i2) {
            this.a = context;
            this.b = view;
            this.c = view2;
            this.d = i;
            this.e = i2;
        }

        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        public void process(ThinkingAnalyticsSDK thinkingAnalyticsSDK) {
            Object obj;
            String strSubstring;
            try {
            } catch (Exception e) {
                e.printStackTrace();
                TDLog.i(ThinkingDataRuntimeBridge.TAG, " ExpandableListView.OnChildClickListener.onGroupClick AOP ERROR: " + e.getMessage());
                return;
            }
            if (thinkingAnalyticsSDK.isAutoTrackEnabled() && !thinkingAnalyticsSDK.isAutoTrackEventTypeIgnored(ThinkingAnalyticsSDK.AutoTrackEventType.APP_CLICK)) {
                Activity activityA = p.a(this.a);
                if ((activityA != null && thinkingAnalyticsSDK.isActivityAutoTrackAppClickIgnored(activityA.getClass())) || ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, ExpandableListView.class) || ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, this.b) || ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, this.c)) {
                    return;
                }
                JSONObject jSONObject = new JSONObject();
                p.a(activityA, this.c, jSONObject);
                if (activityA != null && !TDPresetProperties.disableList.contains("#screen_name")) {
                    jSONObject.put("#screen_name", activityA.getClass().getCanonicalName());
                    String strA = p.a(activityA);
                    if (!TextUtils.isEmpty(strA) && !TDPresetProperties.disableList.contains("#title")) {
                        jSONObject.put("#title", strA);
                    }
                }
                String strA2 = p.a(this.b);
                if (!TextUtils.isEmpty(strA2) && !TDPresetProperties.disableList.contains("#element_id")) {
                    jSONObject.put("#element_id", strA2);
                }
                if (this.d < 0) {
                    if (!TDPresetProperties.disableList.contains("#element_position")) {
                        obj = String.format(Locale.CHINA, "%d", Integer.valueOf(this.e));
                        jSONObject.put("#element_position", obj);
                    }
                } else if (!TDPresetProperties.disableList.contains("#element_position")) {
                    obj = String.format(Locale.CHINA, "%d:%d", Integer.valueOf(this.e), Integer.valueOf(this.d));
                    jSONObject.put("#element_position", obj);
                }
                if (!TDPresetProperties.disableList.contains("#element_type")) {
                    jSONObject.put("#element_type", "ExpandableListView");
                }
                View view = this.c;
                String strA3 = null;
                if (view instanceof ViewGroup) {
                    try {
                        strA3 = p.a(new StringBuilder(), (ViewGroup) this.c);
                        if (!TextUtils.isEmpty(strA3)) {
                            strSubstring = strA3.substring(0, strA3.length() - 1);
                            strA3 = strSubstring;
                        }
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                    e.printStackTrace();
                    TDLog.i(ThinkingDataRuntimeBridge.TAG, " ExpandableListView.OnChildClickListener.onGroupClick AOP ERROR: " + e.getMessage());
                    return;
                }
                if (view instanceof TextView) {
                    strSubstring = (String) ((TextView) view).getText();
                    strA3 = strSubstring;
                }
                if (!TextUtils.isEmpty(strA3) && !TDPresetProperties.disableList.contains("#element_content")) {
                    jSONObject.put("#element_content", strA3);
                }
                p.a(this.b, jSONObject);
                JSONObject jSONObject2 = (JSONObject) p.a(thinkingAnalyticsSDK.getToken(), this.c, R.id.thinking_analytics_tag_view_properties);
                if (jSONObject2 != null) {
                    p.a(jSONObject2, jSONObject, thinkingAnalyticsSDK.mConfig.getDefaultTimeZone());
                }
                ExpandableListAdapter expandableListAdapter = ((ExpandableListView) this.b).getExpandableListAdapter();
                if (expandableListAdapter != null && (expandableListAdapter instanceof ThinkingExpandableListViewItemTrackProperties)) {
                    try {
                        ThinkingExpandableListViewItemTrackProperties thinkingExpandableListViewItemTrackProperties = (ThinkingExpandableListViewItemTrackProperties) expandableListAdapter;
                        int i = this.d;
                        JSONObject thinkingGroupItemTrackProperties = i < 0 ? thinkingExpandableListViewItemTrackProperties.getThinkingGroupItemTrackProperties(this.e) : thinkingExpandableListViewItemTrackProperties.getThinkingChildItemTrackProperties(this.e, i);
                        if (thinkingGroupItemTrackProperties != null && cn.thinkingdata.analytics.utils.f.a(thinkingGroupItemTrackProperties)) {
                            p.a(thinkingGroupItemTrackProperties, jSONObject, thinkingAnalyticsSDK.mConfig.getDefaultTimeZone());
                        }
                    } catch (JSONException e3) {
                        e3.printStackTrace();
                    }
                }
                thinkingAnalyticsSDK.autoTrack("ta_app_click", jSONObject);
            }
        }
    }

    static class f implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ Dialog a;
        final /* synthetic */ int b;

        f(Dialog dialog, int i) {
            this.a = dialog;
            this.b = i;
        }

        /* JADX WARN: Code restructure failed: missing block: B:55:0x00e3, code lost:
        
            if (cn.thinkingdata.analytics.TDPresetProperties.disableList.contains("#element_content") == false) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:56:0x00e5, code lost:
        
            r0 = r0.getText();
         */
        /* JADX WARN: Code restructure failed: missing block: B:78:0x014e, code lost:
        
            if (cn.thinkingdata.analytics.TDPresetProperties.disableList.contains("#element_content") == false) goto L56;
         */
        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void process(cn.thinkingdata.analytics.ThinkingAnalyticsSDK r10) {
            /*
                Method dump skipped, instruction units count: 425
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.ThinkingDataRuntimeBridge.f.process(cn.thinkingdata.analytics.ThinkingAnalyticsSDK):void");
        }
    }

    static class g implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ View a;
        final /* synthetic */ View b;
        final /* synthetic */ int c;

        g(View view, View view2, int i) {
            this.a = view;
            this.b = view2;
            this.c = i;
        }

        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        public void process(ThinkingAnalyticsSDK thinkingAnalyticsSDK) {
            Context context;
            String strSubstring;
            try {
            } catch (Exception e) {
                e.printStackTrace();
                TDLog.i(ThinkingDataRuntimeBridge.TAG, " AdapterView.OnItemClickListener.onItemClick AOP ERROR: " + e.getMessage());
                return;
            }
            if (!thinkingAnalyticsSDK.isAutoTrackEnabled() || thinkingAnalyticsSDK.isAutoTrackEventTypeIgnored(ThinkingAnalyticsSDK.AutoTrackEventType.APP_CLICK) || (context = this.a.getContext()) == null) {
                return;
            }
            Activity activityA = p.a(context);
            if ((activityA == null || !thinkingAnalyticsSDK.isActivityAutoTrackAppClickIgnored(activityA.getClass())) && !ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, this.b.getClass())) {
                JSONObject jSONObject = new JSONObject();
                if (thinkingAnalyticsSDK.getIgnoredViewTypeList() != null) {
                    if ((this.b instanceof ListView) && !TDPresetProperties.disableList.contains("#element_type")) {
                        jSONObject.put("#element_type", "ListView");
                        if (ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, ListView.class)) {
                            return;
                        }
                    } else if ((this.b instanceof GridView) && !TDPresetProperties.disableList.contains("#element_type")) {
                        jSONObject.put("#element_type", "GridView");
                        if (ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, GridView.class)) {
                            return;
                        }
                    } else if ((this.b instanceof Spinner) && !TDPresetProperties.disableList.contains("#element_type")) {
                        jSONObject.put("#element_type", "Spinner");
                        if (ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, Spinner.class)) {
                            return;
                        }
                    }
                }
                Adapter adapter = ((AdapterView) this.b).getAdapter();
                if (adapter instanceof ThinkingAdapterViewItemTrackProperties) {
                    try {
                        JSONObject thinkingItemTrackProperties = ((ThinkingAdapterViewItemTrackProperties) adapter).getThinkingItemTrackProperties(this.c);
                        if (thinkingItemTrackProperties != null && cn.thinkingdata.analytics.utils.f.a(thinkingItemTrackProperties)) {
                            p.a(thinkingItemTrackProperties, jSONObject, thinkingAnalyticsSDK.mConfig.getDefaultTimeZone());
                        }
                    } catch (JSONException e2) {
                        e2.printStackTrace();
                    }
                }
                p.a(activityA, this.a, jSONObject);
                String strA = p.a(this.b, thinkingAnalyticsSDK.getToken());
                if (!TextUtils.isEmpty(strA) && !TDPresetProperties.disableList.contains("#element_id")) {
                    jSONObject.put("#element_id", strA);
                }
                if (activityA != null && !TDPresetProperties.disableList.contains("#screen_name")) {
                    jSONObject.put("#screen_name", activityA.getClass().getCanonicalName());
                    String strA2 = p.a(activityA);
                    if (!TextUtils.isEmpty(strA2) && !TDPresetProperties.disableList.contains("#title")) {
                        jSONObject.put("#title", strA2);
                    }
                }
                if (!TDPresetProperties.disableList.contains("#element_position")) {
                    jSONObject.put("#element_position", String.valueOf(this.c));
                }
                View view = this.a;
                String strA3 = null;
                if (view instanceof ViewGroup) {
                    try {
                        strA3 = p.a(new StringBuilder(), (ViewGroup) this.a);
                        if (!TextUtils.isEmpty(strA3)) {
                            strSubstring = strA3.substring(0, strA3.length() - 1);
                            strA3 = strSubstring;
                        }
                    } catch (Exception e3) {
                        e3.printStackTrace();
                    }
                    e.printStackTrace();
                    TDLog.i(ThinkingDataRuntimeBridge.TAG, " AdapterView.OnItemClickListener.onItemClick AOP ERROR: " + e.getMessage());
                    return;
                }
                if (view instanceof TextView) {
                    strSubstring = ((TextView) view).getText().toString();
                    strA3 = strSubstring;
                }
                if (!TextUtils.isEmpty(strA3) && !TDPresetProperties.disableList.contains("#element_content")) {
                    jSONObject.put("#element_content", strA3);
                }
                p.a(this.b, jSONObject);
                JSONObject jSONObject2 = (JSONObject) p.a(thinkingAnalyticsSDK.getToken(), this.a, R.id.thinking_analytics_tag_view_properties);
                if (jSONObject2 != null) {
                    p.a(jSONObject2, jSONObject, thinkingAnalyticsSDK.mConfig.getDefaultTimeZone());
                }
                thinkingAnalyticsSDK.autoTrack("ta_app_click", jSONObject);
            }
        }
    }

    static class h implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ Object a;
        final /* synthetic */ MenuItem b;

        h(Object obj, MenuItem menuItem) {
            this.a = obj;
            this.b = menuItem;
        }

        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        public void process(ThinkingAnalyticsSDK thinkingAnalyticsSDK) {
            Object obj;
            try {
                if (!thinkingAnalyticsSDK.isAutoTrackEnabled() || thinkingAnalyticsSDK.isAutoTrackEventTypeIgnored(ThinkingAnalyticsSDK.AutoTrackEventType.APP_CLICK) || ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, MenuItem.class) || (obj = this.a) == null) {
                    return;
                }
                String resourceEntryName = null;
                Context context = obj instanceof Context ? (Context) obj : null;
                if (context == null) {
                    return;
                }
                Activity activityA = p.a(context);
                if (activityA == null || !thinkingAnalyticsSDK.isActivityAutoTrackAppClickIgnored(activityA.getClass())) {
                    try {
                        resourceEntryName = context.getResources().getResourceEntryName(this.b.getItemId());
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                    JSONObject jSONObject = new JSONObject();
                    if (activityA != null && !TDPresetProperties.disableList.contains("#screen_name")) {
                        jSONObject.put("#screen_name", activityA.getClass().getCanonicalName());
                        String strA = p.a(activityA);
                        if (!TextUtils.isEmpty(strA) && !TDPresetProperties.disableList.contains("#title")) {
                            jSONObject.put("#title", strA);
                        }
                    }
                    if (!TextUtils.isEmpty(resourceEntryName) && !TDPresetProperties.disableList.contains("#element_id")) {
                        jSONObject.put("#element_id", resourceEntryName);
                    }
                    if (!TextUtils.isEmpty(this.b.getTitle()) && !TDPresetProperties.disableList.contains("#element_content")) {
                        jSONObject.put("#element_content", this.b.getTitle());
                    }
                    if (!TDPresetProperties.disableList.contains("#element_type")) {
                        jSONObject.put("#element_type", "MenuItem");
                    }
                    thinkingAnalyticsSDK.autoTrack("ta_app_click", jSONObject);
                }
            } catch (Exception e2) {
                e2.printStackTrace();
                TDLog.i(ThinkingDataRuntimeBridge.TAG, "track MenuItem click error: " + e2.getMessage());
            }
        }
    }

    static class i implements ThinkingAnalyticsSDK.l {
        final /* synthetic */ String a;

        i(String str) {
            this.a = str;
        }

        @Override // cn.thinkingdata.analytics.ThinkingAnalyticsSDK.l
        public void process(ThinkingAnalyticsSDK thinkingAnalyticsSDK) {
            try {
                if (!thinkingAnalyticsSDK.isAutoTrackEnabled() || thinkingAnalyticsSDK.isAutoTrackEventTypeIgnored(ThinkingAnalyticsSDK.AutoTrackEventType.APP_CLICK) || ThinkingDataRuntimeBridge.isViewIgnored(thinkingAnalyticsSDK, TabHost.class)) {
                    return;
                }
                JSONObject jSONObject = new JSONObject();
                if (!TDPresetProperties.disableList.contains("#element_content")) {
                    jSONObject.put("#element_content", this.a);
                }
                if (!TDPresetProperties.disableList.contains("#element_type")) {
                    jSONObject.put("#element_type", "TabHost");
                }
                thinkingAnalyticsSDK.autoTrack("ta_app_click", jSONObject);
            } catch (Exception e) {
                e.printStackTrace();
                TDLog.i(ThinkingDataRuntimeBridge.TAG, " onTabChanged AOP ERROR: " + e.getMessage());
            }
        }
    }

    private static boolean fragmentGetUserVisibleHint(Object obj) {
        try {
            return ((Boolean) obj.getClass().getMethod("getUserVisibleHint", new Class[0]).invoke(obj, new Object[0])).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    private static boolean fragmentIsNotHidden(Object obj) {
        try {
            return !((Boolean) obj.getClass().getMethod("isHidden", new Class[0]).invoke(obj, new Object[0])).booleanValue();
        } catch (Exception unused) {
            return true;
        }
    }

    private static boolean fragmentIsResumed(Object obj) {
        try {
            return ((Boolean) obj.getClass().getMethod("isResumed", new Class[0]).invoke(obj, new Object[0])).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    private static boolean isNotFragment(Object obj) {
        Class<?> cls;
        Class<?> cls2 = null;
        try {
            cls = Class.forName("androidx.fragment.app.Fragment");
        } catch (Exception unused) {
            cls = null;
        }
        try {
            cls2 = Class.forName("androidx.fragment.app.Fragment");
        } catch (Exception unused2) {
        }
        if (cls == null && cls2 == null) {
            return true;
        }
        if (cls != null) {
            try {
                if (cls.isInstance(obj)) {
                    return false;
                }
            } catch (Exception unused3) {
            }
        }
        if (cls2 != null) {
            if (cls2.isInstance(obj)) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isViewIgnored(ThinkingAnalyticsSDK thinkingAnalyticsSDK, View view) {
        if (view == null) {
            return true;
        }
        try {
            List<Class> ignoredViewTypeList = thinkingAnalyticsSDK.getIgnoredViewTypeList();
            if (ignoredViewTypeList != null) {
                Iterator<Class> it = ignoredViewTypeList.iterator();
                while (it.hasNext()) {
                    if (it.next().isAssignableFrom(view.getClass())) {
                        return true;
                    }
                }
            }
            return "1".equals(p.a(thinkingAnalyticsSDK.getToken(), view, R.id.thinking_analytics_tag_view_ignored));
        } catch (Exception e2) {
            e2.printStackTrace();
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isViewIgnored(ThinkingAnalyticsSDK thinkingAnalyticsSDK, Class cls) {
        if (cls == null) {
            return true;
        }
        try {
            List<Class> ignoredViewTypeList = thinkingAnalyticsSDK.getIgnoredViewTypeList();
            if (ignoredViewTypeList == null) {
                return false;
            }
            Iterator<Class> it = ignoredViewTypeList.iterator();
            while (it.hasNext()) {
                if (it.next().isAssignableFrom(cls)) {
                    return true;
                }
            }
            return false;
        } catch (Exception unused) {
            return true;
        }
    }

    public static void onAdapterViewItemClick(View view, View view2, int i2) {
        if (view == null || view2 == null || !(view instanceof AdapterView)) {
            return;
        }
        ThinkingAnalyticsSDK.allInstances(new g(view2, view, i2));
    }

    public static void onAppPushClickEvent(ThinkingAnalyticsSDK thinkingAnalyticsSDK, String str, JSONObject jSONObject) {
        if (thinkingAnalyticsSDK != null) {
            thinkingAnalyticsSDK.autoTrack(str, jSONObject);
            thinkingAnalyticsSDK.flush();
        }
    }

    public static void onDialogClick(Object obj, int i2) {
        if (obj instanceof Dialog) {
            ThinkingAnalyticsSDK.allInstances(new f((Dialog) obj, i2));
        }
    }

    public static void onExpandableListViewOnChildClick(View view, View view2, int i2, int i3) {
        Context context;
        if (view == null || (context = view.getContext()) == null) {
            return;
        }
        ThinkingAnalyticsSDK.allInstances(new e(context, view, view2, i3, i2));
    }

    public static void onExpandableListViewOnGroupClick(View view, View view2, int i2) {
        onExpandableListViewOnChildClick(view, view2, i2, -1);
    }

    public static void onFragmentCreateView(Object obj, View view) {
        try {
            if (isNotFragment(obj)) {
                return;
            }
            String name = obj.getClass().getName();
            view.setTag(R.id.thinking_analytics_tag_view_fragment_name, name);
            if (view instanceof ViewGroup) {
                traverseView(name, (ViewGroup) view);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    public static void onFragmentHiddenChanged(Object obj, boolean z) {
        Object objInvoke;
        if (isNotFragment(obj)) {
            return;
        }
        try {
            objInvoke = obj.getClass().getMethod("getParentFragment", new Class[0]).invoke(obj, new Object[0]);
        } catch (Exception unused) {
            objInvoke = null;
        }
        if (z) {
            return;
        }
        if ((objInvoke == null && fragmentIsResumed(obj) && fragmentIsNotHidden(obj)) || (fragmentIsResumed(obj) && fragmentIsNotHidden(obj) && fragmentGetUserVisibleHint(obj))) {
            trackFragmentViewScreen(obj);
        }
    }

    public static void onFragmentOnResume(Object obj) {
        Object objInvoke;
        if (isNotFragment(obj)) {
            return;
        }
        try {
            objInvoke = obj.getClass().getMethod("getParentFragment", new Class[0]).invoke(obj, new Object[0]);
        } catch (Exception unused) {
            objInvoke = null;
        }
        if (objInvoke == null) {
            if (!fragmentIsNotHidden(obj) || !fragmentGetUserVisibleHint(obj)) {
                return;
            }
        } else if (!fragmentIsNotHidden(obj) || !fragmentGetUserVisibleHint(obj) || !fragmentIsNotHidden(objInvoke) || !fragmentGetUserVisibleHint(objInvoke)) {
            return;
        }
        trackFragmentViewScreen(obj);
    }

    public static void onFragmentSetUserVisibleHint(Object obj, boolean z) {
        Object objInvoke;
        if (isNotFragment(obj)) {
            return;
        }
        try {
            objInvoke = obj.getClass().getMethod("getParentFragment", new Class[0]).invoke(obj, new Object[0]);
        } catch (Exception unused) {
            objInvoke = null;
        }
        if (z) {
            if ((objInvoke == null && fragmentIsResumed(obj) && fragmentIsNotHidden(obj)) || (fragmentIsResumed(obj) && fragmentIsNotHidden(obj) && fragmentGetUserVisibleHint(obj))) {
                trackFragmentViewScreen(obj);
            }
        }
    }

    public static void onMenuItemSelected(Object obj, MenuItem menuItem) {
        if (menuItem == null) {
            return;
        }
        ThinkingAnalyticsSDK.allInstances(new h(obj, menuItem));
    }

    public static void onTabHostChanged(String str) {
        ThinkingAnalyticsSDK.allInstances(new i(str));
    }

    public static void onViewOnClick(View view, Object obj) {
        if (view == null) {
            return;
        }
        ThinkingAnalyticsSDK.allInstances(new d(obj, view));
    }

    public static void trackEvent(Object obj) {
        if (obj instanceof ThinkingDataTrackEvent) {
            ThinkingDataTrackEvent thinkingDataTrackEvent = (ThinkingDataTrackEvent) obj;
            String strEventName = thinkingDataTrackEvent.eventName();
            String strProperties = thinkingDataTrackEvent.properties();
            String strAppId = thinkingDataTrackEvent.appId();
            if (TextUtils.isEmpty(strEventName)) {
                return;
            }
            JSONObject jSONObject = new JSONObject();
            if (!TextUtils.isEmpty(strProperties)) {
                try {
                    p.a(new JSONObject(strProperties), jSONObject, (TimeZone) null);
                } catch (JSONException e2) {
                    TDLog.e(TAG, "Exception occurred in trackEvent");
                    e2.printStackTrace();
                }
            }
            ThinkingAnalyticsSDK.allInstances(new b(strAppId, strEventName, jSONObject));
        }
    }

    public static void trackEvent(String str, String str2, String str3) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        if (!TextUtils.isEmpty(str2)) {
            try {
                p.a(new JSONObject(str2), jSONObject, (TimeZone) null);
            } catch (JSONException e2) {
                TDLog.e(TAG, "Exception occurred in trackEvent");
                e2.printStackTrace();
            }
        }
        ThinkingAnalyticsSDK.allInstances(new c(str3, str, jSONObject));
    }

    private static void trackFragmentViewScreen(Object obj) {
        ThinkingAnalyticsSDK.allInstances(new a(obj));
    }

    private static void traverseView(String str, ViewGroup viewGroup) {
        try {
            if (TextUtils.isEmpty(str) || viewGroup == null) {
                return;
            }
            int childCount = viewGroup.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = viewGroup.getChildAt(i2);
                childAt.setTag(R.id.thinking_analytics_tag_view_fragment_name, str);
                if (childAt instanceof ViewGroup) {
                    traverseView(str, (ViewGroup) childAt);
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }
}
