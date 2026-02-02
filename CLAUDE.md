# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build Commands

```bash
# 在 Xcode 開啟專案
open AIExpenseTracker.xcodeproj

# 命令列建置（Debug）
xcodebuild -scheme AIExpenseTracker -configuration Debug build

# 命令列建置（Release）
xcodebuild -scheme AIExpenseTracker -configuration Release build

# 建置並執行於模擬器
xcodebuild -scheme AIExpenseTracker -destination 'platform=iOS Simulator,name=iPhone 16' build
```

## Architecture

這是一個使用 **SwiftUI + SwiftData** 的 iOS 記帳應用程式，採用 Feature-based 目錄結構。

### 專案結構

```
AIExpenseTracker/
├── App/
│   └── AIExpenseTrackerApp.swift    # App 進入點，設定 ModelContainer
├── ContentView.swift                 # 根視圖
└── Core/Features/
    └── Transactions/
        ├── Model/
        │   └── AITransaction.swift   # SwiftData Model（@Model class）
        └── View/
            ├── TransactionsView.swift      # 主列表，使用 @Query 取得資料
            ├── AddTransactionSheet.swift   # 新增交易表單
            ├── TransactionRowView.swift    # 列表項目元件
            └── CategoryIcon.swift          # 類別圖示元件
```

### 資料流

1. **ModelContainer** 在 `AIExpenseTrackerApp` 初始化，透過 `.modelContainer()` modifier 注入
2. **@Query** 在 View 中自動監聽並取得 SwiftData 資料
3. **@Environment(\.modelContext)** 用於執行 insert/delete 操作
4. 資料變更會自動觸發 UI 更新

### 資料模型

`AITransaction` 是核心 Model，包含：
- `amount: Double` - 金額
- `merchant: String` - 商家名稱
- `category: Category` - 分類（enum，有 10 種類別）
- `isSubscription: Bool` - 是否為訂閱制
- `notes: String?` - 備註

`Category` enum 定義了每個分類的 `displayName`、`iconInfo`（SF Symbol 與顏色）。

## 開發須知

- 目標平台：iOS 17+（SwiftData 最低需求）
- 無外部相依套件，僅使用 Apple 原生框架
- 目前無測試 target
