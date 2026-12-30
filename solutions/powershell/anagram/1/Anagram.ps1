Function Invoke-Anagram() {
    <#
    .SYNOPSIS
    Determine if a word is an anagram of other words in a list.

    .DESCRIPTION
    An anagram is a word formed by rearranging the letters of another word, e.g., spar, formed from rasp.
    Given a word and a list of possible anagrams, find the anagrams in the list.

    .PARAMETER Subject
    The word to check

    .PARAMETER Candidates
    The list of possible anagrams

    .EXAMPLE
    Invoke-Anagram -Subject "listen" -Candidates @("enlists" "google" "inlets" "banana")
    #>
    [CmdletBinding()]
    Param(
        [string]$Subject,
        [string[]]$Candidates
    )
    
    $TrueAnagrams = [System.Collections.Generic.List[string]]::new()
    $SubjectLower = $Subject.ToLowerInvariant()

    # Vérifier si le mot est identique ou non
    foreach ($Candidat in $Candidates)
    {
        $CandidatLower = $Candidat.ToLowerInvariant()
        $Anagram = $false

        If ($CandidatLower -ne $SubjectLower)
        {
            # Vérifier s'il y a le même nombre de lettres entre le mot cible et le mot candidat
            If ($Candidat.Length -eq $Subject.Length)
            {
                $Anagram = $true
                $LettresRestantes = [System.Collections.Generic.List[char]]::new($SubjectLower.ToCharArray())

                # Vérifier si les lettres du mot cible apparaissent toutes dans le mot candidat
                foreach ($Letter in $CandidatLower.ToCharArray())
                {
                    # Si on trouve la lettre dans le mot candidat, on continue la boucle, sinon on la break
                    $Index = $LettresRestantes.IndexOf($Letter)
                    If ($Index -eq -1)
                    {
                        $Anagram = $false
                        break
                    }
                    $LettresRestantes.RemoveAt($Index)
                }
            }
        }

        # Si le mot candidat est détecté comme un anagramme du mot cible, alors il est retourné dans la liste des candidats
        If ($Anagram)
        {
            $TrueAnagrams.Add($Candidat)
        }
    }

    return $TrueAnagrams.ToArray()



    #Throw "Please implement this function"
}
