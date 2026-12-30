unit UnidadeStrataControl;

interface

uses
  Winapi.Windows, Winapi.Messages, Winapi.UxTheme,
  Winapi.ShellAPI,
  System.SysUtils, System.Classes, System.IOUtils, System.JSON,
  System.IniFiles, System.Generics.Collections, System.StrUtils,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls,
  UnidadeStrataTipos, UnidadeStrataPaleta, UnidadeStrataCaminhos,
  UnidadeStrataProcessos, UnidadeStrataHttp, UnidadeStrataDialogos;

type
  TfFormularioStrataControl = class(TForm)
    lblTituloApp: TLabel;
    lblSubtitulo: TLabel;
    pnStrata: TPanel;
    pnAccStrata: TPanel;
    lblTituloStrata: TLabel;
    lblModeloTituloStrata: TLabel;
    lblContextoTituloStrata: TLabel;
    cbModeloStrata: TComboBox;
    cbContextoStrata: TComboBox;
    pnPoly: TPanel;
    pnAccPoly: TPanel;
    lblTituloPoly: TLabel;
    lblModeloTituloPoly: TLabel;
    lblContextoTituloPoly: TLabel;
    cbModeloPoly: TComboBox;
    cbContextoPoly: TComboBox;
    pnAcoes: TPanel;
    lblStatusStrata: TLabel;
    lblStatusPoly: TLabel;
    btnIniciar: TPanel;
    btnDesligar: TPanel;
    btnAbrirApi: TPanel;
    btnCopiarLog: TPanel;
    btnPastaLogs: TPanel;
    pbAtividade: TProgressBar;
    lblRegistro: TLabel;
    btnLimparLog: TPanel;
    memoLog: TMemo;
    pnRodape: TPanel;
    lblRodapeEsq: TLabel;
    lblRodapeDir: TLabel;
    tmUi: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIniciarClick(Sender: TObject);
    procedure btnDesligarClick(Sender: TObject);
    procedure btnAbrirApiClick(Sender: TObject);
    procedure btnCopiarLogClick(Sender: TObject);
    procedure btnPastaLogsClick(Sender: TObject);
    procedure btnLimparLogClick(Sender: TObject);
    procedure rgServidorClick(Sender: TObject);
    procedure cbModeloChange(Sender: TObject);
    procedure cbContextoChange(Sender: TObject);
    procedure tmUiTimer(Sender: TObject);
  private
    FPorta: array[TStrataAlvo] of Integer;
    FURL: array[TStrataAlvo] of string;
    FEstado: array[TStrataAlvo] of TEstadoServidor;
    FModelo: array[TStrataAlvo] of string;
    FSubiuEm: array[TStrataAlvo] of UInt64;
    FUltimaVerifHorario: array[TStrataAlvo] of TDateTime;
    FCheckThread: TCheckThread;
    FCheckGeracao: Integer;
    FUltimaVerificacao: UInt64;
    FCliThread: TCliThread;
    FIniciarAposParar: TStrataAlvo;
    FTemIniciarAposParar: Boolean;
    FIniciarPolyAposPerfil: Boolean;
    FPolySelecionado: Boolean;
    FStrataPresets: TStringList;
    FStrataDisplays: TStringList;
    FPolyProfiles: TStringList;
    FPolyDisplays: TStringList;
    FPolyConfigs: TStringList;
    FPolyContexts: TStringList;
    FStrataContexts: TStringList;
    FContextoCodigos: TStringList;
    FContextoStrata: string;
    FContextoPoly: string;
    FPresetSel: string;
    FProfileSel: string;
    FPerfilEmExecucao: string;
    FListThread: TCliThread;
    function AlvoSelecionado: TStrataAlvo;
    procedure AtualizarOpcoes;
    procedure AtualizarModelosCombo;
    procedure CarregarPerfisPoly;
    procedure ProcessarListaPresets(const Texto: string);
    function PresetStrataSelecionado: string;
    function PerfilPolySelecionado: string;
    function ContextoStrataTokens: string;
    function ContextoPolyTokens: string;
    procedure SelecionarContextoTokens(Combo: TComboBox; const Tokens: string);
    function ConfigFonteDoPerfil(const PerfilId: string): string;
    function ValorMaxContexto(const Texto: string): string;
    function SubstituirMaxContexto(const Texto, Tokens: string): string;
    procedure AplicarContextoPoly;
    procedure Log(const S: string);
    procedure RolarLog;
    procedure AnexarSaida(const Texto: string);
    procedure IniciarVerificacao;
    procedure AplicarResultadoHttp(AStrataOk, APolyOk: Boolean;
      const AStrataModelo, APolyModelo: string);
    procedure AtualizarLabel(ALabel: TLabel; Alvo: TStrataAlvo);
    procedure AtualizarInterface;
    function ValidarCaminhos(Alvo: TStrataAlvo; var Erro: string): Boolean;
    procedure ExecutarCli(Alvo: TStrataAlvo; Acao: TAcaoCli);
    procedure IniciarServidor(Alvo: TStrataAlvo);
    procedure ConcluirCli;
    procedure ReportarFalha(const Descricao: string; Alvo: TStrataAlvo;
      Acao: TAcaoCli; AExitCode: DWORD; ATimedOut: Boolean);
  end;

var
  FormularioStrataControl: TfFormularioStrataControl;

implementation

{$R *.dfm}

{ ---------------------------------------------------------------------------
  Formulario
  --------------------------------------------------------------------------- }

procedure TfFormularioStrataControl.FormCreate(Sender: TObject);
var
  Alvo: TStrataAlvo;
  Ini: TIniFile;
  IniLeft, IniTop: Integer;
