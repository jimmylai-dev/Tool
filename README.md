# Tmux 環境設定

此儲存庫包含 `tmux` 設定檔和一個 `Makefile`，用於自動化設定流程。它能標準化您的 `tmux` 環境，確保 Tmux 插件管理器 (TPM) 和正確的設定都已到位。

---

## 📜 說明：`make tmux` 的功能

`make tmux` 指令會自動化整個設定流程。當您執行它時，它會執行以下操作：

1.  **安裝 Tmux 插件管理器 (TPM)**：它會檢查 `~/.tmux/plugins/tpm` 中是否已安裝 TPM。如果沒有，它會從官方 GitHub 儲存庫克隆下來。TPM 對於管理 `tmux` 插件至關重要。
2.  **連結設定檔**：它會從本儲存庫的 `tmux.conf` 創建一個符號連結到 `~/.tmux.conf`。這是 `tmux` 尋找其設定檔的標準位置。此方法允許您將設定檔在此目錄中進行版本控制，同時讓 `tmux` 可以存取它。

---

## 🚀 快速入門

### 前置要求

在開始之前，請確保您的系統已安裝以下軟體：

- `git`
- `tmux`

### 安裝

要設定您的 `tmux` 環境，請在終端機中導航到此目錄並執行：

```bash
make tmux
```

此腳本是冪等的，這意味著您可以安全地多次運行此指令。它只會在必要時執行操作。

### 如何管理插件 (透過 TPM)

此設定使用 **Tmux 插件管理器 (TPM)**。一旦您進入 `tmux` 會話中，可以使用以下快捷鍵來管理您的插件：

- **安裝新插件**：按下 `Prefix + I` (大寫 'I')。
  _(這將獲取您在 `tmux.conf` 中添加到列表裡的任何新插件)_
- **更新現有插件**：按下 `Prefix + U`。
  _(這將把所有已安裝的插件更新到最新版本)_

> **注意**：預設的 `Prefix` 是 `Ctrl + b`。

---

## ✨ Tmux 基本用法

以下是一些 `tmux` 的基本指令，幫助您快速上手。請記住，在每個指令之前都要按下 `Prefix` (`Ctrl + b`)。

| 快捷鍵             | 動作                               |
| ------------------ | ---------------------------------- |
| `Prefix` `c`       | 創建新視窗                         |
| `Prefix` `,`       | 重命名當前視窗                     |
| `Prefix` `p`       | 切換到上一個視窗                   |
| `Prefix` `n`       | 切換到下一個視窗                   |
| `Prefix` `%`       | 垂直分割窗格                       |
| `Prefix` `"`       | 水平分割窗格                       |
| `Prefix` `d`       | 分離會話 (保留會話在背景執行)      |
| `Prefix` `[`       | 進入複製模式 (用於捲動內容)        |
| `tmux a`           | (在 Shell 中) 重新連接到上次會話   |
| `tmux new -s name` | (在 Shell 中) 啟動一個新的命名會話 |

---

<br>

# 專注模式管理工具 (focus)

這是一個小型的殼層腳本工具，用於方便地切換 `/etc/hosts` 檔案中定義的網站阻擋狀態。

## 📜 功能說明

`focus` 腳本透過修改 `/etc/hosts` 檔案來運作。它會根據行尾的群組標籤來註解或取消註解網站：`# focus:general` 是一般干擾網站；`# focus:social` 是 Facebook、Instagram 與 Threads。

- **Deep 模式 (`deep` 或 `on`)**：封鎖所有已標記網站。
- **Work 模式 (`work`)**：封鎖一般干擾網站，但允許 Facebook、Instagram 與 Threads。
- **限時社群模式 (`allow social <分鐘>`)**：暫時啟用 Work 模式，時間到後自動回到 Deep 模式。
- **解除阻擋模式 (`off`)**：解除所有封鎖。在執行時會倒數 10 秒，讓您有機會取消操作。

## 🚀 安裝與設定

### 1. 安裝 `focus` 腳本

進入此專案目錄 (`tool`)，然後執行：

```bash
make install-focus
```

**注意：** 這個指令會提示您輸入密碼，因為它需要 `sudo` 權限才能將 `focus` 腳本複製到 `/usr/local/bin/`。

安裝後，macOS 預設的 zsh 終端機可使用 Tab 補全。例如輸入 `focus ` 後按 Tab 可選擇指令；輸入 `focus allow ` 後按 Tab 可選擇 `social`。重新開啟終端機即可生效；若 zsh 尚未啟用補全，請在 `~/.zshrc` 加上 `autoload -Uz compinit && compinit`。

### 2. 設定您的 `/etc/hosts` 檔案

請參考此專案中的 `hosts.example` 檔案，並確保您系統的 `/etc/hosts` 檔案中，想要管理的每一行結尾都有 `# focus:general` 或 `# focus:social` 標籤。若目前仍使用舊的 `# focus` 標籤，安裝更新後可執行 `sudo focus migrate` 自動分類。

## ✨ 使用方式

- **開啟 Deep 模式（完全封鎖）:**

  ```bash
  sudo focus deep
  ```

- **開啟 Work 模式（FB／IG／Threads 可使用）:**

  ```bash
  sudo focus work
  ```

- **限時使用 FB／IG／Threads，15 分鐘後自動封鎖:**

  ```bash
  sudo focus allow social 15
  ```

- **查看目前模式:**

  ```bash
  sudo focus status
  ```

- **關閉專注模式（解除所有阻擋）:**
  ```bash
  sudo focus off
  ```

## 🗑️ 移除 `focus` 腳本

如果您不再需要此工具，可以回到此專案目錄，執行：

```bash
make uninstall-focus
```
