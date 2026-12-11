# P139 V0.8.3 — SBI-P-SDS v4.0 交付檢查

**基準:** GitHub `bagilu/P139` 公開版 V0.8.2  
**檢查日期:** 2026-12-11（Asia/Taipei）  
**範圍:** ZIP 內容與唯讀資料庫檢查；尚未部署 V0.8.3。

| QA | 狀態 | 證據／待辦 |
|---|---|---|
| QA-01 RLS | PASS（既有 P139 表） | P139 表啟用 RLS；本版不新增表。 |
| QA-02/03 RPC-only | PASS（靜態檢查） | PostgreSQL 業務資料只透過 RPC；照片使用 Storage API。 |
| QA-04 schema exposure | REVIEW | 沿用 V0.8.2 public schema；部署前需核對 Exposed Schemas。 |
| QA-05/06 grants、policies | PASS（本版範圍） | 無新增表與權限；保留既有 P139 SQL。 |
| QA-07/08/09 RPC/權限 | REVIEW | 需在 Supabase 執行角色允許／拒絕測試。 |
| QA-10 秘密與設定 | PASS（ZIP） | ZIP 不含 config.js、service_role 或秘密，只含 config-sample.js。 |
| QA-11 密碼顯示切換 | PASS（既有功能） | V0.8.2 管理者登入仍有顯示／隱藏控制。 |
| QA-12 repo 設定檔 | REVIEW（GitHub） | ZIP 不含 config.js；目前 main 分支仍追蹤 config.js，需另定不破壞部署的設定注入方式。 |
| QA-13 SQL 範圍 | PASS | P139 SQL 只處理 P139；P101 登錄 SQL 獨立並限定 P139 一筆。 |
| QA-15 cache busting | PASS（靜態檢查） | app.js 與 styles.css 使用 V0.8.3 參數。 |
| QA-16 footer/SDS | PASS（靜態檢查） | 頁尾依序列出機構、P101、P139、V0.8.3、SDS v4.0。 |
| QA-18 名稱/網址 | PASS（靜態檢查） | Project Code、版本與 P101 HTTPS 連結一致。 |
| QA-23 肖像權利 | REVIEW | 個別照片授權文件尚待管理者核對。 |
| QA-24 P101 識別連結 | PASS（靜態檢查） | 可操作連結指向 P101，鍵盤可聚焦。 |
| QA-25 P101 SDK | PASS（靜態檢查） | 首頁載入版本化 SDK，Project Code=P139，使用既有 Edge Function。 |
| QA-26 事件入帳/降級 | REVIEW | 登錄及部署後尚未測 P101 後台入帳；SDK 故障不阻斷 P139 主功能。 |
| QA-27 分析治理 | REVIEW | 由 P101 平台管理者確認來源驗證、限流、隱私、保留與管理權限。 |
| QA-28 專案登錄 | REVIEW | ZIP 附登錄及唯讀驗證 SQL；中央表目前沒有 P139，須由 P101 授權管理者執行。 |
| QA-29 識別評估 | PASS（紀錄完成） | SDG/WCAG/OER/SBI-SC/肖像評估及理由見 identification-review.md。 |
| QA-30 SDG | REVIEW | 尚未核定具體 SDG 4 關聯，不放圖示。 |
| QA-31 WCAG | REVIEW | 尚未完成 WCAG 2.2 AA 全流程測試，不宣稱符合。 |
| QA-32 OER | N/A | 未宣稱 OER 或開放授權。 |
| QA-33 SBI-SC | N/A | 未申請或呈現 SBI-SC 標示。 |
| QA-34/35 P101 識別資源 | N/A | 未引用尚未核准發布的治理圖示。 |
| QA-36 決策 | PASS | 依使用者指示沿用目前繁中練習首頁；三語與說明首頁暫緩。 |
| QA-37–40 新首頁/語言 | N/A | 本版不改入口、不加語言或首頁主視覺；部署後仍須回歸測試原功能。 |
| QA-41 決策紀錄 | PASS | README 與本檢查表已記錄。 |
| QA-42–48 多語動態內容 | N/A | 未核准多語內容流程；不新增翻譯、回退或 AI 翻譯。 |
| ZIP 完整性 | PASS | `zip -T`、項目清單、版本字串與必要檔案檢查通過。 |

## 判定

本 ZIP 為 V4.0 相容修正版候選，仍有部署後驗證及人工 REVIEW 項目；未宣稱 P139 已完全通過 SDS v4.0 或取得 SBI-SC。

