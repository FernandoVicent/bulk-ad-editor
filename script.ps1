$db = Import-Csv "C:\scripts\db1.csv" -Delimiter ';'

function Write-Log {
    param ([string]$mensagem)

    $timestamp = Get-Date -Format "dd-MM-yyyy HH:mm:ss"
    $linha = "[$timestamp] $mensagem"

    Add-Content -Path "C:\scripts\log_ad.txt" -Value $linha
    Write-Host $linha
}
Write-Log "-------------------------------------------------------------------------------------------------"
foreach ($user in $db) {

    $adUser = Get-ADUser -Filter "DisplayName -eq '$($user.Usuario)'" -Properties DisplayName, Title, Manager, Department

    if (!$adUser) {
        Write-Log "Usuário: '$($user.Usuario)' | Status: ERRO | Motivo: Usuário não encontrado no Active Directory"
        continue
    }

    # valida o gestor atual do usuário
    $gestorAtual = ""
    if ($adUser.Manager) {
        $gestorAtual = (Get-ADUser -Identity $adUser.Manager -Properties DisplayName).DisplayName
    }


    $manager = Get-ADUser -Filter "DisplayName -eq '$($user.Gestor)'" -Properties DisplayName
    # Valida se o novo gestor existe
    if (!$manager) {
        Write-Log "Usuário: $($user.Usuario) | Status: ERRO | Motivo: Novo gestor não encontrado no Active Directory"
        continue
    }
    # Armazena os valores antigos para comparação
    $cargoAntigo = $adUser.Title
    $departamentoAntigo = $adUser.Department
    $gestorNovo = $manager.DisplayName

    # Valida se há necessidade de atualização
    if ($cargoAntigo -eq $user.Cargo -and
        $gestorAtual -eq $gestorNovo -and
        $departamentoAntigo -eq $user.Departamento) {
        continue
    }
    #execução
    try {

        Set-ADUser -Identity $adUser `
            -Title $user.Cargo `
            -Manager $manager.DistinguishedName `
            -Department $user.Departamento

        Write-Log "Usuario: $($user.Usuario) | Departamento: $departamentoAntigo -> $($user.Departamento) | Cargo: $cargoAntigo -> $($user.Cargo) | Gestor: $gestorAtual -> $gestorNovo | Status: SUCESSO"

    } catch {
        Write-Log "Usuario: $($user.Usuario) | Status: ERRO | Motivo: $($_.Exception.Message)"
    }
}
Write-Log "-------------------------------------------------------------------------------------------------"
