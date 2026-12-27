Function Invoke-ArmstrongNumbers() {
    <#
    .SYNOPSIS
    Determine if a number is an Armstrong number.

    .DESCRIPTION
    An Armstrong number is a number that is the sum of its own digits each raised to the power of the number of digits.

    .PARAMETER Number
    The number to check.

    .EXAMPLE
    Invoke-ArmstrongNumbers -Number 12
    #>
    [CmdletBinding()]
    Param(
        [Int64]$Number
    )

    $Digits = $Number.ToString()
    $DigitsNumber = $Digits.Length
    $Result = 0

    foreach ($i in $Digits.ToCharArray()) {
        $digit = [int][string]$i
        $Result += [Math]::Pow($digit, $DigitsNumber)
    }
    return ($Number -eq $Result)

    #Throw "Please implement this function"
}
