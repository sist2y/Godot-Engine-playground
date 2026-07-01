# Cat Snack Bar 風格遊戲 - 開發計劃

> Godot 4.3 LTS | 2D Sprite | MVP 最小可玩雛型 | 無離線收益

## 專案結構

```
Godot-Engine-playground/
├── project.godot
├── scenes/
│   ├── main.tscn              # 根場景（GameManager autoload + HUD）
│   ├── restaurant.tscn        # 餐廳主畫面
│   ├── customer.tscn          # 顧客
│   ├── chef_cat.tscn          # 廚師貓
│   ├── cooking_station.tscn   # 料理台
│   └── upgrade_panel.tscn     # 升級面板 UI
├── scripts/
│   ├── main.gd
│   ├── game_manager.gd        # autoload 單例：金幣、升級等級
│   ├── customer.gd            # 顧客 AI：進場 → 點餐 → 等餐 → 離開
│   ├── chef_cat.gd            # 廚師 AI：狀態機
│   ├── cooking_station.gd     # 料理台：餐點產出計時器
│   ├── upgrade_panel.gd       # UI 升級按鈕
│   └── dish_data.gd           # 餐點 Resource 定義
├── resources/
│   └── dishes/                # .tres 餐點 Resource 檔案
├── assets/
│   ├── sprites/               # 佔位 PNG
│   └── ui/
└── icon.svg
```

## 核心循環

```
顧客定時生成 → 走入點餐位 → 顯示想吃的餐點泡泡
    ↓
料理台循環產出餐點（計時器）→ 放到出餐區
    ↓
廚師貓：找待做訂單 → 走到料理台 → 取出餐點 → 送到顧客 → 收金幣
    ↓
金幣累積 → 開升級面板 → 升級餐點價格 / 料理速度 / 顧客頻率
```

## 資料模型

### GameManager（autoload）
| 欄位 | 類型 | 說明 |
|------|------|------|
| coins | int | 金幣 |
| level | int | 關卡等級 |
| upgrades | Dictionary | 升級等級 key-value |

### DishData（Resource）
| 欄位 | 類型 | 說明 |
|------|------|------|
| name | String | 餐點名稱 |
| base_price | int | 基礎價格 |
| cook_time | float | 料理時間（秒） |
| unlock_cost | int | 解鎖費用 |
| texture | Texture2D | 餐點圖示 |

### Customer
| 欄位 | 類型 | 說明 |
|------|------|------|
| wanted_dish | DishData | 想要的餐點 |
| patience | float | 耐心倒數計時 |
| state | enum | waiting / eating / leaving |

### ChefCat
| 欄位 | 類型 | 說明 |
|------|------|------|
| state | enum | idle / moving_to_station / cooking / delivering |
| current_order | Customer | 當前服務的顧客 |
| speed | float | 移動速度（可升級） |

## 實作順序

### Phase 1：專案骨架
- [ ] 建立 `project.godot`（Godot 4.3）
- [ ] 建立 autoload `GameManager`
- [ ] 建立 `main.tscn`：CanvasLayer HUD（金幣顯示）
- [ ] 建立 `restaurant.tscn`：空場景 + 背景

### Phase 2：料理台
- [ ] `cooking_station.tscn`：視覺（ColorRect 佔位）
- [ ] `cooking_station.gd`：計時器 → 產出餐點 → 顯示在出餐區
- [ ] 點擊料理台開始生產

### Phase 3：顧客
- [ ] `customer.tscn`：圓頭 + 三角耳佔位貓
- [ ] `customer.gd`：定時生成（Timer）、走入點餐位、顯示餐點泡泡、耐心倒數
- [ ] 耐心歸零 → 生氣離開

### Phase 4：廚師貓 AI
- [ ] `chef_cat.tscn`：移動角色
- [ ] `chef_cat.gd`：狀態機 idle → moving_to_station → picking_up → delivering → idle
- [ ] 自動找最近待服務顧客

### Phase 5：升級 UI
- [ ] `upgrade_panel.tscn`：按鈕列表
- [ ] `upgrade_panel.gd`：花金幣升級、顯示效果
- [ ] 升級項：餐點價格、料理速度、顧客生成頻率

## 驗證方式

- Godot Editor 直接執行（F5）
- 無 CLI lint：靠 editor debugger 檢查錯誤
- 每 phase 完成後手動測試核心循環
