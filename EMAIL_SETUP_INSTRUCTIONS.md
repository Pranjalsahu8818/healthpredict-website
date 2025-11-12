# 📧 Email Setup for Contact Form - Quick Guide

## Your Email: sahupranjal9111@gmail.com

Follow these steps to receive contact form submissions directly in your Gmail inbox:

---

## Step 1: Generate Gmail App Password

1. **Go to Google Account Settings**
   - Visit: https://myaccount.google.com/
   - Sign in with: `sahupranjal9111@gmail.com`

2. **Enable 2-Step Verification** (if not already enabled)
   - Click **Security** in the left sidebar
   - Scroll to "How you sign in to Google"
   - Click **2-Step Verification**
   - Follow the setup wizard
   - Verify with your phone number

3. **Generate App Password**
   - After enabling 2-Step Verification, go back to **Security**
   - Scroll down to "How you sign in to Google"
   - Click **App passwords** (you'll see this option after enabling 2FA)
   - You may need to sign in again
   - Select app: **Mail**
   - Select device: **Windows Computer**
   - Click **Generate**
   - **COPY the 16-character password** (example: `abcd efgh ijkl mnop`)
   - Remove spaces when copying: `abcdefghijklmnop`

---

## Step 2: Update Backend Configuration

1. **Open the file**: `C:\Users\DELL\OneDrive\Desktop\ddd\backend\.env`

2. **Find this line**:
   ```
   SMTP_PASSWORD=your-app-password-here
   ```

3. **Replace with your App Password**:
   ```
   SMTP_PASSWORD=abcdefghijklmnop
   ```
   (Use the actual 16-character password you generated, without spaces)

4. **Save the file**

---

## Step 3: Restart Backend Server

1. **Stop the current backend server**:
   - Go to the PowerShell window running the backend
   - Press `Ctrl + C`

2. **Start it again**:
   ```powershell
   cd C:\Users\DELL\OneDrive\Desktop\ddd\backend
   .\venv\Scripts\Activate.ps1
   python main.py
   ```

---

## Step 4: Test the Contact Form

1. **Open your website**: http://localhost:3000/contact

2. **Fill out the form**:
   - Name: Test User
   - Email: test@example.com
   - Subject: Test Message
   - Message: This is a test message

3. **Click "Send Message"**

4. **Check your email**: `sahupranjal9111@gmail.com`
   - You should receive a formatted email with the contact form details
   - Subject: "New Contact Form Submission: Test Message"

---

## 📧 What You'll Receive

Every time someone submits the contact form, you'll get an email like this:

```
Subject: New Contact Form Submission: [Their Subject]

🔔 New Contact Form Submission

Name: John Doe
Email: john@example.com
Phone: +1234567890
Subject: Question about disease prediction

Message:
Hello, I have a question about how your disease 
prediction system works...

---
Reply directly to john@example.com to respond
Sent: 2025-10-09 18:06:59
```

---

## 🔧 Troubleshooting

### ❌ Email Not Sending?

**Problem 1: "Authentication failed"**
- Make sure you're using the **App Password**, not your regular Gmail password
- App password should be 16 characters (no spaces)

**Problem 2: "App passwords not showing"**
- Make sure 2-Step Verification is enabled first
- Wait a few minutes after enabling 2FA
- Try signing out and back in to Google Account

**Problem 3: "SMTP connection failed"**
- Check your internet connection
- Make sure Gmail isn't blocking the connection
- Try disabling antivirus temporarily

### ✅ Verify Configuration

Visit this URL to check if email is configured:
http://127.0.0.1:8000/contact/test-email

Should show:
```json
{
  "configured": true,
  "smtp_username": "sahupranjal9111@gmail.com",
  "admin_email": "sahupranjal9111@gmail.com"
}
```

---

## 📝 Quick Reference

**Your Email**: `sahupranjal9111@gmail.com`

**Configuration File**: `backend\.env`

**Required Settings**:
```env
SMTP_USERNAME=sahupranjal9111@gmail.com
SMTP_PASSWORD=[your-16-char-app-password]
ADMIN_EMAIL=sahupranjal9111@gmail.com
```

**Test Endpoint**: http://127.0.0.1:8000/contact/test-email

**Contact Page**: http://localhost:3000/contact

---

## ✅ Setup Checklist

- [ ] Enable 2-Step Verification on Gmail
- [ ] Generate App Password
- [ ] Copy the 16-character password (remove spaces)
- [ ] Update `backend\.env` file with the password
- [ ] Save the file
- [ ] Restart backend server
- [ ] Test configuration endpoint
- [ ] Submit test contact form
- [ ] Check email inbox at sahupranjal9111@gmail.com
- [ ] Celebrate! 🎉

---

## 🚀 You're All Set!

Once configured, every contact form submission will automatically arrive in your Gmail inbox at **sahupranjal9111@gmail.com**.

**No more missed inquiries!** 📬
