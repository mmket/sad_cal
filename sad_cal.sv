program automatic test(ios.tb io,ios io_mon);
Environment env;
int i;

initial begin
    env=new(io,io_mon);
    env.build();
    env.run();
    env.wrap_up();
end
endprogram:test