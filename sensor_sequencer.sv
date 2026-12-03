class sensor_sequencer extends uvm_sequencer #(sensor_seq_item);  //Declares the sensor sequencer class.Extends the generic UVM sequencer using sensor_seq_item as its transaction type.

  `uvm_component_utils(sensor_sequencer)          //Registers the component with the UVM factory.

  function new(string name = "sensor_sequencer",    //Declares the constructor
               uvm_component parent = null);         //Accepts the component's parent.
    super.new(name, parent);                        //Calls the base UVM sequencer constructor.
  endfunction

endclass
