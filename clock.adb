-- ***************************************************************************
--                       Analog ASCII Clock
--
--           Copyright (C) 2026 By Ulrik Hørlyk Hjort
--
-- Permission is hereby granted, free of charge, to any person obtaining
-- a copy of this software and associated documentation files (the
-- "Software"), to deal in the Software without restriction, including
-- without limitation the rights to use, copy, modify, merge, publish,
-- distribute, sublicense, and/or sell copies of the Software, and to
-- permit persons to whom the Software is furnished to do so, subject to
-- the following conditions:
--
-- The above copyright notice and this permission notice shall be
-- included in all copies or substantial portions of the Software.
--
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
-- EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
-- MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
-- NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE
-- LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
-- OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
-- WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
-- ***************************************************************************

with Ada.Calendar;
with Ada.Calendar.Formatting;
with Ada.Calendar.Time_Zones;
with Ada.Text_IO;
with Ada.Numerics.Elementary_Functions;

procedure Clock is
   use Ada.Calendar;
   use Ada.Calendar.Formatting;
   use Ada.Calendar.Time_Zones;
   use Ada.Text_IO;
   use Ada.Numerics.Elementary_Functions;

   type Screen_Array is array (1 .. 25, 1 .. 51) of Character;
   
   Screen : Screen_Array;
   Center_X : constant := 26;
   Center_Y : constant := 13;
   Radius : constant := 10;
   
   procedure Clear_Screen is
   begin
      Put (ASCII.ESC & "[2J" & ASCII.ESC & "[H");
   end Clear_Screen;
   
   procedure Init_Screen is
   begin
      for Y in Screen'Range (1) loop
         for X in Screen'Range (2) loop
            Screen (Y, X) := ' ';
         end loop;
      end loop;
   end Init_Screen;
   
   procedure Draw_Clock_Face is
      Angle : Float;
      X, Y : Integer;
   begin
      -- Draw clock circle
      for I in 0 .. 59 loop
         Angle := Float (I) * 3.14159 * 2.0 / 60.0 - 3.14159 / 2.0;
         X := Center_X + Integer (Float (Radius) * Cos (Angle));
         Y := Center_Y + Integer (Float (Radius) * Sin (Angle));
         if Y in Screen'Range (1) and X in Screen'Range (2) then
            if I mod 5 = 0 then
               Screen (Y, X) := 'o';  -- Hour markers
            else
               Screen (Y, X) := '.';
            end if;
         end if;
      end loop;
      
      -- Draw center
      Screen (Center_Y, Center_X) := '+';
   end Draw_Clock_Face;
   
   procedure Draw_Hand (Angle : Float; Length : Integer; Symbol : Character) is
      X, Y : Integer;
   begin
      for I in 1 .. Length loop
         X := Center_X + Integer (Float (I) * Cos (Angle));
         Y := Center_Y + Integer (Float (I) * Sin (Angle));
         if Y in Screen'Range (1) and X in Screen'Range (2) then
            Screen (Y, X) := Symbol;
         end if;
      end loop;
   end Draw_Hand;
   
   procedure Display_Screen is
   begin
      for Y in Screen'Range (1) loop
         for X in Screen'Range (2) loop
            Put (Screen (Y, X));
         end loop;
         New_Line;
      end loop;
   end Display_Screen;
   
   Now       : Time;
   Year      : Year_Number;
   Month     : Month_Number;
   Day       : Day_Number;
   Hour      : Hour_Number;
   Minute    : Minute_Number;
   Second    : Second_Number;
   Sub_Second : Second_Duration;
   TZ_Offset : Time_Offset;
   Hour_Angle, Minute_Angle, Second_Angle : Float;
   
begin
   loop
      Now := Clock;
      TZ_Offset := UTC_Time_Offset (Now);
      Split (Now, Year, Month, Day, Hour, Minute, Second, Sub_Second, TZ_Offset);
      
      Hour := Hour mod 12;
      -- Calculate angles (0 is at top, goes clockwise)
      Hour_Angle := (Float (Hour) + Float (Minute) / 60.0) * 3.14159 * 2.0 / 12.0 - 3.14159 / 2.0;
      Minute_Angle := Float (Minute) * 3.14159 * 2.0 / 60.0 - 3.14159 / 2.0;
      Second_Angle := Float (Second) * 3.14159 * 2.0 / 60.0 - 3.14159 / 2.0;
      
      Init_Screen;
      Draw_Clock_Face;
      Draw_Hand (Hour_Angle, 5, 'H');
      Draw_Hand (Minute_Angle, 7, 'M');
      Draw_Hand (Second_Angle, 9, 'S');
      
      Clear_Screen;
      Display_Screen;
      
      delay 1.0;
   end loop;
end Clock;
