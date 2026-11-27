-- This program simulates an airlock for the fictional spacecraft Ajax-313.
-- The airlock allows astronauts to move safely between the pressurised cabin and the vacuum of space.
-- An operator can use a console to open or close the inner and outer doors of the airlock, and to control the pressure within the airlock chamber.
-- The controller allows a door to open only when the other door is closed and the pressure of the airlock matches the pressure of the other side of the door.
-- It also only allows the pressure to change when both doors are closed. These rules prevent the interior of the spacecraft from being sucked into space.

package Airlock_Controller with SPARK_Mode is

   -- States of the airlock doors and pressure
   type Door_State is (Open, Closed);
   type Pressure_State is (Vacuum, Pressurised);

   -- Starts with both doors closed and the airlock pressurised
   type Airlock_State is record
      Inner_Door : Door_State     := Closed;
      Outer_Door : Door_State     := Closed;
      Pressure   : Pressure_State := Pressurised;
   end record;

   type Command_Result is
      (Success, Already_Open, Already_Closed, Other_Door_Open, Pressure_Mismatch, Doors_Open, Already_Pressurised, Already_Depressurised);

   procedure Open_Inner_Door 
      (Inner_Door : in out Door_State; Outer_Door : in Door_State; Pressure : in Pressure_State; Result : out Command_Result)
   with
      Global => null,
      Depends => ((Inner_Door, Result) => (Inner_Door, Outer_Door, Pressure)),
      Post => (if Inner_Door'Old = Open then Inner_Door = Open and Result = Already_Open
               elsif Outer_Door = Open then Inner_Door = Closed and Result = Other_Door_Open
               elsif Pressure = Vacuum then Inner_Door = Closed and Result = Pressure_Mismatch
               else Inner_Door = Open and Result = Success);

   procedure Close_Inner_Door
      (Inner_Door : in out Door_State; Result : out Command_Result)
   with
      Global => null,
      Depends => (Inner_Door => null, Result => Inner_Door),
      Post => Inner_Door = Closed and then Result = (if Inner_Door'Old = Closed then Already_Closed else Success);

   procedure Open_Outer_Door 
      (Outer_Door : in out Door_State; Inner_Door : in Door_State; Pressure : in Pressure_State; Result : out Command_Result)
   with
      Global => null,
      Depends => ((Outer_Door, Result) => (Outer_Door, Inner_Door, Pressure)),
      Post => (if Outer_Door'Old = Open then Outer_Door = Open and Result = Already_Open
               elsif Inner_Door = Open then Outer_Door = Closed and Result = Other_Door_Open
               elsif Pressure = Pressurised then Outer_Door = Closed and Result = Pressure_Mismatch
               else Outer_Door = Open and Result = Success);

   procedure Close_Outer_Door
      (Outer_Door : in out Door_State; Result : out Command_Result)
   with
      Global => null,
      Depends => (Outer_Door => null, Result => Outer_Door),
      Post => Outer_Door = Closed and then Result = (if Outer_Door'Old = Closed then Already_Closed else Success);

   procedure Pressurise
      (Pressure : in out Pressure_State; Inner_Door : in Door_State; Outer_Door : in Door_State; Result : out Command_Result)
   with
      Global => null,
      Depends => ((Pressure, Result) => (Pressure, Inner_Door, Outer_Door)),
      Post => (if Inner_Door = Open or Outer_Door = Open then Pressure = Pressure'Old and Result = Doors_Open
               elsif Pressure'Old = Pressurised then Pressure = Pressurised and Result = Already_Pressurised
               else Pressure = Pressurised and Result = Success);

   procedure Depressurise
      (Pressure : in out Pressure_State; Inner_Door : in Door_State; Outer_Door : in Door_State; Result : out Command_Result)
   with
      Global => null,
      Depends => ((Pressure, Result) => (Pressure, Inner_Door, Outer_Door)),
      Post => (if Inner_Door = Open or Outer_Door = Open then Pressure = Pressure'Old and Result = Doors_Open
               elsif Pressure'Old = Vacuum then Pressure = Vacuum and Result = Already_Depressurised
               else Pressure = Vacuum and Result = Success);

end Airlock_Controller;