begin
  EnableImmersiveDarkMode(True);
  Color := COR_FUNDO;
  Font.Name := 'Segoe UI';
  Font.Color := COR_TEXTO;
  lblTituloApp.Font.Color := COR_TEXTO;
  lblTituloApp.Font.Height := -32;
  lblSubtitulo.Font.Color := COR_TEXTO_MUDO;
  lblModeloTituloStrata.Font.Color := COR_TEXTO_MUDO;
  lblModeloTituloPoly.Font.Color := COR_TEXTO_MUDO;
  lblContextoTituloStrata.Font.Color := COR_TEXTO_MUDO;
  lblContextoTituloPoly.Font.Color := COR_TEXTO_MUDO;
  lblRegistro.Font.Color := COR_TEXTO_MUDO;
  lblRodapeEsq.Font.Color := COR_TEXTO;
  lblRodapeDir.Font.Color := COR_TEXTO_MUDO;

  { Superficies e campos no tema escuro. }
  memoLog.Color := COR_CAMPO;
  memoLog.Font.Name := 'Consolas';
  memoLog.Font.Size := 13;
  memoLog.Font.Color := COR_TEXTO;
  memoLog.BorderStyle := bsSingle;
  pnStrata.Color := COR_CARTAO;
  pnPoly.Color := COR_CARTAO;
  pnAcoes.Color := COR_FUNDO;
  pnRodape.Color := COR_CARTAO;
  pnAccStrata.Color := COR_STRATA;
  pnAccPoly.Color := COR_POLY;
  pnStrata.ParentBackground := False;
  pnPoly.ParentBackground := False;
  pnAccStrata.ParentBackground := False;
  pnAccPoly.ParentBackground := False;
  pnRodape.ParentBackground := False;
  lblTituloStrata.Font.Color := COR_TEXTO;
  lblTituloPoly.Font.Color := COR_TEXTO;
  lblStatusStrata.Font.Color := COR_TEXTO_MUDO;
  lblStatusPoly.Font.Color := COR_TEXTO_MUDO;

  { Controles VCL nativos com cores consistentes. }
  cbModeloStrata.Color := COR_BOTAO;
  cbModeloPoly.Color := COR_BOTAO;
  cbContextoStrata.Color := COR_BOTAO;
  cbContextoPoly.Color := COR_BOTAO;
  cbModeloStrata.Font.Color := COR_TEXTO;
  cbModeloPoly.Font.Color := COR_TEXTO;
  cbContextoStrata.Font.Color := COR_TEXTO;
  cbContextoPoly.Font.Color := COR_TEXTO;

  { Remove os elementos visuais do tema do Windows nos ComboBox.
    HandleNeeded garante que o tema escuro seja aplicado ao HWND real. }
  cbModeloStrata.StyleElements := [];
  cbModeloPoly.StyleElements := [];
  cbContextoStrata.StyleElements := [];
  cbContextoPoly.StyleElements := [];
  cbModeloStrata.HandleNeeded;
  cbModeloPoly.HandleNeeded;
  cbContextoStrata.HandleNeeded;
  cbContextoPoly.HandleNeeded;
  SetWindowTheme(cbModeloStrata.Handle, 'DarkMode_Explorer', nil);
  SetWindowTheme(cbModeloPoly.Handle, 'DarkMode_Explorer', nil);
  SetWindowTheme(cbContextoStrata.Handle, 'DarkMode_Explorer', nil);
  SetWindowTheme(cbContextoPoly.Handle, 'DarkMode_Explorer', nil);
  { SpeedButtons usam pintura VCL, evitando o tema nativo branco do Windows. }
  btnIniciar.Color := COR_ACCENT;
  btnIniciar.ParentBackground := False;
  btnIniciar.StyleElements := [];
  btnIniciar.BevelOuter := bvNone;
  btnIniciar.Cursor := crHandPoint;
  btnIniciar.Font.Color := clWhite;
  btnIniciar.Font.Style := [fsBold];

  btnDesligar.Color := COR_BOTAO;
  btnDesligar.ParentBackground := False;
  btnDesligar.StyleElements := [];
  btnDesligar.BevelOuter := bvNone;
  btnDesligar.Cursor := crHandPoint;
  btnDesligar.Font.Color := COR_TEXTO;
  btnDesligar.Font.Style := [fsBold];

  btnAbrirApi.Color := COR_BOTAO;
  btnAbrirApi.ParentBackground := False;
  btnAbrirApi.StyleElements := [];
  btnAbrirApi.BevelOuter := bvNone;
  btnAbrirApi.Cursor := crHandPoint;
  btnAbrirApi.Font.Color := COR_TEXTO;
  btnCopiarLog.Color := COR_BOTAO;
  btnCopiarLog.ParentBackground := False;
  btnCopiarLog.StyleElements := [];
  btnCopiarLog.BevelOuter := bvNone;
  btnCopiarLog.Cursor := crHandPoint;
  btnCopiarLog.Font.Color := COR_TEXTO;
  btnPastaLogs.Color := COR_BOTAO;
  btnPastaLogs.ParentBackground := False;
  btnPastaLogs.StyleElements := [];
  btnPastaLogs.BevelOuter := bvNone;
  btnPastaLogs.Cursor := crHandPoint;
  btnPastaLogs.Font.Color := COR_TEXTO;
  btnLimparLog.Color := COR_BOTAO;
  btnLimparLog.ParentBackground := False;
  btnLimparLog.StyleElements := [];
  btnLimparLog.BevelOuter := bvNone;
  btnLimparLog.Cursor := crHandPoint;
  btnLimparLog.Font.Color := COR_TEXTO;

  { Ativa o modo escuro dos controles comuns do Windows 11. }
  if cbModeloStrata.HandleAllocated then
    SetWindowTheme(cbModeloStrata.Handle, 'DarkMode_Explorer', nil);
  if cbModeloPoly.HandleAllocated then
    SetWindowTheme(cbModeloPoly.Handle, 'DarkMode_Explorer', nil);
  if cbContextoStrata.HandleAllocated then
    SetWindowTheme(cbContextoStrata.Handle, 'DarkMode_Explorer', nil);
  if cbContextoPoly.HandleAllocated then
    SetWindowTheme(cbContextoPoly.Handle, 'DarkMode_Explorer', nil);
  pbAtividade.StyleElements := [];
  pbAtividade.HandleNeeded;
  SetWindowTheme(pbAtividade.Handle, 'DarkMode_Explorer', nil);
  pbAtividade.Style := pbstNormal;
  pbAtividade.Position := 0;

  FPorta[saStrata] := LerPortaJson(CaminhoConfigStrata, PORTA_PADRAO_STRATA);
  FPorta[saPolyStrata] := LerPortaJson(CaminhoConfigPoly, PORTA_PADRAO_POLY);
  for Alvo := Low(TStrataAlvo) to High(TStrataAlvo) do
  begin
    FURL[Alvo] := 'http://127.0.0.1:' + IntToStr(FPorta[Alvo]) + '/v1/models';
    FEstado[Alvo] := esParado;
    FModelo[Alvo] := '';
    FSubiuEm[Alvo] := 0;
    FUltimaVerifHorario[Alvo] := 0;
  end;

  FPolySelecionado := False;
  Ini := TIniFile.Create(CaminhoIni);
  try
    FPolySelecionado := Ini.ReadBool('Servidor', 'Poly', False);
    FPresetSel := Ini.ReadString('Modelos', 'StrataPreset', STRATA_PRESET);
    FProfileSel := Ini.ReadString('Modelos', 'PolyProfile', POLY_PROFILE);
    FContextoStrata := Ini.ReadString('Modelos', 'ContextoStrata', '196608');
    FContextoPoly := Ini.ReadString('Modelos', 'ContextoPoly', '262144');
    IniLeft := Ini.ReadInteger('Janela', 'Left', -1);
    IniTop := Ini.ReadInteger('Janela', 'Top', -1);
  finally
    Ini.Free;
  end;
  if (IniLeft >= 0) and (IniTop >= 0) then
  begin
    Left := IniLeft;
    Top := IniTop;
  end
  else
  begin
    Left := (Screen.Width - Width) div 2;
    Top := (Screen.Height - Height) div 2;
  end;
  lblTituloStrata.Cursor := crHandPoint;
  lblTituloPoly.Cursor := crHandPoint;
  pnStrata.Cursor := crHandPoint;
  pnPoly.Cursor := crHandPoint;
  FStrataPresets := TStringList.Create;
  FStrataDisplays := TStringList.Create;
  FPolyProfiles := TStringList.Create;
  FPolyDisplays := TStringList.Create;
  FPolyConfigs := TStringList.Create;
  FPolyContexts := TStringList.Create;
  FStrataContexts := TStringList.Create;
  FContextoCodigos := TStringList.Create;
  FStrataPresets.Add(STRATA_PRESET);
  FStrataDisplays.Add(STRATA_PRESET);
  FStrataContexts.Add('196608');
  cbContextoStrata.Items.Add('32K');
  cbContextoPoly.Items.Add('32K');
  FContextoCodigos.Add('32768');
  cbContextoStrata.Items.Add('64K');
  cbContextoPoly.Items.Add('64K');
  FContextoCodigos.Add('65536');
  cbContextoStrata.Items.Add('128K');
  cbContextoPoly.Items.Add('128K');
  FContextoCodigos.Add('131072');
  cbContextoStrata.Items.Add('192K');
  cbContextoPoly.Items.Add('192K');
  FContextoCodigos.Add('196608');
  cbContextoStrata.Items.Add('256K');
  cbContextoPoly.Items.Add('256K');
  FContextoCodigos.Add('262144');
  CarregarPerfisPoly;
  AtualizarOpcoes;
  AtualizarModelosCombo;

  FCheckThread := nil;
  FCheckGeracao := 0;
  FUltimaVerificacao := 0;
  FCliThread := nil;
  FTemIniciarAposParar := False;
  FIniciarPolyAposPerfil := False;

  Log('Pronto. Escolha o servidor e clique em Iniciar ou Desligar.');
  AtualizarInterface;
  IniciarVerificacao;
  tmUi.Enabled := True;
  FListThread := nil;
  if FileExists(CaminhoStrataCmd) then
  begin
    FListThread := TCliThread.Create(CaminhoCmd,
      '/d /s /c ""' + CaminhoStrataCmd + '" launch --list-presets --output json"',
      PastaStrataTerminal,
      TPath.Combine(PastaLogsApp, 'strata-presets.log'), [], 60000,
      saStrata, caListarPresets);
    FListThread.Start;
  end;
