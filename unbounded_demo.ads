--  Ada 2022 topic: Ada.Strings.Unbounded (Append / Slice / Overwrite).
pragma Ada_2022;
with Ada.Strings.Unbounded;
package Unbounded_Demo is
   package U renames Ada.Strings.Unbounded;
   function Build_Greeting (Name : String) return U.Unbounded_String;
   function Middle_Slice (S : U.Unbounded_String) return String;
end Unbounded_Demo;
