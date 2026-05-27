@echo off
chcp 65001 >nul
title 迹忆 - 生活管理
echo ========================================
echo       迹忆 - 生活管理服务器
echo ========================================
echo.

REM 获取本机局域网IP
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /C:"IPv4"') do (
  set "ip=%%a"
  goto :show
)
:show
set "ip=%ip: =%"
echo 📱 手机访问地址: http://%ip%:3000
echo 💻 本机访问地址: http://localhost:3000
echo.
echo 手机操作：打开 Chrome，输入上面地址
echo 然后点击「添加到主屏幕」安装为APP
echo.
echo 关闭此窗口即可停止服务
echo ========================================
echo.

npx serve . -p 3000 --no-clipboard
pause
