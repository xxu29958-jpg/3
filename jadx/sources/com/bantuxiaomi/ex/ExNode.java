package com.bantuxiaomi.ex;

/* JADX INFO: loaded from: classes.dex */
public enum ExNode {
    UNCERTAIN(0),
    INIT(1),
    LOGIN(2),
    PAY(3),
    GAME(4),
    LOGOUT(5),
    EXIT(6),
    GAMESCENARIO(7),
    CHATFILTER(8);

    private int value;

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static ExNode[] valuesCustom() {
        ExNode[] exNodeArrValuesCustom = values();
        int length = exNodeArrValuesCustom.length;
        ExNode[] exNodeArr = new ExNode[length];
        System.arraycopy(exNodeArrValuesCustom, 0, exNodeArr, 0, length);
        return exNodeArr;
    }

    ExNode(int _value) {
        this.value = _value;
    }

    @Override // java.lang.Enum
    public final String toString() {
        return String.valueOf(this.value);
    }

    public final int value() {
        return this.value;
    }
}
