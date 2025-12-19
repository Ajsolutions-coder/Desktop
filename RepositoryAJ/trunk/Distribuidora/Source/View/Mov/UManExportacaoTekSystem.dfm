inherited frmManExportacaoTekSystem: TfrmManExportacaoTekSystem
  Caption = 'Manuten'#231#227'o Exporta'#231#227'o Arquivos Notas Fiscais'
  ClientHeight = 241
  ClientWidth = 632
  ExplicitWidth = 644
  ExplicitHeight = 279
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 181
    Width = 632
    ExplicitTop = 169
    ExplicitWidth = 621
    inherited btnCancelar: TcxButton
      Left = 334
      Width = 148
      LookAndFeel.SkinName = ''
      ExplicitLeft = 323
      ExplicitWidth = 148
    end
    inherited btnConfirmar: TcxButton
      Left = 233
      LookAndFeel.SkinName = ''
      TabOrder = 2
      Visible = False
      ExplicitLeft = 222
    end
    inherited btnFechar: TcxButton
      Left = 482
      Width = 148
      LookAndFeel.SkinName = ''
      TabOrder = 4
      ExplicitLeft = 471
      ExplicitWidth = 148
    end
    object btnGerarArquivo: TBitBtn
      Left = 329
      Top = 8
      Width = 148
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Gerar Arquivo [F12]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        02050000424D0205000000000000C20200002800000018000000180000000100
        08000000000040020000120B0000120B0000A3000000A3000000CBC9E400CCC3
        DB00CBBED000FF00FF00CAB9C500C1A6AE00FFFEFE00A4787400A2767300A679
        7400A97F7900BC989300AA807900C5A7A200B2867D00AF847B00AD827A00B381
        7500B88B7F00B4897E00BD928500D5B5AB00C2948300BE918100BB8F8000EBDB
        D500FBF5F300F1E7E300F8F3F100C9967F00CC9D8700C99A8600C5988400D6B3
        A300DFC2B500F4EBE700CFA08800E9D2C600D8A78C00D6A58B00D2A38900D59E
        7E00DAA48200DCA68500D9A48300DBA98900DEAD8E00DCAB8D00DAAA8D00E4BA
        A100F3DED100F6E9E100DAA27E00E7C6B000EACDBA00FAF4F000FFFCFA00EED9
        CA00FEF2E800FEE2C800FEE5CE00FEECDC00FEEFE100FAEBDD00FFF6EE00FFF8
        F200FDDBBA00FDE4CC00FCE4CC00FFEAD500FEE9D500FEEBD900FFF1E300FEF0
        E200FFF5EB00FFF7EF00FFFBF700FFFCF900FFFDFB00FFFEFD00FFD09C00FFD1
        9E00FFD2A000FFD2A100FFD3A200FFD3A300FFD4A400FFD5A700FFD6AA00FFD8
        AC00FFD8AD00FFDAB100FFDBB300FFDCB600FFDEB900FFDEBA00FFDFBC00FFE1
        C000FFE4C700FFE5C900FFE6CB00FFE7CD00FFE8CE00FFE9D100FDE8D200FFEB
        D500FFEDD900FFF0E000FFF3E600FEF4E900FFD29D00FFD5A300FFD6A700FFD7
        A900FFDAAD00FFDAB000FFDBB200FFDCB400FFDDB600FFE0BC00FFE1BC00FFE1
        BF00FFE2C100FFE3C300FFEAD100FFEAD200FFEDD800FFF0DF00FFF2E200FFF3
        E500FFF5E900FEF7EF00FFFAF400FEF9F300FFDCB000FFEFDB00FFF5E800FEFA
        F500FBAB3700FBD39800FAD7A600FFE7C500FFE9CA00FFF8EE00FFFBF500FFED
        D100FFF3DF00FFF6E600FFF9E700FFF9E100FFFEF100FFFFE600FFFFEA00FFFF
        F400FFFFF700FFFFF900FFFFFB00FFFFFC00FFFFFE0000009A00CCCCEB00FFFF
        FF00000000000303030303030311110303030303030303030303030303030303
        0303030311117811111103030303030303030303030303030303030311911191
        91781109030303030303030303030303030303080A1111111111111111111111
        1111111111030303030303070A918E8D78757270535050505050505011030303
        030303080C91440542427586726F6E6E6E6E6E6E110303030303100B1095439F
        3B8D11111111111111111150110303030303100D0F9468043C8E765C735A5857
        5654525111030303030310210E94479F46911111111111111111115511030303
        0314192113993E023D92627B61775F5D747359711103030303141921129D3A9F
        49921111111111111111115B110303030314151B189E40016D936A697C666462
        7B79605E110303031D9E211C17A1859F83961111111111111111117A11030303
        1D9E219E16A14D00899A826C486B877E45676563110303031D2321A120A14F9F
        389C1111111111111111117D11030329332522A11FA1A1A006A14C84414B4A88
        81807F971103032C373139A11EA1A19FA1A11111111111111111119711032C35
        A13133A124A1A1A0A1A1A1A1A1A19B969A99989711032C32A1311AA128A1A1A1
        A1A1A1A14E908F8F9797979711032B343231A1A127A1A1A1A1A1A1A1A14E909B
        11111111110303032D36A1A126A1A1A1A1A1A1A1A1A19DA1118B8B8B8A030303
        342A393F30A1A1A1A1A1A1A1A1A1A1A1118B8C8A0303030303032A3F2FA1A1A1
        A1A1A1A1A1A1A1A1118B8A0303030303030303342E2A2A2A2A2A2A2A2A2A2A2A
        118A03030303}
      ParentFont = False
      TabOrder = 0
      OnClick = btnGerarArquivoClick
      ExplicitLeft = 318
    end
  end
  inherited pnlDados: TPanel
    Width = 632
    Height = 181
    ExplicitWidth = 621
    ExplicitHeight = 169
    inherited pgcManutencao: TPageControl
      Width = 628
      Height = 177
      ExplicitWidth = 617
      ExplicitHeight = 165
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 620
        ExplicitHeight = 149
        inherited pnlDadosPrincipais: TPanel
          Width = 620
          Height = 149
          ExplicitWidth = 609
          ExplicitHeight = 137
          object lbl1: TLabel
            Left = 10
            Top = 18
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 399
            Top = 18
            Width = 101
            Height = 13
            Caption = 'Data e Hora Gera'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl4: TLabel
            Left = 185
            Top = 18
            Width = 48
            Height = 13
            Caption = 'Data Final'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl5: TLabel
            Left = 76
            Top = 18
            Width = 53
            Height = 13
            Caption = 'Data Inicial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl6: TLabel
            Left = 10
            Top = 61
            Width = 81
            Height = 13
            Caption = 'Caminho Arquivo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl2: TLabel
            Left = 10
            Top = 104
            Width = 36
            Height = 13
            Caption = 'Usu'#225'rio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl7: TLabel
            Left = 76
            Top = 104
            Width = 66
            Height = 13
            Caption = 'Nome Usu'#225'rio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl8: TLabel
            Left = 296
            Top = 17
            Width = 43
            Height = 13
            Caption = 'Filtra por'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtETS_ID: TcxDBTextEdit
            Left = 10
            Top = 34
            DataBinding.DataField = 'ETS_ID'
            DataBinding.DataSource = DMExportacaoTekSystem.dsTB_EXPORTACAO
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 60
          end
          object dbedtETS_DATA_GERACAO: TcxDBTextEdit
            Left = 399
            Top = 34
            DataBinding.DataField = 'ETS_DATA_GERACAO'
            DataBinding.DataSource = DMExportacaoTekSystem.dsTB_EXPORTACAO
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 211
          end
          object dbedtETS_DATA_FINAL: TJvDBDateEdit
            Left = 185
            Top = 34
            Width = 105
            Height = 21
            DataField = 'ETS_DATA_FINAL'
            DataSource = DMExportacaoTekSystem.dsTB_EXPORTACAO
            CheckOnExit = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 2
            DisabledTextColor = clWindowText
          end
          object dbedtETS_DATA_INICIAL: TJvDBDateEdit
            Left = 76
            Top = 34
            Width = 103
            Height = 21
            DataField = 'ETS_DATA_INICIAL'
            DataSource = DMExportacaoTekSystem.dsTB_EXPORTACAO
            CheckOnExit = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 1
            DisabledTextColor = clWindowText
          end
          object dbedtETS_USUARIO: TcxDBTextEdit
            Left = 10
            Top = 120
            DataBinding.DataField = 'ETS_USUARIO'
            DataBinding.DataSource = DMExportacaoTekSystem.dsTB_EXPORTACAO
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 6
            Width = 60
          end
          object edtNomeUsuario: TcxTextEdit
            Left = 76
            Top = 120
            AutoSize = False
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taLeftJustify
            Properties.CharCase = ecUpperCase
            Properties.HideSelection = False
            Properties.ReadOnly = True
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.TextStyle = []
            Style.IsFontAssigned = True
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            StyleDisabled.TextStyle = []
            TabOrder = 7
            Height = 21
            Width = 534
          end
          object dbcbbETS_CAMINHO: TJvDBComboEdit
            Left = 10
            Top = 77
            Width = 600
            Height = 21
            CharCase = ecUpperCase
            DataField = 'ETS_CAMINHO'
            DataSource = DMExportacaoTekSystem.dsTB_EXPORTACAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageKind = ikEllipsis
            ParentFont = False
            TabOrder = 5
            OnButtonClick = dbcbbETS_CAMINHOButtonClick
          end
          object dbcbbETS_TIPO: TJvDBComboBox
            Left = 296
            Top = 34
            Width = 97
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'ETS_TIPO'
            DataSource = DMExportacaoTekSystem.dsTB_EXPORTACAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'TODOS'
              'ENTRADA'
              'SAIDA')
            ParentFont = False
            TabOrder = 3
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'T'
              'E'
              'S')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 288
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object dlgOpen: TOpenDialog
    Left = 344
    Top = 104
  end
  object jvSelectDirectory: TJvSelectDirectory
    ClassicDialog = False
    Left = 432
    Top = 98
  end
end
