package com.xiaomi.gamecenter.sdk.gam;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class ScoresEntry implements Parcelable {
    public static final Parcelable.Creator<ScoresEntry> CREATOR = new Parcelable.Creator<ScoresEntry>() { // from class: com.xiaomi.gamecenter.sdk.gam.ScoresEntry.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ScoresEntry createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 690, new Class[]{Parcel.class}, ScoresEntry.class);
            if (patchProxyResultProxy.isSupported) {
                return (ScoresEntry) patchProxyResultProxy.result;
            }
            ScoresEntry scoresEntry = new ScoresEntry();
            scoresEntry.scoreKey = parcel.readString();
            scoresEntry.scoreValue = parcel.readInt();
            return scoresEntry;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.gam.ScoresEntry, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ ScoresEntry createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 692, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ScoresEntry[] newArray(int i) {
            return new ScoresEntry[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.gam.ScoresEntry[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ ScoresEntry[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 691, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private String scoreKey;
    private int scoreValue;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getScoreKey() {
        return this.scoreKey;
    }

    public int getScoreValue() {
        return this.scoreValue;
    }

    public void setScoreKey(String str) {
        this.scoreKey = str;
    }

    public void setScoreValue(int i) {
        this.scoreValue = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 689, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeString(this.scoreKey);
        parcel.writeInt(this.scoreValue);
    }
}
