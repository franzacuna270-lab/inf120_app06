unit UArchivo;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Menus, StdCtrls, UArchivo;
Type

   { TTexto }
  { Clase Texto para gestionar operaciones de cadenas y archivos }
   TTexto = class
     private
       FLineas: TStringList;
       FRutaArchivo: String;
     public
      constructor Create;
      destructor Destroy; override;

    // Métodos de archivo y contenido
      procedure CargarDesdeArchivo(Ruta: String);
      procedure GuardarEnArchivo(Ruta: String);
      procedure SetTexto(Contenido: String);
      function GetTexto: String;

    // Operaciones requeridas (T6E2)[cite: 1]
      function ContarPalabras: Integer;
      function ContarParrafos: Integer;
      function BuscarPalabra(Palabra: String): Integer;
      procedure ReemplazarPalabra(PalabraVieja, PalabraNueva: String);
      procedure MezclarArchivos(Ruta1, Ruta2, RutaDestino: String);   //CTRL+SHIFT+C
   end;

implementation

{ TTexto }

constructor TTexto.Create;
begin
  inherited Create;
  FLineas := TStringList.Create;
  FRutaArchivo := '';
end;

destructor TTexto.Destroy;
begin
  FLineas.Free;
  inherited Destroy;
end;

procedure TTexto.CargarDesdeArchivo(Ruta: String);
begin
   if FileExists(Ruta) then
  begin
    FRutaArchivo := Ruta;
    FLineas.LoadFromFile(Ruta);
  end;
end;

procedure TTexto.GuardarEnArchivo(Ruta: String);
begin
  FRutaArchivo := Ruta;
  FLineas.SaveToFile(Ruta);
end;

procedure TTexto.SetTexto(Contenido: String);
begin
   FLineas.Text := Contenido;
end;

function TTexto.GetTexto: String;
begin
   Result := FLineas.Text;
end;

function TTexto.ContarPalabras: Integer;
var
  i, Cont: Integer;
  TextoCompleto: String;
  EnPalabra: Boolean;
begin
   TextoCompleto := FLineas.Text;
  Cont := 0;
  EnPalabra := False;

  for i := 1 to Length(TextoCompleto) do
  begin
    if TextoCompleto[i] in [' ', #13, #10, #9] then
      EnPalabra := False
    else
    begin
      if not EnPalabra then
      begin
        Inc(Cont);
        EnPalabra := True;
      end;
    end;
  end;
  Result := Cont;
end;

function TTexto.ContarParrafos: Integer;
 var
  i, Cont: Integer;
begin
   Cont := 0;
  for i := 0 to FLineas.Count - 1 do
  begin
    if Trim(FLineas[i]) <> '' then
      Inc(Cont);
  end;
  Result := Cont;
end;

function TTexto.BuscarPalabra(Palabra: String): Integer;
var
  TextoMinus, PalabraMinus: String;
  PosActual, Cont: Integer;
begin
  Cont := 0;
  if Trim(Palabra) = '' then
  begin
    Result := 0;
    Exit;
  end;

  TextoMinus := LowerCase(FLineas.Text);
  PalabraMinus := LowerCase(Trim(Palabra));
  PosActual := Pos(PalabraMinus, TextoMinus);

  while PosActual > 0 do
  begin
    Inc(Cont);
    Delete(TextoMinus, 1, PosActual + Length(PalabraMinus) - 1);
    PosActual := Pos(PalabraMinus, TextoMinus);
  end;

  Result := Cont;
end;

procedure TTexto.ReemplazarPalabra(PalabraVieja, PalabraNueva: String);
begin
   begin
  if Trim(PalabraVieja) <> '' then
  begin
    FLineas.Text := StringReplace(FLineas.Text, PalabraVieja, PalabraNueva, [rfReplaceAll, rfIgnoreCase]);
  end;
end;

procedure TTexto.MezclarArchivos(Ruta1, Ruta2, RutaDestino: String);
var
  Archivo1, Archivo2: TStringList;
begin
   Archivo1 := TStringList.Create;
  Archivo2 := TStringList.Create;
  try
    Archivo1.LoadFromFile(Ruta1);
    Archivo2.LoadFromFile(Ruta2);

    FLineas.Clear;
    FLineas.AddStrings(Archivo1);
    FLineas.AddStrings(Archivo2);

    FLineas.SaveToFile(RutaDestino);
    FRutaArchivo := RutaDestino;
  finally
    Archivo1.Free;
    Archivo2.Free;
  end;
end;

end.

