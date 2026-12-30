unit UnidadeStrataTipos;

{ Tipos e constantes de operacao compartilhados por todas as unidades do
  StrataControl. Nenhuma dependencia de outras unidades. }

interface

const
  STRATA_PRESET = 'Qwen4 Oficial 192K';
  POLY_PROFILE = 'polystrata-gemma4';
  PORTA_PADRAO_STRATA = 8080;
  PORTA_PADRAO_POLY = 8081;
  TIMEOUT_INICIAR_STRATA_MS = 600000;
  TIMEOUT_INICIAR_POLY_MS = 360000;
  TIMEOUT_PARAR_MS = 90000;
  TIMEOUT_PERFIL_MS = 60000;
  INTERVALO_VERIFICACAO_MS = 2000;

type
  TStrataAlvo = (saStrata, saPolyStrata);
  TEstadoServidor = (esParado, esIniciando, esEmExecucao, esDesligando);
  TAcaoCli = (caIniciar, caDesligar, caCriarPerfil, caListarPresets);

function NomeAlvo(Alvo: TStrataAlvo): string;
function OutroAlvo(Alvo: TStrataAlvo): TStrataAlvo;

implementation

function NomeAlvo(Alvo: TStrataAlvo): string;
begin
  if Alvo = saStrata then
    Result := 'Strata oficial'
  else
    Result := 'PolyStrata';
end;

function OutroAlvo(Alvo: TStrataAlvo): TStrataAlvo;
begin
  if Alvo = saStrata then
    Result := saPolyStrata
  else
    Result := saStrata;
end;

end.
