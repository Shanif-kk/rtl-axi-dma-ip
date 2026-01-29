module axi_dma_top #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32
)(
    input  wire                  ACLK,
    input  wire                  ARESETn,

    // AXI-Lite Slave Interface
    input  wire [ADDR_WIDTH-1:0]  S_AXI_AWADDR,
    input  wire                  S_AXI_AWVALID,
    output wire                  S_AXI_AWREADY,

    input  wire [DATA_WIDTH-1:0]  S_AXI_WDATA,
    input  wire                  S_AXI_WVALID,
    output wire                  S_AXI_WREADY,

    output wire [1:0]            S_AXI_BRESP,
    output wire                  S_AXI_BVALID,
    input  wire                  S_AXI_BREADY,

    input  wire [ADDR_WIDTH-1:0]  S_AXI_ARADDR,
    input  wire                  S_AXI_ARVALID,
    output wire                  S_AXI_ARREADY,

    output wire [DATA_WIDTH-1:0]  S_AXI_RDATA,
    output wire [1:0]            S_AXI_RRESP,
    output wire                  S_AXI_RVALID,
    input  wire                  S_AXI_RREADY
);

    // Register definitions
    reg [31:0] ctrl_reg;
    reg [31:0] src_addr_reg;
    reg [31:0] dst_addr_reg;
    reg [31:0] len_reg;
    reg [31:0] status_reg;

endmodule
