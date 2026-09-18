pragma Ada_2022;
with Ada.Assertions; use Ada.Assertions;
with Ada.Text_IO; use Ada.Text_IO;
with Ada.Strings.Unbounded;
with Unbounded_Demo; use Unbounded_Demo;
procedure Tests is
   use type Ada.Strings.Unbounded.Unbounded_String;
   G : constant U.Unbounded_String := Build_Greeting ("Ada");
begin
   Assert (U.To_String (G) = "Hi, Ada!");
   Assert (Middle_Slice (U.To_Unbounded_String ("abcd")) = "bc");
   Put_Line ("PASS Unbounded Append / Slice");
   Put_Line ("All Strings.Unbounded topic tests passed.");
end Tests;