end;

function TfFormularioStrataControl.PresetStrataSelecionado: string;
begin
  if FPresetSel <> '' then
    Result := FPresetSel
  else
    Result := STRATA_PRESET;
end;

function TfFormularioStrataControl.PerfilPolySelecionado: string;
begin
  if FProfileSel <> '' then
    Result := FProfileSel
  else
    Result := POLY_PROFILE;
end;

procedure TfFormularioStrataControl.AtualizarModelosCombo;
var
  I, Indice: Integer;
begin
  cbModeloStrata.Items.BeginUpdate;
  try
    cbModeloStrata.Clear;
    for I := 0 to FStrataDisplays.Count - 1 do
      cbModeloStrata.Items.Add(FStrataDisplays[I]);
  finally
    cbModeloStrata.Items.EndUpdate;
  end;
  Indice := FStrataPresets.IndexOf(PresetStrataSelecionado);
  if (Indice < 0) and (cbModeloStrata.Items.Count > 0) then
    Indice := 0;
  cbModeloStrata.ItemIndex := Indice;
  SelecionarContextoTokens(cbContextoStrata, FContextoStrata);

  cbModeloPoly.Items.BeginUpdate;
  try
    cbModeloPoly.Clear;
    for I := 0 to FPolyDisplays.Count - 1 do
      cbModeloPoly.Items.Add(FPolyDisplays[I]);
  finally
    cbModeloPoly.Items.EndUpdate;
  end;
  Indice := FPolyProfiles.IndexOf(PerfilPolySelecionado);
  if (Indice < 0) and (cbModeloPoly.Items.Count > 0) then
    Indice := 0;
  cbModeloPoly.ItemIndex := Indice;
  SelecionarContextoTokens(cbContextoPoly, FContextoPoly);
end;

procedure TfFormularioStrataControl.CarregarPerfisPoly;
var
  Pasta, Arq, Nome, Id, Fonte, Texto, Display, CtxPerfil: string;
  ListaArq: TStringList;
  I, J: Integer;
  Obj, Val: TJSONValue;
  Arr: TJSONArray;
begin
  FPolyProfiles.Clear;
  FPolyDisplays.Clear;
  FPolyConfigs.Clear;
  FPolyContexts.Clear;
  Pasta := TPath.Combine(GetEnvironmentVariable('APPDATA'), 'PolyStrata\profiles');
  ListaArq := TStringList.Create;
  try
    if TDirectory.Exists(Pasta) then
      for Arq in TDirectory.GetFiles(Pasta, '*.json') do
        ListaArq.Add(Arq);
    ListaArq.Sort;
    for I := 0 to ListaArq.Count - 1 do
    begin
      Nome := TPath.GetFileNameWithoutExtension(ListaArq[I]);
      Id := Nome;
      Display := Nome;
      Fonte := '';
      CtxPerfil := '262144';
      try
        Texto := TFile.ReadAllText(ListaArq[I], TEncoding.UTF8);
        Obj := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(Texto), 0);
        if Obj is TJSONObject then
        try
          Val := (Obj as TJSONObject).GetValue('id');
          if Val <> nil then
            Id := Val.Value;
          Val := (Obj as TJSONObject).GetValue('source_config');
          if Val <> nil then
            Fonte := Val.Value;
        finally
          Obj.Free;
        end;
      except
      end;
      if (Fonte <> '') and FileExists(Fonte) then
      begin
        try
          Texto := TFile.ReadAllText(Fonte, TEncoding.UTF8);
          Obj := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(Texto), 0);
          if Obj is TJSONObject then
          try
            Val := (Obj as TJSONObject).GetValue('display_name');
            if (Val <> nil) and (Val.Value <> '') then
              Display := Val.Value
            else
            begin
              Val := (Obj as TJSONObject).GetValue('model_name');
              if (Val <> nil) and (Val.Value <> '') then
                Display := Val.Value;
            end;
            Val := (Obj as TJSONObject).GetValue('args');
            if Val is TJSONArray then
            begin
              Arr := Val as TJSONArray;
              for J := 0 to Arr.Count - 2 do
                if Arr.Items[J].Value = '--max-context' then
                  CtxPerfil := Arr.Items[J + 1].Value;
            end;
          finally
            Obj.Free;
          end;
        except
        end;
      end;
      if FPolyProfiles.IndexOf(Id) < 0 then
      begin
        FPolyProfiles.Add(Id);
        FPolyDisplays.Add(Display);
        FPolyConfigs.Add(Fonte);
        FPolyContexts.Add(CtxPerfil);
      end;
    end;
  finally
    ListaArq.Free;
  end;
  if FPolyProfiles.IndexOf(POLY_PROFILE) < 0 then
  begin
    FPolyProfiles.Insert(0, POLY_PROFILE);
    FPolyDisplays.Insert(0, POLY_PROFILE);
    FPolyConfigs.Insert(0, CaminhoConfigPoly);
    FPolyContexts.Insert(0, '262144');
  end;
