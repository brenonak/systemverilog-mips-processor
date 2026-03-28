module memoriaROM #(
    parameter SIMULATION = 1,
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 8
) (
    input  logic                   clk,
    input  logic [ADDR_WIDTH-1:0]  addr,
    output logic [DATA_WIDTH-1:0]  q
);

    logic [DATA_WIDTH-1:0] rom [(2**ADDR_WIDTH)-1:0];

    initial begin
        $readmemb("codigo.mif", rom);
    end

    generate
        if (SIMULATION == 0) begin : gen_fpga_sync_read
            // MODO FPGA: Leitura Sincrona
            always_ff @(posedge clk) begin
                q <= rom[addr];
            end
        end else begin : gen_sim_comb_read
            // MODO SIMULACAO: Leitura Combinacional
            assign q = rom[addr];
        end
    endgenerate

endmodule