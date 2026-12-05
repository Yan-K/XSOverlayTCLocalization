# XSOverlay 注音鍵盤

Traditional Chinese Zhuyin Keyboard Layout for XSOverlay

> **2026/12/06 更新：支援 XSOverlay 正式版 Build 702 與 Beta Build 716，新增自動安裝**

XSOverlay 自 Build 625 起已內建繁體中文介面。
本專案目前僅提供與維護 **注音鍵盤配置**。

<p align="center">
	<img src="Keyboard1.png" alt="XSOverlay 注音鍵盤" />
</p>

## 自動安裝（建議）

1. [下載最新版 ZIP](https://github.com/Yan-K/XSOverlayTCLocalization/archive/refs/heads/main.zip)，解壓縮
2. **完全關閉 XSOverlay**
3. 雙擊 `Install.bat`

安裝程式會自動找到 Steam 與 XSOverlay 的安裝位置，判斷你使用的是正式版還是 Beta，
並把原本的鍵盤備份成 `Keyboard.json.bak`。

> [!NOTE]
> 如果 Windows 跳出安全性警告，選擇 **執行**（或 **其他資訊 → 仍要執行**）。

> [!NOTE]
> 如果找不到 XSOverlay，安裝程式會請你貼上 XSOverlay 的安裝資料夾路徑，
> 取得方式見下方手動安裝的步驟 3。

> [!IMPORTANT]
> XSOverlay 更新後，Steam 可能會把鍵盤換回原本的英文配置。
> 只要重新下載最新版，再執行一次 `Install.bat` 即可。

## 手動安裝

### 1. 選擇你的 XSOverlay 版本

| XSOverlay 版本    | 使用檔案                      | 鍵盤資料夾                                                   |
| --------------- | ------------------------- | ------------------------------------------------------- |
| 正式版 Build 702   | `Keyboard-Stable702.json` | `XSOverlay_Data\StreamingAssets\Plugins\KeyboardLayout` |
| Beta Build 716  | `Keyboard-Beta716.json`   | `SharedAssets\Plugins\KeyboardLayout`                   |

如果你**沒有在 Steam 手動切換 Beta**，請使用正式版的 `Keyboard-Stable702.json`。

### 2. 改名為 `Keyboard.json`

將選擇的檔案重新命名成 `Keyboard.json`，例如：

```text
Keyboard-Stable702.json
↓
Keyboard.json
```

> [!IMPORTANT]
> XSOverlay 只會讀取名為 `Keyboard.json` 的檔案。

> [!NOTE]
> 如果 Windows 沒有顯示 `.json` 副檔名，
> 只要把 `Keyboard-Stable702` 或 `Keyboard-Beta716` 改成 `Keyboard` 即可。

### 3. 找到 XSOverlay 安裝資料夾

在 Steam 遊戲庫：

1. 對 **XSOverlay** 點右鍵
2. 選擇 **管理**
3. 點擊 **瀏覽本機檔案**

<p align="center">
	<img src="Img-Install1.png" alt="從 Steam 開啟 XSOverlay 安裝資料夾" />
</p>

接著依照上方表格，進入對應版本的鍵盤資料夾。

<p align="center">
	<img src="Img-Install2.png" alt="XSOverlay KeyboardLayout 資料夾位置" />
</p>

### 4. 覆蓋原本的檔案

先**完全關閉 XSOverlay**，再將改名後的 `Keyboard.json` 放進鍵盤資料夾。

Windows 詢問是否覆蓋時，選擇 **「取代目的地中的檔案」**。

完成後重新啟動 XSOverlay，鍵盤就會變成注音配置。

## 沒有生效？

* 檔名是否為 `Keyboard.json`（不是 `Keyboard.json.json`）
* 是否選對 XSOverlay 版本與鍵盤資料夾
* 覆蓋後是否有完全關閉並重新啟動 XSOverlay

## 還原成原本的鍵盤

任選一種：

* 把鍵盤資料夾裡的 `Keyboard.json.bak` 改回 `Keyboard.json`（僅限自動安裝）
* Steam 對 XSOverlay 點右鍵 → **內容** → **已安裝的檔案** → **驗證遊戲檔案的完整性**

## 製作人員

注音鍵盤：Yan-K
