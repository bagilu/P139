# P139 V0.8.7 — SBI-P-SDS v4.0 交付檢查

**基準:** GitHub `bagilu/P139` 公開版 V0.8.5  
**檢查日期:** 2026-12-11（Asia/Taipei）  
**範圍:** ZIP 檔案檢查、姓名計分、跨群組題庫與題數上限、正式賽抽題、延長賽及速度加分邏輯測試。真實公開群組與瀏覽器版面將於部署後核對。

| QA | 狀態 | 證據／待辦 |
|---|---|---|
| QA-01 RLS | PASS（既有 P139 表） | P139 表啟用 RLS；本版不新增表。 |
| QA-02/03 RPC-only | PASS（靜態檢查） | PostgreSQL 業務資料只透過 RPC；照片使用 Storage API。 |
| QA-04 schema exposure | REVIEW | 沿用 V0.8.2 public schema；部署前需核對 Exposed Schemas。 |
| QA-05/06 grants、policies | PASS（本版範圍） | 無新增表與權限；保留既有 P139 SQL。 |
| QA-07/08/09 RPC/權限 | REVIEW | 需在 Supabase 執行角色允許／拒絕測試。 |
| QA-10 秘密與設定 | PASS（ZIP） | ZIP 不含 config.js、service_role 或秘密，只含 config-sample.js。 |
| QA-11 密碼顯示切換 | PASS（既有功能） | 既有管理者登入仍有顯示／隱藏控制。 |
| QA-12 repo 設定檔 | REVIEW（GitHub） | ZIP 不含 config.js；目前 main 分支仍追蹤 config.js，需另定不破壞部署的設定注入方式。 |
| QA-13 SQL 範圍 | PASS | P139 SQL 只處理 P139；P101 登錄 SQL 獨立並限定 P139 一筆。 |
| QA-15 cache busting | PASS（靜態檢查） | app.js 與 styles.css 使用 V0.8.7 參數。 |
| QA-16 footer/SDS | PASS（靜態檢查） | 頁尾依序列出機構、P101、P139、V0.8.7、SDS v4.0。 |
| QA-18 名稱/網址 | PASS（靜態檢查） | Project Code、版本與 P101 HTTPS 連結一致。 |
| V0.8.7-01 紅白對抗改版 | PASS（靜態與邏輯案例） | 以 Node.js 執行邏輯案例，驗證跨群組人員按 ID 去重及保留所屬群組、N=5 時上限為 2 題、設定 q=2 時正式賽為 4 題、抽題不重複、延長賽回合遞進、姓名分與速度加分（最高 15 分、零匹配不加分）及最終分數合計；真實 Supabase 群組與瀏覽器版面仍須部署後走查。分隊規則建議每隊一人、最多兩人，兩隊人數相同。 |
| V0.8.5-02 優先級暫停 | PASS（靜態檢查） | 公開練習不再依優先級過濾；管理介面隱藏選擇；新增成員固定使用既有值 2；舊值保留。 |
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
| ZIP 完整性 | PASS | `zip -T`、項目清單、版本字串及排除 config.js 檢查通過。 |

## 判定

本 ZIP 為 V0.8.7 候選，仍有部署後驗證及人工 REVIEW 項目。未宣稱 P139 已完全通過 SDS v4.0 或取得 SBI-SC。

