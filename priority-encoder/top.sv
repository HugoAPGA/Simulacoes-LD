module top (
  input [15:0] W,
  output [3:0] Y,
  output Z);

  wire [1:0] Y_enc0, Y_enc1, Y_enc2, Y_enc3;
  wire Z_enc0, Z_enc1, Z_enc2, Z_enc3;
  wire [1:0] S_mux;

  priority_encoder enc0 (
    .W(W[3:0]),
    .Y(Y_enc0),
    .Z(Z_enc0)
  );

  priority_encoder enc1 (
    .W(W[7:4]),
    .Y(Y_enc1),
    .Z(Z_enc1)
  );

  priority_encoder enc2 (
    .W(W[11:8]),
    .Y(Y_enc2),
    .Z(Z_enc2)
  );

  priority_encoder enc3 (
    .W(W[15:12]),
    .Y(Y_enc3),
    .Z(Z_enc3)
  );

  assign S_mux = (Z_enc3) ? 2'b11 :
                (Z_enc2) ? 2'b10 :
                (Z_enc1) ? 2'b01 :
                (Z_enc0) ? 2'b00 :
                2'bxx;

  mux8to2 main_mux (
    .W({Y_enc3, Y_enc2, Y_enc1, Y_enc0}),
    .S(S_mux),
    .f(Y[1:0])
  );

  assign Y[3:2] = S_mux;
  assign Z = Z_enc0 | Z_enc1 | Z_enc2 | Z_enc3;

endmodule