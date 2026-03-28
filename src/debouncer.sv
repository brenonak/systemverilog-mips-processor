    module debouncer #(
        parameter SIMULATION = 1,
        parameter CLK_FREQ = 50_000_000,
        parameter DEBOUNCE_TIME = 10 // ms
    ) (
        input  logic clk,
        input  logic btn_in,
        output logic btn_out
    );

    generate
        if (SIMULATION == 0) begin : gen_fpga_debouncer
            // MODO FPGA: LOgica de debounce com delay
            localparam COUNTER_MAX = (CLK_FREQ / 1000) * DEBOUNCE_TIME;
            logic [31:0] count;
            logic btn_intermediate;
            
            always_ff @(posedge clk) begin
                if (btn_in != btn_intermediate) begin
                    count <= 0;
                end else if (count < COUNTER_MAX) begin
                    count <= count + 1;
                end
                
                if (count == COUNTER_MAX) begin
                    btn_intermediate <= btn_in;
                end
            end

            logic btn_sync;
            always_ff @(posedge clk) begin
                btn_sync <= btn_intermediate;
            end
            
            assign btn_out = btn_intermediate & ~btn_sync;

        end else begin : gen_sim_debouncer
            // MODO SIMULACAO: LOgica simples para gerar um pulso instantaneo
            logic btn_sync_p1, btn_sync_p2;
            always_ff @(posedge clk) begin
                btn_sync_p1 <= btn_in;
                btn_sync_p2 <= btn_sync_p1;
            end
            assign btn_out = btn_sync_p1 & ~btn_sync_p2;
        end
    endgenerate

    endmodule