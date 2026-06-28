package com.quickjoy.lib.jkhttp;

import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;

/* JADX INFO: loaded from: classes.dex */
public class InputStreamUtils {
    public static String InputStreamToString(InputStream in, String encoding) throws Exception {
        StringBuffer sb = new StringBuffer();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(in, "UTF-8"));
        while (true) {
            String readLine = bufferedReader.readLine();
            if (readLine != null) {
                sb.append(readLine).append("\n");
            } else {
                return sb.toString();
            }
        }
    }

    public static String InputStreamToString(InputStream in) throws Exception {
        return InputStreamToString(in, "UTF-8");
    }

    public static InputStream StringToInputStream(String in) throws Exception {
        ByteArrayInputStream is = new ByteArrayInputStream(in.getBytes("UTF-8"));
        return is;
    }

    public static byte[] InputStreamToByte(InputStream in) throws IOException {
        ByteArrayOutputStream outStream = new ByteArrayOutputStream();
        byte[] data = new byte[4096];
        while (true) {
            int count = in.read(data, 0, 4096);
            if (count != -1) {
                outStream.write(data, 0, count);
            } else {
                return outStream.toByteArray();
            }
        }
    }

    public static InputStream byteToInputStream(byte[] in) throws Exception {
        ByteArrayInputStream is = new ByteArrayInputStream(in);
        return is;
    }

    public static String byteToString(byte[] in) throws Exception {
        InputStream is = byteToInputStream(in);
        return InputStreamToString(is);
    }
}
