inherited FrmFtrNFCe: TFrmFtrNFCe
  Caption = 'Filtros de NFC-e'
  ClientHeight = 413
  ClientWidth = 691
  OnClose = FormClose
  ExplicitWidth = 707
  ExplicitHeight = 452
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 353
    Width = 691
    ExplicitTop = 368
    ExplicitWidth = 607
    inherited btnCancelar: TcxButton
      Left = 434
      LookAndFeel.SkinName = ''
      ExplicitLeft = 346
    end
    inherited btnConfirmar: TcxButton
      Left = 562
      LookAndFeel.SkinName = ''
      ExplicitLeft = 474
    end
    inherited btnFechar: TcxButton
      Left = 563
      LookAndFeel.SkinName = ''
      ExplicitLeft = 475
    end
  end
  inherited pnlDados: TPanel
    Width = 691
    Height = 353
    ExplicitWidth = 607
    ExplicitHeight = 368
    inherited pgcManutencao: TPageControl
      Width = 691
      Height = 350
      OnChange = pgcManutencaoChange
      ExplicitWidth = 603
      ExplicitHeight = 364
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Filtros'
        ExplicitWidth = 683
        ExplicitHeight = 322
        inherited pnlDadosPrincipais: TPanel
          Width = 683
          Height = 322
          ParentFont = False
          ExplicitWidth = 595
          ExplicitHeight = 336
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 679
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitWidth = 591
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 125
              Height = 69
              Align = alLeft
              Caption = '| Status |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 32
                Width = 104
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'DIGITADA'
                  'GERADA'
                  'PENDENTE'
                  'TRANSMITIDA'
                  'ENVIADA EMAIL'
                  'CANCELADA')
                ItemIndex = 0
              end
            end
            object grpFormaEmissao: TGroupBox
              AlignWithMargins = True
              Left = 138
              Top = 7
              Width = 120
              Height = 69
              Align = alLeft
              Caption = '| Forma Emiss'#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbFormaEmissao: TJvComboBox
                Left = 10
                Top = 32
                Width = 100
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'NORMAL'
                  'OFF-LINE')
                ItemIndex = 0
              end
            end
            object grpNumeroNF: TGroupBox
              AlignWithMargins = True
              Left = 264
              Top = 7
              Width = 83
              Height = 69
              Align = alLeft
              Caption = '| N'#186' NFC-e |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object edtNumero: TcxTextEdit
                Left = 10
                Top = 32
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 63
              end
            end
            object grpDestinatario: TGroupBox
              AlignWithMargins = True
              Left = 348
              Top = 7
              Width = 114
              Height = 69
              Align = alRight
              Caption = '| Destinatario |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              ExplicitLeft = 264
              object cbbDestinatario: TJvComboBox
                Left = 10
                Top = 32
                Width = 94
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                OnChange = cbbDestinatarioChange
                Items.Strings = (
                  'TODOS'
                  'CLIENTE'
                  'FORNECEDOR')
                ItemIndex = 0
              end
            end
            object grpDataEmissao: TGroupBox
              AlignWithMargins = True
              Left = 468
              Top = 7
              Width = 200
              Height = 69
              Align = alRight
              Caption = '| Data Emiss'#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              ExplicitLeft = 384
              object lbl4: TLabel
                Left = 10
                Top = 23
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 103
                Top = 23
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtEmissaoInicial: TJvDateEdit
                Left = 10
                Top = 39
                Width = 87
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
                OnExit = edtEmissaoInicialExit
              end
              object edtEmissaoFinal: TJvDateEdit
                Left = 103
                Top = 39
                Width = 87
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 85
            Width = 675
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            ExplicitWidth = 591
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 665
              Height = 69
              Align = alClient
              Caption = '| Cliente |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 577
              object edtCodigoCliente: TJvComboEdit
                Left = 10
                Top = 32
                Width = 75
                Height = 21
                Alignment = taCenter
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
                Text = ''
                OnButtonClick = edtCodigoClienteButtonClick
                OnExit = edtCodigoClienteExit
              end
              object edtNomeCliente: TcxTextEdit
                Left = 90
                Top = 32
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
                Width = 565
              end
            end
          end
          object pnl3: TPanel
            Left = 2
            Top = 168
            Width = 675
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            ExplicitWidth = 591
            object grpFornecedor: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 665
              Height = 69
              Align = alClient
              Caption = '| Fornecedor |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 577
              object edtCodigoFornecedor: TJvComboEdit
                Left = 10
                Top = 32
                Width = 75
                Height = 21
                Alignment = taCenter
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
                Text = ''
                OnButtonClick = edtCodigoFornecedorButtonClick
                OnExit = edtCodigoFornecedorExit
              end
              object edtNomeFornecedor: TcxTextEdit
                Left = 90
                Top = 32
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
                Width = 565
              end
            end
          end
          object pnl4: TPanel
            Left = 2
            Top = 251
            Width = 675
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 3
            ExplicitWidth = 591
            object grpNaturezaOperação: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 665
              Height = 69
              Align = alClient
              Caption = '| Natureza de Opera'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 577
              object lbl1: TLabel
                Left = 10
                Top = 23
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
              object lbl2: TLabel
                Left = 90
                Top = 23
                Width = 27
                Height = 13
                Caption = 'CFOP'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 150
                Top = 23
                Width = 46
                Height = 13
                Caption = 'Descri'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDescricaoNatOp: TcxTextEdit
                Left = 147
                Top = 39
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
                TabOrder = 0
                Width = 508
              end
              object edtCFOP: TcxTextEdit
                Left = 89
                Top = 39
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
                TabOrder = 1
                Width = 54
              end
              object edtNaturezaOp: TJvComboEdit
                Left = 10
                Top = 39
                Width = 75
                Height = 21
                Alignment = taCenter
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                  AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                  325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                  106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                  379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                  00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                  9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                  A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                  FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                  DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                  FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                  D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                  F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                  C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                  FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                  DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                  B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                  FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                  D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                  C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                  BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                  F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                  A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                  E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                  6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                  9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                TabOrder = 2
                Text = ''
                OnButtonClick = edtNaturezaOpButtonClick
                OnExit = edtNaturezaOpExit
                OnKeyDown = edtNaturezaOpKeyDown
              end
            end
          end
        end
      end
      object tsProdutos: TTabSheet
        Caption = 'Produtos'
        ImageIndex = 1
        object grpSelecao: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 677
          Height = 330
          Align = alClient
          DoubleBuffered = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentDoubleBuffered = False
          ParentFont = False
          TabOrder = 0
          ExplicitWidth = 589
          object Label1: TLabel
            Left = 5
            Top = 4
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 78
            Top = 4
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtCodigoEscolha: TJvComboEdit
            Left = 5
            Top = 20
            Width = 71
            Height = 21
            Alignment = taCenter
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
            Text = ''
            OnButtonClick = edtCodigoEscolhaButtonClick
            OnExit = edtCodigoEscolhaExit
          end
          object edtNomeEscolha: TcxTextEdit
            Left = 78
            Top = 20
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
            Width = 515
          end
          object cxgrdCadastro: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 45
            Width = 667
            Height = 280
            Align = alBottom
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            ExplicitLeft = 3
            ExplicitTop = 47
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = dsSelecao
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'BOL_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BOL_VALOR_DOCUMENTO'
                end
                item
                  Kind = skCount
                  Column = cxgrdCadastroDBTableView1SEL_CODIGO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn
                Caption = 'C'#243'digo'
                DataBinding.FieldName = 'SEL_CODIGO'
                FooterAlignmentHorz = taCenter
                Width = 68
              end
              object cxgrdCadastroDBTableView1SEL_NOME: TcxGridDBColumn
                Caption = 'Descri'#231#227'o do Produto'
                DataBinding.FieldName = 'SEL_NOME'
                Width = 470
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
            end
          end
          object btnIncluirRegistro: TBitBtn
            Left = 595
            Top = 20
            Width = 25
            Height = 21
            Hint = 'Incluir registro'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36060000424D3606000000000000360000002800000020000000100000000100
              18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
              6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
              0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
              DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
              76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
              1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
              99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
              76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
              A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
              DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
              08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
              0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
              DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
              6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            NumGlyphs = 2
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = btnIncluirRegistroClick
          end
          object btnExcluirRegistro: TBitBtn
            Left = 621
            Top = 20
            Width = 25
            Height = 21
            Hint = 'Deletar registro selecionado'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36060000424D3606000000000000360000002800000020000000100000000100
              18000000000000060000C40E0000C40E00000000000000000000FF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
              9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
              00009A174AFD103BF400009AFF00FFFF00FFFF00FFFF00FF00009A002CF80031
              FE00009AFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A2A2A26B6B6BFF00FFFF
              00FFFF00FFFF00FF6B6B6B9999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
              00009A1A47F81A4CFF103BF400009AFF00FFFF00FF00009A002CF60031FE002C
              F600009AFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2A2A26B6B6BFF
              00FFFF00FF6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
              FF00FF00009A1C47F61A4CFF103BF400009A00009A002CF80031FE002CF60000
              9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9A9A9A2A2A26B
              6B6B6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FF00009A1D48F61D50FF103DFB0031FE0031FE002CF600009AFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2
              A2A2A2A2A29999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FF00009A1A4CFF1342FF103DFB0733F600009AFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
              A9A9A2A2A29999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FF00009A214CF81A4CFF1A47F81342FF00009AFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
              A9A9A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FF00009A2E5BF92E5BF9214CF8214CF81D50FF1D48F600009AFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1
              B1B1A9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FF00009A3664FA386BFF2E5BF900009A00009A2550F41D50FF2550F40000
              9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1BEBEBEA9A9A96B
              6B6B6B6B6BA9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
              00009A4071FA4071FA325DF100009AFF00FFFF00FF00009A2550F42659FF214C
              F800009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEBEBEBEA9A9A96B6B6BFF
              00FFFF00FF6B6B6BA2A2A2B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FF
              00009A497AFC3B66F300009AFF00FFFF00FFFF00FFFF00FF00009A2550F41D50
              FF00009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEB1B1B16B6B6BFF00FFFF
              00FFFF00FFFF00FF6B6B6BA9A9A9B1B1B16B6B6BFF00FFFF00FFFF00FFFF00FF
              FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
              9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            NumGlyphs = 2
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
            OnClick = btnExcluirRegistroClick
          end
          object btnLimpar: TBitBtn
            Left = 647
            Top = 20
            Width = 25
            Height = 21
            Hint = 'Limpar registros escolhidos.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36060000424D3606000000000000360000002800000020000000100000000100
              18000000000000060000C40E0000C40E00000000000000000000FF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FF2B90EF278DE7FF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAB
              ABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF2A8FEC278CED2489E42388DD1E84D5FF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9A8
              A8A8A2A2A29E9E9E979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FF298FD63DA2EB3EA3F0379CEA2186DA1A81D1187ECA157C
              C41177BBFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DB2B2B2B5
              B5B5AEAEAE9B9B9B9393938F8F8F8A8A8A848484FF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FF3CA2E158BDF260C4F93D9EE557BCF73398DF1E83CD1076
              BC0B73B40B72AF086FAAFF00FFFF00FFFF00FFFF00FFFF00FFACACACC3C3C3CA
              CACAAFAFAFC5C5C5A7A7A79393938484847D7D7D7B7B7B9F9F9FFF00FFFF00FF
              FF00FFFF00FF046B164AB0F953B7F72F87D163C7FB3D9EE55BBFFB55BAFA3499
              DE2D93D80F76B3066DA7FF00FFFF00FFFF00FFFF00FF7D7D7DBFBFBFC3C3C39E
              9E9ECDCDCDAFAFAFC9C9C9C5C5C5A7A7A7A0A0A07F7F7F9C9C9CFF00FFFF00FF
              FF00FF187D5F2B7A83046B162884DE3C99D9227BCE40A0EA5ABEFE4FB2F556B9
              FF56B9FF46AAF3FF00FFFF00FFFF00FFFF00FF9090907575757D7D7DA1A1A1A8
              A8A8969696B3B3B3CACACAC0C0C0C8C8C8C8C8C8BABABAFF00FFFF00FFFF00FF
              0F7D153CBE6131C64831C64831C648046B16046B162D87B63998E844A5F052B6
              FF52B5FFFF00FFFF00FFFF00FFFF00FF8C8C8C9B9B9B9999999999999999997D
              7D7D7D7D7D8F8F8FAEAEAEB8B8B8C6C6C6C6C6C6FF00FFFF00FFFF00FF158722
              31AF4A62F99250EB6F31C6481DA74623987631C64831C648046B16046B16FF00
              FFFF00FFFF00FFFF00FFFF00FF9494948E8E8ECBCBCBBBBBBB999999A8A8A8A3
              A3A39999999999997D7D7D7D7D7DFF00FFFF00FFFF00FFFF00FFFF00FF30AD48
              2BA6414FE77837D0531AB427029D01009B0010A41E32B97246A7ACFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FF8C8C8C868686B9B9B9A1A1A185858595959593
              9393A0A0A0939393979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              0A75102AAE3F22BC32049A060094000CA118027804027804FF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858A8A8A8D8D8D95959590909074
              7474838383838383FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              259E3942DC640B9F110077000278040B8717FF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FF7F7F7FADADAD7373738181818383838F
              8F8FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1D912C
              44DE680FA315006F00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FF9D9D9DAFAFAF7777777D7D7DFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF13831D43D964
              12AB1C007300FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FF919191ACACAC7C7C7C7F7F7FFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1C9A2A1AB127
              007900FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FF797979838383828282FF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF18A024027F04
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FF7A7A7A868686FF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            NumGlyphs = 2
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 5
            OnClick = btnLimparClick
          end
        end
      end
      object tsRecebimentos: TTabSheet
        Caption = 'Recebimento NFC-e'
        ImageIndex = 2
        object GroupBox1: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 677
          Height = 330
          Align = alClient
          DoubleBuffered = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentDoubleBuffered = False
          ParentFont = False
          TabOrder = 0
          ExplicitLeft = 6
          ExplicitTop = 6
          ExplicitWidth = 589
          object Label2: TLabel
            Left = 5
            Top = 4
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 78
            Top = 4
            Width = 126
            Height = 13
            Caption = 'Descri'#231#227'o do Recebimento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtCodigoEscolhaRec: TJvComboEdit
            Left = 5
            Top = 20
            Width = 71
            Height = 21
            Alignment = taCenter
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
            Text = ''
            OnButtonClick = edtCodigoEscolhaRecButtonClick
          end
          object edtNomeEscolhaRec: TcxTextEdit
            Left = 78
            Top = 20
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
            Width = 515
          end
          object cxgrdRecebimento: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 45
            Width = 667
            Height = 280
            Align = alBottom
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            ExplicitTop = 124
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = dsRecebimento
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'BOL_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BOL_VALOR_DOCUMENTO'
                end
                item
                  Kind = skCount
                  Column = cxgrdbclmnSEL_CODIGO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnSEL_CODIGO: TcxGridDBColumn
                Caption = 'C'#243'digo'
                DataBinding.FieldName = 'SEL_CODIGO'
                FooterAlignmentHorz = taCenter
                Width = 68
              end
              object cxgrdbclmnSEL_NOME: TcxGridDBColumn
                Caption = 'Descri'#231#227'o do Recebimento'
                DataBinding.FieldName = 'SEL_NOME'
                Width = 470
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object btnIncluirRegistroRec: TBitBtn
            Left = 595
            Top = 20
            Width = 25
            Height = 21
            Hint = 'Incluir registro'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36060000424D3606000000000000360000002800000020000000100000000100
              18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
              6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
              0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
              DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
              76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
              1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
              99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
              76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
              A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
              DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
              08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
              0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
              DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
              DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
              6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            NumGlyphs = 2
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = btnIncluirRegistroRecClick
          end
          object btnExcluirRegistroRec: TBitBtn
            Left = 621
            Top = 20
            Width = 25
            Height = 21
            Hint = 'Deletar registro selecionado'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36060000424D3606000000000000360000002800000020000000100000000100
              18000000000000060000C40E0000C40E00000000000000000000FF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
              9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
              00009A174AFD103BF400009AFF00FFFF00FFFF00FFFF00FF00009A002CF80031
              FE00009AFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A2A2A26B6B6BFF00FFFF
              00FFFF00FFFF00FF6B6B6B9999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
              00009A1A47F81A4CFF103BF400009AFF00FFFF00FF00009A002CF60031FE002C
              F600009AFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2A2A26B6B6BFF
              00FFFF00FF6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FF
              FF00FF00009A1C47F61A4CFF103BF400009A00009A002CF80031FE002CF60000
              9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9A9A9A2A2A26B
              6B6B6B6B6B9999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FF00009A1D48F61D50FF103DFB0031FE0031FE002CF600009AFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA2A2A2A9A9A9A2
              A2A2A2A2A29999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FF00009A1A4CFF1342FF103DFB0733F600009AFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
              A9A9A2A2A29999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FF00009A214CF81A4CFF1A47F81342FF00009AFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9A9
              A9A9A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FF00009A2E5BF92E5BF9214CF8214CF81D50FF1D48F600009AFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1
              B1B1A9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FF00009A3664FA386BFF2E5BF900009A00009A2550F41D50FF2550F40000
              9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1BEBEBEA9A9A96B
              6B6B6B6B6BA9A9A9B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
              00009A4071FA4071FA325DF100009AFF00FFFF00FF00009A2550F42659FF214C
              F800009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEBEBEBEA9A9A96B6B6BFF
              00FFFF00FF6B6B6BA2A2A2B1B1B1A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FF
              00009A497AFC3B66F300009AFF00FFFF00FFFF00FFFF00FF00009A2550F41D50
              FF00009AFF00FFFF00FFFF00FFFF00FF6B6B6BBEBEBEB1B1B16B6B6BFF00FFFF
              00FFFF00FFFF00FF6B6B6BA9A9A9B1B1B16B6B6BFF00FFFF00FFFF00FFFF00FF
              FF00FF00009A00009AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00009A0000
              9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            NumGlyphs = 2
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
            OnClick = btnExcluirRegistroRecClick
          end
          object btnLimparRec: TBitBtn
            Left = 647
            Top = 20
            Width = 25
            Height = 21
            Hint = 'Limpar registros escolhidos.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36060000424D3606000000000000360000002800000020000000100000000100
              18000000000000060000C40E0000C40E00000000000000000000FF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FF2B90EF278DE7FF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAB
              ABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FF2A8FEC278CED2489E42388DD1E84D5FF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9A8
              A8A8A2A2A29E9E9E979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FF298FD63DA2EB3EA3F0379CEA2186DA1A81D1187ECA157C
              C41177BBFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DB2B2B2B5
              B5B5AEAEAE9B9B9B9393938F8F8F8A8A8A848484FF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FF3CA2E158BDF260C4F93D9EE557BCF73398DF1E83CD1076
              BC0B73B40B72AF086FAAFF00FFFF00FFFF00FFFF00FFFF00FFACACACC3C3C3CA
              CACAAFAFAFC5C5C5A7A7A79393938484847D7D7D7B7B7B9F9F9FFF00FFFF00FF
              FF00FFFF00FF046B164AB0F953B7F72F87D163C7FB3D9EE55BBFFB55BAFA3499
              DE2D93D80F76B3066DA7FF00FFFF00FFFF00FFFF00FF7D7D7DBFBFBFC3C3C39E
              9E9ECDCDCDAFAFAFC9C9C9C5C5C5A7A7A7A0A0A07F7F7F9C9C9CFF00FFFF00FF
              FF00FF187D5F2B7A83046B162884DE3C99D9227BCE40A0EA5ABEFE4FB2F556B9
              FF56B9FF46AAF3FF00FFFF00FFFF00FFFF00FF9090907575757D7D7DA1A1A1A8
              A8A8969696B3B3B3CACACAC0C0C0C8C8C8C8C8C8BABABAFF00FFFF00FFFF00FF
              0F7D153CBE6131C64831C64831C648046B16046B162D87B63998E844A5F052B6
              FF52B5FFFF00FFFF00FFFF00FFFF00FF8C8C8C9B9B9B9999999999999999997D
              7D7D7D7D7D8F8F8FAEAEAEB8B8B8C6C6C6C6C6C6FF00FFFF00FFFF00FF158722
              31AF4A62F99250EB6F31C6481DA74623987631C64831C648046B16046B16FF00
              FFFF00FFFF00FFFF00FFFF00FF9494948E8E8ECBCBCBBBBBBB999999A8A8A8A3
              A3A39999999999997D7D7D7D7D7DFF00FFFF00FFFF00FFFF00FFFF00FF30AD48
              2BA6414FE77837D0531AB427029D01009B0010A41E32B97246A7ACFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FF8C8C8C868686B9B9B9A1A1A185858595959593
              9393A0A0A0939393979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              0A75102AAE3F22BC32049A060094000CA118027804027804FF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858A8A8A8D8D8D95959590909074
              7474838383838383FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              259E3942DC640B9F110077000278040B8717FF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FF7F7F7FADADAD7373738181818383838F
              8F8FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1D912C
              44DE680FA315006F00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FF9D9D9DAFAFAF7777777D7D7DFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF13831D43D964
              12AB1C007300FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FF919191ACACAC7C7C7C7F7F7FFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1C9A2A1AB127
              007900FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FF797979838383828282FF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF18A024027F04
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FF7A7A7A868686FF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            NumGlyphs = 2
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 5
            OnClick = btnLimparRecClick
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 56
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 216
    Top = 408
    PixelsPerInch = 96
  end
  object fdmSelecao: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 467
    Top = 237
    object fdqrySelecaoSEL_CODIGO: TIntegerField
      FieldName = 'SEL_CODIGO'
    end
    object fdqrySelecaoSEL_NOME: TStringField
      FieldName = 'SEL_NOME'
      Size = 255
    end
    object fdqrySelecaoSEL_CONTATO: TStringField
      FieldName = 'SEL_CONTATO'
      Size = 255
    end
  end
  object dsSelecao: TDataSource
    AutoEdit = False
    DataSet = fdmSelecao
    Left = 523
    Top = 237
  end
  object fdmRecebimento: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 123
    Top = 213
    object fdqryRecebimentoSEL_CODIGO: TIntegerField
      FieldName = 'SEL_CODIGO'
    end
    object fdqryRecebimentoSEL_NOME: TStringField
      FieldName = 'SEL_NOME'
      Size = 255
    end
    object fdqryRecebimentoSEL_CONTATO: TStringField
      FieldName = 'SEL_CONTATO'
      Size = 255
    end
  end
  object dsRecebimento: TDataSource
    AutoEdit = False
    DataSet = fdmRecebimento
    Left = 203
    Top = 213
  end
end
