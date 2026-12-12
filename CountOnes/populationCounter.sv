module populationCounter (
    input logic [31:0] a, 
    output logic [31:0] sum
    );

    wire [4:0] layerOneSumsWithCarryOut [15:0];
    wire [4:0] layerTwoSumsWithCarryOut [7:0];
    wire [4:0] layerThreeSumsWithCarryOut [3:0];
    wire [4:0] layerFourSumsWithCarryOut [1:0];

    genvar i;
    for(i = 0; i < 16; i= i + 1)
    begin : first_layer
        n_bit_adder addLayerOne (.x(a[i*2]),.y(a[i*2 + 1]),.sum(layerOneSumsWithCarryOut[i][3:0]),.cout(layerOneSumsWithCarryOut[i][4]),.overflow());
    end
    for(i = 0; i < 8; i= i + 1)
    begin : first_layer
        n_bit_adder addLayerOne (.x(layerOneSumsWithCarryOut[i*2][3:0]),.y(layerOneSumsWithCarryOut[i*2 + 1][3:0]),.sum(layerOneSumsWithCarryOut[i][3:0]),.cout(layerOneSumsWithCarryOut[i][4]),.overflow());
    end
    
    assign cout = carry[WIDTH];
    assign overflow = cout ^ carry[WIDTH - 1];
endmodule