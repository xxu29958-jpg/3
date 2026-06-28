package cn.thinkingdata.analytics.encrypt;

/* JADX INFO: loaded from: classes.dex */
public class d implements a {
    byte[] a;
    String b;

    @Override // cn.thinkingdata.analytics.encrypt.a
    public String a() {
        return "AES";
    }

    @Override // cn.thinkingdata.analytics.encrypt.a
    public String a(String str) {
        return c.a(this.a, str);
    }

    @Override // cn.thinkingdata.analytics.encrypt.a
    public String b() {
        return "RSA";
    }

    @Override // cn.thinkingdata.analytics.encrypt.a
    public String b(String str) {
        try {
            byte[] bArrA = c.a();
            this.a = bArrA;
            String strA = c.a(str, bArrA);
            this.b = strA;
            return strA;
        } catch (Exception unused) {
            return null;
        }
    }
}
