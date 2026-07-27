package com.disaster.util;

import java.util.Properties;

import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class EmailUtil {

    private static final String EMAIL =
            "yourgmail@gmail.com";

    private static final String PASSWORD =
            "your_app_password";

    public static boolean sendEmail(
            String recipient,
            String subject,
            String messageText) {

        boolean status = false;

        try {

            Properties props = new Properties();

            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");

            Session session = Session.getInstance(
                    props,
                    new javax.mail.Authenticator() {

                @Override
                protected PasswordAuthentication
                        getPasswordAuthentication() {

                    return new PasswordAuthentication(
                            EMAIL,
                            PASSWORD
                    );
                }
            });

            Message message =
                    new MimeMessage(session);

            message.setFrom(
                    new InternetAddress(EMAIL));

            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(recipient));

            message.setSubject(subject);

            message.setText(messageText);

            Transport.send(message);

            status = true;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return status;
    }
}