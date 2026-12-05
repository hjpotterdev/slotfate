@chcp 65001 >nul
@set "LOVE=C:\Program Files\LOVE\love.exe"
if exist "%LOVE%" (
  "%LOVE%" "%~dp0"
) else (
  echo LOVE2D 실행 파일을 찾지 못했습니다: %LOVE%
  echo LOVE2D 설치 경로나 run.bat의 LOVE 변수를 확인하세요.
  pause
)
