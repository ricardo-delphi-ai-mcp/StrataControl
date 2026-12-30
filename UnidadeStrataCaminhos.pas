unit UnidadeStrataCaminhos;

{ Caminhos e configuracoes da maquina onde o Strata oficial e o PolyStrata
  estao instalados, mais a leitura da porta do JSON de configuracao.
  Depende apenas de UnidadeStrataTipos. }

interface

uses
  System.SysUtils, System.IOUtils, System.JSON,
  UnidadeStrataTipos;

function PastaStrataTerminal: string;
function PastaPolyTerminal: string;
function CaminhoCmd: string;
function CaminhoStrataCmd: string;
function CaminhoConfigStrata: string;
function CaminhoPolyPython: string;
function CaminhoPolyStrataPy: string;
function CaminhoConfigPoly: string;
function CaminhoPolyProfile: string;
function CaminhoPerfilPoly(const Nome: string): string;
function PastaLogsApp: string;
function CaminhoIni: string;
function CaminhoLogCli(Alvo: TStrataAlvo; Acao: TAcaoCli): string;

{ Le a porta do JSON de configuracao do modelo; usa o padrao se nao conseguir. }
function LerPortaJson(const Caminho: string; Padrao: Integer): Integer;

implementation

function PastaStrataTerminal: string;
begin
  Result := TPath.Combine(GetEnvironmentVariable('LOCALAPPDATA'),
    'Strata\terminal\current');
end;

function PastaPolyTerminal: string;
begin
  Result := TPath.Combine(GetEnvironmentVariable('USERPROFILE'),
    'PolyStrata\terminal');
end;

function CaminhoCmd: string;
begin
  Result := TPath.Combine(GetEnvironmentVariable('SystemRoot'), 'System32\cmd.exe');
end;

function CaminhoStrataCmd: string;
begin
  Result := TPath.Combine(PastaStrataTerminal, 'bin\strata.cmd');
end;

function CaminhoConfigStrata: string;
begin
  Result := TPath.Combine(GetEnvironmentVariable('LOCALAPPDATA'),
    'Strata\launch\qwen4-oficial-192k.json');
end;

function CaminhoPolyPython: string;
begin
  Result := TPath.Combine(PastaPolyTerminal, '.venv\Scripts\python.exe');
end;

function CaminhoPolyStrataPy: string;
begin
  Result := TPath.Combine(PastaPolyTerminal, 'strata.py');
end;

function CaminhoConfigPoly: string;
begin
  Result := TPath.Combine(PastaPolyTerminal, 'strata-gemma4-ud-q3_k_m.json');
end;

function CaminhoPolyProfile: string;
begin
  Result := TPath.Combine(GetEnvironmentVariable('APPDATA'),
    'PolyStrata\profiles\' + POLY_PROFILE + '.json');
end;

function CaminhoPerfilPoly(const Nome: string): string;
begin
  Result := TPath.Combine(GetEnvironmentVariable('APPDATA'),
    'PolyStrata\profiles\' + Nome + '.json');
end;

function PastaLogsApp: string;
begin
  Result := TPath.Combine(TPath.GetTempPath, 'StrataControl');
  ForceDirectories(Result);
end;

function CaminhoIni: string;
begin
  Result := TPath.Combine(ExtractFilePath(ParamStr(0)), 'StrataControl.ini');
end;

function CaminhoLogCli(Alvo: TStrataAlvo; Acao: TAcaoCli): string;
var
  Nome: string;
begin
  if Alvo = saStrata then
    Nome := 'strata'
  else
    Nome := 'polystrata';
  case Acao of
    caIniciar: Nome := Nome + '-iniciar.log';
    caDesligar: Nome := Nome + '-desligar.log';
    caCriarPerfil: Nome := Nome + '-perfil.log';
    caListarPresets: Nome := Nome + '-presets.log';
  end;
  Result := TPath.Combine(PastaLogsApp, Nome);
end;

function LerPortaJson(const Caminho: string; Padrao: Integer): Integer;
var
  Texto: string;
  Valor: TJSONValue;
  Item: TJSONValue;
  Num: TJSONNumber;
begin
  Result := Padrao;
  if not FileExists(Caminho) then
    Exit;
  try
    Texto := TFile.ReadAllText(Caminho, TEncoding.UTF8);
    Valor := TJSONObject.ParseJSONValue(Texto);
    if Valor = nil then
      Exit;
    try
      if Valor is TJSONObject then
      begin
        Item := TJSONObject(Valor).GetValue('port');
        if Item is TJSONNumber then
        begin
          Num := TJSONNumber(Item);
          Result := StrToIntDef(Num.Value, Padrao);
        end;
      end;
    finally
      Valor.Free;
    end;
  except
    Result := Padrao;
  end;
end;

end.
