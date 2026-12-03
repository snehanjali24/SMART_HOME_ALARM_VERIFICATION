interface sensor_if #(parameter int NUM_ZONES = 8)        //Declares an interface named sensor_if.
                     (input logic sensor_clk,
                      input logic sensor_reset_n);

  logic [NUM_ZONES-1:0] sensor_in;   // Declares an 8-bit sensor input vector. Each bit represents one sensor zone.

  clocking drv_cb @(posedge sensor_clk);    //Creates the driver's clocking block, synchronized to the positive edge of sensor_clk.
    output sensor_in;        //Declares sensor_in as an output from the driver's perspective.
  endclocking

  clocking mon_cb @(posedge sensor_clk);      //Creates the monitor clocking block on the positive clock edge.
    input sensor_in;              //Ends the monitor clocking block.
  endclocking

endinterface
