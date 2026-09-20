#compdef focus

_focus() {
  local -a commands
  commands=(
    'deep:封鎖所有已標記的網站'
    'on:deep 的別名，封鎖所有已標記的網站'
    'work:封鎖一般網站，允許社群網站'
    'allow:暫時允許指定群組的網站'
    'off:解除所有封鎖'
    'status:顯示目前封鎖狀態'
    'migrate:將舊的 focus 標籤升級為群組標籤'
  )

  _arguments -C \
    '1:指令:->command' \
    '*::參數:->arguments'

  case $state in
    command)
      _describe -t commands 'focus 指令' commands
      ;;
    arguments)
      case $words[2] in
        allow)
          _arguments \
            '1:群組:(social)' \
            '2:分鐘（1–480）:'
          ;;
      esac
      ;;
  esac
}