end;

procedure TfFormularioStrataControl.ProcessarListaPresets(const Texto: string);
var
  Obj, Val, Item: TJSONValue;
  Presets: TJSONArray;
  Novos, NovosDisp, NovosCtx: TStringList;
  I, Porta: Integer;
  NomeP, Familia, ModeloP, Detalhe, Display, CtxP: string;
begin
  Novos := TStringList.Create;
  NovosDisp := TStringList.Create;
  NovosCtx := TStringList.Create;
  try
    try
      Obj := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(Texto), 0);
      if Obj is TJSONObject then
      try
        Val := (Obj as TJSONObject).GetValue('presets');
        if Val is TJSONArray then
        begin
          Presets := Val as TJSONArray;
          for I := 0 to Presets.Count - 1 do
          begin
            Item := Presets.Items[I];
            if not (Item is TJSONObject) then
              Continue;
            NomeP := '';
            Familia := '';
            ModeloP := '';
            CtxP := '0';
            Porta := 0;
            Val := (Item as TJSONObject).GetValue('name');
            if Val <> nil then
              NomeP := Val.Value;
            Val := (Item as TJSONObject).GetValue('family');
            if Val <> nil then
              Familia := Val.Value;
            Val := (Item as TJSONObject).GetValue('model');
            if Val <> nil then
              ModeloP := Val.Value;
            Val := (Item as TJSONObject).GetValue('port');
            if Val is TJSONNumber then
              Porta := StrToIntDef(Val.Value, 0);
            Val := (Item as TJSONObject).GetValue('context');
            if Val is TJSONNumber then
              CtxP := Val.Value;
            if NomeP = '' then
              Continue;
            Display := NomeP;
            Detalhe := Trim(Familia + ' ' + ModeloP);
            if Detalhe <> '' then
              Display := Display + ' (' + Detalhe + ')';
            if (Porta > 0) and (Porta <> PORTA_PADRAO_STRATA) then
              Display := Display + ' (porta ' + IntToStr(Porta) + ')';
            if Novos.IndexOf(NomeP) < 0 then
            begin
              Novos.Add(NomeP);
              NovosDisp.Add(Display);
              NovosCtx.Add(CtxP);
            end;
          end;
        end;
      finally
        Obj.Free;
      end;
    except
    end;
    if Novos.Count > 0 then
    begin
      FStrataPresets.Assign(Novos);
      FStrataDisplays.Assign(NovosDisp);
      FStrataContexts.Assign(NovosCtx);
      Log('Presets do Strata carregados: ' + IntToStr(FStrataPresets.Count) + '.');
      AtualizarModelosCombo;
    end;
  finally
    Novos.Free;
    NovosDisp.Free;
    NovosCtx.Free;
  end;
end;

function TfFormularioStrataControl.ContextoStrataTokens: string;
begin
  if FContextoStrata <> '' then
    Result := FContextoStrata
  else
    Result := '196608';
end;

function TfFormularioStrataControl.ContextoPolyTokens: string;
begin
  if FContextoPoly <> '' then
    Result := FContextoPoly
  else
    Result := '262144';
end;

procedure TfFormularioStrataControl.SelecionarContextoTokens(Combo: TComboBox;
  const Tokens: string);
var
  I: Integer;
  Display: string;
begin
  if Tokens = '' then
    Exit;
  I := FContextoCodigos.IndexOf(Tokens);
  if I < 0 then
  begin
    if StrToIntDef(Tokens, 0) <= 0 then
      Exit;
    Display := IntToStr(StrToIntDef(Tokens, 0) div 1024) + 'K';
    cbContextoStrata.Items.Add(Display);
    cbContextoPoly.Items.Add(Display);
    FContextoCodigos.Add(Tokens);
    I := Combo.Items.Count - 1;
  end;
  Combo.ItemIndex := I;
end;

function TfFormularioStrataControl.ConfigFonteDoPerfil(const PerfilId: string): string;
var
  I: Integer;
begin
  Result := '';
  I := FPolyProfiles.IndexOf(PerfilId);
  if (I >= 0) and (I < FPolyConfigs.Count) and (FPolyConfigs[I] <> '') then
    Result := FPolyConfigs[I]
  else if PerfilId = POLY_PROFILE then
    Result := CaminhoConfigPoly;
end;

function TfFormularioStrataControl.ValorMaxContexto(const Texto: string): string;
var
  P, Fim, Virg, Abertura, Fecho: Integer;
begin
  Result := '';
  P := PosEx('--max-context', Texto);
  if P = 0 then
    Exit;
  Fim := PosEx('"', Texto, P + 13);
  if Fim = 0 then
    Exit;
  Virg := PosEx(',', Texto, Fim);
  if Virg = 0 then
    Exit;
  Abertura := PosEx('"', Texto, Virg);
  if Abertura = 0 then
    Exit;
  Fecho := PosEx('"', Texto, Abertura + 1);
  if Fecho = 0 then
    Exit;
  Result := Copy(Texto, Abertura + 1, Fecho - Abertura - 1);
end;

function TfFormularioStrataControl.SubstituirMaxContexto(const Texto,
  Tokens: string): string;
var
  Posicoes: TStringList;
  P, Fim, Virg, Abertura, Fecho, I: Integer;
begin
  Result := Texto;
  Posicoes := TStringList.Create;
  try
    P := 1;
    while True do
    begin
      P := PosEx('--max-context', Result, P);
      if P = 0 then
        Break;
      Fim := PosEx('"', Result, P + 13);
      if Fim = 0 then
        Break;
      Virg := PosEx(',', Result, Fim);
      if Virg = 0 then
        Break;
      Abertura := PosEx('"', Result, Virg);
      if Abertura = 0 then
        Break;
      Fecho := PosEx('"', Result, Abertura + 1);
      if Fecho = 0 then
        Break;
      Posicoes.Add(IntToStr(Abertura));
      P := Fecho + 1;
    end;
    for I := Posicoes.Count - 1 downto 0 do
    begin
      Abertura := StrToIntDef(Posicoes[I], 0);
      Fecho := PosEx('"', Result, Abertura + 1);
      if (Abertura > 0) and (Fecho > Abertura) then
      begin
        Delete(Result, Abertura + 1, Fecho - Abertura - 1);
        Insert(Tokens, Result, Abertura + 1);
      end;
    end;
  finally
    Posicoes.Free;
  end;
