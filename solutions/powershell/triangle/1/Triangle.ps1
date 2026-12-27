Enum Triangle {
        EQUILATERAL
        ISOSCELES
        SCALENE
    }

Function Get-Triangle() {
    <#
    .SYNOPSIS
    Determine if a triangle is equilateral, isosceles, or scalene.

    .DESCRIPTION
    Given 3 sides of a triangle, return the type of that triangle if it is a valid triangle.
    
    .PARAMETER Sides
    The lengths of a triangle's sides.

    .EXAMPLE
    Get-Triangle -Sides @(1,2,3)
    Return: [Triangle]::SCALENE
    #>
    
    [CmdletBinding()]
    Param (
        [double[]]$Sides
    )

    If ($Sides[0] -gt 0.0 -and $Sides[1] -gt 0.0 -and $Sides[2] -gt 0.0)
    {
        If ($Sides[0] + $Sides[1] -ge $Sides[2] -and $Sides[1] + $Sides[2] -ge $Sides[0] -and $Sides[0] + $Sides[2] -ge $Sides[1])
        {
           If($Sides[0] -eq $Sides[1] -and $Sides[0] -eq $Sides[2])
            {
                $TriangleType = [Triangle]::EQUILATERAL
            }
            Elseif($Sides[0] -eq $Sides[1] -or $Sides[0] -eq $Sides[2] -or $Sides[1] -eq $Sides[2])
            {
                $TriangleType = [Triangle]::ISOSCELES
            }
            Else
            {
                $TriangleType = [Triangle]::SCALENE
            }
        }
        Else
        {
           Throw "*Side lengths violate triangle inequality.*" 
        } 
    }
    Else
    {
        Throw "*All side lengths must be positive.*"
    }
    return $TriangleType
    
    
    #Throw "Please implement this function"
}