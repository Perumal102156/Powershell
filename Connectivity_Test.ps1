$Server = "127.0.0.1"
$Port = 8000
$LogFile = "C:\Temp\Connectivity_Report.txt"

while ($true)
{
    $Time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    try {
        $Client = New-Object System.Net.Sockets.TcpClient
        $Result = $Client.BeginConnect($Server, $Port, $null, $null)

        if ($Result.AsyncWaitHandle.WaitOne(1000))
        {
            $Client.EndConnect($Result)
            "$Time | SUCCESS | $Server | Port $Port" | Out-File $LogFile -Append
        }
        else
        {
            "$Time | FAILED | Timeout" | Out-File $LogFile -Append
        }

        $Client.Close()
    }
    catch
    {
        "$Time | FAILED | $($_.Exception.Message)" | Out-File $LogFile -Append
    }

    Start-Sleep -Seconds 1
}