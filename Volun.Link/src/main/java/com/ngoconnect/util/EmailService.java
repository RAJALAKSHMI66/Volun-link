package com.ngoconnect.util;

import java.io.InputStream;
import java.util.Properties;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.mail.*;
import javax.mail.internet.*;

public class EmailService {

    private static final Logger logger = Logger.getLogger(EmailService.class.getName());

    private static String EMAIL_USERNAME;
    private static String EMAIL_PASSWORD;
    private static boolean EMAIL_ENABLED;
    private static String SMTP_HOST;
    private static String SMTP_PORT;

    static {
        try (InputStream input = EmailService.class.getClassLoader().getResourceAsStream("email.properties")) {
            Properties prop = new Properties();
            if (input != null) {
                prop.load(input);
                EMAIL_USERNAME = prop.getProperty("email.username");
                EMAIL_PASSWORD = prop.getProperty("email.password");
                EMAIL_ENABLED = Boolean.parseBoolean(prop.getProperty("email.enabled"));
                SMTP_HOST = prop.getProperty("smtp.host", "smtp.gmail.com");
                SMTP_PORT = prop.getProperty("smtp.port", "587");
            } else {
                logger.warning("email.properties file not found. Email will be disabled.");
                EMAIL_ENABLED = false;
            }
        } catch (Exception e) {
            logger.log(Level.SEVERE, "Error loading email configuration", e);
            EMAIL_ENABLED = false;
        }
    }

    public static boolean sendEmail(String toEmail, String subject, String messageText) {
        if (!EMAIL_ENABLED) {
            logger.info("Email sending is disabled. Skipping email to: " + toEmail);
            return false;
        }

        try {
            Properties props = new Properties();
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", SMTP_HOST);
            props.put("mail.smtp.port", SMTP_PORT);
            props.put("mail.smtp.connectiontimeout", "10000");
            props.put("mail.smtp.timeout", "10000");

            Session session = Session.getInstance(props,
                new Authenticator() {
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(EMAIL_USERNAME, EMAIL_PASSWORD);
                    }
                });

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(EMAIL_USERNAME));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject(subject);
            message.setText(messageText);

            Transport.send(message);

            logger.info("Email sent successfully to: " + toEmail);
            return true;
        } catch (MessagingException e) {
            logger.log(Level.SEVERE, "Failed to send email to: " + toEmail, e);
            return false;
        }
    }
}
