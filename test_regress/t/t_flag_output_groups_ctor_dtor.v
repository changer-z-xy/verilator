// DESCRIPTION: Verilator: Verilog Test module
//
// This file ONLY is placed under the Creative Commons Public Domain.
// SPDX-FileCopyrightText: 2026 Wilson Snyder
// SPDX-License-Identifier: CC0-1.0

module t (
    input clk
);
  sub s(.clk(clk));
endmodule

module sub (
    input clk
);
  /*verilator no_inline_module*/
  int cyc = 0;
  string s0;
  string s1;
  string s2;
  string s3;
  string s4;
  string s5;
  string s6;
  string s7;
  string s8;
  string s9;
  string s10;
  string s11;
  string s12;
  string s13;
  string s14;
  string s15;
  string s16;
  string s17;
  string s18;
  string s19;
  string s20;
  string s21;
  string s22;
  string s23;
  string s24;
  string s25;
  string s26;
  string s27;
  string s28;
  string s29;
  string s30;
  string s31;
  string s32;
  string s33;
  string s34;
  string s35;
  string s36;
  string s37;
  string s38;
  string s39;

  always @(posedge clk) begin
    cyc <= cyc + 1;
    if (cyc == 9) begin
      $display("s0=%s", s0);
      $display("s1=%s", s1);
      $display("s2=%s", s2);
      $display("s3=%s", s3);
      $display("s4=%s", s4);
      $display("s5=%s", s5);
      $display("s6=%s", s6);
      $display("s7=%s", s7);
      $display("s8=%s", s8);
      $display("s9=%s", s9);
      $display("s10=%s", s10);
      $display("s11=%s", s11);
      $display("s12=%s", s12);
      $display("s13=%s", s13);
      $display("s14=%s", s14);
      $display("s15=%s", s15);
      $display("s16=%s", s16);
      $display("s17=%s", s17);
      $display("s18=%s", s18);
      $display("s19=%s", s19);
      $display("s20=%s", s20);
      $display("s21=%s", s21);
      $display("s22=%s", s22);
      $display("s23=%s", s23);
      $display("s24=%s", s24);
      $display("s25=%s", s25);
      $display("s26=%s", s26);
      $display("s27=%s", s27);
      $display("s28=%s", s28);
      $display("s29=%s", s29);
      $display("s30=%s", s30);
      $display("s31=%s", s31);
      $display("s32=%s", s32);
      $display("s33=%s", s33);
      $display("s34=%s", s34);
      $display("s35=%s", s35);
      $display("s36=%s", s36);
      $display("s37=%s", s37);
      $display("s38=%s", s38);
      $display("s39=%s", s39);
      $display("*-* All Finished *-*\n");
      $finish;
    end
    s0 <= "s0";
    s1 <= "s1";
    s2 <= "s2";
    s3 <= "s3";
    s4 <= "s4";
    s5 <= "s5";
    s6 <= "s6";
    s7 <= "s7";
    s8 <= "s8";
    s9 <= "s9";
    s10 <= "s10";
    s11 <= "s11";
    s12 <= "s12";
    s13 <= "s13";
    s14 <= "s14";
    s15 <= "s15";
    s16 <= "s16";
    s17 <= "s17";
    s18 <= "s18";
    s19 <= "s19";
    s20 <= "s20";
    s21 <= "s21";
    s22 <= "s22";
    s23 <= "s23";
    s24 <= "s24";
    s25 <= "s25";
    s26 <= "s26";
    s27 <= "s27";
    s28 <= "s28";
    s29 <= "s29";
    s30 <= "s30";
    s31 <= "s31";
    s32 <= "s32";
    s33 <= "s33";
    s34 <= "s34";
    s35 <= "s35";
    s36 <= "s36";
    s37 <= "s37";
    s38 <= "s38";
    s39 <= "s39";
  end
endmodule
