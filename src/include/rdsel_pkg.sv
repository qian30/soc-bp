`timescale 1ns / 1ps

// 常數包：每個使用者只會用到其中幾個，沒用到的不是錯誤。
// 這條只關在 package 檔裡，模組自己的參數仍然受檢。
/* verilator lint_off UNUSEDPARAM */
package rdsel_pkg;

// Register File Selection (Defined by Implementation)
localparam [1:0] ALU_RDSEL  = 2'd0;
localparam [1:0] MEM_RDSEL  = 2'd1;
localparam [1:0] PC4_RDSEL  = 2'd2;
localparam [1:0] NO_RDSEL   = 2'd3;
endpackage
