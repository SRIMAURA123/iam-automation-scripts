$DOMAIN = "lab.local"
$LOG    = "C:\IAMLabUserLog.txt"
$CSV    = "C:\users.csv"

# Auto-detect IAM-LAB OU path
$OUPath = Get-ADOrganizationalUnit -Filter {Name -eq "IAM-LAB"} |
          Select-Object -ExpandProperty DistinguishedName

Import-Csv $CSV | ForEach-Object {

    $FirstName   = $_.FirstName
    $LastName    = $_.LastName
    $Username    = $_.Username
    $Department  = $_.Department
    $Title       = $_.Title
    $EmployeeID  = $_.EmployeeID
    $TicketNo    = $_.TicketNo
    $Password    = ConvertTo-SecureString $_.Password -AsPlainText -Force
    $UPN         = "$Username@$DOMAIN"
    $DisplayName = "$FirstName $LastName"
    $Description = "Ticket:$TicketNo | CreatedBy:$env:USERNAME | Date:$(Get-Date -Format 'yyyy-MM-dd')"

    try {
        New-ADUser `
            -GivenName             $FirstName `
            -Surname               $LastName `
            -DisplayName           $DisplayName `
            -Name                  $DisplayName `
            -SamAccountName        $Username `
            -UserPrincipalName     $UPN `
            -EmailAddress          $UPN `
            -Department            $Department `
            -Title                 $Title `
            -EmployeeID            $EmployeeID `
            -Description           $Description `
            -Path                  $OUPath `
            -AccountPassword       $Password `
            -Enabled               $true `
            -ChangePasswordAtLogon $false

        $msg = "$(Get-Date -Format 'yyyy-MM-dd HH:mm') | SUCCESS | $DisplayName | $UPN"
        Write-Host $msg -ForegroundColor Green
        Add-Content $LOG $msg

    } catch {
        $err = "$(Get-Date -Format 'yyyy-MM-dd HH:mm') | FAILED | $DisplayName | $($_.Exception.Message)"
        Write-Host $err -ForegroundColor Red
        Add-Content $LOG $err
    }
}

Write-Host "Done. Log saved to $LOG" -ForegroundColor Cyan
