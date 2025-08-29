-- comment
with Ada.Text_IO; use Ada.Text_IO;
with Ada.Containers.Vectors;

procedure Example is
   MAX_SIZE : constant Integer := 10;

   type Color is (Red, Green, Blue);
   type Point is record
      X, Y : Float := 0.0;
   end record;

   package Int_Vectors is new Ada.Containers.Vectors (Natural, Integer);

   function Square (Value : Integer) return Integer is
   begin
      return Value * Value;
   end Square;

   task type Worker is
      entry Start (Id : in Integer);
   end Worker;

   task body Worker is
   begin
      accept Start (Id : in Integer) do
         Put_Line ("Worker" & Integer'Image (Id));
      end Start;
   end Worker;

   counter : Integer := 0;
   text    : String  := "Hello" & ASCII.LF;
   letter  : Character := 'A';
begin
   for I in 1 .. MAX_SIZE loop
      if I mod 2 = 0 and then I /= 4 then
         counter := counter + Square (I);
      elsif I = 5 then
         null;
      end if;
   end loop;

   while counter > 0 loop
      counter := counter - 50;
   end loop;

   Put_Line (text & Integer'Image (counter));
exception
   when Constraint_Error => Put_Line ("Error");
end Example;
