package com.bantuxiaomi.utility;

import android.content.Context;
import android.support.v4.content.ContextCompat;
import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.ex.ExUtils;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.InputStream;
import java.io.InputStreamReader;

/* JADX INFO: loaded from: classes.dex */
public class FileUtils {
    private static final String CHARSET = "UTF-8";
    private static final String TAG = "BaseLib Fu";
    private static Context mContext;
    private static volatile FileUtils sInstance;

    private FileUtils() {
    }

    public static FileUtils getInstance(Context context) {
        if (sInstance == null) {
            sInstance = new FileUtils();
        }
        mContext = context;
        return sInstance;
    }

    public File getFile(String dirPath, String fileName) {
        if (ContextCompat.checkSelfPermission(mContext, "android.permission.READ_PHONE_STATE") != 0) {
            return null;
        }
        try {
            File dir = new File(dirPath);
            if (!dir.exists()) {
                dir.mkdirs();
            }
            File logFile = new File(dir, fileName);
            if (!logFile.exists()) {
                logFile.createNewFile();
                return logFile;
            }
            return logFile;
        } catch (Exception e) {
            ExUtils.printThrowableInfo(e);
            return null;
        }
    }

    public void saveFlag2Internal(String dirPath, String filename, String flagPrefix, String falgValue) {
        if (ContextCompat.checkSelfPermission(mContext, "android.permission.READ_PHONE_STATE") == 0) {
            try {
                String flag = String.valueOf(flagPrefix) + ":" + falgValue;
                cleanFileContent(dirPath, filename);
                File flagFile = getFile(dirPath, filename);
                FileOutputStream fos = new FileOutputStream(flagFile, true);
                fos.write(k.a(flag, i.a()).getBytes("UTF-8"));
                fos.close();
            } catch (Exception e) {
                ExUtils.printThrowableInfo(e);
            }
        }
    }

    public String getFlagFromInternal(String dirPath, String filename, String flagPrefix) {
        try {
            String flag = "";
            String cacheContent = getInstance(mContext).getFileContent(dirPath, filename);
            if (TextUtils.isEmpty(cacheContent)) {
                Log.d(TAG, "gffi return empty");
            } else if (cacheContent.startsWith(flagPrefix)) {
                flag = cacheContent.substring(cacheContent.indexOf(":") + 1, cacheContent.length());
            }
            return flag;
        } catch (Exception e) {
            ExUtils.printThrowableInfo(e);
            return "";
        }
    }

    public String getFileContent(String dirPath, String fileName) {
        if (ContextCompat.checkSelfPermission(mContext, "android.permission.READ_PHONE_STATE") == 0) {
            String encryptContent = "";
            File file = getFile(dirPath, fileName);
            if (file == null) {
                return "";
            }
            try {
                InputStream instream = new FileInputStream(file);
                InputStreamReader inputreader = new InputStreamReader(instream);
                BufferedReader buffreader = new BufferedReader(inputreader);
                while (true) {
                    String line = buffreader.readLine();
                    if (line == null) {
                        break;
                    }
                    encryptContent = String.valueOf(encryptContent) + line + "\n";
                }
                instream.close();
                buffreader.close();
                if (TextUtils.isEmpty(encryptContent)) {
                    return "";
                }
                String cacheContent = k.b(encryptContent, i.a());
                return cacheContent;
            } catch (Exception e) {
                ExUtils.printThrowableInfo(e);
                return "";
            }
        }
        return "";
    }

    public void writeContent2File(String dirPath, String fileName, String content) {
        if (ContextCompat.checkSelfPermission(mContext, "android.permission.READ_PHONE_STATE") == 0) {
            try {
                if (!TextUtils.isEmpty(dirPath) && !TextUtils.isEmpty(fileName)) {
                    File dir = new File(dirPath);
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }
                    File file = new File(dir, fileName);
                    if (!file.exists()) {
                        file.createNewFile();
                    }
                    FileWriter fstreamWrite = new FileWriter(file);
                    BufferedWriter out = new BufferedWriter(fstreamWrite);
                    out.write(k.a(content, i.a()));
                    out.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public void cleanFileContent(String dirPath, String fileName) {
        if (ContextCompat.checkSelfPermission(mContext, "android.permission.READ_PHONE_STATE") == 0) {
            try {
                if (!TextUtils.isEmpty(dirPath) && !TextUtils.isEmpty(fileName)) {
                    File file = new File(new File(dirPath), fileName);
                    if (file.exists() && !file.isDirectory()) {
                        FileWriter fstreamWrite = new FileWriter(file);
                        BufferedWriter out = new BufferedWriter(fstreamWrite);
                        out.write("");
                        out.close();
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
