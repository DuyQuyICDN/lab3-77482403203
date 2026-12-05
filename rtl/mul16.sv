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



        // Thanh ghi trang thai
    always_ff @(posedge clk) begin
        if (rst)
            state <= IDLE;
        else
            state <= state_next;
    end

    // Logic chuyen trang thai
    always_comb begin
        state_next = state;

        case (state)
            IDLE: begin
                if (req_valid)
                    state_next = CALC;
            end

            CALC: begin
                if (cnt == LAST[CW-1:0])
                    state_next = DONE;
            end

            DONE: begin
                if (resp_ready)
                    state_next = IDLE;
            end

            default: state_next = IDLE;
        endcase
    end

    // Datapath tuan tu
    always_ff @(posedge clk) begin
        if (state == IDLE && req_valid) begin
            acc    <= '0;
            mcand  <= {{W{1'b0}}, a};
            mplier <= b;
            cnt    <= '0;
        end
        else if (state == CALC) begin
            if (mplier[0])
                acc <= acc + mcand;

            mcand  <= mcand << 1;
            mplier <= mplier >> 1;
            cnt    <= cnt + 1'b1;
        end
    end

// ===== TAM THOI: gan hang so de bien dich duoc. Xoa o lab bo nhan. =====
    assign req_ready  = 1'b0;
    assign resp_valid = 1'b0;
    assign p          = '0;
endmodule
