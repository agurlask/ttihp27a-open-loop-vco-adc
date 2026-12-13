
/*
 * Copyright (c) 2026 Alan G
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_alangggg_vco_adc (
`ifdef USE_POWER_PINS
    input  wire       VGND,
    input  wire       VDPWR,
`endif
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,

    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,

    // Analog pins: ua[0] = VINP, ua[1] = VINN
    inout  wire [7:0] ua,

    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    // -----------------------------------------------
    // Input assignments
    // -----------------------------------------------

    wire sample_clk = ui_in[0];  // External FPGA clock
    wire spi_sclk   = ui_in[1];
    wire spi_csb    = ui_in[2];
    wire spi_mosi   = ui_in[3];
    wire adc_en     = ui_in[4];

    // -----------------------------------------------
    // Analog quantizer interface
    // -----------------------------------------------

    // Replace these assignments with connections to
    // the analog-on-top quantizer implementation.

    wire [11:0] quantizer_data;
    wire        quantizer_valid;

    assign quantizer_data  = 12'd0;
    assign quantizer_valid = 1'b0;

    // -----------------------------------------------
    // Quantizer output mapping
    // -----------------------------------------------

    assign uo_out = quantizer_data[7:0];

    assign uio_out[7]   = quantizer_data[8];
    assign uio_out[6]   = quantizer_data[9];
    assign uio_out[5]   = quantizer_data[10];
    assign uio_out[4]   = quantizer_data[11];

    assign uio_out[3]   = quantizer_valid;
    assign uio_out[2]   = 1'b0;  // SPI_MISO placeholder
    assign uio_out[1:0] = 2'b00;

    // UIO[7:0] configured as outputs
    assign uio_oe = 8'b11111111;

    // -----------------------------------------------
    // Unused analog pins
    // -----------------------------------------------

    // ua[0] = VINP
    // ua[1] = VINN
    // ua[7:2] unused

    // -----------------------------------------------
    // Unused signals
    // -----------------------------------------------

    wire unused = &{ena, clk, rst_n, uio_in,
                    spi_sclk, spi_csb, spi_mosi,
                    adc_en, ua[7:2]};

endmodule

`default_nettype wire
