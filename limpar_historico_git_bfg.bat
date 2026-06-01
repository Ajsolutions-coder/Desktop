@echo off
chcp 65001 >nul
title GitHub - Limpar arquivos grandes do historico (BFG)
setlocal EnableDelayedExpansion

echo ============================================================
echo  LIMPAR ARQUIVOS GRANDES DO HISTORICO DO GIT (BFG)
echo ============================================================
echo.
echo Este BAT remove do historico inteiro:
echo   - Todos os arquivos *.gbk, *.fbk, *.fdb, *.bak, *.rsm
echo   - Qualquer blob acima de 50 MB
echo.
echo ATENCAO:
echo  - Rode na pasta RAIZ do projeto (onde existe .git)
echo  - Precisa de Java instalado (java -version)
echo  - Faz backup da branch atual antes
echo  - No final faz push --force pro origin
echo.
pause

echo.
echo [1/10] Verificando se estamos em um repositorio Git...
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo ERRO: Esta pasta nao e um repositorio Git.
    pause & exit /b 1
)

echo.
echo [2/10] Verificando se Java esta instalado...
where java >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERRO: Java nao encontrado no PATH.
    echo Instale o JRE/JDK em https://adoptium.net e rode de novo.
    echo.
    pause & exit /b 1
)
echo Java OK.

echo.
echo [3/10] Verificando se o working tree esta limpo...
git diff --quiet
if errorlevel 1 (
    echo.
    echo ERRO: voce tem alteracoes nao commitadas.
    echo Faca commit ou git stash antes de rodar o BFG.
    echo.
    pause & exit /b 1
)
git diff --cached --quiet
if errorlevel 1 (
    echo.
    echo ERRO: voce tem alteracoes em stage nao commitadas.
    echo Faca commit antes de rodar o BFG.
    echo.
    pause & exit /b 1
)

echo.
echo [4/10] Descobrindo branch atual...
for /f "delims=" %%b in ('git rev-parse --abbrev-ref HEAD') do set BRANCH=%%b
echo Branch atual: !BRANCH!

echo.
echo [5/10] Baixando BFG (se necessario)...
if not exist bfg.jar (
    echo Baixando bfg.jar via PowerShell...
    powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest 'https://repo1.maven.org/maven2/com/madgag/bfg/1.14.0/bfg-1.14.0.jar' -OutFile 'bfg.jar'"
    if errorlevel 1 (
        echo.
        echo ERRO: nao consegui baixar o BFG.
        echo Baixe manualmente em https://rtyley.github.io/bfg-repo-cleaner/
        echo e salve como bfg.jar nesta pasta.
        echo.
        pause & exit /b 1
    )
)
echo BFG pronto.

echo.
echo [6/10] Criando branch de backup local...
for /f "delims=" %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set STAMP=%%i
git branch backup-pre-bfg-!STAMP! >nul 2>&1
echo Backup salvo na branch: backup-pre-bfg-!STAMP!

echo.
echo [7/10] Rodando BFG para remover arquivos grandes do historico...
echo.
java -jar bfg.jar --delete-files "*.gbk" --no-blob-protection
java -jar bfg.jar --delete-files "*.rsm" --no-blob-protection
java -jar bfg.jar --delete-files "*.fbk" --no-blob-protection
java -jar bfg.jar --delete-files "*.fdb" --no-blob-protection
java -jar bfg.jar --delete-files "*.bak" --no-blob-protection
java -jar bfg.jar --strip-blobs-bigger-than 50M --no-blob-protection

echo.
echo [8/10] Limpando reflog e fazendo garbage collect...
git reflog expire --expire=now --all
git gc --prune=now --aggressive

echo.
echo [9/10] Conferindo se arquivos grandes sumiram do historico...
git rev-list --objects --all > __all_objects.tmp 2>nul
findstr /i ".gbk .rsm .fbk .fdb" __all_objects.tmp
set CHECK=!errorlevel!
del __all_objects.tmp >nul 2>&1
if !CHECK! EQU 0 (
    echo.
    echo ATENCAO: ainda apareceu algum arquivo grande no listado acima.
    echo Confira os caminhos. Pode ser necessario rodar BFG com nome especifico.
    echo Exemplo: java -jar bfg.jar --delete-files NomeExato.gbk --no-blob-protection
    echo.
    pause & exit /b 1
)
echo OK: nada de .gbk/.rsm/.fbk/.fdb no historico.

echo.
echo [10/10] Atualizando .gitignore (sem duplicar)...
if not exist .gitignore type nul > .gitignore
call :AddIgnore "*.gbk"
call :AddIgnore "*.fbk"
call :AddIgnore "*.fdb"
call :AddIgnore "*.rsm"
call :AddIgnore "*.bak"
call :AddIgnore "*.zip"
call :AddIgnore "*.rar"
call :AddIgnore "*.7z"
call :AddIgnore "*.exe"
call :AddIgnore "*.dll"
call :AddIgnore "*.dcu"
call :AddIgnore "*.local"
call :AddIgnore "*.identcache"
call :AddIgnore "__history/"
call :AddIgnore "__recovery/"
call :AddIgnore "Win32/"
call :AddIgnore "Win64/"
call :AddIgnore "Debug/"
call :AddIgnore "Release/"
call :AddIgnore "DADOS/"
call :AddIgnore "Backup/"
call :AddIgnore "Backups/"

git add .gitignore
git diff --cached --quiet
if not errorlevel 1 (
    echo .gitignore ja estava atualizado.
) else (
    git commit -m "Atualiza gitignore para ignorar arquivos grandes"
)

echo.
echo ============================================================
echo  PRONTO PARA ENVIAR PARA O GITHUB
echo ============================================================
echo.
echo Branch atual: !BRANCH!
echo Vai rodar: git push origin !BRANCH! --force
echo.
echo (Reescrita de historico exige --force, nao force-with-lease.)
echo.
pause

git push origin !BRANCH! --force
if errorlevel 1 (
    echo.
    echo PUSH FALHOU. Me mande a mensagem completa.
    pause & exit /b 1
)

echo.
echo ============================================================
echo  CONCLUIDO COM SUCESSO!
echo ============================================================
echo.
echo Branch de backup: backup-pre-bfg-!STAMP!
echo (apague depois com: git branch -D backup-pre-bfg-!STAMP!)
echo.
pause
exit /b 0

REM ===== Subrotina: adiciona linha no .gitignore se nao existir =====
:AddIgnore
findstr /x /c:"%~1" .gitignore >nul 2>&1
if errorlevel 1 echo %~1>> .gitignore
exit /b 0
