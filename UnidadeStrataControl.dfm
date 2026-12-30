object FormularioStrataControl: TfFormularioStrataControl
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Strata AI Control Panel'
  ClientHeight = 1090
  ClientWidth = 1368
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -22
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  KeyPreview = True
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  TextHeight = 27
  object lblTituloApp: TLabel
    Left = 145
    Top = 34
    Width = 720
    Height = 48
    Caption = 'Strata AI Control Panel'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblSubtitulo: TLabel
    Left = 146
    Top = 82
    Width = 760
    Height = 30
    Caption = 'Gerencie seus servidores de IA de forma simples e eficiente'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object pnStrata: TPanel
    Left = 28
    Top = 175
    Width = 650
    Height = 262
    BevelOuter = bvNone
    BorderStyle = bsSingle
    ParentColor = False
    StyleElements = []
    TabOrder = 0
    OnClick = rgServidorClick
    object pnAccStrata: TPanel
      Left = 0
      Top = 0
      Width = 12
      Height = 262
      BevelOuter = bvNone
      ParentColor = False
      StyleElements = []
      TabOrder = 0
      OnClick = rgServidorClick
    end
    object lblTituloStrata: TLabel
      Left = 40
      Top = 20
      Width = 550
      Height = 42
      Caption = 'Strata Oficial'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -30
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = rgServidorClick
    end
    object lblStatusStrata: TLabel
      Left = 40
      Top = 76
      Width = 570
      Height = 34
      AutoSize = False
      Caption = 'Strata oficial: verificando...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -22
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = rgServidorClick
    end
    object lblModeloTituloStrata: TLabel
      Left = 28
      Top = 142
      Width = 360
      Height = 30
      Caption = 'Modelo do servidor:'
    end
    object cbModeloStrata: TComboBox
      Left = 28
      Top = 174
      Width = 370
      Height = 48
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = cbModeloChange
    end
    object lblContextoTituloStrata: TLabel
      Left = 424
      Top = 142
      Width = 180
      Height = 30
      Caption = 'Contexto:'
    end
    object cbContextoStrata: TComboBox
      Left = 424
      Top = 174
      Width = 180
      Height = 48
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnChange = cbContextoChange
    end
  end
  object pnPoly: TPanel
    Left = 698
    Top = 175
    Width = 650
    Height = 262
    BevelOuter = bvNone
    BorderStyle = bsSingle
    ParentColor = False
    StyleElements = []
    TabOrder = 1
    OnClick = rgServidorClick
    object pnAccPoly: TPanel
      Left = 0
      Top = 0
      Width = 12
      Height = 262
      BevelOuter = bvNone
      ParentColor = False
      StyleElements = []
      TabOrder = 0
      OnClick = rgServidorClick
    end
    object lblTituloPoly: TLabel
      Left = 40
      Top = 20
      Width = 550
      Height = 42
      Caption = 'PolyStrata'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -30
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = rgServidorClick
    end
    object lblStatusPoly: TLabel
      Left = 40
      Top = 76
      Width = 570
      Height = 34
      AutoSize = False
      Caption = 'PolyStrata: verificando...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -22
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = rgServidorClick
    end
    object lblModeloTituloPoly: TLabel
      Left = 28
      Top = 142
      Width = 360
      Height = 30
      Caption = 'Modelo do servidor:'
    end
    object cbModeloPoly: TComboBox
      Left = 28
      Top = 174
      Width = 370
      Height = 48
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = cbModeloChange
    end
    object lblContextoTituloPoly: TLabel
      Left = 424
      Top = 142
      Width = 180
      Height = 30
      Caption = 'Contexto:'
    end
    object cbContextoPoly: TComboBox
      Left = 424
      Top = 174
      Width = 180
      Height = 48
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnChange = cbContextoChange
    end
  end
  object pnAcoes: TPanel
    Left = 28
    Top = 456
    Width = 1320
    Height = 146
    BevelOuter = bvNone
    BorderStyle = bsNone
    ParentColor = False
    StyleElements = []
    TabOrder = 2
    object btnIniciar: TButton
      Left = 0
      Top = 20
      Width = 256
      Height = 68
      Caption = '▶  Iniciar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -22
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnIniciarClick
    end
    object btnDesligar: TButton
      Left = 274
      Top = 20
      Width = 256
      Height = 68
      Caption = '■  Desligar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -22
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnDesligarClick
    end
    object btnAbrirApi: TButton
      Left = 578
      Top = 20
      Width = 222
      Height = 68
      Caption = '◎  Abrir API'
      Font.Charset = DEFAULT_CHARSET
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnAbrirApiClick
    end
    object btnCopiarLog: TButton
      Left = 818
      Top = 20
      Width = 222
      Height = 68
      Caption = '▣  Copiar log'
      Font.Charset = DEFAULT_CHARSET
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnCopiarLogClick
    end
    object btnPastaLogs: TButton
      Left = 1058
      Top = 20
      Width = 262
      Height = 68
      Caption = '▰  Pasta de logs'
      Font.Charset = DEFAULT_CHARSET
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnPastaLogsClick
    end
    object pbAtividade: TProgressBar
      Left = 0
      Top = 110
      Width = 1320
      Height = 28
      TabOrder = 2
    end
  end
  object lblRegistro: TLabel
    Left = 28
    Top = 620
    Width = 300
    Height = 36
    Caption = 'Registro'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object btnLimparLog: TButton
    Left = 1200
    Top = 612
    Width = 148
    Height = 42
    Caption = 'Limpar'
    Font.Charset = DEFAULT_CHARSET
    Font.Height = -18
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 8
    OnClick = btnLimparLogClick
  end
  object memoLog: TMemo
    Left = 28
    Top = 666
    Width = 1320
    Height = 322
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Consolas'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 9
    WordWrap = False
  end
  object pnRodape: TPanel
    Left = 2
    Top = 1018
    Width = 1364
    Height = 62
    BevelOuter = bvNone
    BorderStyle = bsSingle
    ParentColor = False
    StyleElements = []
    TabOrder = 3
    object lblRodapeEsq: TLabel
      Left = 28
      Top = 16
      Width = 800
      Height = 30
      Caption = 'Sistema pronto para uso.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblRodapeDir: TLabel
      Left = 1010
      Top = 16
      Width = 320
      Height = 30
      Alignment = taRightJustify
      Caption = 'Delphi 13.2  •  Strata AI v1.0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -18
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
  end
  object tmUi: TTimer
    Enabled = False
    Interval = 400
    OnTimer = tmUiTimer
    Left = 488
    Top = 12
  end
end
