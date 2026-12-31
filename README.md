# 期中專題：分支預測（Branch Prediction）

RV32I 五級管線 CPU，加上資料轉發（forwarding）與動態分支預測。以 SystemVerilog 撰寫，用 Verilator 模擬。

預測器由兩張 64 格的表組成：

| 模組 | 回答的問題 |
|---|---|
| [`src/core/bht.sv`](src/core/bht.sv) | 這條分支**會不會跳**？（2-bit 飽和計數器） |
| [`src/core/btb.sv`](src/core/btb.sv) | 跳的話，**跳去哪**？（valid + tag + target） |

---

## 狀態圖：2-bit 飽和計數器

BHT 的每一格都是一個這樣的狀態機。分支在 EX 級算出結果後更新一次。

![2-bit 飽和計數器狀態圖](bht_fsm.png)

- 預測結果就是最高位元 `counter[1]`。
- 走到兩端就停住，不會從 `11` 繞回 `00`。
- 處於 `11` 或 `00` 時，猜錯一次不會改變預測，所以迴圈結束時的那一次「沒跳」不會影響下次進入迴圈。

---

## 執行方式

需要 Verilator 與 `riscv64-unknown-elf-gcc`。在 Verilator 5.052 上測試過。

```bash
make bht                 # 2-bit 計數器，12 / 12
make btb                 # 目標表，19 / 19
make core TESTNUM=10     # 巢狀迴圈，會印出 CPI 與預測正確率
make core TESTNUM=1      # 整顆核心，TESTNUM 可為 1～8、10
make cpu  TESTNUM=1      # 核心加上記憶體，TESTNUM 可為 1～8
make riscv-tests         # 官方 rv32ui 測試，40 / 40（第一次執行會下載測試原始碼）
```
