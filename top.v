`timescale 1ns / 1ps

module tb_aes_256;

    // =========================================================================
    // 1. SIGNAL DECLARATIONS (Verilog-2001 Strict)
    // =========================================================================
    reg          clk;
    reg  [127:0] pt;        
    reg  [255:0] key;       
    wire [127:0] ct;        

    integer      total_tests;
    integer      passed_tests;

    // =========================================================================
    // 2. DUT INSTANTIATION
    // =========================================================================
    aes_encrypt uut (
        .clk(clk),
        .data(pt),
        .key(key),
        .cypher(ct)
    );

    // =========================================================================
    // 3. CLOCK GENERATION (50MHz)
    // =========================================================================
    initial begin
        clk = 0;
        forever #10 clk = ~clk; 
    end

    // =========================================================================
    // 4. MAIN TEST FLOW
    // =========================================================================
    initial begin
        // Setup waveform dumping for debug
        $dumpfile("aes_256_waveform.vcd");
        $dumpvars(0, tb_aes_256);

        total_tests = 0;
        passed_tests = 0;
        pt = 128'd0;
        key = 256'd0;

        repeat(5) @(negedge clk);
        $display("================================================================");
        $display("                 STARTING AES-256 VERIFICATION                  ");
        $display("================================================================");

        // ---------------------------------------------------------------------
        // TEST CASE 1: NIST Known Answer Test - Standard
        // ---------------------------------------------------------------------
        apply_test_with_trace(
            256'h000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f, 
            128'h00112233445566778899aabbccddeeff,                                 
            128'h8ea2b7ca516745bfeafc49904b496089                                 
        );

        // ---------------------------------------------------------------------
        // TEST CASE 2: NIST Known Answer Test - All Zeros
        // ---------------------------------------------------------------------
        apply_test_with_trace(
            256'h0000000000000000000000000000000000000000000000000000000000000000,
            128'h00000000000000000000000000000000,
            128'hdc95c078a2408989ad48a21492842087
        );

        // ---------------------------------------------------------------------
        // TEST CASE 3: UTE Project Key
        // ---------------------------------------------------------------------
        apply_test_with_trace(
            256'h55544543_68696C6C_69636F6E_32303236_55544543_68696C6C_69636F6E_32303236,
            128'haaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa, 
            128'h0 // Để 0 nếu chưa biết expected ciphertext, hệ thống sẽ in ra actual
        );

        $display("\n================================================================");
        $display("                       TEST SUMMARY                             ");
        $display("================================================================");
        $display("Total Tests Executed : %0d", total_tests);
        $display("Passed Tests         : %0d", passed_tests);
        if (total_tests == passed_tests)
            $display("Status: ALL PASS!");
        else
            $display("Status: FAILED %0d TESTS.", total_tests - passed_tests);
        
        $finish;
    end

    // =========================================================================
    // 5. TASKS FOR MODULAR VERIFICATION
    // =========================================================================
    
    task apply_test_with_trace(
        input [255:0] t_key,
        input [127:0] t_pt,
        input [127:0] t_exp_ct
    );
        integer i;
        begin
            $display("\n----------------------------------------------------------------");
            
            @(negedge clk);
            key = t_key;
            pt = t_pt;
            
            // Lần theo dữ liệu trôi qua 14 rounds của pipeline
            for (i = 0; i <= 14; i = i + 1) begin
                @(negedge clk);
                
                if (i == 0)
                    $display("  -> [INITIAL]   AddRoundKey = %h", uut.added_key_sig[0]);
                else if (i > 0 && i < 14)
                    $display("  -> [ROUND %02d]  AddRoundKey = %h", i, uut.added_key_sig[i]);
                else if (i == 14)
                    $display("  -> [ROUND 14]  AddRoundKey = %h (Ciphertext)", ct);
            end
            
            check_result(t_key, t_pt, t_exp_ct, ct);
        end
    endtask

    task check_result(
        input [255:0] t_key,
        input [127:0] t_pt,
        input [127:0] exp_ct,
        input [127:0] act_ct
    );
        begin
            total_tests = total_tests + 1;
            if (exp_ct === act_ct) begin
                $display("\n[RESULT] PASS");
                passed_tests = passed_tests + 1;
            end else begin
                $display("\n[RESULT] FAIL - Mismatch detected!");
                $display("       Key  : %h", t_key);
                $display("       PT   : %h", t_pt);
                $display("       Exp  : %h", exp_ct);
                $display("       Act  : %h", act_ct);
            end
        end
    endtask

endmodule