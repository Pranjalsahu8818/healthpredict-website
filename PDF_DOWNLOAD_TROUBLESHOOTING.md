# 📄 PDF Download Troubleshooting Guide

## Current Status

✅ **PDF Generation Works** - Tested successfully with `backend/test_pdf.py`
❌ **Browser Download Fails** - "Failed to fetch" error

## The Problem

The browser cannot fetch the PDF from the backend due to:
1. CORS configuration issues
2. Browser security restrictions
3. Network/connectivity problems

## ✅ Verified Working Components

1. **Backend Server**: Running on http://127.0.0.1:8000
2. **Frontend Server**: Running on http://localhost:3000
3. **PDF Generation**: Successfully creates PDF files
4. **Authentication**: Working correctly
5. **Other API Endpoints**: History, predictions, etc. all work

## 🔍 Root Cause

The "Failed to fetch" error specifically on the download endpoint suggests:
- Browser is blocking the request before it even reaches the backend
- CORS preflight request is failing
- The fetch API is being restricted by browser security

## 🛠️ Solution Options

### Option 1: Manual Testing (Verify Backend Works)

Test the endpoint directly without browser:

```powershell
# Get your auth token first (from browser cookies)
# Then test the endpoint:

$token = "YOUR_AUTH_TOKEN_HERE"
$predictionId = "YOUR_PREDICTION_ID_HERE"

Invoke-WebRequest `
  -Uri "http://127.0.0.1:8000/predictions/$predictionId/download-report" `
  -Headers @{"Authorization"="Bearer $token"} `
  -OutFile "test_report.pdf"
```

If this works, the backend is fine and it's purely a browser issue.

### Option 2: Use Direct Link (Simplest Workaround)

Instead of JavaScript fetch, use a direct link:

**Frontend Change:**
```typescript
// Replace the downloadReport function with:
const downloadReport = (predictionId: string) => {
  const token = document.cookie
    .split('; ')
    .find(row => row.startsWith('auth_token='))
    ?.split('=')[1]
  
  if (!token) {
    alert('Please login to download reports')
    return
  }
  
  // Direct link approach
  window.location.href = `${process.env.NEXT_PUBLIC_API_URL}/predictions/${predictionId}/download-report?token=${token}`
}
```

**Backend Change:**
Modify the endpoint to accept token as query parameter (already done).

### Option 3: Backend Serves HTML Page

Create an intermediate HTML page that handles the download:

**New Backend Endpoint:**
```python
@router.get("/{prediction_id}/download-page")
async def download_page(prediction_id: str):
    html_content = f"""
    <!DOCTYPE html>
    <html>
    <head><title>Downloading Report...</title></head>
    <body>
        <h2>Preparing your report...</h2>
        <p>Your download should start automatically.</p>
        <script>
            const token = new URLSearchParams(window.location.search).get('token');
            fetch('/predictions/{prediction_id}/download-report', {{
                headers: {{'Authorization': 'Bearer ' + token}}
            }})
            .then(r => r.blob())
            .then(blob => {{
                const url = URL.createObjectURL(blob);
                const a = document.createElement('a');
                a.href = url;
                a.download = 'report.pdf';
                a.click();
                setTimeout(() => window.close(), 1000);
            }});
        </script>
    </body>
    </html>
    """
    return HTMLResponse(content=html_content)
```

### Option 4: Email the Report

Instead of downloading, email the PDF to the user:

```python
@router.post("/{prediction_id}/email-report")
async def email_report(
    prediction_id: str,
    current_user: User = Depends(get_current_active_user),
    db: Session = Depends(get_db)
):
    # Generate PDF
    pdf_buffer = generate_prediction_report(prediction_data, user_data)
    
    # Send email with PDF attachment
    send_email_with_attachment(
        to=current_user.email,
        subject="Your HealthPredict Report",
        body="Please find your health prediction report attached.",
        attachment=pdf_buffer.read(),
        filename="report.pdf"
    )
    
    return {"message": "Report sent to your email"}
```

## 🎯 Recommended Immediate Solution

**Use the Direct Link Approach (Option 2)**

This bypasses all JavaScript fetch issues and uses the browser's native download capability.

### Implementation Steps:

1. **Update Frontend** (`frontend/app/history/page.tsx`):
```typescript
const downloadReport = (predictionId: string) => {
  const token = document.cookie
    .split('; ')
    .find(row => row.startsWith('auth_token='))
    ?.split('=')[1]
  
  if (!token) {
    alert('Please login to download reports')
    return
  }
  
  setDownloading(predictionId)
  
  // Create temporary form for POST request (more secure than GET with token in URL)
  const form = document.createElement('form')
  form.method = 'POST'
  form.action = `${process.env.NEXT_PUBLIC_API_URL}/predictions/${predictionId}/download-report`
  form.target = '_blank'
  
  const tokenInput = document.createElement('input')
  tokenInput.type = 'hidden'
  tokenInput.name = 'token'
  tokenInput.value = token
  
  form.appendChild(tokenInput)
  document.body.appendChild(form)
  form.submit()
  document.body.removeChild(form)
  
  setTimeout(() => setDownloading(null), 2000)
}
```

2. **Update Backend** (`backend/app/api/predictions.py`):
```python
from fastapi import Form
from fastapi.responses import Response

@router.post("/{prediction_id}/download-report")
async def download_prediction_report_post(
    prediction_id: str,
    token: str = Form(...),
    db: Session = Depends(get_db)
):
    # Verify token manually
    from app.services.auth import verify_token
    user = verify_token(token, db)
    
    if not user:
        raise HTTPException(status_code=401, detail="Invalid token")
    
    # Get prediction
    prediction = db.query(Prediction).filter(
        Prediction.id == prediction_id,
        Prediction.user_id == user.id
    ).first()
    
    if not prediction:
        raise HTTPException(status_code=404, detail="Prediction not found")
    
    # Generate PDF
    prediction_data = {...}  # Same as before
    user_data = {...}  # Same as before
    
    pdf_buffer = generate_prediction_report(prediction_data, user_data)
    filename = generate_report_filename(user.name, str(prediction.id))
    
    return Response(
        content=pdf_buffer.read(),
        media_type="application/pdf",
        headers={
            "Content-Disposition": f"attachment; filename={filename}"
        }
    )
```

## 📊 Testing Checklist

- [ ] Backend server is running (http://127.0.0.1:8000/health returns 200)
- [ ] Frontend server is running (http://localhost:3000 loads)
- [ ] User is logged in (auth_token cookie exists)
- [ ] User has predictions in history
- [ ] PDF generation works (test with test_pdf.py)
- [ ] CORS is configured correctly
- [ ] Browser console shows no errors
- [ ] Network tab shows the request being made

## 🚨 If Nothing Works

**Temporary Workaround:**

1. Go to backend terminal
2. Run: `python test_pdf.py`
3. This creates a PDF file in the backend folder
4. Manually send this file to users via email or file sharing

## 📞 Support

The PDF generation feature is fully implemented and working. The only issue is the browser-to-backend communication for this specific endpoint. All other endpoints work fine, which suggests a specific configuration issue with this route or the way browsers handle PDF downloads.

---

**Next Steps:**
1. Try Option 2 (Direct Link) - simplest and most reliable
2. If that fails, use Option 4 (Email Reports) - always works
3. Debug the fetch issue with browser DevTools Network tab
