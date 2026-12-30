unit UnidadeStrataPaleta;

{ Paleta do tema escuro usada pela interface do StrataControl.
  Nenhuma dependencia de outras unidades. }

interface

uses
  Vcl.Graphics;

const
  { Paleta do tema escuro (TColor = $00BBGGRR). }
  COR_FUNDO          = $001D1916;  { #16191D - fundo do formulario }
  COR_CARTAO         = $0029231E;  { #1E2329 - superficie dos grupos }
  COR_BORDA_CARTAO   = $0042372F;  { #2F3742 }
  COR_CAMPO          = $00181411;  { #111418 - fundo do memo }
  COR_TEXTO          = $00F3EDE6;  { #E6EDF3 }
  COR_TEXTO_MUDO     = $00B4A79A;  { #9AA7B4 }
  COR_STATUS_PARADO  = $00B8A394;  { #94A3B8 }
  COR_STATUS_OCUPADO = $0024BFFB;  { #FBBF24 }
  COR_STATUS_OK      = $0080DE4A;  { #4ADE80 }
  { Botao primario (Iniciar). }
  COR_ACCENT         = $00F7812F;  { #2F81F7 }
  COR_ACCENT_HOVER   = $00F8934C;  { #4C93F8 }
  COR_ACCENT_PRESSED = $00D06925;  { #2569D0 }
  COR_ACCENT_TEXTO   = $00FFFFFF;  { #FFFFFF }
  { Botao neutro (Desligar). }
  COR_BOTAO          = $00352D26;  { #262D35 }
  COR_BOTAO_HOVER    = $0043382F;  { #2F3843 }
  COR_BOTAO_PRESSED  = $002D261F;  { #1F262D }
  COR_BOTAO_BORDA    = $0052443A;  { #3A4452 }
  { Botao desabilitado. }
  COR_BOTAO_OFF      = $0028221D;  { #1D2228 }
  COR_BOTAO_OFF_BORDA= $00362D26;  { #262D36 }
  COR_TEXTO_OFF      = $0074665A;  { #5A6674 }
  { Radio, foco, trilho e rolagem. }
  COR_FOCO           = $00FFC8A5;  { #A5C8FF }
  COR_RADIO_ANEL     = $00706055;  { #556070 }
  COR_RADIO_FUNDO    = $00251F1A;  { #1A1F25 }
  COR_RADIO_HOVER    = $00342C25;  { #252C34 }
  COR_BARRA_OFF      = $00342C25;  { #252C34 }
  COR_BARRA_OFF_MUDO = $005F5549;  { #49555F }

implementation

end.
