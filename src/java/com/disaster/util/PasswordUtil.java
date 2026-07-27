package com.disaster.util;

import java.security.MessageDigest;

public class PasswordUtil {

    public static String encryptPassword(String password) {

        try {

            MessageDigest md =
                    MessageDigest.getInstance("SHA-256");

            byte[] hash =
                    md.digest(password.getBytes());

            StringBuilder sb =
                    new StringBuilder();

            for (byte b : hash) {

                sb.append(
                        String.format("%02x", b)
                );
            }

            return sb.toString();

        } catch (Exception e) {

            e.printStackTrace();
        }

        return null;
    }

    public static boolean verifyPassword(
            String plainPassword,
            String encryptedPassword) {

        String hashed =
                encryptPassword(plainPassword);

        return hashed != null
                && hashed.equals(encryptedPassword);
    }
}