end;

procedure TfFormularioStrataControl.AplicarContextoPoly;
var
  PerfilId, Fonte, Tokens, TextoRaw, Atual: string;
  I: Integer;
begin
  PerfilId := PerfilPolySelecionado;
  Tokens := ContextoPolyTokens;
  Fonte := ConfigFonteDoPerfil(PerfilId);
  if (Fonte = '') or (not FileExists(Fonte)) then
    Exit;
  try
    TextoRaw := TFile.ReadAllText(Fonte, TEncoding.UTF8);
    Atual := ValorMaxContexto(TextoRaw);
    if (Atual <> '') and (Atual <> Tokens) then
    begin
      if not FileExists(Fonte + '.bak-stratacontrol') then
        CopyFile(PChar(Fonte), PChar(Fonte + '.bak-stratacontrol'), True);
      TFile.WriteAllText(Fonte, SubstituirMaxContexto(TextoRaw, Tokens),
        TEncoding.UTF8);
      Log('Contexto do PolyStrata ajustado para ' + Tokens +
        ' tokens no config do perfil ' + PerfilId + '.');
      I := FPolyProfiles.IndexOf(PerfilId);
      if (I >= 0) and (I < FPolyContexts.Count) then
        FPolyContexts[I] := Tokens;
    end;
  except
  end;
end;

procedure TfFormularioStrataControl.AtualizarOpcoes;
begin
  if FPolySelecionado then
  begin
    lblTituloStrata.Font.Color := COR_TEXTO_MUDO;
    lblTituloPoly.Font.Color := COR_TEXTO;
    pnAccStrata.Color := COR_BORDA_CARTAO;
    pnAccPoly.Color := COR_STATUS_OK;
  end
  else
  begin
    lblTituloStrata.Font.Color := COR_TEXTO;
    lblTituloPoly.Font.Color := COR_TEXTO_MUDO;
    pnAccStrata.Color := COR_ACCENT;
    pnAccPoly.Color := COR_BORDA_CARTAO;
  end;
end;

procedure TfFormularioStrataControl.FormDestroy(Sender: TObject);
var
  Ini: TIniFile;
begin
  tmUi.Enabled := False;
  try
    Ini := TIniFile.Create(CaminhoIni);
    try
      Ini.WriteBool('Servidor', 'Poly', FPolySelecionado);
      Ini.WriteString('Modelos', 'StrataPreset', PresetStrataSelecionado);
      Ini.WriteString('Modelos', 'PolyProfile', PerfilPolySelecionado);
      Ini.WriteString('Modelos', 'ContextoStrata', ContextoStrataTokens);
      Ini.WriteString('Modelos', 'ContextoPoly', ContextoPolyTokens);
      Ini.WriteInteger('Janela', 'Left', Left);
      Ini.WriteInteger('Janela', 'Top', Top);
    finally
      Ini.Free;
    end;
  except
  end;
  if FCheckThread <> nil then
  begin
    FCheckThread.Terminate;
    FCheckThread.WaitFor;
    FreeAndNil(FCheckThread);
  end;
  { O fechamento e bloqueado enquanto ha um comando em andamento (FormCloseQuery). }
  FreeAndNil(FCliThread);
  if FListThread <> nil then
  begin
    FListThread.WaitFor;
    FreeAndNil(FListThread);
  end;
  FreeAndNil(FStrataPresets);
  FreeAndNil(FStrataDisplays);
  FreeAndNil(FPolyProfiles);
  FreeAndNil(FPolyDisplays);
  FreeAndNil(FPolyConfigs);
  FreeAndNil(FPolyContexts);
  FreeAndNil(FStrataContexts);
  FreeAndNil(FContextoCodigos);
end;

procedure TfFormularioStrataControl.btnLimparLogClick(Sender: TObject);
begin
  memoLog.Clear;
  Log('Log limpo.');
end;

procedure TfFormularioStrataControl.btnAbrirApiClick(Sender: TObject);
var
  Url: string;
begin
  Url := 'http://127.0.0.1:' + IntToStr(FPorta[AlvoSelecionado]);
  ShellExecute(Handle, 'open', PChar(Url), nil, nil, SW_SHOWNORMAL);
end;

procedure TfFormularioStrataControl.btnCopiarLogClick(Sender: TObject);
begin
  memoLog.SelectAll;
  memoLog.CopyToClipboard;
  memoLog.SelStart := Length(memoLog.Text);
  memoLog.SelLength := 0;
  Log('Log copiado para a área de transferência.');
end;

procedure TfFormularioStrataControl.btnPastaLogsClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(PastaLogsApp), nil, nil, SW_SHOWNORMAL);
end;

procedure TfFormularioStrataControl.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (ssCtrl in Shift) then
  begin
    Key := 0;
    btnIniciarClick(Sender);
  end
  else if (Key = VK_BACK) and (ssCtrl in Shift) then
  begin
    Key := 0;
    btnDesligarClick(Sender);
  end;
end;

procedure TfFormularioStrataControl.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := FCliThread = nil;
  if not CanClose then
    Avisar('Aguarde a operação em andamento terminar antes de fechar.',
      MB_ICONINFORMATION);
end;

function TfFormularioStrataControl.AlvoSelecionado: TStrataAlvo;
begin
  if FPolySelecionado then
    Result := saPolyStrata
  else
    Result := saStrata;
end;

procedure TfFormularioStrataControl.Log(const S: string);
begin
  memoLog.Lines.Add(FormatDateTime('hh:nn:ss', Now) + '  ' + S);
  while memoLog.Lines.Count > 1200 do
    memoLog.Lines.Delete(0);
  RolarLog;
end;

procedure TfFormularioStrataControl.RolarLog;
begin
  memoLog.SelStart := Length(memoLog.Text);
  memoLog.SelLength := 0;
  SendMessage(memoLog.Handle, EM_SCROLLCARET, 0, 0);
end;

procedure TfFormularioStrataControl.AnexarSaida(const Texto: string);
var
  SL: TStringList;
  I: Integer;
  Linha: string;
