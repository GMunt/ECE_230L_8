module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
);
    wire [7:0] dataInput[3:0];
    wire storeInput [3:0];
    wire [7:0] memoryInput[3:0];
    
    
    // This should instantiate 4 instances of
    // byte_memory, and then demultiplex
    // data and store into the one selected by
    // addr
    
    byte_memory byte0(
        .data(dataInput[0]),
        .store(storeInput[0]),
        .memory(memoryInput[0])
    );
    
    byte_memory byte1(
        .data(dataInput[1]),
        .store(storeInput[1]),
        .memory(memoryInput[1])
    );
    
    byte_memory byte2(
        .data(dataInput[2]),
        .store(storeInput[2]),
        .memory(memoryInput[2])
    );
    
    byte_memory byte3(
        .data(dataInput[3]),
        .store(storeInput[3]),
        .memory(memoryInput[3])
    );
    
    // It should then multiplex the output of the
    // memory specified by addr into the memory
    // output for display on the LEDs

    // you will need 2 demultiplexers:
    // 1. Demultiplex data -> selected byte
    demultiplexer #(.BITS(8)) dataDemux(
        .data(data),
        .sel(addr),
        .A(dataInput[0]),
        .B(dataInput[1]),
        .C(dataInput[2]),
        .D(dataInput[3])
    );
    // 2. Demultiplex store -> selected byte
    demultiplexer #(.BITS(1)) storeDemux(
        .data(store),
        .sel(addr),
        .A(storeInput[0]),
        .B(storeInput[1]),
        .C(storeInput[2]),
        .D(storeInput[3])
    );

    // and one multiplexer:
    // 1. Multiplex selected byte -> memory
    mux #(.BIT_COUNT(8)) memoryOut(
        .Sel(addr),
        .A(memoryInput[0]),
        .B(memoryInput[1]),
        .C(memoryInput[2]),
        .D(memoryInput[3]),
        .Enable(1'b1),
        .Y(memory)
    );

endmodule