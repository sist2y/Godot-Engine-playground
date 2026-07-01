# iOS App Store 上架計劃

> 前提：已有 Apple Developer 帳號（USD $99/年）
> 目標：Godot 4.3 遊戲上架 iOS App Store（免費、無廣告、無 IAP）

## Phase A：Godot 專案端（開發中完成）

### A1. iOS Export 設定
在 `project.godot` 的 `[preset.*.options]` 中設定：

```ini
[application]
config/name="貓咪小吃吧"
config/icon="res://icon.svg"

[display]
window/handheld/orientation="portrait"

[preset.0]
name="iOS"
platform="iOS"

[preset.0.options]
application/bundle_identifier="com.you.catsnackbar"
application/short_version="1.0"
application/version="1"
application/name="貓咪小吃吧"
display/high_res=true
texture_format/etc2_astc=true
```

### A2. App Icon
- 源圖：1024×1024 PNG，無透明背景
- Godot 匯出時自動裁切各尺寸（40/58/60/76/80/87/120/152/167/180）
- 設計方向：貓咪主題、圓角、可愛風格

### A3. Launch Screen
- Godot 4 預設使用 storyboard，匯出後可在 Xcode 調整
- 建議：品牌 Logo + 簡單背景色，無需複雜動畫

### A4. iOS Export Template
- 下載 Godot 4.3 iOS export template（`.tpz`）
- Godot Editor → Editor Settings → Export → iOS → 指定 `.tpz` 路徑
- 驗證：Project → Export → iOS → 能成功匯出 `.xcodeproj`

---

## Phase B：Xcode 端（匯出後操作）

### B1. 簽名設定
1. 開 `build/ios/export.xcodeproj`
2. Signing & Capabilities → Team → 選 Developer 帳號
3. 勾選 "Automatically manage signing"
4. Bundle Identifier 與 `project.godot` 設定一致

### B2. Info.plist 檢查
- 移除不需要的權限描述（相機、麥克風、定位等）
- 純離線遊戲無廣告 SDK → 不需 IDFA / NSUserTrackingUsageDescription
- Godot 預設生成值多數可用

### B3. Archive & Upload
1. 裝置選 "Any iOS Device (arm64)"
2. Product → Archive
3. Distribute App → App Store Connect → Upload
4. 等待處理完成（數分鐘）

---

## Phase C：App Store Connect 端

### C1. 建立 App 記錄
- 「我的 App」→「+」→ 新 App
- 填寫：
  - 平台：iOS
  - 名稱：貓咪小吃吧
  - 主要語言：繁體中文
  - Bundle ID：`com.you.catsnackbar`
  - SKU：`catsnackbar001`
  - 使用者存取：完全開放

### C2. 中繼資料
| 欄位 | 內容 | 字數限制 |
|------|------|----------|
| App 名稱 | 貓咪小吃吧 | 30 字 |
| 副標題 | 可愛貓咪餐廳經營遊戲 | 30 字 |
| 促銷文字 | （可留空，更新時填） | 170 字 |
| 描述 | 經營你的貓咪餐廳！從小吃攤開始，招募可愛貓員工，升級設備與餐點，打造美食帝國。 | 4000 字 |
| 關鍵字 | 貓咪,餐廳,經營,放置,模擬,可愛,休閒 | 100 字 |
| 類別 | 遊戲 → 休閒 / 模擬 | - |

### C3. 內容分級
- 填寫分級問卷（無暴力、無賭博、無成人內容）
- 預期結果：4+

### C4. 隱私政策 URL（必填）
- 需一個可公開訪問的 URL
- 內容模板：
  ```
  本遊戲不收集任何用戶個人資料。
  本遊戲為純離線遊戲，無需網路連線。
  如有疑問請聯繫：[email]
  ```
- 部署建議：GitHub Pages / Notion 公開頁面 / 自建簡單 HTML

### C5. 螢幕截圖
- 至少 1 組（建議 3-5 張）
- 必須尺寸：6.7"（1290×2796 px，iPhone 15 Pro Max）或 6.5"（1242×2688 px）
- 截圖方式：Godot 執行遊戲 → 截取核心玩法畫面
- 展示內容：餐廳場景、顧客點餐、升級面板、金幣累積

### C6. App 圖示
- 上傳 1024×1024 PNG（無透明）

### C7. 價格設定
- 價格：USD $0（免費）
- 無 IAP、無訂閱

---

## Phase D：TestFlight 測試

### D1. 建立測試群組
1. App Store Connect → TestFlight → 新增群組
2. 命名：內部測試
3. 加入測試員（email）

### D2. 首次 Beta App Review
- 首次上傳建置需通過 Beta App Review（與正式審查類似但較鬆）
- 審查時間：24-48 小時
- 同版號後續上傳免再次審查

### D3. 邀請測試
- 測試員收到 email → 下載 TestFlight App → 安裝測試版
- 收集回饋 → 修復 → 更新建置

---

## Phase E：正式提交審查

### E1. 最終檢查
- [ ] 所有 metadata 欄位已填
- [ ] 隱私政策 URL 可訪問
- [ ] 螢幕截圖正確
- [ ] App 圖示已上傳
- [ ] 內容分級完成
- [ ] 價格設定完成
- [ ] 建置已選定

### E2. 提交
1. App Store Connect → 該 App → App Store → 準備提交
2. 點擊「提交審查」
3. 審查時間：24-72 小時（首次可能較長）

### E3. 上架後
- 監控 App Store Connect 的「App 分析」
- 收集用戶評分與評論
- 規劃後續更新版本

---

## 時程概估

| 階段 | 工作 | 預估時間 |
|------|------|----------|
| A | Godot iOS export 設定 + icon | 1 天 |
| B | Xcode 簽名 + Archive | 1 小時 |
| C | App Store Connect 建 App + metadata | 2 小時 |
| C4 | 隱私政策頁面 | 0.5 小時 |
| C5 | 螢幕截圖 | 1 小時 |
| D | TestFlight 設置 + 等待 Beta Review | 1-2 天 |
| E | 正式審查等待 | 1-3 天 |
| **總計** | | **4-7 天**（含等待審查） |

## 注意事項

- Bundle ID 全流程必須一致（`project.godot` → Xcode → App Store Connect）
- 版號每次更新需遞增（`short_version` 大版號、`version` 建置號）
- 隱私政策 URL 必須在提交前可訪問
- 首次提交建議預留充足審查時間
- 被拒常見原因：metadata 與實際不符、隱私聲明缺失、當機崩潰、缺少示範帳號（有登入功能時）
