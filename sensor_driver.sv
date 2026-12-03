
class sensor_driver extends uvm_driver #(sensor_seq_item);  //Declares the sensor driver,Extends uvm_driver, parameterized with sensor_seq_item

  `uvm_component_utils(sensor_driver)  //Registers the driver with the UVM factory.

  virtual sensor_if vif;        //Declares a virtual interface handle.
//Constructor initializes the parent UVM component.
  function new(string name = "sensor_driver",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);  //Starts the build phase.

    super.build_phase(phase);          //Calls the parent build phase.

    if (!uvm_config_db#(virtual sensor_if)::get(              //Attempts to retrieve the virtual interface from uvm_config_db.
          this,          //this specifies the current component.
          "",                //Empty string means search relative to the current component context.
          "sensor_vif",      //"sensor_vif" is the configuration database key.
      vif))                    //Stores the retrieved interface handle in vif.
      `uvm_fatal("NOVIF",
                 "Sensor virtual interface not found")    //If retrieval fails, reports a fatal error and terminates simulation.

  endfunction

      task run_phase(uvm_phase phase);  //Starts the driver's run phase.

    sensor_seq_item req;              //Declares the transaction handle req.

    forever begin    //Starts an infinite driver loop.

      seq_item_port.get_next_item(req);

      // Drive sensor value on the sensor clock
      @(vif.drv_cb);
      vif.drv_cb.sensor_in <= req.sensor_in;

      // Hold an active sensor for four clock cycles
      if (req.sensor_in != '0) begin
        repeat (3) @(vif.drv_cb);
      end

      seq_item_port.item_done();      //Informs the sequencer that the transaction is complete.


    end

  endtask

endclass
