//design file of 2-to-4 decoder - decoder2to4.v

module decoder(input a,b,output y3,y2,y1,y0);

not g1(abar,a);
not g2(bbar,b);
and g3(y0,abar,bbar);
and g4(y1,abar,b);
and g5(y2,a,bbar);
and g6(y3,a,b);

endmodule
