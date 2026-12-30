unit UnidadeStrataDialogos;

{ Dialogos de aviso e confirmacao padrao do aplicativo (MessageBox nativo:
  botoes no idioma do Windows). }

interface

uses
  Winapi.Windows, Vcl.Forms;

function JanelaDosDialogos: HWND;
procedure Avisar(const Texto: string; Icone: UINT);
function Confirmar(const Texto: string): Boolean;

implementation

function JanelaDosDialogos: HWND;
begin
  if Application.MainForm <> nil then
    Result := Application.MainForm.Handle
  else
    Result := 0;
end;

procedure Avisar(const Texto: string; Icone: UINT);
begin
  MessageBox(JanelaDosDialogos, PChar(Texto), PChar(Application.Title),
    MB_OK or Icone or MB_SETFOREGROUND);
end;

function Confirmar(const Texto: string): Boolean;
begin
  Result := MessageBox(JanelaDosDialogos, PChar(Texto),
    PChar(Application.Title),
    MB_YESNO or MB_ICONQUESTION or MB_DEFBUTTON2 or MB_SETFOREGROUND) = IDYES;
end;

end.
