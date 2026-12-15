module tb_smoke_inv;
    logic a, y;
    smoke_inv dut (.a(a), .y(y));

    initial begin
        a = 1'b0; #10;
        if (y !== 1'b1) $fatal(1, "FAIL: a=0 expected y=1 got %b", y);
        a = 1'b1; #10;
        if (y !== 1'b0) $fatal(1, "FAIL: a=1 expected y=0 got %b", y);
        $display("PASS: smoke_inv verified");
        $finish;
    end
endmodule
