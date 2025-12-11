# Paths
$Source = "D:\Reception\ORU_Segur_DMP\TemporisationRadio"
$Destination = "D:\Reception\ORU_Segur_DMP\RadioATraiter"

# Calculate date threshold
$LimitDate = (Get-Date).AddDays(-15)

# Get files older than 15 days and move them
Get-ChildItem -Path $Source -File | Where-Object {
    $_.LastWriteTime -le $LimitDate
} | ForEach-Object {
    Move-Item -Path $_.FullName -Destination $Destination
}