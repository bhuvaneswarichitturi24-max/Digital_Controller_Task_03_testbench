// SWYNEX VLSI Internship - Task 03
// Inferred combinational digital controller from supplied truth-table data.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    // Active-high reset has priority; output is high only when all
    // four conditions are satisfied.
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
