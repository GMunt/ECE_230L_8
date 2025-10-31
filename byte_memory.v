module byte_memory(
    input [7:0] data,
    input store,
    output reg [7:0] memory
);
    wire [7:0] throwOut; // Remove NotQ values
    
    // Herein, implement D-Latch style memory
    // that stores the input data into memory
    // when store is high
    
    // Memory should always output the value
    // stored, and it should only change
    // when store is high
    
    always @(store, data) begin 
        if (store)
            memory <= data;
    end
    
//    d_latch data0(
//        .D(data[0]),
//        .E(store),
//        .Q(memory[0]),
//        .NotQ(throwOut[0])
//    );
    
//    d_latch data1(
//        .D(data[1]),
//        .E(store),
//        .Q(memory[1]),
//        .NotQ(throwOut[1])
//    );
    
//    d_latch data2(
//        .D(data[2]),
//        .E(store),
//        .Q(memory[2]),
//        .NotQ(throwOut[2])
//    );
    
//    d_latch data3(
//        .D(data[3]),
//        .E(store),
//        .Q(memory[3]),
//        .NotQ(throwOut[3])
//    );
    
//    d_latch data4(
//        .D(data[4]),
//        .E(store),
//        .Q(memory[4]),
//        .NotQ(throwOut[4])
//    );
    
//    d_latch data5(
//        .D(data[5]),
//        .E(store),
//        .Q(memory[5]),
//        .NotQ(throwOut[5])
//    );
    
//    d_latch data6(
//        .D(data[6]),
//        .E(store),
//        .Q(memory[6]),
//        .NotQ(throwOut[6])
//    );
    
//    d_latch data7(
//        .D(data[7]),
//        .E(store),
//        .Q(memory[7]),
//        .NotQ(throwOut[7])
//    ); 
    
endmodule