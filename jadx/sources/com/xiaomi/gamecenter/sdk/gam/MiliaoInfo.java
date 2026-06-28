package com.xiaomi.gamecenter.sdk.gam;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class MiliaoInfo implements Parcelable {
    public static final Parcelable.Creator<MiliaoInfo> CREATOR = new Parcelable.Creator<MiliaoInfo>() { // from class: com.xiaomi.gamecenter.sdk.gam.MiliaoInfo.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MiliaoInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 686, new Class[]{Parcel.class}, MiliaoInfo.class);
            if (patchProxyResultProxy.isSupported) {
                return (MiliaoInfo) patchProxyResultProxy.result;
            }
            MiliaoInfo miliaoInfo = new MiliaoInfo();
            miliaoInfo.appid = parcel.readString();
            miliaoInfo.gameid = parcel.readString();
            miliaoInfo.appname = parcel.readString();
            miliaoInfo.mlownerid = parcel.readString();
            miliaoInfo.mlownername = parcel.readString();
            miliaoInfo.mltitle = parcel.readString();
            miliaoInfo.mlcontent = parcel.readString();
            miliaoInfo.mlsourcename = parcel.readString();
            miliaoInfo.mlsourceurl = parcel.readString();
            miliaoInfo.mlaltmsg = parcel.readString();
            miliaoInfo.rootMiliaoInfo = parcel.readString();
            return miliaoInfo;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.gam.MiliaoInfo, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiliaoInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 688, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MiliaoInfo[] newArray(int i) {
            return new MiliaoInfo[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.gam.MiliaoInfo[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiliaoInfo[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 687, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private String appid;
    private String appname;
    private String gameid;
    private String mlaltmsg;
    private String mlcontent;
    private String mlownerid;
    private String mlownername;
    private String mlsourcename;
    private String mlsourceurl;
    private String mltitle;
    private String rootMiliaoInfo;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAppid() {
        return this.appid;
    }

    public String getAppname() {
        return this.appname;
    }

    public String getGameid() {
        return this.gameid;
    }

    public String getMlaltmsg() {
        return this.mlaltmsg;
    }

    public String getMlcontent() {
        return this.mlcontent;
    }

    public String getMlownerid() {
        return this.mlownerid;
    }

    public String getMlownername() {
        return this.mlownername;
    }

    public String getMlsourcename() {
        return this.mlsourcename;
    }

    public String getMlsourceurl() {
        return this.mlsourceurl;
    }

    public String getMltitle() {
        return this.mltitle;
    }

    public String getRootMiliaoInfo() {
        return this.rootMiliaoInfo;
    }

    public void setAppid(String str) {
        this.appid = str;
    }

    public void setAppname(String str) {
        this.appname = str;
    }

    public void setGameid(String str) {
        this.gameid = str;
    }

    public void setMlaltmsg(String str) {
        this.mlaltmsg = str;
    }

    public void setMlcontent(String str) {
        this.mlcontent = str;
    }

    public void setMlownerid(String str) {
        this.mlownerid = str;
    }

    public void setMlownername(String str) {
        this.mlownername = str;
    }

    public void setMlsourcename(String str) {
        this.mlsourcename = str;
    }

    public void setMlsourceurl(String str) {
        this.mlsourceurl = str;
    }

    public void setMltitle(String str) {
        this.mltitle = str;
    }

    public void setRootMiliaoInfo(String str) {
        this.rootMiliaoInfo = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 685, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeString(this.appid);
        parcel.writeString(this.gameid);
        parcel.writeString(this.appname);
        parcel.writeString(this.mlownerid);
        parcel.writeString(this.mlownername);
        parcel.writeString(this.mltitle);
        parcel.writeString(this.mlcontent);
        parcel.writeString(this.mlsourcename);
        parcel.writeString(this.mlsourceurl);
        parcel.writeString(this.mlaltmsg);
        parcel.writeString(this.rootMiliaoInfo);
    }
}
