module parking_light_controller (
    input  clk,
    input  reset,
    input  car_entry,
    input  car_exit,

    output reg entry_light,
    output reg exit_light
);

   

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            entry_light <= 1'b0;
            exit_light  <= 1'b0;
        end
        else begin
            if (car_entry)
                entry_light <= 1'b1;
            else
                entry_light <= 1'b0;

            if (car_exit)
                exit_light <= 1'b1;
            else
                exit_light <= 1'b0;
        end
    end

endmodule