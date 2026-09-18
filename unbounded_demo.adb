pragma Ada_2022;
package body Unbounded_Demo is
   function Build_Greeting (Name : String) return U.Unbounded_String is
      use U;
      S : Unbounded_String := To_Unbounded_String ("Hi, ");
   begin
      Append (S, Name);
      Append (S, "!");
      return S;
   end Build_Greeting;
   function Middle_Slice (S : U.Unbounded_String) return String is
      use U;
      L : constant Natural := Length (S);
   begin
      if L < 2 then
         return To_String (S);
      end if;
      return Slice (S, 2, L - 1);
   end Middle_Slice;
end Unbounded_Demo;
