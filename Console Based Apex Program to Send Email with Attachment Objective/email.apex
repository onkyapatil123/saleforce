public class EmailNotification {

    public static void sendEmailWithAttachment(
        String recipientEmail,
        String subject,
        String messageBody
    ) {

        // Create email message
        Messaging.SingleEmailMessage mail =
            new Messaging.SingleEmailMessage();

        // Set recipient
        mail.setToAddresses(
            new List<String>{recipientEmail}
        );

        // Set subject
        mail.setSubject(subject);

        // Set body
        mail.setPlainTextBody(messageBody);

        // Create attachment
        Messaging.EmailFileAttachment attachment =
            new Messaging.EmailFileAttachment();

        attachment.setFileName('StudentReport.txt');

        attachment.setBody(
            Blob.valueOf(
                'This is sample attachment sent from Salesforce Apex.'
            )
        );

        attachment.setContentType('text/plain');

        // Attach file
        mail.setFileAttachments(
            new Messaging.EmailFileAttachment[]{attachment}
        );

        // Send email
        Messaging.SendEmailResult[] result =
            Messaging.sendEmail(
                new Messaging.SingleEmailMessage[]{mail}
            );

        // Display result
        if(result[0].isSuccess()) {
            System.debug('Email sent successfully.');
        }
        else {
            System.debug(
                'Email failed: ' +
                result[0].getErrors()[0].getMessage()
            );
        }
    }
}