// declaração do módulo (circuito)
module adder(a, b, cin, s, cout);
    // declaração das portas
    input a, b, cin;
    output s, cout;

    // delcaração dos fios intermediários, ligam uma porta a outra
    wire w1, w2, w3;

    // funcionamento do circuito - abordagem estrutural
    xor u0 (w1, a, b);
    xor u1 (s, w1, cin);
    and u2 (w2, cin, w1);
    and u3 (w3, b, a);
    or  u4 (cout, w2, w3);
endmodule

// somador completo de 4-bits
module adder4b(a, b, cin, s, cout);
    input [3:0] a, b;
    input cin;
    output [3:0] s;
    output cout;

    wire c1, c2, c3;

    adder fa0 (.a(a[0]), .b(b[0]), .cin(cin), .s(s[0]), .cout(c1));
    adder fa1 (.a(a[1]), .b(b[1]), .cin(c1), .s(s[1]), .cout(c2));
    adder fa2 (.a(a[2]), .b(b[2]), .cin(c2), .s(s[2]), .cout(c3));
    adder fa3 (.a(a[3]), .b(b[3]), .cin(c3), .s(s[3]), .cout(cout));
endmodule 