# Test Email Functionality
# Run this after setting up Gmail app password

$testBooking = @{
    name = "Email Test - Honey Tour"
    phone = "9815159924"
    email = "test@honeytour.com"
    pickupLocation = "Chandigarh"
    dropLocation = "Delhi Airport"
    travelDate = "2026-02-25"
    passengers = 4
    vehicle = "Innova Crysta"
    tripType = "One Way"
    message = "Testing email notifications for Honey Tour & Travel"
} | ConvertTo-Json

Write-Host "📧 Testing email functionality..." -ForegroundColor Yellow
Write-Host "Sending test booking to trigger email..." -ForegroundColor Cyan

try {
    $response = Invoke-WebRequest -Uri "http://localhost:5001/api/bookings" -Method POST -Body $testBooking -ContentType "application/json" -UseBasicParsing
    Write-Host "✅ Booking created successfully!" -ForegroundColor Green
    Write-Host "📧 Check harmanjit.grewal76@gmail.com for the email notification" -ForegroundColor Green
} catch {
    Write-Host "❌ Error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Make sure:" -ForegroundColor Yellow
    Write-Host "1. Gmail app password is set in backend/.env" -ForegroundColor White
    Write-Host "2. Backend server is running" -ForegroundColor White
    Write-Host "3. MongoDB is connected" -ForegroundColor White
}