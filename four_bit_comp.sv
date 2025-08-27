module FourBitComparator
(
    input logic [3:0] a, b,
    output logic agtb
);

// you can change names later
logic first_two_bits_comp, last_two_bits_comp;
logic xnora3b3, xnora2b2, first_two_bits_eq;
logic low_two_comp;


assign xnora3b3 = ~(a[3] ^ b[3]);
assign xnora2b2 = ~(a[2] ^ b[2]);
assign first_two_bits_eq = xnora2b2 & xnora3b3;

assign last_two_bits_comp = first_two_bits_eq & low_two_comp;
assign agtb = first_two_bits_comp | last_two_bits_comp;



twoBitComparator cmp_high (
        .a(a[3:2]),
        .b(b[3:2]),
        .agtb(first_two_bits_comp)
    );

twoBitComparator cmp_low (
        .a(a[1:0]),
        .b(b[1:0]),
        .agtb(low_two_comp)
    );

endmodule


module twoBitComparator 
(
    input logic [1:0] a, b,
    output logic agtb
);

logic var1, var2, var3;

assign var1 = a[1] & ~b[1];
assign var2 = a[1] & a[0] & ~b[0];
assign var3 = a[0] & ~b[1] & ~b[0];

assign agtb = var1 | var2 | var3;

endmodule
