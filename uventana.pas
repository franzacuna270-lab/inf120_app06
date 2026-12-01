unit uventana;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Menus, StdCtrls,UArchivo;

type

  { TForm1 }

  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    Memo1: TMemo;
    MenuItem1: TMenuItem;
    MenuItem10: TMenuItem;
    MenuItem11: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    MenuItem8: TMenuItem;
    MenuItem9: TMenuItem;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject); { Nuevo }
    procedure MenuItem3Click(Sender: TObject); { Abrir }
    procedure MenuItem4Click(Sender: TObject); { Guardar }
    procedure MenuItem5Click(Sender: TObject); { Guardar Como }
    procedure MenuItem7Click(Sender: TObject); { Contar Palabras }
    procedure MenuItem8Click(Sender: TObject); { Contar Párrafos }
    procedure MenuItem9Click(Sender: TObject); { Buscar }
    procedure MenuItem10Click(Sender: TObject);{ Reemplazar }
    procedure MenuItem11Click(Sender: TObject);{ Mezclar }
  private
    ObjTexto: TTexto;
    RutaActual: String;
    procedure Sincronizar;
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
   ObjTexto := TTexto.Create;
   RutaActual := '';
   Memo1.Clear;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
   ObjTexto.Free;
end;

procedure TForm1.MenuItem2Click(Sender: TObject);
begin
   Memo1.Clear;
  ObjTexto.SetTexto('');
  RutaActual := '';
end;

procedure TForm1.MenuItem3Click(Sender: TObject);
begin
   if OpenDialog1.Execute then
  begin
    RutaActual := OpenDialog1.FileName;
    ObjTexto.CargarDesdeArchivo(RutaActual);
    Memo1.Text := ObjTexto.GetTexto;
  end;
end;

procedure TForm1.MenuItem4Click(Sender: TObject);
begin
  Sincronizar;
  if RutaActual = '' then
    MenuItem5Click(Sender)
  else
    ObjTexto.GuardarEnArchivo(RutaActual);
end;

procedure TForm1.MenuItem5Click(Sender: TObject);
begin
   Sincronizar;
  if SaveDialog1.Execute then
  begin
    RutaActual := SaveDialog1.FileName;
    ObjTexto.GuardarEnArchivo(RutaActual);
  end;
end;

procedure TForm1.MenuItem7Click(Sender: TObject);
 var
  Total: Integer;
begin
   Sincronizar;
  Total := ObjTexto.ContarPalabras;
  ShowMessage('Total de palabras: ' + IntToStr(Total));
end;

procedure TForm1.MenuItem8Click(Sender: TObject);
 var
   Total: Integer;
begin
   Sincronizar;
  Total := ObjTexto.ContarParrafos;
  ShowMessage('Total de párrafos: ' + IntToStr(Total));
end;

procedure TForm1.MenuItem9Click(Sender: TObject);
 var
  Palabra: String;
  Cant: Integer;
begin
   Sincronizar;
  Palabra := '';
  if InputQuery('Buscar Palabra', 'Ingrese la palabra que desea buscar:', Palabra) then
  begin
    Cant := ObjTexto.BuscarPalabra(Palabra);
    ShowMessage('La palabra "' + Palabra + '" aparece ' + IntToStr(Cant) + ' veces.');
  end;
end;

procedure TForm1.MenuItem10Click(Sender: TObject);
 var
   PalabraVieja, PalabraNueva: String;
begin
   Sincronizar;
  PalabraVieja := '';
  PalabraNueva := '';
  if InputQuery('Reemplazar', 'Palabra a buscar:', PalabraVieja) then
  begin
    if InputQuery('Reemplazar', 'Nuevo texto de reemplazo:', PalabraNueva) then
    begin
      ObjTexto.ReemplazarPalabra(PalabraVieja, PalabraNueva);
      Memo1.Text := ObjTexto.GetTexto;
      ShowMessage('Reemplazo realizado con éxito.');
    end;
  end;
end;

procedure TForm1.MenuItem11Click(Sender: TObject);
 var
  R1, R2: String;
begin
   if OpenDialog1.Execute then
  begin
    R1 := OpenDialog1.FileName;
    if OpenDialog1.Execute then
    begin
      R2 := OpenDialog1.FileName;
      if SaveDialog1.Execute then
      begin
        ObjTexto.MezclarArchivos(R1, R2, SaveDialog1.FileName);
        Memo1.Text := ObjTexto.GetTexto;
        ShowMessage('Archivos mezclados correctamente.');
      end;
    end;
  end;
end;

procedure TForm1.Sincronizar;
begin
   ObjTexto.SetTexto(Memo1.Text);
end;

end.

