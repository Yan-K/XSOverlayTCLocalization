# XSOverlay 注音鍵盤

Traditional Chinese Zhuyin Keyboard Layout for XSOverlay

> **2026/08/16 更新：支援 XSOverlay Beta Build 688**

XSOverlay 自 Build 625 起已內建繁體中文介面。
本專案目前僅提供與維護 **注音鍵盤配置**。

<p align="center">
	<img src="Keyboard1.png" alt="XSOverlay 注音鍵盤" />
</p>

## 安裝方法

### 1. 下載並解壓縮

[下載最新版 ZIP](https://github.com/Yan-K/XSOverlayTCLocalization/archive/refs/heads/main.zip)

下載完成後，將 ZIP 解壓縮。

### 2. 選擇你的 XSOverlay 版本

| XSOverlay 版本   | 使用檔案                      |
| -------------- | ------------------------- |
| 正式版 Build 680  | `Keyboard-Stable680.json` |
| Beta Build 688 | `Keyboard-Beta688.json`   |

如果你**沒有在 Steam 手動切換 Beta**，請使用正式版的：

```text
Keyboard-Stable680.json
```

只需要選擇其中一個檔案，不需要兩個都安裝。

### 3. 改名為 `Keyboard.json`

將剛才選擇的檔案重新命名成：

```text
Keyboard.json
```

例如：

```text
Keyboard-Stable680.json
↓
Keyboard.json
```

> [!IMPORTANT]
> XSOverlay 只會讀取名為 `Keyboard.json` 的檔案，
> 所以不能直接把下載下來的 `Keyboard-Stable680.json` 或 `Keyboard-Beta688.json` 放進去。

> [!NOTE]
> 如果 Windows 沒有顯示 `.json` 副檔名，
> 只要把 `Keyboard-Stable680` 或 `Keyboard-Beta688` 改成 `Keyboard` 即可。

### 4. 找到 XSOverlay 鍵盤資料夾

在 Steam 遊戲庫：

1. 對 **XSOverlay** 點右鍵
2. 選擇 **管理**
3. 點擊 **瀏覽本機檔案**

<p align="center">
	<img src="Img-Install1.png" alt="從 Steam 開啟 XSOverlay 安裝資料夾" />
</p>

接著進入：

```text
XSOverlay_Data\StreamingAssets\Plugins\KeyboardLayout
```

<p align="center">
	<img src="Img-Install2.png" alt="XSOverlay KeyboardLayout 資料夾位置" />
</p>

### 5. 覆蓋原本的檔案

先**完全關閉 XSOverlay**，再將改名後的：

```text
Keyboard.json
```

放進 `KeyboardLayout` 資料夾。

Windows 詢問是否覆蓋時，選擇：

**「取代目的地中的檔案」**

完成後重新啟動 XSOverlay，鍵盤就會變成注音配置。

## 沒有生效？

請確認以下幾點：

* 檔名是否為 `Keyboard.json`
* 是否選對 XSOverlay 版本
* 是否放在以下資料夾：

```text
XSOverlay_Data\StreamingAssets\Plugins\KeyboardLayout
```

* 覆蓋後是否有完全關閉並重新啟動 XSOverlay
* 如果 Windows 有顯示副檔名，請確認檔案沒有變成 `Keyboard.json.json`

## 製作人員

注音鍵盤：Yan-K
