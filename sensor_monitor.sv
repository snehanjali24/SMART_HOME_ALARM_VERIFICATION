class sensor_monitor extends uvm_monitor;        //Declares the sensor monitor.

  `uvm_component_utils(sensor_monitor)              //Registers the monitor with the UVM factory.

  virtual sensor_if vif;                    //Declares the virtual interface handle.

  uvm_analysis_port #(sensor_seq_item) analysis_port;      //Creates an analysis port for publishing observed transactions.

  //Constructor initializes the parent monitor.
  function new(string name = "sensor_monitor",
               uvm_component parent = null);
    super.new(name, parent);

    analysis_port = new("analysis_port", this);  //Constructs the analysis port.this identifies the current monitor as its parent.
  endfunction

  function void build_phase(uvm_phase phase);        //Starts the build phase.

    super.build_phase(phase);      //Calls the parent build phase.

    //Retrieves the virtual interface from the configuration database.
    if (!uvm_config_db#(virtual sensor_if)::get(
          this,
          "",
          "sensor_vif",
          vif))
      `uvm_fatal("NOVIF",
                 "Sensor virtual interface not found")  //Raises a fatal error if the interface is unavailable.

  endfunction

      task run_phase(uvm_phase phase);      //Starts the run phase.

    sensor_seq_item item;  //Declares the transaction object to hold observed values.
    
    forever begin

      @(vif.mon_cb);

      item = sensor_seq_item::type_id::create("item");    //Creates a new transaction object.

      item.sensor_in = vif.mon_cb.sensor_in;

      `uvm_info("SENSOR_MON",
        $sformatf("Observed sensor_in = %b", item.sensor_in),
        UVM_LOW)

      analysis_port.write(item);

    end

  endtask

endclass
