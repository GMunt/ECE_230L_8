module demultiplexer
# ( 
parameter BITS = 8 
)
(
    input [(BITS - 1):0] data,
    input [1:0] sel,
    output reg [BITS - 1:0] A,
    output reg [BITS - 1:0] B,
    output reg [BITS - 1:0] C,
    output reg [BITS - 1:0] D
);


    always @(*) begin 
        case(sel)
            2'b00: {D, C, B, A} <= {{{(BITS){1'b0}}}, {{(BITS){1'b0}}}, {{(BITS){1'b0}}}, data}; 
            2'b01: {D, C, B, A} <= {{{(BITS){1'b0}}}, {{(BITS){1'b0}}}, data, {{(BITS){1'b0}}}};
            2'b10: {D, C, B, A} <= {{{(BITS){1'b0}}}, data, {{(BITS){1'b0}}}, {{(BITS){1'b0}}}};
            2'b11: {D, C, B, A} <= {data, {{(BITS){1'b0}}}, {{(BITS){1'b0}}}, {{(BITS){1'b0}}}};
        endcase
    end

endmodule