class sensor_seq_item extends uvm_sequence_item;  //Declares a class named sensor_seq_item,Extends uvm_sequence_item, making it a UVM transaction.

  `uvm_object_utils(sensor_seq_item)        //Registers the class with the UVM factory.

  localparam int NUM_ZONES = 8;            //Defines the number of sensor zones as 8.

  rand bit [NUM_ZONES-1:0] sensor_in;            //Declares an 8-bit randomized sensor input.

  function new(string name = "sensor_seq_item");        //Defines the constructor.Calls the parent class constructor.
    super.new(name);
  endfunction

endclass
