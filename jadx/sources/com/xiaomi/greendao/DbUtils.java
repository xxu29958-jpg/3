package com.xiaomi.greendao;

import android.content.Context;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes3.dex */
public class DbUtils {
    public static int a(Context context, SQLiteDatabase sQLiteDatabase, String str) {
        return a(context, sQLiteDatabase, str, true);
    }

    public static int a(Context context, SQLiteDatabase sQLiteDatabase, String str, boolean z) {
        String[] strArrSplit = new String(a(context, str), "UTF-8").split(";(\\s)*[\n\r]");
        int iA = z ? a(sQLiteDatabase, strArrSplit) : b(sQLiteDatabase, strArrSplit);
        DaoLog.c("Executed " + iA + " statements from SQL script '" + str + "'");
        return iA;
    }

    public static int a(SQLiteDatabase sQLiteDatabase, String[] strArr) {
        sQLiteDatabase.beginTransaction();
        try {
            int iB = b(sQLiteDatabase, strArr);
            sQLiteDatabase.setTransactionSuccessful();
            return iB;
        } finally {
            sQLiteDatabase.endTransaction();
        }
    }

    public static int a(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[4096];
        int i = 0;
        while (true) {
            int i2 = inputStream.read(bArr);
            if (i2 == -1) {
                return i;
            }
            outputStream.write(bArr, 0, i2);
            i += i2;
        }
    }

    public static void a(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.execSQL("VACUUM");
    }

    public static void a(SQLiteDatabase sQLiteDatabase, String str) {
        Cursor cursorQuery = sQLiteDatabase.query(str, null, null, null, null, null, null);
        try {
            DaoLog.b(DatabaseUtils.dumpCursorToString(cursorQuery));
        } finally {
            cursorQuery.close();
        }
    }

    public static byte[] a(Context context, String str) throws IOException {
        InputStream inputStreamOpen = context.getResources().getAssets().open(str);
        try {
            return a(inputStreamOpen);
        } finally {
            inputStreamOpen.close();
        }
    }

    public static byte[] a(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        a(inputStream, byteArrayOutputStream);
        return byteArrayOutputStream.toByteArray();
    }

    public static int b(SQLiteDatabase sQLiteDatabase, String[] strArr) {
        int i = 0;
        for (String str : strArr) {
            String strTrim = str.trim();
            if (strTrim.length() > 0) {
                sQLiteDatabase.execSQL(strTrim);
                i++;
            }
        }
        return i;
    }
}
