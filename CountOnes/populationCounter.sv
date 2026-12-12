module populationCounter (
    input logic [31:0] a, 
    output logic [31:0] sum
    );

    logic [1:0] layerOneSumsWithCarryOut [15:0];
    logic [2:0] layerTwoSumsWithCarryOut [7:0];
    logic [3:0] layerThreeSumsWithCarryOut [3:0];
    logic [4:0] layerFourSumsWithCarryOut [1:0];
    logic [5:0] layerFiveSum;

    genvar i;
    for(i = 0; i < 16; i= i + 1)
    begin : firstLayer
        assign layerOneSumsWithCarryOut[i] = a[2*i] + a[2*i+1];
    end
    
    for(i = 0; i < 8; i= i + 1)
    begin : secondLayer
       assign layerTwoSumsWithCarryOut[i] = layerOneSumsWithCarryOut[2*i] + layerOneSumsWithCarryOut[2*i+1];
    end
    
    for(i = 0; i < 4; i= i + 1)
    begin : thirdLayer
       assign layerThreeSumsWithCarryOut[i] = layerTwoSumsWithCarryOut[2*i] + layerTwoSumsWithCarryOut[2*i+1];
    end
    
    for(i = 0; i < 2; i= i + 1)
    begin : fourthLayer
       assign layerFourSumsWithCarryOut[i] = layerThreeSumsWithCarryOut[2*i] + layerThreeSumsWithCarryOut[2*i+1];
    end

    assign layerFiveSum = layerFourSumsWithCarryOut[0] + layerFourSumsWithCarryOut[1];
    assign sum = {26'b0, layerFiveSum};
    
endmodule