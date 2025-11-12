# Test PDF Download

## Quick Test Steps:

1. **Get your auth token:**
   - Open browser
   - Go to http://localhost:3000
   - Login if not already
   - Press F12 (DevTools)
   - Go to Console tab
   - Type: `document.cookie`
   - Copy the value after `auth_token=`

2. **Get a prediction ID:**
   - Go to http://localhost:3000/history
   - Look at any prediction
   - The ID is in the URL or card

3. **Test the endpoint directly:**
   - Open a new browser tab
   - Go to: `http://127.0.0.1:8000/predictions/YOUR_PREDICTION_ID/download-report?auth=YOUR_TOKEN`
   - Replace YOUR_PREDICTION_ID and YOUR_TOKEN
   - PDF should download immediately

## If it works in step 3:
The backend is fine, just refresh the frontend page and try again.

## If it doesn't work in step 3:
Check the backend terminal for error messages.
