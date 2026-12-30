unit UnidadeStrataProcessos;

{ Mecanicas de execucao de processos em segundo plano: bloco de ambiente
  personalizado, encerramento forcado de arvores de processos e a thread
  que roda comandos de CLI gravando a saida em arquivo.
  Depende apenas de UnidadeStrataTipos. }

interface

uses
  Winapi.Windows,
  System.SysUtils, System.Classes, System.IOUtils, System.StrUtils,
  UnidadeStrataTipos;

type
  { Executa um comando de linha (CLI do Strata ou do PolyStrata) em segundo plano,
    gravando a saida em arquivo. Deve ser lido pela thread principal so depois de
    Finished = True / WaitFor. }
  TCliThread = class(TThread)
  private
    FApp: string;
    FParams: string;
    FWorkDir: string;
    FLogFile: string;
    FExtraEnv: TStringList;
    FTimeoutMs: Cardinal;
  public
    Alvo: TStrataAlvo;
    Acao: TAcaoCli;
    ExitCode: DWORD;
    TimedOut: Boolean;
    Saida: string;
    constructor Create(const AApp, AParams, AWorkDir, ALogFile: string;
      const AExtraEnv: array of string; ATimeoutMs: Cardinal;
      AAlvo: TStrataAlvo; AAcao: TAcaoCli);
    destructor Destroy; override;
    procedure Execute; override;
  end;

function CriarBlocoAmbiente(Extra: TStrings): UnicodeString;
procedure MatarArvore(PID: DWORD; hProcess: THandle);

implementation

function NomeVariavelEnv(const S: UnicodeString): UnicodeString;
var
  P: Integer;
begin
  P := Pos('=', S);
  if P > 0 then
    Result := Copy(S, 1, P - 1)
  else
    Result := S;
end;

function CriarBlocoAmbiente(Extra: TStrings): UnicodeString;
var
  Base, Inicio: PWideChar;
  S, Nome: UnicodeString;
  I, J: Integer;
  Sobrescrita: Boolean;
begin
  Result := '';
  Base := GetEnvironmentStrings;
  if Base <> nil then
  try
    Inicio := Base;
    while Inicio^ <> #0 do
    begin
      S := Inicio;
      Nome := NomeVariavelEnv(S);
      Sobrescrita := False;
      for J := 0 to Extra.Count - 1 do
        if SameText(NomeVariavelEnv(Extra[J]), Nome) then
        begin
          Sobrescrita := True;
          Break;
        end;
      if not Sobrescrita then
        Result := Result + S + #0;
      Inc(Inicio, Length(S) + 1);
    end;
  finally
    FreeEnvironmentStrings(Base);
  end;
  for I := 0 to Extra.Count - 1 do
    Result := Result + Extra[I] + #0;
  Result := Result + #0;
end;

procedure MatarArvore(PID: DWORD; hProcess: THandle);
var
  Cmd: string;
  SI: TStartupInfo;
  PI: TProcessInformation;
begin
  { Primeiro tenta encerrar os filhos (ex.: python iniciado via cmd.exe). }
  Cmd := '"' + TPath.Combine(GetEnvironmentVariable('SystemRoot'),
    'System32\taskkill.exe') + '" /PID ' + IntToStr(PID) + ' /T /F';
  UniqueString(Cmd);
  FillChar(SI, SizeOf(SI), 0);
  SI.cb := SizeOf(SI);
  SI.dwFlags := STARTF_USESHOWWINDOW;
  SI.wShowWindow := SW_HIDE;
  if CreateProcess(nil, PChar(Cmd), nil, nil, False, CREATE_NO_WINDOW, nil, nil,
    SI, PI) then
  begin
    WaitForSingleObject(PI.hProcess, 5000);
    CloseHandle(PI.hThread);
    CloseHandle(PI.hProcess);
  end;
  TerminateProcess(hProcess, 1);
end;

{ ---------------------------------------------------------------------------
  TCliThread
  --------------------------------------------------------------------------- }

constructor TCliThread.Create(const AApp, AParams, AWorkDir, ALogFile: string;
  const AExtraEnv: array of string; ATimeoutMs: Cardinal;
  AAlvo: TStrataAlvo; AAcao: TAcaoCli);
