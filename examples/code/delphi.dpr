// comment
{ block comment }
(* old block comment *)
program Example;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

const
  MAX_COUNT = 10;

type
  TColor = (Red, Green, Blue);

  IGreeter = interface
    function Greet(const Name: string): string;
  end;

  TAnimal = class(TInterfacedObject, IGreeter)
  private
    FName: string;
    FAge: Integer;
  public
    constructor Create(const AName: string; AAge: Integer = 0);
    destructor Destroy; override;
    function Greet(const Name: string): string;
    property Age: Integer read FAge write FAge;
  end;

constructor TAnimal.Create(const AName: string; AAge: Integer);
begin
  inherited Create;
  FName := AName;
  FAge := AAge;
end;

destructor TAnimal.Destroy;
begin
  inherited;
end;

function TAnimal.Greet(const Name: string): string;
begin
  Result := Format('Hello, %s! I am %s', [Name, FName]);
end;

var
  animal: TAnimal;
  index: Integer;
  letter: Char;
begin
  animal := TAnimal.Create('Rex', 3);
  letter := #65;
  try
    for index := 1 to MAX_COUNT do
      if (index mod 2 = 0) and not (index = 4) then
        WriteLn(animal.Greet('World'), ' ', 3.14, ' ', $FF);
  except
    on E: Exception do WriteLn(E.Message);
  end;
  animal.Free;
end.
