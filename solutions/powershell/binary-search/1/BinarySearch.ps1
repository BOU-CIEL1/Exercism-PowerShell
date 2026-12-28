Function Invoke-BinarySearch() {
    <#
    .SYNOPSIS
    Perform a binary search on a sorted array.

    .DESCRIPTION
    Take an array of integers and a search value and return the index of the value in the array.

    .PARAMETER Array
    The array to search.

    .PARAMETER Value
    The value to search for.

    .EXAMPLE
    Invoke-BinarySearch -Array @(1, 2, 3, 4, 5) -Value 3
    #>
    [CmdletBinding()]
    Param(
        [Int64[]]$Array,
        [Int64]$Value
    )

    # Initialisation variables représentant les limites de la liste
    $Left = 0
    $Right = $Array.Length-1

    While($Left -le $Right) # Tant que la limite de gauche est plus petite ou égale à la limite de droite
    {
        # Initialisation de la variable qui détermine l'emplacement de la valeur du milieu
        $Middle = [math]::Floor(($Left + $Right) / 2)

        # Comparer avec le nombre qu'on recherche
        If ($Array[$Middle] -eq $Value) # Si la valeur du milieu est égale au nombre qu'on recherche on le retourne
        {
            return $Middle
        }
        Elseif ($Array[$Middle] -lt $Value) # S'il est plus petit, la limite de gauche devient l'index après le milieu
        {
            $Left = $Middle + 1
        }
        Elseif ($Array[$Middle] -gt $Value) # S'il est plus grand, la limite de droite devient l'index avant le milieu
        {
            $Right = $Middle - 1
        }
    }
    Throw "*error: value not in array*" # Erreur envoyée si le nombre ne se trouve pas dans la liste

    #throw "Please implement this function"
}
