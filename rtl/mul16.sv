`timescale 1ns/1ps
// =============================================================
// Bo nhan W x W bit, giao tiep valid/ready. Dac ta: doc/dac-ta.md
//
// Lab 3        : phan khai bao cong co loi. Sua khi cong cu bao loi
//                va doi chieu voi bang cong trong dac ta.
// Lab bo nhan  : khai bao trang thai, thanh ghi va viet than module.
// =============================================================
module mul16 #(
    parameter int W = 16
) (
    input  logic             clk,
    input  logic             rst,
    // phia yeu cau
    input  logic             req_valid,
    output logic             req_ready,
    input  logic [W-1:0]     a,
    input  logic [W-1:0]     b,
    // phia ket qua
    output logic             resp_valid,
    input  logic             resp_ready,
    output logic [2*W-1:0]   p
);
    localparam int CW   = (W > 1) ? $clog2(W) : 1;
    localparam int LAST = W - 1;

    typedef enum logic [1:0] {IDLE, CALC, DONE} state_t;
    state_t state, state_next;

    logic [2*W-1:0] acc;
    logic [2*W-1:0] mcand;
    logic [W-1:0]   mplier;
    logic [CW-1:0]  cnt;



    // ===== TAM THOI: gan hang so de bien dich duoc. Xoa o lab bo nhan. =====
    assign req_ready  = 1'b0;
    assign resp_valid = 1'b0;
    assign p          = '0;
endmodule
