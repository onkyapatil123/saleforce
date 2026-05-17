public class EmailController {

    public String recipientEmail {get; set;}
    public String emailSubject {get; set;}
    public String emailBody {get; set;}
    public String msg {get; set;}

    public void sendEmail() {

        try {

            // Email validation
            if(String.isBlank(recipientEmail)) {
                msg = 'Email address cannot be empty';
                return;
            }

            Pattern p = Pattern.compile(
                '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$'
            );

            Matcher m = p.matcher(recipientEmail);

            if(!m.matches()) {
                msg = 'Invalid Email ID';
                return;
            }

            // Create email
            Messaging.SingleEmailMessage mail =
                new Messaging.SingleEmailMessage();

            mail.setToAddresses(
                new List<String>{recipientEmail}
            );

            mail.setSubject(emailSubject);

            mail.setPlainTextBody(emailBody);

            // Attachment
            Messaging.EmailFileAttachment attachment =
                new Messaging.EmailFileAttachment();

            attachment.setFileName('Report.txt');

            attachment.setBody(
                Blob.valueOf(
                    'This attachment is sent from Salesforce Apex Visualforce application.'
                )
            );

            attachment.setContentType('text/plain');

            mail.setFileAttachments(
                new Messaging.EmailFileAttachment[]{attachment}
            );

            Messaging.SendEmailResult[] result =
                Messaging.sendEmail(
                    new Messaging.SingleEmailMessage[]{mail}
                );

            if(result[0].isSuccess()) {
                msg = 'Email sent successfully with attachment';
            }
            else {
                msg = 'Failed: ' +
                      result[0].getErrors()[0].getMessage();
            }

        } catch(Exception e) {
            msg = 'Error: ' + e.getMessage();
        }
    }
}