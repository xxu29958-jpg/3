package com.bantuxiaomi.apiadapter.xiaomi;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.UserInfo;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.Date;

/* JADX INFO: loaded from: classes.dex */
public class Utiles {
    private static final String TAG = "channel.xiaomi";

    public static void showLoginFaildeDialog(Activity activity, String str) {
        new AlertDialog.Builder(activity).setMessage(str).setCancelable(false).setPositiveButton("确定", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.xiaomi.Utiles.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                SdkAdapter.getInstance().exitSuccessed();
            }
        }).show();
    }

    public static String getUid(Activity activity) {
        UserInfo userInfo = UserAdapter.getInstance().getUserInfo(activity);
        String platformUid = userInfo.getPlatformUid();
        String uid = userInfo.getUID();
        Log.d("channel.xiaomi", "getUid: platformUid == " + platformUid);
        Log.d("channel.xiaomi", "getUid: uid == " + uid);
        return TextUtils.isEmpty(platformUid) ? uid : platformUid;
    }

    public static long stringToLong(String str, long j) {
        try {
            return Long.valueOf(str).longValue();
        } catch (Exception e) {
            Log.d("channel.xiaomi", "stringToLong: " + e.toString());
            return j;
        }
    }

    public static int stringToInt(String str, int i) {
        try {
            return Integer.valueOf(str).intValue();
        } catch (Exception e) {
            Log.d("channel.xiaomi", "stringToInt: " + e.toString());
            return i;
        }
    }

    public static float stringToFloat(String str, int i) {
        try {
            return Float.valueOf(str).floatValue();
        } catch (Exception e) {
            Log.d("channel.xiaomi", "stringToFloat: " + e.toString());
            return i;
        }
    }

    public static String dealMoneyToFen(double d) {
        String str = new DecimalFormat("0.00").format(BigDecimal.valueOf(d).multiply(new BigDecimal(100)));
        Log.d("channel.xiaomi", "pay: orderInfo.getAmount() == " + d);
        Log.d("channel.xiaomi", "pay: money == " + str);
        return str;
    }

    public static int dealMoneyToFenWithInteger(double d) {
        int iIntValue = BigDecimal.valueOf(d).multiply(new BigDecimal(100)).intValue();
        Log.d("channel.xiaomi", "pay: orderInfo.getAmount() == " + d);
        Log.d("channel.xiaomi", "pay: money == " + iIntValue);
        return iIntValue;
    }

    public static long dealMoneyToFenWithLong(double d) {
        long jLongValue = BigDecimal.valueOf(d).multiply(new BigDecimal(100)).longValue();
        Log.d("channel.xiaomi", "pay: orderInfo.getAmount() == " + d);
        Log.d("channel.xiaomi", "pay: money == " + jLongValue);
        return jLongValue;
    }

    public static float dealMoneyWithFloat(double d) {
        float fFloatValue = new BigDecimal(d).floatValue();
        Log.d("channel.xiaomi", "pay: orderInfo.getAmount() == " + d);
        Log.d("channel.xiaomi", "pay: money == " + fFloatValue);
        return fFloatValue;
    }

    public static String dealMoney(double d) {
        String str = new DecimalFormat("0.00").format(BigDecimal.valueOf(d));
        Log.d("channel.xiaomi", "pay: orderInfo.getAmount() == " + d);
        Log.d("channel.xiaomi", "pay: money == " + str);
        return str;
    }

    public static double dealMoney2(double d) {
        double dDoubleValue = BigDecimal.valueOf(d).setScale(2, RoundingMode.DOWN).doubleValue();
        Log.d("channel.xiaomi", "pay: orderInfo.getAmount() == " + d);
        Log.d("channel.xiaomi", "pay: money == " + dDoubleValue);
        return dDoubleValue;
    }

    public static String dateUtils(String str) {
        try {
            String str2 = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date(Long.parseLong(str) * 1000));
            Log.d("channel.xiaomi", "dateUtils: time == " + str2);
            return str2;
        } catch (Exception e) {
            Log.e("channel.xiaomi", "dateUtils: " + e.toString());
            return "";
        }
    }

    public static GameRoleInfo checkRoleInfo(GameRoleInfo gameRoleInfo, String str) {
        Log.d("channel.xiaomi", "checkRoleInfo: ");
        if (TextUtils.isEmpty(gameRoleInfo.getServerID())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getServerID is " + gameRoleInfo.getServerID());
            gameRoleInfo.setServerID(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getServerName())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getServerName is " + gameRoleInfo.getServerName());
            gameRoleInfo.setServerName(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getGameRoleName())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getGameRoleName is " + gameRoleInfo.getGameRoleName());
            gameRoleInfo.setGameRoleName(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getGameRoleID())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getGameRoleID is " + gameRoleInfo.getGameRoleID());
            gameRoleInfo.setGameRoleID(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getGameBalance())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getGameBalance is " + gameRoleInfo.getGameBalance());
            gameRoleInfo.setGameBalance(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getVipLevel())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getVipLevel is " + gameRoleInfo.getVipLevel());
            gameRoleInfo.setVipLevel(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getGameRoleLevel())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getGameRoleLevel is " + gameRoleInfo.getGameRoleLevel());
            gameRoleInfo.setGameUserLevel(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getPartyName())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getPartyName is " + gameRoleInfo.getPartyName());
            gameRoleInfo.setPartyName(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getRoleCreateTime())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getRoleCreateTime is " + gameRoleInfo.getRoleCreateTime());
            gameRoleInfo.setRoleCreateTime(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getPartyId())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getPartyId is " + gameRoleInfo.getPartyId());
            gameRoleInfo.setPartyId(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getGameRoleGender())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getGameRoleGender is " + gameRoleInfo.getGameRoleGender());
            gameRoleInfo.setGameRoleGender(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getGameRolePower())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getGameRolePower is " + gameRoleInfo.getGameRolePower());
            gameRoleInfo.setGameRolePower(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getPartyRoleId())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getPartyRoleId is " + gameRoleInfo.getPartyRoleId());
            gameRoleInfo.setPartyRoleId(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getPartyRoleName())) {
            Log.e("channel.xiaomi", "checkRoleInfo: RoleCreateTime is " + gameRoleInfo.getPartyRoleName());
            gameRoleInfo.setPartyRoleName(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getProfession())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getProfession is " + gameRoleInfo.getProfession());
            gameRoleInfo.setProfession(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getProfessionId())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getProfessionId is " + gameRoleInfo.getProfessionId());
            gameRoleInfo.setProfessionId(str);
        }
        if (TextUtils.isEmpty(gameRoleInfo.getFriendlist())) {
            Log.e("channel.xiaomi", "checkRoleInfo: getFriendlist is " + gameRoleInfo.getFriendlist());
            gameRoleInfo.setFriendlist("{}");
        }
        return gameRoleInfo;
    }
}
