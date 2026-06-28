package com.bantuxiaomi.entity;

/* JADX INFO: loaded from: classes.dex */
public enum LevelNode {
    LEVEL_START(1),
    LEVEL_SUCCESS(2),
    LEVEL_FAIL(3);

    private int value;

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static LevelNode[] valuesCustom() {
        LevelNode[] levelNodeArrValuesCustom = values();
        int length = levelNodeArrValuesCustom.length;
        LevelNode[] levelNodeArr = new LevelNode[length];
        System.arraycopy(levelNodeArrValuesCustom, 0, levelNodeArr, 0, length);
        return levelNodeArr;
    }

    LevelNode(int _value) {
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