var
  I: Integer;
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FApp := AApp;
  FParams := AParams;
  FWorkDir := AWorkDir;
  FLogFile := ALogFile;
  FTimeoutMs := ATimeoutMs;
  Alvo := AAlvo;
  Acao := AAcao;
  FExtraEnv := TStringList.Create;
  for I := Low(AExtraEnv) to High(AExtraEnv) do
    FExtraEnv.Add(AExtraEnv[I]);
end;

destructor TCliThread.Destroy;
begin
  FExtraEnv.Free;
  inherited Destroy;
end;

procedure TCliThread.Execute;
var
  SA: TSecurityAttributes;
  SI: TStartupInfo;
  PI: TProcessInformation;
  hOut, hIn: THandle;
  CmdLine, EnvBlock: UnicodeString;
  EnvPtr: Pointer;
  T0: UInt64;
  W: DWORD;
  ErroInicial: string;
begin
  ExitCode := 1;
  TimedOut := False;
  Saida := '';
  ErroInicial := '';

  FillChar(SA, SizeOf(SA), 0);
  SA.nLength := SizeOf(SA);
  SA.bInheritHandle := True;
  hOut := CreateFile(PChar(FLogFile), GENERIC_WRITE,
    FILE_SHARE_READ or FILE_SHARE_WRITE or FILE_SHARE_DELETE, @SA,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if hOut = INVALID_HANDLE_VALUE then
  begin
    Saida := 'Não foi possível criar o arquivo de log: ' + FLogFile;
    Exit;
  end;
  hIn := CreateFile('NUL', GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE,
    @SA, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);

  try
    FillChar(PI, SizeOf(PI), 0);
    if hIn = INVALID_HANDLE_VALUE then
    begin
      ErroInicial := 'Não foi possível abrir NUL para a entrada padrão.';
    end
    else
    begin
      FillChar(SI, SizeOf(SI), 0);
      SI.cb := SizeOf(SI);
      SI.dwFlags := STARTF_USESTDHANDLES or STARTF_USESHOWWINDOW;
      SI.wShowWindow := SW_HIDE;
      SI.hStdInput := hIn;
      SI.hStdOutput := hOut;
      SI.hStdError := hOut;

      CmdLine := '"' + FApp + '"';
      if FParams <> '' then
        CmdLine := CmdLine + ' ' + FParams;
      UniqueString(CmdLine);

      EnvPtr := nil;
      if FExtraEnv.Count > 0 then
      begin
        EnvBlock := CriarBlocoAmbiente(FExtraEnv);
        UniqueString(EnvBlock);
        EnvPtr := Pointer(EnvBlock);
      end;

      if not CreateProcess(nil, PChar(CmdLine), nil, nil, True,
        CREATE_NO_WINDOW or CREATE_UNICODE_ENVIRONMENT, EnvPtr,
        PChar(FWorkDir), SI, PI) then
      begin
        ErroInicial := 'Falha ao executar o comando (código ' +
          IntToStr(GetLastError) + '): ' + CmdLine;
      end
      else
      begin
        CloseHandle(PI.hThread);
        T0 := GetTickCount64;
        while True do
        begin
          W := WaitForSingleObject(PI.hProcess, 200);
          if W = WAIT_OBJECT_0 then
            Break;
          if GetTickCount64 - T0 >= FTimeoutMs then
          begin
            TimedOut := True;
            MatarArvore(PI.dwProcessId, PI.hProcess);
            WaitForSingleObject(PI.hProcess, 3000);
            Break;
          end;
        end;
        GetExitCodeProcess(PI.hProcess, ExitCode);
        CloseHandle(PI.hProcess);
      end;
    end;
  finally
    if hIn <> INVALID_HANDLE_VALUE then
      CloseHandle(hIn);
    CloseHandle(hOut);
  end;

  if ErroInicial <> '' then
    Saida := ErroInicial
  else
  try
    if FileExists(FLogFile) then
      Saida := TFile.ReadAllText(FLogFile, TEncoding.UTF8);
  except
    on E: Exception do
      Saida := Saida + sLineBreak + '(Não foi possível ler a saída: ' + E.Message + ')';
  end;
end;

end.
