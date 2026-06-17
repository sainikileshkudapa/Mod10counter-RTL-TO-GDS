module mod10counter (
    input  wire clk,
    input  wire rst_n,
    input  wire en,
    output reg [3:0] count
);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        count <= 4'd0;
    else if (en) begin
        if (count == 4'd9)
            count <= 4'd0;
        else
            count <= count + 1'b1;
    end
end

endmodule