begin
  if Trim(Texto) = '' then
    Exit;
  SL := TStringList.Create;
  try
    SL.Text := Texto;
    for I := 0 to SL.Count - 1 do
    begin
      Linha := TrimRight(SL[I]);
      if Linha <> '' then
        memoLog.Lines.Add('   | ' + Linha);
    end;
  finally
    SL.Free;
  end;
  while memoLog.Lines.Count > 1200 do
    memoLog.Lines.Delete(0);
  RolarLog;
end;

procedure TfFormularioStrataControl.IniciarVerificacao;
begin
  if FCheckThread <> nil then
    Exit;
  FCheckThread := TCheckThread.Create(FCheckGeracao, FURL[saStrata],
    FURL[saPolyStrata]);
  FUltimaVerificacao := GetTickCount64;
  FCheckThread.Start;
end;

procedure TfFormularioStrataControl.AplicarResultadoHttp(AStrataOk, APolyOk: Boolean;
  const AStrataModelo, APolyModelo: string);
var
  Alvo: TStrataAlvo;
  Ok: Boolean;
  ModeloAlvo: string;
begin
  for Alvo := Low(TStrataAlvo) to High(TStrataAlvo) do
  begin
    if FEstado[Alvo] in [esIniciando, esDesligando] then
      Continue;
    if Alvo = saStrata then
    begin
      Ok := AStrataOk;
      ModeloAlvo := AStrataModelo;
    end
    else
    begin
      Ok := APolyOk;
      ModeloAlvo := APolyModelo;
    end;
    FUltimaVerifHorario[Alvo] := Now;
    if Ok then
    begin
      if FEstado[Alvo] <> esEmExecucao then
        FSubiuEm[Alvo] := GetTickCount64;
      FEstado[Alvo] := esEmExecucao;
      if ModeloAlvo <> '' then
        FModelo[Alvo] := ModeloAlvo;
    end
    else
    begin
      FEstado[Alvo] := esParado;
      FSubiuEm[Alvo] := 0;
      FModelo[Alvo] := '';
    end;
  end;
end;

procedure TfFormularioStrataControl.AtualizarLabel(ALabel: TLabel; Alvo: TStrataAlvo);
var
  Info: string;
  Seg: UInt64;
begin
  Info := '';
  if FUltimaVerifHorario[Alvo] > 0 then
    Info := ' · ' + FormatDateTime('hh:nn:ss', FUltimaVerifHorario[Alvo]);
  case FEstado[Alvo] of
    esParado:
      begin
        ALabel.Caption := NomeAlvo(Alvo) + ': Parado' + Info;
        ALabel.Font.Color := COR_STATUS_PARADO;
      end;
    esIniciando:
      begin
        ALabel.Caption := NomeAlvo(Alvo) + ': Iniciando... (carregando o modelo, aguarde)';
        ALabel.Font.Color := COR_STATUS_OCUPADO;
      end;
    esDesligando:
      begin
        ALabel.Caption := NomeAlvo(Alvo) + ': Desligando...';
        ALabel.Font.Color := COR_STATUS_OCUPADO;
      end;
    esEmExecucao:
      begin
        ALabel.Caption := NomeAlvo(Alvo) + ': em execução';
        if FSubiuEm[Alvo] > 0 then
        begin
          Seg := (GetTickCount64 - FSubiuEm[Alvo]) div 1000;
          if Seg < 60 then
            ALabel.Caption := ALabel.Caption + ' há ' + IntToStr(Seg) + 's'
          else
            ALabel.Caption := ALabel.Caption + ' há ' + IntToStr(Seg div 60) + ' min';
        end;
        ALabel.Caption := ALabel.Caption + Info;
        ALabel.Font.Color := COR_STATUS_OK;
      end;
  end;
end;

procedure TfFormularioStrataControl.AtualizarInterface;
var
  Ocupado: Boolean;
  Sel: TStrataAlvo;
begin
  Ocupado := FCliThread <> nil;
  AtualizarLabel(lblStatusStrata, saStrata);
  AtualizarLabel(lblStatusPoly, saPolyStrata);

  pnStrata.Enabled := not Ocupado;
  pnPoly.Enabled := not Ocupado;
  cbModeloStrata.Enabled := not Ocupado;
  cbModeloPoly.Enabled := not Ocupado;
  cbContextoStrata.Enabled := not Ocupado;
  cbContextoPoly.Enabled := not Ocupado;
  Sel := AlvoSelecionado;
  btnIniciar.Enabled := (not Ocupado) and (FEstado[Sel] = esParado);
  btnDesligar.Enabled := (not Ocupado) and (FEstado[Sel] = esEmExecucao);
  btnAbrirApi.Enabled := (not Ocupado) and (FEstado[Sel] = esEmExecucao);
  if Ocupado then
    lblRodapeEsq.Caption := 'Operação em andamento...'
  else if (FEstado[saStrata] = esEmExecucao) or
          (FEstado[saPolyStrata] = esEmExecucao) then
    lblRodapeEsq.Caption := 'Servidor em execução.'
  else
    lblRodapeEsq.Caption := 'Sistema pronto para uso.';

  if Ocupado then
  begin
    if pbAtividade.Style <> pbstMarquee then
      pbAtividade.Style := pbstMarquee;
  end
  else
  begin
    if pbAtividade.Style <> pbstNormal then
      pbAtividade.Style := pbstNormal;
    pbAtividade.Position := 0;
  end;
end;

function TfFormularioStrataControl.ValidarCaminhos(Alvo: TStrataAlvo;
  var Erro: string): Boolean;
begin
  Result := False;
  Erro := '';
  if Alvo = saStrata then
  begin
    if not FileExists(CaminhoStrataCmd) then
    begin
      Erro := 'Strata oficial não encontrado em:' + sLineBreak + CaminhoStrataCmd;
      Exit;
    end;
  end
  else
  begin
    if not FileExists(CaminhoPolyPython) then
    begin
      Erro := 'Python do PolyStrata não encontrado em:' + sLineBreak + CaminhoPolyPython;
      Exit;
    end;
    if not FileExists(CaminhoPolyStrataPy) then
    begin
      Erro := 'strata.py do PolyStrata não encontrado em:' + sLineBreak + CaminhoPolyStrataPy;
      Exit;
    end;
    if (PerfilPolySelecionado = POLY_PROFILE) and
       (not FileExists(CaminhoPerfilPoly(PerfilPolySelecionado))) and
       (not FileExists(CaminhoConfigPoly)) then
    begin
      Erro := 'Configuração do Gemma 4 não encontrada em:' + sLineBreak + CaminhoConfigPoly;
      Exit;
    end;
  end;
  Result := True;
end;

procedure TfFormularioStrataControl.ExecutarCli(Alvo: TStrataAlvo; Acao: TAcaoCli);
var
  App, Params, WorkDir, LogFile, PerfilParar: string;
  Timeout: Cardinal;
  NovaIa: TCliThread;
