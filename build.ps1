# PowerShell script to handle EAS build with automatic input
Write-Host "Starting EAS Build for Android..."

# Create a temporary file with the input
$inputFile = "input.txt"
"Y" | Out-File -FilePath $inputFile -Encoding ASCII

# Run the build command with input redirection
try {
    Get-Content $inputFile | npx eas build --platform android --profile preview
} finally {
    # Clean up the temporary file
    if (Test-Path $inputFile) {
        Remove-Item $inputFile
    }
}
