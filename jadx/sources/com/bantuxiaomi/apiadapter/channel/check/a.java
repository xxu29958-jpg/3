package com.bantuxiaomi.apiadapter.channel.check;

import android.app.Dialog;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import android.widget.ListView;
import com.xiaomi.gamecenter.sdk.ui.TextColors;
import cz.msebera.android.httpclient.HttpStatus;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: ActionBoxDialog.java */
/* JADX INFO: loaded from: classes.dex */
public final class a extends Dialog {
    public static final int a = 0;
    public static final int b = 1;
    public static final int c = 2;
    public static final int d = 3;
    private ListView e;

    public a(Context context) {
        super(context, context.getResources().getIdentifier("qk_game_style_loading", "style", context.getPackageName()));
        requestWindowFeature(1);
        this.e = new C0040a(context);
        List<Map<String, Object>> list = new ArrayList<>();
        Map<String, Object> map = new HashMap<>();
        map.put("actionName", "测试记录");
        map.put("actionDes", "记录QuickSDK接口被调用过程中产生的参数，及母包接入问题的检测结果。");
        list.add(map);
        Map<String, Object> map2 = new HashMap<>();
        map2.put("actionName", "注销账号");
        map2.put("actionDes", "点击后将注销当前账号，发送注销成功的通知，游戏应跳转到登录界面，重新调用登录接口。");
        list.add(map2);
        Map<String, Object> map3 = new HashMap<>();
        map3.put("actionName", "切换账号");
        map3.put("actionDes", "弹出登录界框，切换账号成功后，发送登录成功的通知，游戏应跳转到进入游戏的界面，使用新账号重新进入游戏。");
        list.add(map3);
        Map<String, Object> map4 = new HashMap<>();
        map4.put("actionName", "退出切换");
        map4.put("actionDes", "设置渠道是否有退出框，当渠道有退出框时，退出显示渠道的退出框，没有则显示游戏的退出框。 ");
        list.add(map4);
        this.e.setAdapter((ListAdapter) new b(context, list));
        setContentView(this.e, new j(context).a(HttpStatus.SC_MULTIPLE_CHOICES, -2));
    }

    private static List<Map<String, Object>> a() {
        List<Map<String, Object>> list = new ArrayList<>();
        Map<String, Object> map0 = new HashMap<>();
        map0.put("actionName", "测试记录");
        map0.put("actionDes", "记录QuickSDK接口被调用过程中产生的参数，及母包接入问题的检测结果。");
        list.add(map0);
        Map<String, Object> map1 = new HashMap<>();
        map1.put("actionName", "注销账号");
        map1.put("actionDes", "点击后将注销当前账号，发送注销成功的通知，游戏应跳转到登录界面，重新调用登录接口。");
        list.add(map1);
        Map<String, Object> map2 = new HashMap<>();
        map2.put("actionName", "切换账号");
        map2.put("actionDes", "弹出登录界框，切换账号成功后，发送登录成功的通知，游戏应跳转到进入游戏的界面，使用新账号重新进入游戏。");
        list.add(map2);
        Map<String, Object> map3 = new HashMap<>();
        map3.put("actionName", "退出切换");
        map3.put("actionDes", "设置渠道是否有退出框，当渠道有退出框时，退出显示渠道的退出框，没有则显示游戏的退出框。 ");
        list.add(map3);
        return list;
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.apiadapter.channel.check.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ActionBoxDialog.java */
    class C0040a extends ListView {
        private j b;

        public C0040a(Context context) {
            super(context);
            this.b = new j(context);
            setDivider(new ColorDrawable(TextColors.c));
            setDividerHeight(this.b.a(0.5f));
        }
    }

    public final void a(final AdapterView.OnItemClickListener listener) {
        this.e.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.a.1
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView<?> arg0, View arg1, int arg2, long arg3) {
                a.this.dismiss();
                listener.onItemClick(arg0, arg1, arg2, arg3);
            }
        });
    }
}
