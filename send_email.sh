#!/bin/bash

# This script demonstrates sending an email from the Linux command line using the 'mail' command.
# It's a simple yet powerful way to automate notifications or send reports.

# --- Configuration ---
# Replace with your recipient's email address
RECIPIENT="recipient@example.com"
# Replace with your sender's email address (often your system user or a configured alias)
SENDER="sender@example.com"
# Subject of the email
SUBJECT="Automated Email from Linux Command Line"
# Body of the email. You can include variables or command output.
BODY="This is an automated email sent from the Linux command line.

Timestamp: $(date)
Hostname: $(hostname)

This is a demonstration of the 'mail' command."

# --- Sending the Email ---
# The 'mail' command is a common utility for sending emails from the command line.
# -s: specifies the subject of the email.
# The body of the email is piped into the command.

echo "$BODY" | mail -s "$SUBJECT" -r "$SENDER" "$RECIPIENT"

# Check the exit status of the mail command
if [ $? -eq 0 ]; then
  echo "Email sent successfully to $RECIPIENT"
else
  echo "Error sending email to $RECIPIENT"
  echo "Please ensure your system is configured to send mail (e.g., via sendmail or postfix)."
fi
