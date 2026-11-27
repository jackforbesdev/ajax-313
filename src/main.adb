with Ada.Text_IO;
with Airlock_Controller;

procedure Main with SPARK_Mode is
   use Ada.Text_IO;
   use Airlock_Controller;

subtype Menu_Command is Character range '1' .. '6';
   State : Airlock_State;
   Command : Character;
   Result : Command_Result;
begin
    Put_Line ("Ajax-313 Airlock Controller");

    loop
        New_Line;
        Put_Line ("Inner Door: " & (if State.Inner_Door = Open then "Open" else "Closed"));
        Put_Line ("Outer Door: " & (if State.Outer_Door = Open then "Open" else "Closed"));
        Put_Line ("Pressure: " & (if State.Pressure = Pressurised then "Pressurised" else "Vacuum"));
        New_Line;

        Put_Line ("Enter a command (0-6):");
        Put_Line ("1: Open Inner Door");
        Put_Line ("2: Close Inner Door");
        Put_Line ("3: Open Outer Door");
        Put_Line ("4: Close Outer Door");
        Put_Line ("5: Pressurise Airlock");
        Put_Line ("6: Depressurise Airlock");
        Put_Line ("0: Exit");
        Put ("Command: ");
        begin
            Get (Command);
            Skip_Line;
        exception
            when Ada.Text_IO.End_Error =>
                exit;
        end;

        exit when Command = '0';

        exit when Command = '0';
        
        if Command in Menu_Command then
            case Menu_Command (Command) is
                when '1' =>
                    Open_Inner_Door (State.Inner_Door, State.Outer_Door, State.Pressure, Result);
                when '2' =>
                    Close_Inner_Door (State.Inner_Door, Result);
                when '3' =>
                    Open_Outer_Door (State.Outer_Door, State.Inner_Door, State.Pressure, Result);
                when '4' =>
                    Close_Outer_Door (State.Outer_Door, Result);
                when '5' =>
                    Pressurise (State.Pressure, State.Inner_Door, State.Outer_Door, Result);
                when '6' =>
                    Depressurise (State.Pressure, State.Inner_Door, State.Outer_Door, Result);
            end case;

            Put ("Command Result: ");
            Put_Line (Command_Result'Image(Result));
        else
            Put_Line ("Invalid command. Please enter a number between 0 and 6.");
        end if;
    end loop;
end Main;