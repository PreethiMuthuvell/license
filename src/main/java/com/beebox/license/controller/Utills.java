package com.beebox.license.controller;

import java.nio.charset.Charset;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Date;

import com.google.common.hash.HashCode;
import com.google.common.hash.HashFunction;
import com.google.common.hash.Hashing;

public class Utills {

    @SuppressWarnings("deprecation")
    public static String createLicenseKey(String userName, String productKey, String versionNumber) {
        final String s = userName + "|" + productKey + "|" + versionNumber;
        final HashFunction hashFunction = Hashing.sha1();
        Charset cs = Charset.forName("UTF-8");
        final HashCode hashCode = hashFunction.hashString(s, cs);
        final String upper = hashCode.toString().toUpperCase();
        StringBuilder sb = new StringBuilder(16);
        for (int i = 0; i < 16; i++) {
            int index = (int) (upper.length() * Math.random());
            sb.append(upper.charAt(index));
        }
        return group(sb.toString());
    }

    private static String group(String s) {
        String result = "";
        for (int i = 0; i < s.length(); i++) {
            if (i % 4 == 0 && i > 0) {
                result += '-';
            }
            result += s.charAt(i);
        }
        return result;
    }

    public static String expiryDate(int vailday, String inputDate) {
        try {
            SimpleDateFormat dtInputFormatter = new SimpleDateFormat("dd-MM-yyyy");
            Date indate = dtInputFormatter.parse(inputDate);
            SimpleDateFormat dtOutputFormatter = new SimpleDateFormat("yyyy-MM-dd");
            LocalDate localDate = LocalDate.parse(dtOutputFormatter.format(indate));
            LocalDate localDates = localDate.plusDays((vailday));
            DateTimeFormatter dateTimeFormatter = DateTimeFormatter.ofPattern("dd-MM-yyyy");
            String formattedDate = localDates.format(dateTimeFormatter);
            return formattedDate;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "";
    }

}