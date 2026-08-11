`timescale 1ns/1ps

module seven_segment_tb;

    reg  [3:0] data;
    wire [6:0] seg;

    seven_segment dut (
        .data(data),
        .seg(seg)
    );

    integer i;

    initial begin

        $dumpfile("seven_segment.vcd");
        $dumpvars(0, seven_segment_tb);

        $display("----------------------------------------");
        $display("     7-SEGMENT DISPLAY CONTROLLER");
        $display("----------------------------------------");
        $display("Data | Segments {a,b,c,d,e,f,g}");
        $display("----------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin

            data = i;

            #10;

            $display(
                "  %h  |    %07b",
                data,
                seg
            );

        end

        $display("----------------------------------------");
        $display("       SIMULATION COMPLETE");
        $display("----------------------------------------");

        $finish;

    end

endmodule