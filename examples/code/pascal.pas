// comment
{ block comment }
(* old block comment *)
program Example;

{$mode objfpc}{$H+}

uses
  SysUtils, Classes;

const
  MAX_COUNT = 10;
  GREETING = 'It''s a string';

type
  TColor = (Red, Green, Blue);
  TPoint = record
    X, Y: Real;
  end;

  TAnimal = class
  private
    FName: string;
    FAge: Integer;
  public
    constructor Create(const AName: string; AAge: Integer);
    function Speak: string;
    property Name: string read FName write FName;
  end;

constructor TAnimal.Create(const AName: string; AAge: Integer);
begin
  FName := AName;
  FAge := AAge;
end;

function TAnimal.Speak: string;
begin
  Result := FName + ' says hello';
end;

function Square(Value: Integer): Integer;
begin
  Square := Value * Value;
end;

var
  animal: TAnimal;
  index, total: Integer;
  letter: Char;
  numbers: array[1..MAX_COUNT] of Integer;
begin
  animal := TAnimal.Create('Rex', 3);
  letter := #65;
  total := 0;
  for index := 1 to MAX_COUNT do
  begin
    numbers[index] := Square(index);
    if (index mod 2 = 0) and not (index = 4) then
      Inc(total, numbers[index])
    else
      Writeln(animal.Speak, ' ', 3.14:0:2, ' ', $FF);
  end;
  while total > 0 do Dec(total, 50);
  repeat Dec(total) until total <= 0;
  case total of
    0: Writeln('zero');
    1..9: Writeln('small');
  else Writeln(GREETING);
  end;
  try
    raise Exception.Create('bad');
  except
    on E: Exception do Writeln(E.Message);
  end;
  animal.Free;
end.
