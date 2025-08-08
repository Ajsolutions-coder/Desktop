inherited frmManFinanceiroTekSystem: TfrmManFinanceiroTekSystem
  Caption = 'Manuten'#231#227'o Exporta'#231#227'o Arquivos Financeiro'
  ClientHeight = 371
  ClientWidth = 652
  OnClose = FormClose
  ExplicitWidth = 658
  ExplicitHeight = 400
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 325
    Width = 652
    ExplicitTop = 495
    ExplicitWidth = 652
    inherited btnFechar: TBitBtn
      Left = 498
      Width = 148
      TabOrder = 3
      ExplicitLeft = 498
      ExplicitWidth = 148
    end
    inherited btnCancelar: TBitBtn
      Left = 498
      Top = 7
      Width = 148
      ExplicitLeft = 498
      ExplicitTop = 7
      ExplicitWidth = 148
    end
    inherited btnConfirmar: TBitBtn
      Left = 82
      Top = 75
      Visible = False
      ExplicitLeft = 82
      ExplicitTop = 75
    end
    object btnGerarArquivo: TBitBtn
      Left = 347
      Top = 7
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
    end
  end
  inherited pnlDados: TPanel
    Width = 652
    Height = 325
    ExplicitWidth = 652
    ExplicitHeight = 495
    inherited pgcManutencao: TPageControl
      Width = 648
      Height = 321
      ExplicitWidth = 648
      ExplicitHeight = 491
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 640
        ExplicitHeight = 463
        inherited pnlDadosPrincipais: TPanel
          Width = 640
          Height = 293
          ExplicitWidth = 640
          ExplicitHeight = 298
          object lbl9: TLabel
            Left = 10
            Top = 475
            Width = 44
            Height = 13
            Caption = 'Gerencial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbcbbETS_GERENCIAL: TJvDBComboBox
            Left = 10
            Top = 492
            Width = 60
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'ETS_GERENCIAL'
            DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'SIM'
              'N'#195'O')
            ParentFont = False
            TabOrder = 3
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'S'
              'N')
            Visible = False
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object pnl2: TPanel
            Left = 2
            Top = 85
            Width = 636
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 622
              Height = 69
              Align = alClient
              Caption = '| Conv'#234'nio |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                622
                69)
              object lbl10: TLabel
                Left = 306
                Top = 18
                Width = 45
                Height = 13
                Caption = 'Conv'#234'nio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl11: TLabel
                Left = 407
                Top = 18
                Width = 38
                Height = 13
                Caption = 'Ag'#234'ncia'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl12: TLabel
                Left = 499
                Top = 18
                Width = 59
                Height = 13
                Caption = 'N'#186' da Conta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDescricaoConvenio: TcxTextEdit
                Left = 57
                Top = 34
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 243
              end
              object edtConvenio: TcxTextEdit
                Left = 306
                Top = 34
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Width = 95
              end
              object edtAgencia: TcxTextEdit
                Left = 407
                Top = 34
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 3
                Width = 86
              end
              object edtConta: TcxTextEdit
                Left = 499
                Top = 34
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 4
                Width = 113
              end
              object dbedtETS_BANCO: TJvDBComboEdit
                Left = 10
                Top = 34
                Width = 44
                Height = 21
                DataField = 'ETS_BANCO'
                DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                  BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                  2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                  00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                  B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                  EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                  FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                  C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                  FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                  E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                  C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                  C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                  DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                  86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                ParentFont = False
                TabOrder = 0
                OnButtonClick = dbedtETS_BANCOButtonClick
                OnExit = dbedtETS_BANCOExit
                OnKeyDown = dbedtETS_BANCOKeyDown
              end
            end
          end
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 636
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 622
              Height = 69
              Align = alClient
              Caption = '| Dados |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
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
              object lbl5: TLabel
                Left = 62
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
              object lbl4: TLabel
                Left = 162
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
              object lbl8: TLabel
                Left = 264
                Top = 18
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
              object lbl13: TLabel
                Left = 513
                Top = 18
                Width = 41
                Height = 13
                Caption = 'Situa'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label1: TLabel
                Left = 394
                Top = 18
                Width = 64
                Height = 13
                Caption = 'Tipo da Baixa'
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
                DataBinding.DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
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
                Width = 46
              end
              object dbedtETS_DATA_INICIAL: TJvDBDateEdit
                Left = 62
                Top = 34
                Width = 94
                Height = 21
                DataField = 'ETS_DATA_INICIAL'
                DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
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
              object dbedtETS_DATA_FINAL: TJvDBDateEdit
                Left = 162
                Top = 34
                Width = 96
                Height = 21
                DataField = 'ETS_DATA_FINAL'
                DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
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
              object dbcbbETS_TIPO: TJvDBComboBox
                Left = 264
                Top = 34
                Width = 124
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'ETS_TIPO'
                DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'CONTAS A RECEBER'
                  'CONTAS A PAGAR')
                ParentFont = False
                TabOrder = 3
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'R'
                  'P')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbETS_SITUACAO: TJvDBComboBox
                Left = 513
                Top = 34
                Width = 99
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'ETS_SITUACAO'
                DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'TODOS'
                  'ANTECIPADOS'
                  'LIQUIDADOS')
                ParentFont = False
                TabOrder = 5
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'T'
                  'A'
                  'L')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbETS_TIPO_BAIXA: TJvDBComboBox
                Left = 394
                Top = 34
                Width = 113
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'ETS_TIPO_BAIXA'
                DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'BORDER'#212
                  'MANUAL'
                  'RETORNO')
                ParentFont = False
                TabOrder = 4
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'B'
                  'M'
                  'R')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
                OnChange = dbcbbETS_TIPO_BAIXAChange
              end
            end
          end
          object pnl3: TPanel
            Left = 2
            Top = 168
            Width = 636
            Height = 124
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            object grp2: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 622
              Height = 110
              Align = alClient
              Caption = '| Diversos |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl6: TLabel
                Left = 10
                Top = 18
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
                Top = 60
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
                Top = 60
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
              object lbl3: TLabel
                Left = 501
                Top = 60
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
              object dbcbbETS_CAMINHO: TJvDBComboEdit
                Left = 10
                Top = 34
                Width = 602
                Height = 21
                CharCase = ecUpperCase
                DataField = 'ETS_CAMINHO'
                DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ImageKind = ikEllipsis
                ParentFont = False
                TabOrder = 0
              end
              object dbedtETS_USUARIO: TcxDBTextEdit
                Left = 10
                Top = 76
                DataBinding.DataField = 'ETS_USUARIO'
                DataBinding.DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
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
                TabOrder = 1
                Width = 60
              end
              object edtNomeUsuario: TcxTextEdit
                Left = 76
                Top = 76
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
                TabOrder = 2
                Height = 21
                Width = 419
              end
              object dbedtETS_DATA_GERACAO: TcxDBTextEdit
                Left = 501
                Top = 76
                DataBinding.DataField = 'ETS_DATA_GERACAO'
                DataBinding.DataSource = DMFinanceiroTekSystem.dsTB_EXPORTACAO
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
                TabOrder = 3
                Width = 111
              end
            end
          end
        end
        object pnlGrid: TPanel
          Left = 48
          Top = 354
          Width = 640
          Height = 165
          Enabled = False
          TabOrder = 1
          Visible = False
          object cxgrdGrade: TcxGrid
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 632
            Height = 157
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 9
            ExplicitTop = 31
            object cxgrdbtblvwCores: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMFinanceiroTekSystem.dsLISTA_PGTO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDG_GRADE'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'ESTOQUE_GRADE'
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnCoresCBC_PLANO_CONTAS: TcxGridDBColumn
                Caption = 'DEBITO'
                DataBinding.FieldName = 'CBC_PLANO_CONTAS'
                Width = 95
              end
              object cxgrdbclmnCoresETSC_CONTA_CAIXA: TcxGridDBColumn
                Caption = 'CREDITO'
                DataBinding.FieldName = 'ETSC_CONTA_CAIXA'
                Width = 95
              end
              object cxgrdbclmnCoresBOLR_DT_BAIXA: TcxGridDBColumn
                Caption = 'DATA'
                DataBinding.FieldName = 'BOLR_DT_BAIXA'
                Width = 33
              end
              object cxgrdbclmnCoresPAG_DOCUMENTO: TcxGridDBColumn
                Caption = 'DOCUMENTO'
                DataBinding.FieldName = 'PAG_DOCUMENTO'
                Width = 196
              end
              object cxgrdbclmnCoresBOLR_VALOR_RECEBIDO: TcxGridDBColumn
                Caption = 'VALOR'
                DataBinding.FieldName = 'BOLR_VALOR_RECEBIDO'
                Width = 95
              end
              object cxgrdbclmnCoresCBC_PLANO_CONTAS_PADRAO: TcxGridDBColumn
                Caption = 'HISTORICO'
                DataBinding.FieldName = 'CBC_PLANO_CONTAS_PADRAO'
                Width = 63
              end
              object cxgrdbclmnCoresFOR_CNPJ_CPF: TcxGridDBColumn
                Caption = 'PARTCIPANTE'
                DataBinding.FieldName = 'FOR_CNPJ_CPF'
                Width = 200
              end
            end
            object cxgrdlvl3: TcxGridLevel
              GridView = cxgrdbtblvwCores
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 208
    Top = 518
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 128
    Top = 518
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 128
    Top = 544
    PixelsPerInch = 96
  end
  object dlgOpen: TOpenDialog
    Left = 144
    Top = 511
  end
  object jvSelectDirectory: TJvSelectDirectory
    ClassicDialog = False
    Left = 208
    Top = 513
  end
end
