unit UnidadeStrataHttp;

{ Consulta HTTP das APIs locais dos servidores (/v1/models) e a thread que
  verifica os dois endpoints em segundo plano.
  Nenhuma dependencia de outras unidades. }

interface

uses
  Winapi.Windows, Winapi.WinInet,
  System.SysUtils, System.Classes, System.JSON, System.Generics.Collections;

type
  { Verifica em segundo plano se as APIs HTTP dos dois servidores respondem. }
  TCheckThread = class(TThread)
  private
    FUrlStrata: string;
    FUrlPoly: string;
  public
    Geracao: Integer;
    StrataOk: Boolean;
    PolyOk: Boolean;
    StrataModelo: string;
    PolyModelo: string;
    constructor Create(AGeracao: Integer; const AUrlStrata, AUrlPoly: string);
    procedure Execute; override;
  end;

function HttpModelo(const Url: string; out Modelo: string): Boolean;

implementation

function HttpModelo(const Url: string; out Modelo: string): Boolean;
const
  TIMEOUT_MS = 500;
var
  hInet, hUrl: HINTERNET;
  Timeout, StatusCode, Len, Reserved, BytesRead: DWORD;
  Agent, Corpo, Trecho: string;
  Buf: array[0..4095] of Byte;
  Obj, Dados, IdVal: TJSONValue;
  Arr: TJSONArray;
  Item: TJSONValue;
begin
  Result := False;
  Modelo := '';
  Agent := 'StrataControl/1.0';
  hInet := InternetOpen(PChar(Agent), INTERNET_OPEN_TYPE_DIRECT, nil, nil, 0);
  if hInet = nil then
    Exit;
  try
    Timeout := TIMEOUT_MS;
    InternetSetOption(hInet, INTERNET_OPTION_CONNECT_TIMEOUT, @Timeout, SizeOf(Timeout));
    InternetSetOption(hInet, INTERNET_OPTION_SEND_TIMEOUT, @Timeout, SizeOf(Timeout));
    InternetSetOption(hInet, INTERNET_OPTION_RECEIVE_TIMEOUT, @Timeout, SizeOf(Timeout));
    hUrl := InternetOpenUrl(hInet, PChar(Url), nil, 0,
      INTERNET_FLAG_RELOAD or INTERNET_FLAG_NO_CACHE_WRITE, 0);
    if hUrl = nil then
      Exit;
    try
      StatusCode := 0;
      Len := SizeOf(StatusCode);
      Reserved := 0;
      if HttpQueryInfo(hUrl, HTTP_QUERY_STATUS_CODE or HTTP_QUERY_FLAG_NUMBER,
        @StatusCode, Len, Reserved) then
        Result := (StatusCode = 200);
      if Result then
      begin
        Corpo := '';
        BytesRead := 0;
        while InternetReadFile(hUrl, @Buf, SizeOf(Buf), BytesRead) and (BytesRead > 0) do
        begin
          SetString(Trecho, PAnsiChar(@Buf), BytesRead);
          Corpo := Corpo + Trecho;
        end;
        try
          Obj := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(Corpo), 0);
          if Obj <> nil then
          try
            if Obj is TJSONObject then
            begin
              Dados := (Obj as TJSONObject).GetValue('data');
              if Dados is TJSONArray then
              begin
                Arr := Dados as TJSONArray;
                if Arr.Count > 0 then
                begin
                  Item := Arr.Items[0];
                  if Item is TJSONObject then
                  begin
                    IdVal := (Item as TJSONObject).GetValue('id');
                    if IdVal <> nil then
                      Modelo := IdVal.Value;
                  end;
                end;
              end;
            end;
          finally
            Obj.Free;
          end;
        except
          Modelo := '';
        end;
      end;
    finally
      InternetCloseHandle(hUrl);
    end;
  finally
    InternetCloseHandle(hInet);
  end;
end;

constructor TCheckThread.Create(AGeracao: Integer; const AUrlStrata, AUrlPoly: string);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  Geracao := AGeracao;
  FUrlStrata := AUrlStrata;
  FUrlPoly := AUrlPoly;
end;

procedure TCheckThread.Execute;
begin
  StrataOk := HttpModelo(FUrlStrata, StrataModelo);
  PolyOk := HttpModelo(FUrlPoly, PolyModelo);
end;

end.
