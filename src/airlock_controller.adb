package body Airlock_Controller with SPARK_Mode is

   procedure Open_Inner_Door
      (Inner_Door : in out Door_State; Outer_Door : in Door_State; Pressure : in Pressure_State; Result : out Command_Result) is
   begin
      -- Inner door can only be opened if not already open, outer door is closed and airlock is pressurised
      if Inner_Door = Open then
         Result := Already_Open;
      elsif Outer_Door = Open then
         Result := Other_Door_Open;
      elsif Pressure = Vacuum then
         Result := Pressure_Mismatch;
      else
         Inner_Door := Open;
         Result := Success;
      end if;
   end Open_Inner_Door;
    
   procedure Close_Inner_Door
      (Inner_Door : in out Door_State; Result : out Command_Result) is
   begin
      if Inner_Door = Closed then
         Result := Already_Closed;
      else
         Result := Success;
      end if;

      Inner_Door := Closed;
   end Close_Inner_Door;
    
   procedure Open_Outer_Door
      (Outer_Door : in out Door_State; Inner_Door : in Door_State; Pressure : in Pressure_State; Result : out Command_Result) is
   begin
      -- Outer door can only be opened if not already open, inner door is closed and airlock is depressurised
      if Outer_Door = Open then
         Result := Already_Open;
      elsif Inner_Door = Open then
         Result := Other_Door_Open;
      elsif Pressure = Pressurised then
         Result := Pressure_Mismatch;
      else
         Outer_Door := Open;
         Result := Success;
      end if;
   end Open_Outer_Door;
    
   procedure Close_Outer_Door
      (Outer_Door : in out Door_State; Result : out Command_Result) is
   begin
      if Outer_Door = Closed then
         Result := Already_Closed;
      else
         Result := Success;
      end if;

      Outer_Door := Closed;
   end Close_Outer_Door;
    
   procedure Pressurise
      (Pressure : in out Pressure_State; Inner_Door : in Door_State; Outer_Door : in Door_State; Result : out Command_Result) is
   begin
      if Inner_Door = Open or Outer_Door = Open then
         Result := Doors_Open;
      elsif Pressure = Pressurised then
         Result := Already_Pressurised;
      else
         Pressure := Pressurised;
         Result := Success;
      end if;
   end Pressurise;
    
   procedure Depressurise
      (Pressure : in out Pressure_State; Inner_Door : in Door_State; Outer_Door : in Door_State; Result : out Command_Result) is
   begin
      if Inner_Door = Open or Outer_Door = Open then
         Result := Doors_Open;
      elsif Pressure = Vacuum then
         Result := Already_Depressurised;
      else
         Pressure := Vacuum;
         Result := Success;
      end if;
   end Depressurise;
    
end Airlock_Controller;