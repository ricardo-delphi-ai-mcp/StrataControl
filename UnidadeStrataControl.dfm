object FormularioStrataControl: TfFormularioStrataControl
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Controle Strata / PolyStrata'
  ClientHeight = 850
  ClientWidth = 980
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -22
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesigned
  KeyPreview = True
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  TextHeight = 27
  object lblTituloApp: TLabel
    Left = 20
    Top = 10
    Width = 600
    Height = 30
    Caption = 'Strata AI Control Panel'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -22
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblSubtitulo: TLabel
    Left = 20
    Top = 44
    Width = 720
    Height = 24
    Caption = 'Gerencie seus servidores de IA de forma simples e eficiente'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object pnStrata: TPanel
    Left = 20
    Top = 74
    Width = 464
    Height = 240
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
      Height = 240
      BevelOuter = bvNone
      ParentColor = False
      StyleElements = []
      TabOrder = 0
      OnClick = rgServidorClick
    end
    object lblTituloStrata: TLabel
      Left = 28
      Top = 14
      Width = 420
      Height = 30
      Caption = 'Strata Oficial'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -22
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = rgServidorClick
    end
    object lblStatusStrata: TLabel
      Left = 28
      Top = 54
      Width = 420
      Height = 32
      AutoSize = False
      Caption = 'Strata oficial: verificando...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -22
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = rgServidorClick
    end
    object lblModeloTituloStrata: TLabel
      Left = 28
      Top = 96
      Width = 420
      Height = 27
      Caption = 'Modelo do servidor:'
    end
    object cbModeloStrata: TComboBox
      Left = 28
      Top = 124
      Width = 420
      Height = 34
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = cbModeloChange
    end
    object lblContextoTituloStrata: TLabel
      Left = 28
      Top = 166
      Width = 200
      Height = 27
      Caption = 'Contexto:'
    end
    object cbContextoStrata: TComboBox
      Left = 28
      Top = 194
      Width = 200
      Height = 34
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnChange = cbContextoChange
    end
  end
  object pnPoly: TPanel
    Left = 496
    Top = 74
    Width = 464
    Height = 240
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
      Height = 240
      BevelOuter = bvNone
      ParentColor = False
      StyleElements = []
      TabOrder = 0
      OnClick = rgServidorClick
    end
    object lblTituloPoly: TLabel
      Left = 28
      Top = 14
      Width = 420
      Height = 30
      Caption = 'PolyStrata'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -22
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = rgServidorClick
    end
    object lblStatusPoly: TLabel
      Left = 28
      Top = 54
      Width = 420
      Height = 32
      AutoSize = False
      Caption = 'PolyStrata: verificando...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -22
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = rgServidorClick
    end
    object lblModeloTituloPoly: TLabel
      Left = 28
      Top = 96
      Width = 420
      Height = 27
      Caption = 'Modelo do servidor:'
    end
    object cbModeloPoly: TComboBox
      Left = 28
      Top = 124
      Width = 420
      Height = 34
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = cbModeloChange
    end
    object lblContextoTituloPoly: TLabel
      Left = 28
      Top = 166
      Width = 200
      Height = 27
      Caption = 'Contexto:'
    end
    object cbContextoPoly: TComboBox
      Left = 28
      Top = 194
      Width = 200
      Height = 34
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnChange = cbContextoChange
    end
  end
  object pnAcoes: TPanel
    Left = 20
    Top = 328
    Width = 940
    Height = 144
    BevelOuter = bvNone
    BorderStyle = bsSingle
    ParentColor = False
    StyleElements = []
    TabOrder = 2
    object btnIniciar: TButton
      Left = 14
      Top = 14
      Width = 210
      Height = 66
      Caption = 'Iniciar'
      TabOrder = 0
      OnClick = btnIniciarClick
    end
    object btnDesligar: TButton
      Left = 240
      Top = 14
      Width = 210
      Height = 66
      Caption = 'Desligar'
      TabOrder = 1
      OnClick = btnDesligarClick
    end
    object btnAbrirApi: TButton
      Left = 466
      Top = 25
      Width = 130
      Height = 44
      Caption = 'Abrir API'
      TabOrder = 3
      OnClick = btnAbrirApiClick
    end
    object btnCopiarLog: TButton
      Left = 612
      Top = 25
      Width = 130
      Height = 44
      Caption = 'Copiar log'
      TabOrder = 4
      OnClick = btnCopiarLogClick
    end
    object btnPastaLogs: TButton
      Left = 758
      Top = 25
      Width = 150
      Height = 44
      Caption = 'Pasta de logs'
      TabOrder = 5
      OnClick = btnPastaLogsClick
    end
    object pbAtividade: TProgressBar
      Left = 14
      Top = 96
      Width = 912
      Height = 32
      TabOrder = 2
    end
  end
  object lblRegistro: TLabel
    Left = 20
    Top = 488
    Width = 120
    Height = 27
    Caption = 'Registro:'
  end
  object btnLimparLog: TButton
    Left = 834
    Top = 480
    Width = 126
    Height = 36
    Caption = 'Limpar'
    TabOrder = 8
    OnClick = btnLimparLogClick
  end
  object memoLog: TMemo
    Left = 20
    Top = 524
    Width = 940
    Height = 250
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Consolas'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 9
    WordWrap = True
  end
  object pnRodape: TPanel
    Left = 20
    Top = 786
    Width = 940
    Height = 44
    BevelOuter = bvNone
    BorderStyle = bsSingle
    ParentColor = False
    StyleElements = []
    TabOrder = 3
    object lblRodapeEsq: TLabel
      Left = 14
      Top = 8
      Width = 600
      Height = 27
      Caption = 'Sistema pronto para uso.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblRodapeDir: TLabel
      Left = 640
      Top = 8
      Width = 286
      Height = 27
      Alignment = taRightJustify
      Caption = 'Delphi 13.2 - Strata AI v1.0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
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
