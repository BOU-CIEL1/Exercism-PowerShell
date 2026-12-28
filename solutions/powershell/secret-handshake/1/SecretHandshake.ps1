Function Invoke-SecretHandshake() {
    <#
    .SYNOPSIS
    Convert a number between 1 and 31 to a sequence of actions in the secret handshake.

    .DESCRIPTION
    The sequence of actions is chosen by looking at the rightmost five digits of the number once it's been converted to binary.
    Start at the right-most digit and move left.

    The actions for each number place are:
    00001 = wink
    00010 = double blink
    00100 = close your eyes
    01000 = jump
    10000 = Reverse the order of the operations in the secret handshake.
    
    .PARAMETER Number
    The value to be converted into a sequence of actions.

    .EXAMPLE
    Invoke-SecretHandshake -Number 2
    Returns: @("double blink")
     #>
    [CmdletBinding()]
    Param(
        [int]$Number
    )

    # Liste des actions possibles
    $Actions = @("wink", "double blink", "close your eyes", "jump")

    $Result = [System.Collections.Generic.List[object]]::new()
    
    # Définir si le nombre est entre 1 et 31
    If ($Number -ge 1 -and $Number -le 31)
    {
        # Convertir le nombre décimal en nombre binaire
        $BinaryNumber = [Convert]::ToString($Number, 2).PadLeft(5, '0')

        # Vérifier l'action à faire pour chaque cas
        If ($BinaryNumber[4] -eq '1')
        {
            $Result.Add($Actions[0])
        }
        If ($BinaryNumber[3] -eq '1')
        {
            $Result.Add($Actions[1])
        }
        If ($BinaryNumber[2] -eq '1')
        {
            $Result.Add($Actions[2])
        }
        If ($BinaryNumber[1] -eq '1')
        {
            $Result.Add($Actions[3])
        }
        If ($BinaryNumber[0] -eq '1')
        {
            # Inverser le sens de la liste
            $Result.Reverse()
        }
    }
    Else
    {
    }
    return $Result

    
    
}