`timescale 1ns/1ps
// SWYNEX VLSI Internship - Task 03
// SystemVerilog testbench: 16 supplied vectors + 3 validation scenarios.
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer i, errors;
    reg [4:0] vectors [0:15];
    reg expected;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    task check;
        input reg exp;
        input integer case_no;
        begin
            #5;
            if (output_y !== exp) begin
                $display("FAIL case=%0d expected=%b observed=%b", case_no, exp, output_y);
                errors = errors + 1;
            end else begin
                $display("PASS case=%0d expected=%b observed=%b", case_no, exp, output_y);
            end
        end
    endtask

    initial begin
        errors = 0;
        // vector format: {reset, enable, input_a, input_b, expected_output}
        vectors[0]=5'b00000; vectors[1]=5'b00010;
        vectors[2]=5'b00100; vectors[3]=5'b00110;
        vectors[4]=5'b01000; vectors[5]=5'b01010;
        vectors[6]=5'b01100; vectors[7]=5'b01111;
        vectors[8]=5'b10000; vectors[9]=5'b10010;
        vectors[10]=5'b10100; vectors[11]=5'b10110;
        vectors[12]=5'b11000; vectors[13]=5'b11010;
        vectors[14]=5'b11100; vectors[15]=5'b11110;

        $display("SWYNEX TASK 03 - SYSTEMVERILOG TESTBENCH");
        for (i=0; i<16; i=i+1) begin
            {reset, enable, input_a, input_b, expected} = vectors[i];
            check(expected, i+1);
        end

        // V01: missing input represented by unknown (X).
        reset=0; enable=1; input_a=1; input_b=1'bx;
        #5;
        if (output_y !== 1'bx) begin
            $display("FAIL V01 missing input expected=X observed=%b", output_y);
            errors=errors+1;
        end else $display("PASS V01 missing input expected=X observed=X");

        // V02: documented constraint violation: reset must be known 0 or 1.
        reset=1'bx; enable=1; input_a=1; input_b=1;
        #5;
        if (output_y !== 1'bx) begin
            $display("FAIL V02 invalid reset expected=X observed=%b", output_y);
            errors=errors+1;
        end else $display("PASS V02 invalid reset expected=X observed=X");

        // V03: reset asserted must force output low.
        reset=1; enable=1; input_a=1; input_b=1;
        check(1'b0, 19);

        $display("SUMMARY: total=19 errors=%0d", errors);
        if (errors == 0) $display("OVERALL: PASS");
        else $display("OVERALL: FAIL");
        $finish;
    end
endmodule
