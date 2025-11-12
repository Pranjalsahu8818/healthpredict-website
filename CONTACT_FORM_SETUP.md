# 📧 Contact Form Email & SMS Setup Guide

## ✅ Feature Overview

When users submit the contact form on your website, you can receive notifications via:
- **Email** (Gmail, Outlook, etc.)
- **SMS** (via Twilio - optional)

---

## 📧 Email Notifications Setup (Gmail)

### Step 1: Enable Gmail App Password

1. Go to your Google Account: https://myaccount.google.com/
2. Click on **Security** (left sidebar)
3. Enable **2-Step Verification** (if not already enabled)
4. After enabling 2FA, go back to Security
5. Click on **App passwords**
6. Select **Mail** and **Windows Computer**
7. Click **Generate**
8. **Copy the 16-character password** (e.g., `abcd efgh ijkl mnop`)

### Step 2: Configure Backend .env File

Open `backend/.env` and update these lines:

```env
# Email Configuration
SMTP_SERVER=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=your-actual-email@gmail.com
SMTP_PASSWORD=abcdefghijklmnop
ADMIN_EMAIL=your-actual-email@gmail.com
```

**Example:**
```env
SMTP_USERNAME=john.doe@gmail.com
SMTP_PASSWORD=abcd efgh ijkl mnop
ADMIN_EMAIL=john.doe@gmail.com
```

### Step 3: Test Email Configuration

1. Start the backend server
2. Open browser: http://127.0.0.1:8000/contact/test-email
3. Should show: `"configured": true`

### Step 4: Test Contact Form

1. Go to your website: http://localhost:3000/contact
2. Fill out the contact form
3. Click "Send Message"
4. Check your email inbox!

---

## 📱 SMS Notifications Setup (Optional - Twilio)

### Step 1: Create Twilio Account

1. Go to: https://www.twilio.com/try-twilio
2. Sign up for a free account
3. Verify your phone number
4. Get $15 free credit

### Step 2: Get Twilio Credentials

1. Go to Twilio Console: https://console.twilio.com/
2. Copy your **Account SID**
3. Copy your **Auth Token**
4. Go to **Phone Numbers** → Get a Twilio phone number

### Step 3: Install Twilio Library

```powershell
cd C:\Users\DELL\OneDrive\Desktop\ddd\backend
.\venv\Scripts\activate
pip install twilio
```

### Step 4: Configure Backend .env File

Open `backend/.env` and add these lines:

```env
# SMS Configuration
TWILIO_ACCOUNT_SID=ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
TWILIO_AUTH_TOKEN=your_auth_token_here
TWILIO_PHONE_NUMBER=+1234567890
ADMIN_PHONE=+919876543210
```

**Example:**
```env
TWILIO_ACCOUNT_SID=AC1234567890abcdef1234567890abcdef
TWILIO_AUTH_TOKEN=1234567890abcdef1234567890abcdef
TWILIO_PHONE_NUMBER=+15551234567
ADMIN_PHONE=+919876543210
```

### Step 5: Test SMS

1. Restart backend server
2. Submit contact form
3. You'll receive SMS on your phone!

---

## 🎯 How It Works

### When User Submits Contact Form:

1. **Form Data Sent** → Backend API receives the submission
2. **Email Sent** → You receive a formatted email with:
   - User's name, email, phone
   - Subject and message
   - Timestamp
   - Direct reply link
3. **SMS Sent** (if configured) → You receive SMS with:
   - User's name and contact info
   - Message preview

### Email Template Preview:

```
🔔 New Contact Form Submission

Name: John Doe
Email: john@example.com
Phone: +1234567890
Subject: Question about predictions

Message:
Hello, I have a question about how the disease prediction works...

---
Reply directly to john@example.com to respond
```

---

## 🔧 Troubleshooting

### Email Not Sending?

**Check 1: Gmail App Password**
- Make sure you used App Password, not your regular Gmail password
- App password should be 16 characters (remove spaces)

**Check 2: Less Secure Apps**
- If using old Gmail, enable "Less secure app access"
- Better: Use App Password with 2FA

**Check 3: Backend Logs**
- Check backend terminal for error messages
- Look for "✓ Email notification sent" or "✗ Failed to send email"

**Check 4: Test Configuration**
- Visit: http://127.0.0.1:8000/contact/test-email
- Should show `"configured": true`

### SMS Not Sending?

**Check 1: Twilio Credits**
- Make sure you have credits in your Twilio account
- Free trial: $15 credit

**Check 2: Phone Number Verification**
- In free trial, you can only send to verified numbers
- Verify your phone in Twilio console

**Check 3: Twilio Library**
- Make sure twilio is installed: `pip install twilio`

**Check 4: Credentials**
- Double-check Account SID and Auth Token
- Make sure phone numbers include country code (+1, +91, etc.)

---

## 📝 Using Other Email Providers

### Outlook/Hotmail

```env
SMTP_SERVER=smtp-mail.outlook.com
SMTP_PORT=587
SMTP_USERNAME=your-email@outlook.com
SMTP_PASSWORD=your-password
```

### Yahoo Mail

```env
SMTP_SERVER=smtp.mail.yahoo.com
SMTP_PORT=587
SMTP_USERNAME=your-email@yahoo.com
SMTP_PASSWORD=your-app-password
```

### Custom SMTP Server

```env
SMTP_SERVER=mail.yourdomain.com
SMTP_PORT=587
SMTP_USERNAME=contact@yourdomain.com
SMTP_PASSWORD=your-password
```

---

## 🎨 Customization

### Change Email Template

Edit: `backend/app/api/contact.py`

Look for the `html_body` variable in `send_email_notification()` function.

### Change SMS Message

Edit: `backend/app/api/contact.py`

Look for the `message_body` variable in `send_sms_notification()` function.

---

## ✅ Quick Setup Checklist

- [ ] Enable Gmail 2-Step Verification
- [ ] Generate Gmail App Password
- [ ] Update `backend/.env` with email credentials
- [ ] Restart backend server
- [ ] Test email configuration endpoint
- [ ] Submit test contact form
- [ ] Check email inbox
- [ ] (Optional) Set up Twilio account
- [ ] (Optional) Install twilio library
- [ ] (Optional) Configure SMS credentials
- [ ] (Optional) Test SMS notifications

---

## 🚀 You're All Set!

Once configured, every contact form submission will automatically:
- ✅ Send you an email notification
- ✅ Send you an SMS (if configured)
- ✅ Log the submission in backend console
- ✅ Show success message to the user

**No more missed inquiries!** 📬