begin
  if FCliThread <> nil then
    Exit;

  App := '';
  Params := '';
  WorkDir := '';
  Timeout := TIMEOUT_PARAR_MS;

  if Alvo = saStrata then
  begin
    App := CaminhoCmd;
    WorkDir := PastaStrataTerminal;
    case Acao of
      caIniciar:
        begin
          { cmd.exe /d /s /c ""<strata.cmd>" launch --preset "<preset>" --no-tui --yes" }
          Params := '/d /s /c ""' + CaminhoStrataCmd + '" launch --preset "' +
            PresetStrataSelecionado + '" --context ' + ContextoStrataTokens +
            ' --no-tui --yes"';
          Timeout := TIMEOUT_INICIAR_STRATA_MS;
        end;
      caDesligar:
        Params := '/d /s /c ""' + CaminhoStrataCmd + '" launch --stop"';
    else
      raise Exception.Create('Ação inválida para o Strata oficial.');
    end;
  end
  else
  begin
    App := CaminhoPolyPython;
    WorkDir := PastaPolyTerminal;
    case Acao of
      caIniciar:
        begin
          Params := '"' + CaminhoPolyStrataPy + '" runtime start --profile ' +
            PerfilPolySelecionado + ' --wait 300 --output json';
          Timeout := TIMEOUT_INICIAR_POLY_MS;
        end;
      caDesligar:
        begin
          if FPerfilEmExecucao <> '' then
            PerfilParar := FPerfilEmExecucao
          else
            PerfilParar := PerfilPolySelecionado;
          Params := '"' + CaminhoPolyStrataPy + '" runtime stop --profile ' +
            PerfilParar + ' --output json';
        end;
      caCriarPerfil:
        begin
          Params := '"' + CaminhoPolyStrataPy + '" profile create ' + PerfilPolySelecionado +
            ' --from-config "' + CaminhoConfigPoly + '" --output json';
          Timeout := TIMEOUT_PERFIL_MS;
        end;
    end;
  end;

  LogFile := CaminhoLogCli(Alvo, Acao);
  if Alvo = saStrata then
    NovaIa := TCliThread.Create(App, Params, WorkDir, LogFile, [], Timeout, Alvo, Acao)
  else
    NovaIa := TCliThread.Create(App, Params, WorkDir, LogFile, ['PYTHONUTF8=1'],
      Timeout, Alvo, Acao);

  FCliThread := NovaIa;
  case Acao of
    caDesligar: FEstado[Alvo] := esDesligando;
    caIniciar, caCriarPerfil: FEstado[Alvo] := esIniciando;
  end;
  AtualizarInterface;
  FCliThread.Start;
end;

procedure TfFormularioStrataControl.IniciarServidor(Alvo: TStrataAlvo);
var
  Erro: string;
begin
  if FCliThread <> nil then
    Exit;
  if not ValidarCaminhos(Alvo, Erro) then
  begin
    Log('Não foi possível iniciar ' + NomeAlvo(Alvo) + ': ' + Erro);
    Avisar(Erro, MB_ICONERROR);
    Exit;
  end;

  if Alvo = saPolyStrata then
    AplicarContextoPoly;

  if (Alvo = saPolyStrata) and (not FileExists(CaminhoPerfilPoly(PerfilPolySelecionado))) then
  begin
    Log('Perfil ' + PerfilPolySelecionado + ' não encontrado; criando a partir da configuração instalada...');
    FIniciarPolyAposPerfil := True;
    ExecutarCli(saPolyStrata, caCriarPerfil);
    Exit;
  end;

  FIniciarPolyAposPerfil := False;
  FPerfilEmExecucao := PerfilPolySelecionado;
  Log('Iniciando ' + NomeAlvo(Alvo) + '... (pode levar cerca de 1 minuto)');
  ExecutarCli(Alvo, caIniciar);
end;

procedure TfFormularioStrataControl.btnIniciarClick(Sender: TObject);
var
  Alvo, Outro: TStrataAlvo;
  Erro: string;
begin
  if FCliThread <> nil then
    Exit;
  Alvo := AlvoSelecionado;
  if FEstado[Alvo] = esEmExecucao then
  begin
    Avisar(NomeAlvo(Alvo) + ' já está em execução.', MB_ICONINFORMATION);
    Exit;
  end;

  Outro := OutroAlvo(Alvo);
  if FEstado[Outro] = esEmExecucao then
  begin
    if not Confirmar(NomeAlvo(Outro) + ' está em execução.' + sLineBreak +
      'Para iniciar ' + NomeAlvo(Alvo) + ' sem faltar memória, é preciso desligar ' +
      NomeAlvo(Outro) + ' antes.' + sLineBreak + sLineBreak +
      'Desligar ' + NomeAlvo(Outro) + ' e iniciar ' + NomeAlvo(Alvo) + '?') then
      Exit;
    if not ValidarCaminhos(Alvo, Erro) then
    begin
      Avisar(Erro, MB_ICONERROR);
      Exit;
    end;
    Log('Desligando ' + NomeAlvo(Outro) + ' antes de iniciar ' + NomeAlvo(Alvo) + '...');
    FIniciarAposParar := Alvo;
    FTemIniciarAposParar := True;
    ExecutarCli(Outro, caDesligar);
    Exit;
  end;

  IniciarServidor(Alvo);
end;

procedure TfFormularioStrataControl.btnDesligarClick(Sender: TObject);
var
  Alvo: TStrataAlvo;
  Erro: string;
begin
  if FCliThread <> nil then
    Exit;
  Alvo := AlvoSelecionado;
  if FEstado[Alvo] <> esEmExecucao then
  begin
    Avisar(NomeAlvo(Alvo) + ' não está em execução.', MB_ICONINFORMATION);
    Exit;
  end;
  if not ValidarCaminhos(Alvo, Erro) then
  begin
    Avisar(Erro, MB_ICONERROR);
    Exit;
  end;
  Log('Desligando ' + NomeAlvo(Alvo) + '...');
  ExecutarCli(Alvo, caDesligar);
end;

procedure TfFormularioStrataControl.cbContextoChange(Sender: TObject);
begin
  if Sender = cbContextoStrata then
  begin
    if (cbContextoStrata.ItemIndex < 0) or
       (cbContextoStrata.ItemIndex >= FContextoCodigos.Count) then
      Exit;
    FContextoStrata := FContextoCodigos[cbContextoStrata.ItemIndex];
  end
  else if Sender = cbContextoPoly then
  begin
    if (cbContextoPoly.ItemIndex < 0) or
       (cbContextoPoly.ItemIndex >= FContextoCodigos.Count) then
      Exit;
    FContextoPoly := FContextoCodigos[cbContextoPoly.ItemIndex];
  end;
end;

