// Testbench para o somador de 4 bits
module tb_adder4b;

    // Declaração dos sinais de entrada e saída
    reg [3:0] a, b;    // Entradas de 4 bits
    reg cin;            // Carry-in
    wire [3:0] s;       // Saída de 4 bits (soma)
    wire cout;          // Carry-out

    // Instância do módulo adder4b
    adder4b uut (
        .a(a),
        .b(b),
        .cin(cin),
        .s(s),
        .cout(cout)
    );

    // Bloco inicial para aplicar estímulos e observar resultados
    initial begin
        // Exibindo o título
        $display("Testando o somador de 4 bits...");
        $monitor("a = %b b = %b cin = %b | s = %b cout = %b", a, b, cin, s, cout);

        // Aplicando diversos casos de teste
        a = 4'b0000; b = 4'b0000; cin = 0; #10;
        a = 4'b0001; b = 4'b0001; cin = 0; #10;
        a = 4'b0011; b = 4'b0101; cin = 0; #10;
        a = 4'b1111; b = 4'b0001; cin = 0; #10;
        a = 4'b1010; b = 4'b1101; cin = 1; #10;
        a = 4'b1111; b = 4'b1111; cin = 1; #10;
        a = 4'b0110; b = 4'b1010; cin = 1; #10;
        a = 4'b1001; b = 4'b1100; cin = 0; #10;

        // Finalizando a simulação
        $finish;
    end

    // Gerando arquivo de onda para visualização (opcional)
    initial begin
        $dumpfile("adder4b.vcd");
        $dumpvars(0, tb_adder4b);
    end

endmodule
