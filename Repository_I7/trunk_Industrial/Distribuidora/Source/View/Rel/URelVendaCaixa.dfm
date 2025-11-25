inherited FrmRelVendaCaixa: TFrmRelVendaCaixa
  Caption = 'Relat'#243'rio de Vendas por Caixas'
  ClientWidth = 628
  ExplicitWidth = 634
  ExplicitHeight = 452
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Width = 628
    ExplicitWidth = 628
    inherited btnCancelar: TBitBtn
      Left = 370
      Top = 6
      ExplicitLeft = 370
      ExplicitTop = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 498
      Top = 6
      OnClick = btnConfirmarClick
      ExplicitLeft = 498
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 628
    ExplicitWidth = 628
    inherited pgcManutencao: TPageControl
      Width = 624
      ExplicitWidth = 624
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 616
        ExplicitHeight = 345
        inherited pnlFiltros: TPanel
          Width = 616
          ExplicitWidth = 616
          object pnlTopo: TPanel
            Left = 2
            Top = 2
            Width = 612
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 131
              Height = 69
              Align = alLeft
              Caption = '| Status |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 32
                Width = 113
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
                  'DIGITADOS'
                  'FATURADOS'
                  'CANCELADOS'
                  'IMPORTADOS')
                ItemIndex = 0
              end
            end
            object grpFechamento: TGroupBox
              AlignWithMargins = True
              Left = 144
              Top = 7
              Width = 101
              Height = 69
              Align = alLeft
              Caption = '| Fechamento |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object edtFechamento: TcxTextEdit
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
                Width = 82
              end
            end
            object grpPerido: TGroupBox
              AlignWithMargins = True
              Left = 373
              Top = 7
              Width = 232
              Height = 69
              Align = alClient
              Caption = '| Informe o Per'#237'odo da Consulta |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              object lbl1: TLabel
                Left = 10
                Top = 17
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 119
                Top = 17
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 32
                Width = 103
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
              end
              object edtDataFinal: TJvDateEdit
                Left = 119
                Top = 32
                Width = 103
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
            object grpSistema: TGroupBox
              AlignWithMargins = True
              Left = 703
              Top = 8
              Width = 81
              Height = 69
              Caption = '| Sistema |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              Visible = False
              object cbbSistema: TJvComboBox
                Left = 10
                Top = 32
                Width = 60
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
                Text = 'N'#195'O'
                Items.Strings = (
                  'SIM'
                  'N'#195'O')
                ItemIndex = 1
              end
            end
            object grpTipoData: TGroupBox
              AlignWithMargins = True
              Left = 251
              Top = 7
              Width = 116
              Height = 69
              Align = alLeft
              Caption = '| Tipo Data |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object cbbTipoData: TJvComboBox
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
                Text = 'FATURAMENTO'
                Items.Strings = (
                  'FATURAMENTO'
                  'EMISS'#195'O')
                ItemIndex = 0
              end
            end
          end
          object pnlCaixa: TPanel
            Left = 2
            Top = 168
            Width = 612
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            object grpCaixa: TGroupBox
              AlignWithMargins = True
              Left = 350
              Top = 7
              Width = 255
              Height = 69
              Align = alClient
              Caption = '| Caixa |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              DesignSize = (
                255
                69)
              object edtCaixa: TJvComboEdit
                Left = 10
                Top = 32
                Width = 88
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
                OnButtonClick = edtCaixaButtonClick
                OnExit = edtCaixaExit
              end
              object edtDescricaoCaixa: TcxTextEdit
                Left = 104
                Top = 32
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
                Width = 141
              end
            end
            object grpVendedor: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 337
              Height = 69
              Align = alLeft
              Caption = '| Vendedor |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                337
                69)
              object edtCodigoVendedor: TJvComboEdit
                Left = 10
                Top = 32
                Width = 88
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
                OnButtonClick = edtCodigoVendedorButtonClick
                OnExit = edtCodigoVendedorExit
              end
              object edtNomeVendedor: TcxTextEdit
                Left = 104
                Top = 32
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
                Width = 226
              end
            end
          end
          object pnlUsuario: TPanel
            Left = 2
            Top = 251
            Width = 612
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 3
            object grpProduto: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 482
              Height = 69
              Align = alClient
              Caption = '| Usu'#225'rio |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                482
                69)
              object edtUsuario: TJvComboEdit
                Left = 10
                Top = 32
                Width = 88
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
                OnButtonClick = edtUsuarioButtonClick
                OnExit = edtUsuarioExit
              end
              object edtNomeUsuario: TcxTextEdit
                Left = 104
                Top = 32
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
                Width = 370
              end
            end
            object grpResumo: TGroupBox
              AlignWithMargins = True
              Left = 495
              Top = 7
              Width = 110
              Height = 69
              Align = alRight
              Caption = '| Mostrar Pgto  |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbResumo: TJvComboBox
                Left = 10
                Top = 32
                Width = 90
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
                Text = 'N'#195'O'
                Items.Strings = (
                  'SIM'
                  'N'#195'O')
                ItemIndex = 1
              end
            end
          end
          object pnlCliente: TPanel
            Left = 2
            Top = 85
            Width = 612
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
              Width = 598
              Height = 69
              Align = alClient
              Caption = '| Cliente |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object edtCodigoCliente: TJvComboEdit
                Left = 10
                Top = 34
                Width = 88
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
                TabOrder = 0
                Text = ''
                OnButtonClick = edtCodigoClienteButtonClick
                OnExit = edtCodigoClienteExit
              end
              object edtNomeCliente: TcxTextEdit
                Left = 104
                Top = 34
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 484
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 616
        ExplicitHeight = 345
        inherited pnlConfRDPrint: TPanel
          Width = 616
          ExplicitWidth = 616
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    OnNewPage = RDprintNewPage
    Left = 296
    Top = 368
  end
  object fdqryRel_Venda_Caixa: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'WITH resumo_vendas AS ('
      '    SELECT '
      '        tb_orcamento.orc_empresa,'
      
        '        COUNT(DISTINCT CAST(tb_orcamento.orc_dt_faturamento AS D' +
        'ATE)) AS dias_trabalhados, -- Contar dias distintos com vendas'
      
        '        SUM(tb_orcamento.orc_valor_total) AS total_vendas, -- So' +
        'ma total das vendas'
      
        '        SUM(tb_orcamento.orc_nr_itens) AS total_itens, -- Soma t' +
        'otal dos itens vendidos'
      
        '        COUNT(tb_orcamento.orc_id) AS total_vendas_realizadas --' +
        ' Contagem de vendas'
      '    FROM tb_orcamento'
      '    WHERE tb_orcamento.orc_empresa = :orc_empresa'
      '        AND tb_orcamento.orc_status <> '#39'C'#39' -- Ignora cancelados'
      
        '        AND CAST(tb_orcamento.orc_dt_faturamento AS DATE) BETWEE' +
        'N '#39'11/01/2024'#39' AND '#39'11/30/2024'#39
      '    group by 1'
      ')'
      'SELECT  '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_valor_troco,'
      '    CASE tb_orcamento.orc_status '
      '        WHEN '#39'D'#39' THEN '#39'DIGITADO'#39
      '        WHEN '#39'F'#39' THEN '#39'FECHADO'#39
      '        WHEN '#39'I'#39' THEN '#39'IMPORTADO'#39
      '        WHEN '#39'C'#39' THEN '#39'CANCELADO'#39
      '    END AS orc_status,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_ecf,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    CASE '
      '        WHEN TRIM(tb_cliente.cli_fantasia_apelido) <> '#39#39' '
      '        THEN tb_cliente.cli_fantasia_apelido'
      '        ELSE tb_cliente.cli_rsocial_nome'
      '    END AS cli_fantasia_apelido,'
      '    tb_cliente.cli_rsocial_nome,'
      '    CASE :tipo_data '
      '        WHEN '#39'E'#39' THEN tb_orcamento.orc_dt_emissao'
      
        '        WHEN '#39'F'#39' THEN CAST(tb_orcamento.orc_dt_faturamento AS DA' +
        'TE)'
      '    END AS orc_dt_emissao,'
      '    tb_ecf.ecf_descricao,'
      '    '
      '    -- M'#233'dia de itens por venda'
      
        '    (SELECT total_itens / NULLIF(total_vendas_realizadas, 0) FRO' +
        'M resumo_vendas) AS media_itens_por_venda,'
      ''
      '    -- Dias trabalhados'
      
        '    (SELECT dias_trabalhados FROM resumo_vendas) AS dias_trabalh' +
        'ados,'
      ''
      
        '    -- M'#233'dia vendida por dia (valor total das vendas dividido pe' +
        'los dias trabalhados)'
      
        '    (SELECT total_vendas / NULLIF(dias_trabalhados, 0) FROM resu' +
        'mo_vendas) AS media_vendas_por_dia,'
      ''
      
        '    -- M'#233'dia do ticket de vendas (valor total do m'#234's dividido pe' +
        'lo n'#250'mero de vendas)'
      
        '    (SELECT total_vendas / NULLIF(total_vendas_realizadas, 0) FR' +
        'OM resumo_vendas) AS media_ticket_venda'
      ''
      'FROM tb_orcamento'
      
        'LEFT JOIN tb_vendedor ON (tb_orcamento.orc_empresa = tb_vendedor' +
        '.vdr_empresa) '
      '    AND (tb_orcamento.orc_vendedor = tb_vendedor.vdr_id)'
      
        'LEFT JOIN tb_cliente ON (tb_orcamento.orc_empresa = tb_cliente.c' +
        'li_empresa) '
      '    AND (tb_orcamento.orc_cliente = tb_cliente.cli_id)'
      
        'LEFT JOIN tb_ecf ON (tb_orcamento.orc_empresa = tb_ecf.ecf_empre' +
        'sa) '
      '    AND (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      ''
      'WHERE tb_orcamento.orc_empresa = :orc_empresa'
      '    AND tb_orcamento.orc_status <> '#39'C'#39
      
        '    AND CAST(tb_orcamento.orc_dt_faturamento AS DATE) BETWEEN :D' +
        'ata1 AND :Data2'
      ''
      
        'ORDER BY tb_orcamento.orc_ecf, tb_orcamento.orc_dt_emissao, tb_o' +
        'rcamento.orc_id;')
    Left = 200
    Top = 168
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIPO_DATA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'DATA1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA2'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Venda_CaixaORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Venda_CaixaORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Venda_CaixaORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_CaixaORC_VALOR_TROCO: TBCDField
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_CaixaORC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryRel_Venda_CaixaORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryRel_Venda_CaixaORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_CaixaORC_CLIENTE: TIntegerField
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryRel_Venda_CaixaORC_ECF: TIntegerField
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryRel_Venda_CaixaVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Venda_CaixaCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Venda_CaixaCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Venda_CaixaORC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Venda_CaixaECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryRel_Venda_CaixaMEDIA_ITENS_POR_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'MEDIA_ITENS_POR_VENDA'
      Origin = 'MEDIA_ITENS_POR_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_CaixaDIAS_TRABALHADOS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'DIAS_TRABALHADOS'
      Origin = 'DIAS_TRABALHADOS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Venda_CaixaMEDIA_VENDAS_POR_DIA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'MEDIA_VENDAS_POR_DIA'
      Origin = 'MEDIA_VENDAS_POR_DIA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_CaixaMEDIA_TICKET_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'MEDIA_TICKET_VENDA'
      Origin = 'MEDIA_TICKET_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRel_Venda_Cupom: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_empresa,'
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal.cfi_nr_itens,'
      '    tb_cupom_fiscal.cfi_valor_troco,'
      '    case tb_cupom_fiscal.cfi_situacao when '#39'D'#39' then '#39'DIGITADO'#39
      '                                 when '#39'F'#39' then '#39'FINALIZADO'#39
      '                                 when '#39'S'#39' then '#39'SUB TOTAL'#39
      '                                 when '#39'C'#39' then '#39'CANCELADO'#39
      '    end as cfi_situacao,'
      '    tb_cupom_fiscal.cfi_usuario,'
      '    tb_cupom_fiscal.cfi_valor_total,'
      '    tb_cupom_fiscal.cfi_cliente,'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_cupom_fiscal.cfi_ccf,'
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_usuario.usu_nome,'
      
        '    coalesce(tb_cliente.cli_fantasia_apelido, tb_cliente.cli_rso' +
        'cial_nome) as cli_fantasia_apelido,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_ecf.ecf_descricao'
      'from tb_cupom_fiscal'
      
        '   left outer join tb_usuario on (tb_cupom_fiscal.cfi_usuario = ' +
        'tb_usuario.usu_id)'
      
        '   left outer join tb_cliente on (tb_cupom_fiscal.cfi_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_cupom_fiscal.cfi_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '   )'
      'order by tb_cupom_fiscal.cfi_ecf, tb_cupom_fiscal.cfi_dt_emissao')
    Left = 200
    Top = 112
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Venda_CupomCFI_EMPRESA: TIntegerField
      FieldName = 'CFI_EMPRESA'
      Origin = 'CFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Venda_CupomCFI_ID: TIntegerField
      FieldName = 'CFI_ID'
      Origin = 'CFI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Venda_CupomCFI_NR_ITENS: TBCDField
      FieldName = 'CFI_NR_ITENS'
      Origin = 'CFI_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_CupomCFI_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_SITUACAO'
      Origin = 'CFI_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryRel_Venda_CupomCFI_USUARIO: TIntegerField
      FieldName = 'CFI_USUARIO'
      Origin = 'CFI_USUARIO'
    end
    object fdqryRel_Venda_CupomCFI_VALOR_TOTAL: TBCDField
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_CupomCFI_ECF: TIntegerField
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
    object fdqryRel_Venda_CupomUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRel_Venda_CupomCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Venda_CupomCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Venda_CupomCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryRel_Venda_CupomECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryRel_Venda_CupomCFI_CCF: TStringField
      FieldName = 'CFI_CCF'
      Origin = 'CFI_CCF'
      Size = 6
    end
    object fdqryRel_Venda_CupomCFI_CLIENTE: TIntegerField
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
    end
    object fdqryRel_Venda_CupomCFI_VALOR_TROCO: TBCDField
      FieldName = 'CFI_VALOR_TROCO'
      Origin = 'CFI_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_CupomCFI_COO: TStringField
      FieldName = 'CFI_COO'
      Origin = 'CFI_COO'
      Size = 6
    end
  end
  object fdqryRel_Venda_Caixa_Forma_Pgto: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select'
      
        '    case tb_orcamento_parcela.orcp_especie_moeda when '#39'DN'#39' then ' +
        'sum(tb_orcamento_parcela.orcp_valor - tb_orcamento.orc_valor_tro' +
        'co)'
      
        '                                                           else ' +
        'sum(tb_orcamento_parcela.orcp_valor)'
      '    end as orcp_valor,'
      
        '    case tb_orcamento_parcela.orcp_especie_moeda when '#39'IN'#39' then ' +
        #39'INDEFINIDO'#39
      
        '                                                 when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO CRE'#39
      
        '                                                 when '#39'CD'#39' then ' +
        #39'CARTAO DEB'#39
      
        '                                                 when '#39'BL'#39' then ' +
        #39'BOLETO'#39
      
        '                                                 when '#39'PZ'#39' then ' +
        #39'PRAZO'#39
      
        '                                                 when '#39'PX'#39' then ' +
        #39'PIX'#39
      
        '                                                 when '#39'FT'#39' then ' +
        #39'FATURA'#39
      
        '                                                 when '#39'AL'#39' then ' +
        #39'ALIMENTACAO'#39
      '    end as orcp_especie_moeda'
      ''
      'from tb_orcamento_parcela'
      
        '   left outer join tb_orcamento on (tb_orcamento_parcela.orcp_em' +
        'presa = tb_orcamento.orc_empresa) and (tb_orcamento_parcela.orcp' +
        '_orcamento = tb_orcamento.orc_id)'
      'where '
      '   ('
      '      (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)'
      '   and'
      '      (tb_orcamento.orc_status <> '#39'C'#39')'
      '   )'
      'group by tb_orcamento_parcela.orcp_especie_moeda'
      ''
      '')
    Left = 552
    Top = 144
    ParamData = <
      item
        Name = 'ORCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Venda_Caixa_Forma_PgtoORCP_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_Caixa_Forma_PgtoORCP_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 30
      FieldName = 'ORCP_ESPECIE_MOEDA'
      Origin = 'ORCP_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 30
    end
  end
  object fdqryRel_Venda_Caixa_Parcela: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select'
      '    tb_orcamento_parcela.orcp_orcamento,'
      
        '    case tb_orcamento_parcela.orcp_especie_moeda when '#39'DN'#39' then ' +
        'sum(tb_orcamento_parcela.orcp_valor - tb_orcamento.orc_valor_tro' +
        'co)'
      
        '                                                           else ' +
        'sum(tb_orcamento_parcela.orcp_valor)'
      '    end as orcp_valor,'
      
        '    case tb_orcamento_parcela.orcp_especie_moeda when '#39'IN'#39' then ' +
        #39'INDEFINIDO'#39
      
        '                                                 when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO CRE'#39
      
        '                                                 when '#39'CD'#39' then ' +
        #39'CARTAO DEB'#39
      
        '                                                 when '#39'BL'#39' then ' +
        #39'BOLETO'#39
      
        '                                                 when '#39'PZ'#39' then ' +
        #39'PRAZO'#39
      
        '                                                 when '#39'PX'#39' then ' +
        #39'PIX'#39
      
        '                                                 when '#39'FT'#39' then ' +
        #39'FATURA'#39
      
        '                                                 when '#39'AL'#39' then ' +
        #39'ALIMENTACAO'#39
      '    end as orcp_especie_moeda'
      'from tb_orcamento_parcela'
      
        '   left outer join tb_orcamento on (tb_orcamento_parcela.orcp_em' +
        'presa = tb_orcamento.orc_empresa) and (tb_orcamento_parcela.orcp' +
        '_orcamento = tb_orcamento.orc_id)'
      'where '
      '   ('
      '      (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)'
      '   and'
      '      (tb_orcamento.orc_id = :orc_id)'
      '   and'
      '      (tb_orcamento.orc_status <> '#39'C'#39')'
      '   )'
      
        'group by tb_orcamento_parcela.orcp_orcamento, tb_orcamento_parce' +
        'la.orcp_especie_moeda'
      ''
      '')
    Left = 200
    Top = 288
    ParamData = <
      item
        Name = 'ORCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Venda_Caixa_ParcelaORCP_ORCAMENTO: TIntegerField
      FieldName = 'ORCP_ORCAMENTO'
      Origin = 'ORCP_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Venda_Caixa_ParcelaORCP_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_Caixa_ParcelaORCP_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 30
      FieldName = 'ORCP_ESPECIE_MOEDA'
      Origin = 'ORCP_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 30
    end
  end
  object fdqryRel_Venda_Cupom_Forma_Pgto: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select'
      '    Sum(tb_cupom_fiscal_parcela.cfip_valor) as cfip_valor,'
      
        '    case tb_cupom_fiscal_parcela.cfip_especie_moeda when '#39'DN'#39' th' +
        'en '#39'DINHEIRO'#39
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO'#39
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39
      
        '                                                 when '#39'PZ'#39' then ' +
        #39'PRAZO'#39
      '    end as cfip_especie_moeda'
      'from tb_cupom_fiscal_parcela'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_parcela.c' +
        'fip_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_' +
        'parcela.cfip_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)'
      '   and'
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   )'
      'group by tb_cupom_fiscal_parcela.cfip_especie_moeda'
      ''
      '')
    Left = 432
    Top = 104
    ParamData = <
      item
        Name = 'CFIP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Venda_Cupom_Forma_PgtoCFIP_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFIP_VALOR'
      Origin = 'CFIP_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_Cupom_Forma_PgtoCFIP_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CFIP_ESPECIE_MOEDA'
      Origin = 'CFIP_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
  end
  object fdqryRel_Venda_Cupom_Parcela: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select'
      '    Sum(tb_cupom_fiscal_parcela.cfip_valor) as cfip_valor,'
      
        '    case tb_cupom_fiscal_parcela.cfip_especie_moeda when '#39'DN'#39' th' +
        'en '#39'DINHEIRO'#39
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO'#39
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39
      
        '                                                 when '#39'PZ'#39' then ' +
        #39'PRAZO'#39
      '    end as cfip_especie_moeda'
      'from tb_cupom_fiscal_parcela'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_parcela.c' +
        'fip_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_' +
        'parcela.cfip_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)'
      '   and'
      '      (tb_cupom_fiscal.cfi_id = :cfi_id)'
      '   and'
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   )'
      'group by tb_cupom_fiscal_parcela.cfip_especie_moeda'
      ''
      '')
    Left = 408
    Top = 288
    ParamData = <
      item
        Name = 'CFIP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Venda_Cupom_ParcelaCFIP_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFIP_VALOR'
      Origin = 'CFIP_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Venda_Cupom_ParcelaCFIP_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CFIP_ESPECIE_MOEDA'
      Origin = 'CFIP_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
  end
end