procedure TfFormularioStrataControl.cbModeloChange(Sender: TObject);
begin
  if Sender = cbModeloStrata then
  begin
    if (cbModeloStrata.ItemIndex < 0) or
       (cbModeloStrata.ItemIndex >= FStrataPresets.Count) then
      Exit;
    FPolySelecionado := False;
    FPresetSel := FStrataPresets[cbModeloStrata.ItemIndex];
    if (cbModeloStrata.ItemIndex < FStrataContexts.Count) and
       (FStrataContexts[cbModeloStrata.ItemIndex] <> '') and
       (FStrataContexts[cbModeloStrata.ItemIndex] <> '0') then
    begin
      FContextoStrata := FStrataContexts[cbModeloStrata.ItemIndex];
      SelecionarContextoTokens(cbContextoStrata, FContextoStrata);
    end;
    AtualizarOpcoes;
    AtualizarInterface;
  end
  else if Sender = cbModeloPoly then
  begin
    if (cbModeloPoly.ItemIndex < 0) or
       (cbModeloPoly.ItemIndex >= FPolyProfiles.Count) then
      Exit;
    FPolySelecionado := True;
    FProfileSel := FPolyProfiles[cbModeloPoly.ItemIndex];
    if (cbModeloPoly.ItemIndex < FPolyContexts.Count) and
       (FPolyContexts[cbModeloPoly.ItemIndex] <> '') then
    begin
      FContextoPoly := FPolyContexts[cbModeloPoly.ItemIndex];
      SelecionarContextoTokens(cbContextoPoly, FContextoPoly);
    end;
    AtualizarOpcoes;
    AtualizarInterface;
  end;
end;

procedure TfFormularioStrataControl.rgServidorClick(Sender: TObject);
begin
  FPolySelecionado := (Sender = lblTituloPoly) or (Sender = lblStatusPoly) or
    (Sender = pnPoly) or (Sender = pnAccPoly);
  AtualizarOpcoes;
  AtualizarInterface;
end;

procedure TfFormularioStrataControl.ReportarFalha(const Descricao: string;
  Alvo: TStrataAlvo; Acao: TAcaoCli; AExitCode: DWORD; ATimedOut: Boolean);
var
  Motivo: string;
begin
  if ATimedOut then
    Motivo := 'tempo limite excedido'
  else
    Motivo := 'código de saída ' + IntToStr(AExitCode);
  Log('Falha ao ' + Descricao + ' (' + Motivo + ').');
  Avisar('Não foi possível ' + Descricao + ' (' + Motivo + ').' + sLineBreak +
    'Veja os detalhes no registro da janela.', MB_ICONERROR);
end;

procedure TfFormularioStrataControl.ConcluirCli;
var
  Thread: TCliThread;
  Alvo: TStrataAlvo;
  Acao: TAcaoCli;
  ExitCode: DWORD;
  TimedOut, Proceder: Boolean;
  Saida: string;
begin
  Thread := FCliThread;
  if Thread = nil then
    Exit;
  Thread.WaitFor;
  Alvo := Thread.Alvo;
  Acao := Thread.Acao;
  ExitCode := Thread.ExitCode;
  TimedOut := Thread.TimedOut;
  Saida := Thread.Saida;
  FCliThread := nil;
  Thread.Free;

  { Invalida verificacoes HTTP iniciadas antes do termino deste comando. }
  Inc(FCheckGeracao);

  If Trim(Saida) <> '' Then
    AnexarSaida(Saida);

  Proceder := (ExitCode = 0) and (not TimedOut);

  case Acao of
    caCriarPerfil:
      begin
        if Proceder then
        begin
          Log('Perfil ' + PerfilPolySelecionado + ' criado.');
          FEstado[Alvo] := esParado;
          if FIniciarPolyAposPerfil then
          begin
            FIniciarPolyAposPerfil := False;
            IniciarServidor(saPolyStrata);
          end;
        end
        else
        begin
          FIniciarPolyAposPerfil := False;
          FEstado[Alvo] := esParado;
          ReportarFalha('criar o perfil do PolyStrata', Alvo, Acao, ExitCode, TimedOut);
        end;
      end;
    caIniciar:
      begin
        if Proceder then
        begin
          FEstado[Alvo] := esEmExecucao;
          Log(NomeAlvo(Alvo) + ' iniciado com sucesso. Em execução em http://127.0.0.1:' +
            IntToStr(FPorta[Alvo]));
        end
        else
        begin
          FEstado[Alvo] := esParado;
          ReportarFalha('iniciar ' + NomeAlvo(Alvo), Alvo, Acao, ExitCode, TimedOut);
        end;
      end;
    caDesligar:
      begin
        if Proceder then
        begin
          FEstado[Alvo] := esParado;
          Log(NomeAlvo(Alvo) + ' desligado.');
          if FTemIniciarAposParar then
          begin
            FTemIniciarAposParar := False;
            IniciarServidor(FIniciarAposParar);
          end;
        end
        else
        begin
          if FTemIniciarAposParar then
            FTemIniciarAposParar := False;
          { Pode ainda estar rodando; a proxima verificacao HTTP decide. }
          FEstado[Alvo] := esEmExecucao;
          ReportarFalha('desligar ' + NomeAlvo(Alvo), Alvo, Acao, ExitCode, TimedOut);
        end;
      end;
  end;

  FUltimaVerificacao := 0; { forca uma nova verificacao na proxima batida do timer }
  AtualizarInterface;
end;

procedure TfFormularioStrataControl.tmUiTimer(Sender: TObject);
var
  Thread: TCheckThread;
  StrataOk, PolyOk, Valido: Boolean;
  StrataModelo, PolyModelo: string;
begin
  tmUi.Enabled := False;
  try
    if (FCliThread <> nil) and FCliThread.Finished then
      ConcluirCli;

    if (FListThread <> nil) and FListThread.Finished then
    begin
      ProcessarListaPresets(FListThread.Saida);
      FreeAndNil(FListThread);
    end;

    if (FCheckThread <> nil) and FCheckThread.Finished then
    begin
      Thread := FCheckThread;
      FCheckThread := nil;
      Thread.WaitFor;
      StrataOk := Thread.StrataOk;
      PolyOk := Thread.PolyOk;
      StrataModelo := Thread.StrataModelo;
      PolyModelo := Thread.PolyModelo;
      Valido := Thread.Geracao = FCheckGeracao;
      Thread.Free;
      if Valido then
      begin
        AplicarResultadoHttp(StrataOk, PolyOk, StrataModelo, PolyModelo);
        AtualizarInterface;
      end;
    end;

    if (FCheckThread = nil) and
       (GetTickCount64 - FUltimaVerificacao >= INTERVALO_VERIFICACAO_MS) then
      IniciarVerificacao;
  finally
    tmUi.Enabled := True;
  end;
end;

end.
