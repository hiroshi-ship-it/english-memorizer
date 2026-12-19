#!/bin/bash
# 英文暗記アプリ ランチャー（ダブルクリックで起動）
cd "$(dirname "$0")"
# すでに起動していなければサーバーを立てる
python3 -m http.server 8000 --bind 127.0.0.1 >/dev/null 2>&1 &
SERVER_PID=$!
sleep 1
open "http://localhost:8000/index.html"
echo "============================================"
echo " 英文暗記アプリを起動しました。"
echo " ブラウザで http://localhost:8000 が開きます。"
echo ""
echo " このウィンドウは開いたままにしてください。"
echo " 閉じる（または Ctrl+C）とアプリは停止します。"
echo "============================================"
wait $SERVER_PID
