inherited FrmManRecepcaoPedido: TFrmManRecepcaoPedido
  Caption = 'Manuten'#231#227'o de Recep'#231#227'o de Pedidos de Venda'
  ClientHeight = 651
  ClientWidth = 1077
  ExplicitWidth = 1083
  ExplicitHeight = 680
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 605
    Width = 1077
    ExplicitTop = 605
    ExplicitWidth = 1077
    inherited btnFechar: TBitBtn
      Left = 945
      ExplicitLeft = 945
    end
    inherited btnCancelar: TBitBtn
      Left = 816
      ExplicitLeft = 816
    end
    inherited btnConfirmar: TBitBtn
      Left = 944
      ExplicitLeft = 944
    end
  end
  inherited pnlDados: TPanel
    Width = 1077
    Height = 605
    ExplicitWidth = 1077
    ExplicitHeight = 605
    inherited pgcManutencao: TPageControl
      Width = 1073
      Height = 539
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1073
      ExplicitHeight = 539
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1065
        ExplicitHeight = 511
        inherited pnlDadosPrincipais: TPanel
          Width = 1065
          Height = 511
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 1065
          ExplicitHeight = 511
          object grpCabecalho: TGroupBox
            Left = 5
            Top = 5
            Width = 1055
            Height = 107
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 173
              Top = 19
              Width = 64
              Height = 13
              Caption = 'Data Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 8
              Top = 19
              Width = 38
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 9
              Top = 64
              Width = 46
              Height = 13
              Caption = 'Vendedor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 613
              Top = 64
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 735
              Top = 64
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 1023
              Top = 62
              Width = 13
              Height = 13
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 75
              Top = 18
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 397
              Top = 19
              Width = 61
              Height = 13
              Caption = 'Forma Pagto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl14: TLabel
              Left = 475
              Top = 19
              Width = 49
              Height = 13
              Caption = 'Descri'#231#227'o '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 259
              Top = 64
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
            object lbl17: TLabel
              Left = 346
              Top = 64
              Width = 60
              Height = 13
              Caption = 'Raz'#227'o Social'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 692
              Top = 19
              Width = 71
              Height = 13
              Caption = 'Nat. Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 770
              Top = 19
              Width = 49
              Height = 13
              Caption = 'Descri'#231#227'o '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl19: TLabel
              Left = 285
              Top = 19
              Width = 64
              Height = 13
              Caption = 'Data Entrega'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtRECP_DT_EMISSAO: TJvDBDateEdit
              Left = 173
              Top = 35
              Width = 106
              Height = 21
              DataField = 'RECP_DT_EMISSAO'
              DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              CheckOnExit = True
              DefaultToday = True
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
            object dbedtRECP_ID: TcxDBTextEdit
              Left = 8
              Top = 35
              DataBinding.DataField = 'RECP_ID'
              DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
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
              TabOrder = 0
              Width = 63
            end
            object dbcbbRECP_VENDEDOR: TcxDBLookupComboBox
              Left = 8
              Top = 80
              DataBinding.DataField = 'RECP_VENDEDOR'
              DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ImmediatePost = True
              Properties.KeyFieldNames = 'VDR_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'VDR_RSOCIAL_NOME'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMVendedor.dsPESQUISA_VENDEDOR
              TabOrder = 10
              Width = 245
            end
            object edtCNPJCPF: TcxTextEdit
              Left = 613
              Top = 80
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 116
            end
            object edtCidade: TcxTextEdit
              Left = 735
              Top = 80
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 4
              Width = 282
            end
            object edtUF: TcxTextEdit
              Left = 1023
              Top = 80
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 5
              Width = 26
            end
            object dbcbbRECP_STATUS: TJvDBComboBox
              Left = 77
              Top = 35
              Width = 90
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'RECP_STATUS'
              DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ABERTO'
                'PARC. ATENDIDO'
                'ATENDIDO'
                'CANCELADO'
                'BLOQUEADO')
              ParentFont = False
              TabOrder = 6
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'P'
                'T'
                'C'
                'B')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtRECP_FORMA_PAGTO: TJvDBComboEdit
              Left = 397
              Top = 35
              Width = 72
              Height = 21
              DataField = 'RECP_FORMA_PAGTO'
              DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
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
              TabOrder = 7
            end
            object edtFormaPagto: TcxTextEdit
              Left = 475
              Top = 35
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 8
              Width = 211
            end
            object edtRazaoCliente: TcxTextEdit
              Left = 345
              Top = 80
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 9
              Width = 262
            end
            object dbedtRECP_CLIENTE: TJvDBComboEdit
              Left = 259
              Top = 80
              Width = 80
              Height = 21
              DataField = 'RECP_CLIENTE'
              DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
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
              TabOrder = 11
            end
            object edtNatOperacao: TcxTextEdit
              Left = 770
              Top = 35
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 12
              Width = 279
            end
            object dbedtRECP_NATUREZA_OPERACAO: TJvDBComboEdit
              Left = 692
              Top = 35
              Width = 72
              Height = 21
              DataField = 'RECP_NATUREZA_OPERACAO'
              DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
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
              TabOrder = 13
            end
            object dbedtRECP_DT_ENTREGA: TJvDBDateEdit
              Left = 285
              Top = 35
              Width = 106
              Height = 21
              DataField = 'RECP_DT_ENTREGA'
              DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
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
          end
          object grpItens: TGroupBox
            Left = 5
            Top = 112
            Width = 1055
            Height = 394
            Align = alClient
            BiDiMode = bdLeftToRight
            Caption = '| Produtos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBiDiMode = False
            ParentFont = False
            TabOrder = 1
            object cxgrdItensPedido: TcxGrid
              Left = 5
              Top = 15
              Width = 1045
              Height = 178
              Align = alTop
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvw1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                OnFocusedRecordChanged = cxgrdbtblvw1FocusedRecordChanged
                DataController.DataSource = DMRecepcaoPedido.dsLISTA_RECEPCAO_PEDIDO_ITEM
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'REPI_STATUS'
                    Column = cxgrdbclmncxgrdbtblvw1REPI_STATUS
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'REPI_VALOR_TOTAL'
                    Column = cxgrdbclmncxgrdbtblvw1REPI_VALOR_TOTAL
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'REPI_SUB_TOTAL'
                    Column = cxgrdbclmncxgrdbtblvw1REPI_SUB_TOTAL
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'REPI_VALOR_ACRESCIMO'
                    Column = cxgrdbtblvw1REPI_VALOR_ACRESCIMO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'REPI_VALOR_DESCONTO'
                    Column = cxgrdbtblvw1REPI_VALOR_DESCONTO
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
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
                Styles.Selection = cxstylCorSel
                object cxgrdbclmncxgrdbtblvw1REPI_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = ilPedido
                  Properties.ImmediateUpdateText = True
                  Properties.Items = <
                    item
                      Description = 'ABERTO'
                      ImageIndex = 0
                      Value = 'AB'
                    end
                    item
                      Description = 'ATENDIDO'
                      ImageIndex = 2
                      Value = 'AT'
                    end
                    item
                      Description = 'PARC. ATENDIDO'
                      ImageIndex = 3
                      Value = 'PA'
                    end>
                  Properties.ShowDescriptions = False
                  Width = 41
                end
                object cxgrdbclmncxgrdbtblvw1REPI_SEQUENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_SEQUENCIA'
                  Width = 48
                end
                object cxgrdbclmncxgrdbtblvw1REPI_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_PRODUTO'
                  Width = 82
                end
                object cxgrdbclmncxgrdbtblvw1PRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 273
                end
                object cxgrdbclmncxgrdbtblvw1REPI_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_QUANTIDADE'
                  Styles.Content = cxstylCor4
                  Width = 71
                end
                object cxgrdbclmncxgrdbtblvw1REPI_QTDE_VENDIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_QTDE_VENDIDA'
                  Styles.Content = cxstylCor5
                  Width = 78
                end
                object cxgrdbclmncxgrdbtblvw1REPI_VALOR_UNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_VALOR_UNITARIO'
                  Styles.Content = cxstylCor3
                  Width = 80
                end
                object cxgrdbtblvw1REPI_VALOR_ACRESCIMO: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_VALOR_ACRESCIMO'
                  Width = 69
                end
                object cxgrdbtblvw1REPI_VALOR_DESCONTO: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_VALOR_DESCONTO'
                  Width = 77
                end
                object cxgrdbclmncxgrdbtblvw1REPI_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_VALOR_TOTAL'
                  Styles.Content = cxstylCor3
                  Width = 77
                end
                object cxgrdbclmncxgrdbtblvw1REPI_SUB_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_SUB_TOTAL'
                  Width = 64
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvw1
              end
            end
            object pnlControlesItens: TPanel
              Left = 5
              Top = 350
              Width = 1045
              Height = 39
              Align = alBottom
              Caption = 'pnlControlesItens'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowCaption = False
              TabOrder = 1
              DesignSize = (
                1045
                39)
              object btnIncluirItem: TBitBtn
                Left = 120
                Top = 4
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Incluir [F2]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0977110977110977
                  11097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770CFFFFFF0EA41B0EA5
                  1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                  FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770DFFFFFF0EA41B0EA5
                  1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                  FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF08780EFFFFFF10A61F0EA51B0EA51B097711FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF686868FFFFFF838383818181818181686868FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08780EFFFFFF17AB2911A8
                  2111A821097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                  FFFFFF898989848484848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09771109771109771109771109
                  771109771108780EFFFFFF1DB13218AD2A18AD2A08780E097711097711097711
                  097711097711097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6868686868
                  68686868686868686868686868686868FFFFFF8F8F8F8A8A8A8A8A8A68686868
                  6868686868686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FF
                  097711FFFFFF52DD7E4CD87546D46D41CF663CCC5F36C65529BA4324B53B1FB1
                  3319AC2B1BB02F17AC2812A8210EA51C0EA51B0EA51B0EA51B097711FF00FFFF
                  00FFFF00FFFF00FF686868FFFFFFBFBFBFBABABAB5B5B5B0B0B0ACACACA6A6A6
                  9999999494949090908A8A8A8D8D8D8989898585858181818181818181818181
                  81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFF52DD7E4CD87546D46D41
                  CF663CCC5F36C65530BE4C2BBA4426B63D20B2361BB02F17AC2812A8210EA51C
                  0EA51B0EA51C0EA51C097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFBFBF
                  BFBABABAB5B5B5B0B0B0ACACACA6A6A69F9F9F9A9A9A9696969191918D8D8D89
                  8989858585818181818181818181818181686868FF00FFFF00FFFF00FFFF00FF
                  097711FFFFFF56E08551DA7C4CD67546D26D42CE663CC95E37C55631C04F2CBC
                  4827B74022B4381EB03219AC2B13A8230FA41D0EA31B0EA41B097711FF00FFFF
                  00FFFF00FFFF00FF686868FFFFFFC3C3C3BDBDBDB9B9B9B4B4B4B0B0B0AAAAAA
                  A6A6A6A0A0A09C9C9C9797979393938F8F8F8A8A8A8585858181818080808181
                  81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFF38C55833C1512EBE4AFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFF097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA6A6A6A2A2A29E9E9EFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FF
                  FF00FF09771109771109771109771109771109771108780EFFFFFF3FCC633BC9
                  5C3BC95C08780E097711097711097711097711097711097711FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FF686868686868686868686868686868686868686868
                  FFFFFFADADADAAAAAAAAAAAA6868686868686868686868686868686868686868
                  68FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF097711FFFFFF46D36E42D06842D068097711FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFB4B4B4B1B1B1B1B1B1686868FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF4DD87749D5
                  7149D571097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                  FFFFFFBABABAB7B7B7B7B7B7686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF097711FFFFFF54DD8150DB7B50DB7B097711FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC0C0C0BDBDBDBDBDBD686868FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF59E28957E1
                  855EE890097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                  FFFFFFC5C5C5C4C4C4CBCBCB686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF097711FFFFFF5AE38A5CE58C5EE890097711FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC6C6C6C8C8C8CBCBCB686868FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFF
                  FFFFFFFF097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                  FFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FF097711097711097711097711FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FF686868686868686868686868FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                Spacing = 2
                TabOrder = 1
                OnClick = btnIncluirItemClick
              end
              object btnAlterarItem: TBitBtn
                Left = 233
                Top = 4
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Alterar [F3]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                  6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                  A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                  9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                  9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                  F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                  7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                  00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                  C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                  FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                  A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                  9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                  D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                  C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                  F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                  75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                  00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                  A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                  FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                  2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                  9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                  DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                  BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                  FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                  53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                  00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                  8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                  FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                  6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                  9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                  E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                  A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                  FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                  3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                  00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                  A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                  FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                  41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                  865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                  EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                  73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                  FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                  6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                  00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                  BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                  FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                  E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                  62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                  F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                  6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                  FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                  8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                  00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                  CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                  FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                  EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                  533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                  FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                  A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                  FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                  A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                  00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                  BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                  FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                  F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                  8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                  FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                  BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                  96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                  00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                  F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                  6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                  028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                  D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                  B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                  00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                  F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                  856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                  00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                  94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                  C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                  0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                  89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                  0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                  9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                  CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                  689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                  00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                  AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                  C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                Spacing = 2
                TabOrder = 2
                OnClick = btnAlterarItemClick
              end
              object btnExcluirItem: TBitBtn
                Left = 346
                Top = 4
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Excluir [F10]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                  B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                  6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                  B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                  E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                  F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                  B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                  B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                  8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                  A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                  93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                  E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                  FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                  AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                  5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                  00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                  B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                  93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                  D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                  99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                  92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                  CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                  FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                  000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                  00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                  C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                  92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                  B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                  B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                  9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                  C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                  EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                  FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                  00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                  A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                  93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                  C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                  429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                  AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                  72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                  F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                  63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                  00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                  C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                  9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                  DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                  2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                  B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                  8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                  FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                  31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                  00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                  BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                  ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                  F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                  7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                  C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                  6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                  FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                  D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                  00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                  C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                  BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                  FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                  FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                  C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                  C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                  FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                  C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                  00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                  C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                  C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                  FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                  F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                  C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                  8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                  F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                  55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                  00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                  8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                  A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                  FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                  8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                  A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                Spacing = 2
                TabOrder = 3
                OnClick = btnExcluirItemClick
              end
              object btnVisualizarItem: TBitBtn
                Left = 7
                Top = 4
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Visualizar [F4]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                  A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                  7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                  93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                  B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                  76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                  35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                  93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                  A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                  886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                  CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                  4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                  7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                  1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                  FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                  F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                  669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                  E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                  971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                  EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                  3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                  D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                  8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                  4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                  C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                  739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                  969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                  E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                  F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                  39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                  F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                  8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                  84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                  A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                  70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                  C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                  B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                  D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                  35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                  86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                  8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                  00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                  FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                  B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                  7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                  6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                  6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                Spacing = 2
                TabOrder = 0
                OnClick = btnVisualizarItemClick
              end
            end
            object cxgrdGrade: TcxGrid
              Left = 5
              Top = 193
              Width = 1045
              Height = 158
              Align = alTop
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              object cxgrdbtblvwGradeItem: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMRecepcaoPedido.dsLISTA_RECEPCAO_PEDIDO_ITEM_GRADE
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PEVG_SEQUENCIA'
                  end
                  item
                    Format = ',0.0000'
                    Kind = skSum
                    FieldName = 'PEVG_QUANTIDADE'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEVG_VALOR_DESCONTO'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEVG_VALOR_ACRESCIMO'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEVG_TOTAL_GERAL'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEVG_VALOR_IMPOSTO'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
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
                Styles.Selection = cxstylCorSel
                object cxgrdbtblvwGradeItemRPIG_RECEPCAO_PEDIDO_VENDA_ITEM: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_RECEPCAO_PEDIDO_VENDA_ITEM'
                  Width = 74
                end
                object cxgrdbtblvwGradeItemRPIG_SEQUENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_SEQUENCIA'
                end
                object cxgrdbtblvwGradeItemRPIG_GRADE: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_GRADE'
                end
                object cxgrdbtblvwGradeItemGRA_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'GRA_DESCRICAO'
                  Width = 252
                end
                object cxgrdbtblvwGradeItemRPIG_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_QUANTIDADE'
                  Width = 65
                end
                object cxgrdbtblvwGradeItemRPIG_PRECO_VENDA: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_PRECO_VENDA'
                  Width = 103
                end
                object cxgrdbtblvwGradeItemRPIG_SUB_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_SUB_TOTAL'
                  Width = 88
                end
                object cxgrdbtblvwGradeItemRPIG_VALOR_DESCONTO: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_VALOR_DESCONTO'
                  Width = 86
                end
                object cxgrdbtblvwGradeItemRPIG_VALOR_ACRESCIMO: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_VALOR_ACRESCIMO'
                  Width = 99
                end
                object cxgrdbtblvwGradeItemRPIG_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_VALOR_TOTAL'
                  Width = 77
                end
                object cxgrdbtblvwGradeItemRPIG_OBSERVACAO: TcxGridDBColumn
                  DataBinding.FieldName = 'RPIG_OBSERVACAO'
                  Width = 629
                end
              end
              object cxGridBandedTableView2: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxGridLevel4: TcxGridLevel
                GridView = cxgrdbtblvwGradeItem
              end
            end
          end
        end
      end
      object tsOutrasInformacoes: TTabSheet
        Caption = 'Outras Informa'#231#245'es'
        ImageIndex = 1
        object pnlOutrasInformacoes: TPanel
          Left = 0
          Top = 0
          Width = 1065
          Height = 511
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlOutrasInformacoes'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object pnlTop: TPanel
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 1055
            Height = 183
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlTop'
            ShowCaption = False
            TabOrder = 0
            object pnlRight: TPanel
              Left = 446
              Top = 2
              Width = 607
              Height = 179
              Align = alClient
              BevelOuter = bvNone
              Caption = 'pnlRight'
              ShowCaption = False
              TabOrder = 0
              object grpAlerta: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 491
                Height = 91
                Align = alClient
                Caption = '| Mensagem de Bloqueio |'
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
                object dbmmoRECP_MENSAGEM_BLOQUEIO: TcxDBMemo
                  AlignWithMargins = True
                  Left = 5
                  Top = 18
                  Margins.Left = 0
                  Margins.Top = 0
                  Margins.Right = 0
                  Margins.Bottom = 0
                  Align = alClient
                  DataBinding.DataField = 'RECP_MENSAGEM_BLOQUEIO'
                  DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
                  Enabled = False
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Style.Font.Charset = ANSI_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.TextStyle = []
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clRed
                  TabOrder = 0
                  Height = 68
                  Width = 481
                end
              end
              object btnDesbloquear: TBitBtn
                AlignWithMargins = True
                Left = 497
                Top = 8
                Width = 107
                Height = 86
                Margins.Left = 0
                Margins.Top = 8
                Align = alRight
                Caption = 'Desbloquear [F9]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D0000F92D0000F92D00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF0E9DCC40B3DD46B6DF41B4DD37AFD926A7D4129E
                  CDFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8A8A8AA5A5A5A8A8A8A5A5A5
                  A0A0A09797978C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF049FCD1DA8D393
                  DAF999DBFC96DAFA93D9F98ED7F886D3F56BC7EC3FB3DD109DCDFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FF868686939393D1D1D1D5D5D5D3D3D3D1D1D1CFCFCFCACACABCBCBCA5A5A58B
                  8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF0BA0CE0FABD621ABD595DDF695DCF98FD7F991D7F88FD7F868C2
                  E680CFF099DCFC80D1F33DB2DCFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FF8989898E8E8E959595D1D1D1D2D2D2D0D0D0
                  D0D0D0CFCFCFB9B9B9C6C6C6D5D5D5C7C7C7A3A3A3FF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF12A4D11FB3DC27AED69E
                  E5F69FE3F994DCF990D8F890D8F953B9DE65C1E594DAFB94D9F995DAFA5CC0E7
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8D8D
                  8D979797989898D5D5D5D6D6D6D1D1D1D0D0D0D0D0D0ADADADB7B7B7D2D2D2D1
                  D1D1D2D2D2B4B4B4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF18A8D32FBBE12FB2D8AAEBF6A9EBF99FE4F99BE1FC6BB8D93DA0
                  C554B9DF85D2F491D8F990D7F894D9FA18A5D0FF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FF919191A0A0A09C9C9CD9D9D9DADADAD6D6D6
                  D5D5D5B5B5B59A9A9AADADADC9C9C9D1D1D1D0D0D0D2D2D2909090FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1FABD63EC3E838B4DBBE
                  EFF7B9F2FAA9ECF9A7EBFD67B1CC277FA03EA4C973C9EC93D9FA8FD7F88FD7F8
                  18A5D0FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9595
                  95A9A9A9A1A1A1E1E1E1E1E1E1DADADADBDBDBADADAD8282829C9C9CBFBFBFD1
                  D1D1CFCFCFCFCFCF909090FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF25AED84DCAEE40B8DDD5F3F8D0F6FBBAF2F9AEEFFAA2E6F83787
                  A5398FB08BD5F790D8F98FD7F88FD7F818A5D0FF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FF989898B1B1B1A5A5A5EBEBEBEAEAEAE1E1E1
                  DDDDDDD7D7D78B8B8B909090CDCDCDD0D0D0CFCFCFCFCFCF909090FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF2BB1DB60D4F54BBCE0F7
                  FCFDF6FFFFDFFBFECBF8FCBAF4FC5CA6BE4996B398DEF991D9F98FD7F88FD7F8
                  18A5D0FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C
                  9CBBBBBBAAAAAAFBFBFBFBFBFBF1F1F1E9E9E9E2E2E2A4A4A4989898D3D3D3D1
                  D1D1CFCFCFCFCFCF909090FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF2CB1DB4CC5EB2EADD79BD9EC99D9ED8CD2E88CD4E895DCEDA2E6
                  F3A2E5F2AAE9FB9FE2FB93DAF98FD7F918A5D0FF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FF9C9C9CAFAFAF9B9B9BCFCFCFCFCFCFC8C8C8
                  C8C8C8CDCDCDD5D5D5D5D5D5DBDBDBD7D7D7D1D1D1D0D0D0909090FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF16A3D047C5E14DC6E03C
                  B8D641BEDA40C2DF30B7D924ADD431B2D852C0E07ED5ED9FE4F9A8E6FE4CB9E1
                  18A5D0FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8F8F
                  8FA9A9A9ABABABA1A1A1A4A4A4A5A5A59D9D9D9696969D9D9DADADADC4C4C4D6
                  D6D6DCDCDCABABAB909090FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF15A3CE88F0F865C7D70C9FC9209FC37FE6EF6FE6F44BCFE72BBB
                  DD0CA9D408A0CE29ADD678D0EC53BEE118A5D0FF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FF8D8D8DCDCDCDB1B1B18888888D8D8DC5C5C5
                  C1C1C1ADADAD9D9D9D8D8D8D898989999999C1C1C1AEAEAE909090FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF16A7D229A5C802
                  9CC91397C097F7F98AF5FC68E0F04BCEE724A8CC0C9DC60497C333B7D719A3CF
                  18A5D0FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FF909090939393848484878787D3D3D3CFCFCFBDBDBDADADAD93939387878782
                  82829D9D9D909090909090FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF0883B008A0CC0E94BF5CD0E57FEBF67BEBF664DC
                  EE219CC00698C40E94BD33B7D7049ACAFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7D7D7D888888858585B3B3B3
                  C8C8C8C6C6C6BABABA8D8D8D8484848484849D9D9D858585FF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0A
                  A3CE088FBAFF00FFFF00FF18A6D024AFD51597C0089BC60D93BF079FCEFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FF898989818181FF00FFFF00FF90909096969688888885858585
                  8585888888FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF3AB8E01D9BC5FF00FFFF00FFFF00FFFF00
                  FF0B87B1099FCA0D84AFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A48D8D8DFF00FF
                  FF00FFFF00FFFF00FF7E7E7E8787877E7E7EFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF55
                  BEDE6CD6F21182ADFF00FFFF00FFFF00FF0C85AF09A1CC0E81ABFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFADADADBFBFBF7F7F7FFF00FFFF00FFFF00FF7D7D7D8888887D
                  7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF2090B48AEFF774DAEB2595BAFF00FF0F80
                  AB0C96C2099FCAFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF888888CDCDCDBFBFBF
                  8C8C8CFF00FF7D7D7D858585878787FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FF2695B879DFEA8EF2FA75DCEF66D1F03EBEE60F8DB8FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF8C8C8CC1C1C1D0D0D0C1C1C1BCBCBCA8A8A8828282FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF2796B842AEC93EAA
                  C91D8DB5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  8C8C8C9D9D9D9C9C9C878787FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                Layout = blGlyphTop
                NumGlyphs = 2
                ParentFont = False
                Spacing = 2
                TabOrder = 1
                OnClick = btnDesbloquearClick
              end
              object grp3: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 100
                Width = 601
                Height = 76
                Align = alBottom
                Caption = ' | Dados Desbloqueio | '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 8
                Padding.Top = 5
                Padding.Right = 8
                Padding.Bottom = 3
                ParentFont = False
                TabOrder = 2
                object lbl26: TLabel
                  Left = 76
                  Top = 20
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
                object lbl27: TLabel
                  Left = 10
                  Top = 20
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
                object lbl28: TLabel
                  Left = 359
                  Top = 20
                  Width = 119
                  Height = 13
                  Caption = 'Data e Hora Desbloqueio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtRECP_USUARIO_DESBLOQUEIO: TcxDBTextEdit
                  Left = 10
                  Top = 36
                  DataBinding.DataField = 'RECP_USUARIO_DESBLOQUEIO'
                  DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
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
                  TabOrder = 0
                  Width = 60
                end
                object edtNomeUsuarioBloqueio: TcxTextEdit
                  Left = 76
                  Top = 36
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
                  TabOrder = 1
                  Height = 21
                  Width = 277
                end
                object dbedtRECP_DT_DESBLOQUEIO: TcxDBTextEdit
                  Left = 359
                  Top = 36
                  DataBinding.DataField = 'RECP_DT_DESBLOQUEIO'
                  DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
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
                  TabOrder = 2
                  Width = 127
                end
              end
            end
            object pnlLeft: TPanel
              Left = 2
              Top = 2
              Width = 444
              Height = 179
              Align = alLeft
              BevelOuter = bvNone
              Caption = 'pnlLeft'
              ShowCaption = False
              TabOrder = 1
              object grp1: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 100
                Width = 438
                Height = 76
                Align = alClient
                Caption = ' | Dados Impress'#227'o | '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 8
                Padding.Top = 5
                Padding.Right = 8
                Padding.Bottom = 3
                ParentFont = False
                TabOrder = 0
                object lbl15: TLabel
                  Left = 66
                  Top = 20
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
                object lbl16: TLabel
                  Left = 6
                  Top = 20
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
                object lbl25: TLabel
                  Left = 312
                  Top = 20
                  Width = 111
                  Height = 13
                  Caption = 'Data e Hora Impress'#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtRECP_USUARIO_IMPRESSAO: TcxDBTextEdit
                  Left = 6
                  Top = 36
                  DataBinding.DataField = 'RECP_USUARIO_IMPRESSAO'
                  DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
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
                  TabOrder = 0
                  Width = 54
                end
                object edtNomeUsuario: TcxTextEdit
                  Left = 66
                  Top = 36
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
                  TabOrder = 1
                  Height = 21
                  Width = 240
                end
                object dbedtRECP_DT_IMPRESSAO: TcxDBTextEdit
                  Left = 312
                  Top = 36
                  DataBinding.DataField = 'RECP_DT_IMPRESSAO'
                  DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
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
                  TabOrder = 2
                  Width = 121
                end
              end
              object grpDadosFinanceiros: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 438
                Height = 91
                Align = alTop
                Caption = ' | Dados financeiros | '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 8
                Padding.Top = 5
                Padding.Right = 8
                Padding.Bottom = 3
                ParentFont = False
                TabOrder = 1
                object lbl20: TLabel
                  Left = 6
                  Top = 26
                  Width = 80
                  Height = 13
                  Caption = 'Limite de Cr'#233'dito'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl21: TLabel
                  Left = 149
                  Top = 26
                  Width = 70
                  Height = 13
                  Caption = 'Limite Utilizado'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl22: TLabel
                  Left = 293
                  Top = 26
                  Width = 78
                  Height = 13
                  Caption = 'Limite Dispon'#237'vel'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtRECP_LIMITE_DISPONIVEL: TcxDBCurrencyEdit
                  Left = 293
                  Top = 42
                  DataBinding.DataField = 'RECP_LIMITE_DISPONIVEL'
                  DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
                  Enabled = False
                  ParentFont = False
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.BorderColor = clWindowFrame
                  Style.BorderStyle = ebsFlat
                  Style.Color = clCream
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clDefault
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.HotTrack = True
                  Style.Shadow = False
                  Style.TextColor = clDefault
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowFrame
                  StyleDisabled.Color = clCream
                  StyleDisabled.TextColor = clDefault
                  TabOrder = 0
                  Width = 137
                end
                object dbedtRECP_LIMITE_USADO: TcxDBCurrencyEdit
                  Left = 149
                  Top = 42
                  DataBinding.DataField = 'RECP_LIMITE_USADO'
                  DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
                  Enabled = False
                  ParentFont = False
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.BorderColor = clWindowFrame
                  Style.BorderStyle = ebsFlat
                  Style.Color = clCream
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clDefault
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.HotTrack = True
                  Style.Shadow = False
                  Style.TextColor = clDefault
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowFrame
                  StyleDisabled.Color = clCream
                  StyleDisabled.TextColor = clDefault
                  TabOrder = 1
                  Width = 138
                end
                object dbedtRECP_LIMITE_TOTAL: TcxDBCurrencyEdit
                  Left = 5
                  Top = 42
                  DataBinding.DataField = 'RECP_LIMITE_TOTAL'
                  DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
                  Enabled = False
                  ParentFont = False
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = ',0.00'
                  Properties.ReadOnly = True
                  Style.BorderColor = clWindowFrame
                  Style.BorderStyle = ebsFlat
                  Style.Color = clCream
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clDefault
                  Style.Font.Height = -16
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.HotTrack = True
                  Style.Shadow = False
                  Style.TextColor = clDefault
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowFrame
                  StyleDisabled.Color = clCream
                  StyleDisabled.TextColor = clDefault
                  TabOrder = 2
                  Width = 138
                end
              end
            end
          end
          object grpObservacao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 194
            Width = 1055
            Height = 312
            Align = alClient
            Caption = '| Observa'#231#227'o |'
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
            TabOrder = 1
            object dbmmoRECP_OBSERVACAO: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'RECP_OBSERVACAO'
              DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 289
              Width = 1045
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 1065
          Height = 511
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnlLegenda: TPanel
            Left = 5
            Top = 450
            Width = 1055
            Height = 56
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            ParentFont = False
            TabOrder = 0
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 1045
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              object img7: TImage
                Left = 471
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000005
                  5E49444154484B8D54694C545714BE4D7F1A6BEB124559ECC832304001710690
                  1191196618A12A830255441150700B5111A996C6D8A676494CEC8F26FEE80F6C
                  D3D6A54D63A2696A6D1B695D4AED0FD3466B9B26CACC9B61DE1B76B79E777ACE
                  9B79F8404CFAE3DC7BEE79E77EDF59EE3BE29010BAE47708E123B94B7A8E6E7F
                  E3C9F70967A39D7592E99D427C47F7FF215B79D42644574459B14F88919ECD5E
                  BC5CB70AF70AF190EC39FC8D0178D7453F1BEDA4CFA0FBF7BECC32616F850DF7
                  0BF12FD9EA75021B835F69A8C2B193EFE1E8C747B0E7350FB6093146DFF2FE07
                  C1EC76216E9FCE588823FBAA70A4DD0BBF555899E411F97805A5F467CFFA0A1C
                  EB7E47558E7742F858073C3A7148BD546E47FA769F9C34125D382AC33E877C7E
                  3F9918838F0E5683BC6325845A5CEAE06E0FF4BA33F97E401C10E2FA371E3B8E
                  9EE882C163ED38F4411B0E1DDD058F3FDC8B174B6D1A0981E54D91C1EC08F87C
                  7CD0E105B9D58DC1162706B63A406971E02FA5E97CD7C7CEB15473E582C386F0
                  5127816FC781B75B413EDC8C63EFEFC48B4E2BEE8994CB6620984165B9757251
                  0CDE6FAFC450AB0B02CD4E941A8B516929811B2E0B9748255F979E6E0C8104CF
                  2E49C587C7DA20F466A32A773540FFC18D30F2D616F5A78A7C6EFC63F25D42BE
                  D3B8A1A7D3E2F041FB6A086C2D05A9A95895B61441B8A518AE14A7704040BE4E
                  2EA3966E343213A5143C936BC6D1A39441E7060C1DA8C5E0FE1A18EEACC5CBA5
                  394C3248E07F9DB1C4E3C02E0F04B73A506A5A8E01066F2EC29E6549484F1509
                  B84CCFD648C0FB2226399B9D8463471AB07FDF3A94F75482D2B69A5E48255EB2
                  A7E1A7D4D0819D6518685A01810602DF6447B9A910AE16256BE00785F01831B5
                  8585D389EA268A32783E2F1587F75781B27B952AEF2C87D0F6325076B821BCA3
                  540D342E077FC33255DA940FA18602E8758C97A5CC80A3614ECE40D713B81CE7
                  ADC938DC56C14F0F03CD25D4C44839A4CD85E8ABCF83D0A63CEC2D4E420A0808
                  CC39054E646199CC4C7B1C91F8BECA8C47A5D50191A8ED206D2C507D755608D4
                  59D5AB852695C0C7C8D735E9EEB83E816D923E8D9EE29D4F4C7350D9568C52FD
                  52F46DB4A16F432E48358BB1BF361BBECD8AE1C60F91FFE267E14C3818747EE7
                  F74E99635069A292D4E7A3AF6E094AB5B928556781B42E13A5AA7450AA33F087
                  6C8DE401DD7B6A763D8B409B2DA752E6A2D268477F9D0D7CEB197C3106ABB351
                  AE790524AF05A5351690569931B4260DBFCF98A7FF8C13669746C00B4BB476DA
                  6CE98E9F8943AD45E0DF60055F4D8E2AADCB06B9360BAE15C4AB671367A242D1
                  4BAFA6A87D1E33F8CA9221546E512F24CD796A764DEE81365BBA1366E140D352
                  F051C452750E523980A2C65F0BE39132BB4FE5089C4B9E8DFD1569D0E736639F
                  C38C771D44E2B1E0F9C40809016BB38B4974026DB674C7BF84038D055C0E90D6
                  66A17F6D3A2AD5997063690283AB74B18C2ECDA797237FFD3265B2D2827D4E22
                  284906DE998433E1974598368D8096E9DCD0CF897D784B3E35301BA4AA0CD55F
                  6981704D065CB3C58ECF16BEC06993C45026C1CF16BC80F2CA34B85792A23209
                  0B91A83F5AE6E9B32B57D0EF7DF534B12AFCFCE875F8BDE92C105E9B813FE72E
                  98305BF4B4A3BB89467DF08BD8173512CE40CF26E84EC54BA973B95C7D82C6EA
                  E84D473286A889814A0BB284A98957A2E0C6D9328980776D769D229270F99372
                  49AE54BCB36C91D60F76DCF63A01DD7226AAB2D7023295A6372F6ECAD9C2A29F
                  0D766D76714F026E33F85D66F5EFE589EAE1E79FE3E00E6BD190D2C1247F142D
                  C4EBD6586EE894B3C57836DA494F2092C173A65978DB6ED2C009EF5D0EC2E8B4
                  9B521AA6BAF693EE36D8C77D8C67A33DAAC7D1DD9B54F23005DC15B10BF11F91
                  934C77AC70338C0000000049454E44AE426082}
                Proportional = True
              end
              object img1: TImage
                Left = 378
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004724944
                  4154484BAD956D489B5714C763DDC6DAAD1FC6BE6DB0D22FDB3E6CEBCAC65E60
                  305A288C313618135A56C6B06CA55B5BC13A371553ADE25BCABA56C42AD619E2
                  2ACE051BC90B9884C4A091BCE02C51AC62A54B89254A62481E929084E7BF73EE
                  D3A8A969BB412FFCD0E7E6DEF3BFF73CE7FC1F158027429B3383EDE4E7772CFC
                  BFD49AA582C079DA09FEBDE8A6FF42992E82F2A128CEDD88A1C99616013970AB
                  43A1C59EA665DB04CE8FC7D03D9344974FC225B7840E57024DF638AAC636F0DD
                  7014C70723383A1041993682AFEE738C444EFD19458D29210236DB32B8389945
                  8B23552870C52B219095B1480FB788791998CB81E68099940CEB7A16DAC534D4
                  CE048ED3A93FBFB6BEC931ED3A2A4637D03691C6D0620E9E3804973D892D01FB
                  5A5604E780DB61118605F977C61DCFA1672E85C64949D0359B8479350B7F72EB
                  704C0B1D8686226008668A0A3CC876B165222FCAF3B39491BF5374FA842CA8B5
                  D035F202BD748A62023769136FCC6FE653F2DC12E18FC5E08EAE618E0E3A4BB1
                  98E9480ED65585337F45B7049A1D0911201FC47B3F8FD3316283D2426B272332
                  BC11C0150EE313FD977841F3229E6DD98DF7063F8661C58BD30E35C683518C2C
                  405020C095E2B827638A82B8D66438C3B278B68714AC7765D882802F9CC5C181
                  0FA13AA782AA9AA853D8DDBA07FBBB5F85ED761ABD9E9CA04080D1DDCC882096
                  1519E6DB324CCB328C4B32C616658C2E90F00A50E9D04055A3C2BBDA0FF08DA5
                  1CAF74ED4389BA4488BCD67300C6F91C3AA83C991D021AA784B15B32F4F4C646
                  02390CCF6E717D06189B4FE1A52BFB7162FC7BDE2886DADDB4798B37FADEC7A0
                  5F46BD4912D0107137057E198B43EBA37A27FA3D59F47932E8716770752A8DAB
                  6E4033E9C3D7E672DE2846FFBC0ECFB7ED456943A91078FBDA6174B964D1D90C
                  8D4201BED2456712BF4DA4F0AB33058D2389767B12AD3609CDD6143ADD414492
                  C25FC4084B514CAD7A29AD4EE8970DD005A6516F4EE0F44874333DCCA600536B
                  8AA3C19280DA1C471DFDCFB7AA36C450A99748E82E0E0D1DC1E1E123F86CF40B
                  7C6B398960E21E6D534697DF802A43083F92753C54A0421F4525B53DFFE585A7
                  C883D806D8573AFD019436EEA25C52CEE945FF603F838C4CCD42A366AA1E077A
                  3F85DA9479B4005F8F179CBC1E41B57103FD8124B8CB6F50055D9EF1E0E9A667
                  94B26CD983912503C2C975118C85AB267AD06891C5F32305F8D46C7EEE3895E6
                  0655D0520ADD3EA0CE398E5D0D4A49969C2FA1A04FE1B9F6BDA21FDE1A780777
                  72590CCC650A823305024CDE36D845CDA10C061752E8A332ADB00EE2F59E8378
                  B3EF23A534294D9CAE973BF7C1180AE00EED19260F79AC00BB25BB221B962994
                  856E214DDF08F27AD72C3A2682B844FD52A657E3D01F4771C27201C67FC2C262
                  BC6431176CF1C70B70CED91D951B2802ECEDFC11F9C920E1AC3E46250CFCEE07
                  F4745523753FAF6B9D48EC08CE143CE4E12F1B0B312CC0EFA4D1C60D44154655
                  C556CC7EAF99A21E71C445E5150BCEEC98C8C3D5F4B33106FE94D65962A82643
                  E4D37320167958C007293AF9E480EA5F0FFE04BC0B9E32850000000049454E44
                  AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img2: TImage
                Left = 195
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000001874944
                  4154484B63F8FFFF3F4D3156416A62AC82D8307B0CF37F648C2E8F0B631544C7
                  50035100B196601544C7300B0A6E39FC2FBEEBF8BFFCA1336D2CC8BF69FF3FFB
                  862DED2C48BF6CF53FE1821918D3C482983326FFC34E1A80314D2C083EA6FBDF
                  F7901618936501481336CC1A0BB1C063AFC67FC75D2A600C12C3A616844166C1
                  308AE18480DD56A5FFE61BE4FE1BAE91828A6007C8966058907DDDE67FD279F3
                  FF51A78CFF071DD5FDEF7D40EBBFF32ED5FF365B15FF9BAE97F9AFBF4AE2BFC6
                  12D1FF4A0B04FFCBCEE1FF2F319DE7BFD0248EFF7C7D6CFF797B58FFF3F6B1E2
                  B720E5B2C5FFA83340C38F030D3FA8F9DF65AFEA7FEB6D0AFF8DD7C8FCD7592E
                  F15F6DB1C87F857902FFA5E7F0FE179BCEF55F7012FB7FDE7EA0C148982C0BB4
                  978BFD575928FC5F6E2EC4D5245B00C220096C1816C9B273F9FE8BCFE0066392
                  23191F865920360DE2621046370817C62A888E6116F04F0046249660C087B10A
                  A263D6182620F51F9C42686201CBA805C4609081C8185D1E17C62A484D8C5590
                  7AF83F030027A00FF2BDC595610000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img3: TImage
                Left = 286
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004614944
                  4154484BAD926B4C93571CC65F371797CD99ED83CBE2967D58B20FCB966D9971
                  B86C9F5C9625CB800D95A1388DE0C6B88E4BC18ECAB55C5AB90E689902AE500C
                  43E4520908589C290A58B002A21605A6146A814AB9B4B4E5B267E7BC2F360255
                  59C2499E2F27E7FC7EFFF3BC2F03605DD3B9F35D34BCB9C5B1C32496DEC1FF4D
                  54422D92131B086139FCDAE7EF61F17830C676BF8FB35B5F607799CCCA41FC4B
                  8FAE71F5DD1D65056957A69649AE176EC035976DB0057C05EDD76F43B5FD459C
                  DEF21C27B0CD2DD2836B5A5DBD23AC20BDC584A0A619FC742417FDE50C2C2A06
                  4D5F6EC4F017AFA1FDD3CD507DB209675F7F7EED820572C44E9EDAD1CD09322E
                  9B7058D2061FDF74E86BC9233A19F4CB19283EDE00C55B1B59F8498601935171
                  0736FBC212C6F99A2770B37D1133F340AB46C70AC27E57422028834CD685E6BC
                  ADAC80C6D8C849289C2C86492FBB0DEB53040B646A0A375916304ED23D3001BF
                  5F0B59B852694255D510C2FD43D05DBC09262527E83EC5C16998E3F29E270A68
                  2D16529F697601A3D3F3D099E65051A75E824FB2F0E2E25EE4E6B6C1DFFF0F84
                  FA1E40988F3BBDCAC26918B14CE3544027B790D2E9E42C7C9283D3CEEBEA1EA0
                  BA5AE7802727372234B4186E6E51F4AA034EC3880AD5B0DA48B98F2D077CC5E4
                  1CDCE01CEE1E49AF2E83D33029275A9709D85A087C92C0C7A6E7304C26576B0D
                  2CBCBE7E143535C32829B90589E42A52532F202CAC04DF79F0E1EE1942AFAF16
                  244B550E81B3C9293C2030EF89705ACBBEE0787CBF2F8222560B843917590161
                  63768EEB9C4E4E3BBF3B6675C0158A11C8E5B71DF0F070395CDD22F143800007
                  7829F03C748C109C0812339B609E9D838D8CFF782D03463BB252FC2114D6AC82
                  F378651C3CF018BC2392E01B9F87C381E984E744109F568F89691BA66C8BDCE4
                  263B0BBF396206CFFB0D4445C9515AAA8554AA8648A4C4D1A315D8B337165E41
                  B138C817E3E7949308955623885F44784E04B1A2733098AC30926A8649E7147E
                  EBC12C8A8A3250C07B197181DF90FFFE0C0BE7F339F8FEE038F8C4642128A314
                  7CD905086B34881456109E13418CB0123AA3057AF251071F12B8C18ACEFB93F8
                  C5EB4328925E4265C22B10057E84FDAEBBE0E1E68D1F4393E027942242528998
                  B216881AB5C856E9109DAA203C270241FC190C8C5A70CF348FBE713BBA746614
                  2B2EC27FEF3BA84EDC8CCC805711ECB90DBE47F6C02F361B21693244179D87B0
                  AA03E9CDFDC869334072750C02712DE1391144C79543AB37B3F01EBD15AD8326
                  B87B78C265C70E7CBBEB031C3AE88A30710178D9A5882E3887C4BF5A20AEEF45
                  966A88054B3B1EB279AAA04737831B061B3A86CCB8D467C4672E3BE1B6DB0B82
                  1C39124E29907C5A0971753B32CEF722934E7D450F897A9C05E7774E3C5BA0B9
                  370D0D99BEEDBE19CDDA0954750E41F6F74DE4375C87B4F106F22FF523FFB20E
                  92A53A1E811FE59982F6C169A87556A8FEB1A0A96F0A8A5E23CA3506C8D57AFC
                  A936A0B0631C27086425784D82DF884098403EDA3A64259C66D5C6FA06CC7F95
                  B7F1D04CBC4B7A0000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object Label1: TLabel
                Left = 179
                Top = 33
                Width = 51
                Height = 13
                Caption = 'INCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label2: TLabel
                Left = 265
                Top = 33
                Width = 60
                Height = 13
                Caption = 'ALTERA'#199#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label3: TLabel
                Left = 361
                Top = 33
                Width = 52
                Height = 13
                Caption = 'EXCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label4: TLabel
                Left = 440
                Top = 33
                Width = 81
                Height = 13
                Caption = 'CANCELAMENTO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
            end
          end
          object cxGrid1: TcxGrid
            Left = 5
            Top = 5
            Width = 1055
            Height = 445
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvw2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'AUD_SEQUENCIA'
                  Column = cxgrdbclmnCadastroDBTableView1AUD_ACAO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              Styles.Selection = cxstylCorSel
              object cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_ACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMAuditoria.ilAuditoria
                Properties.Items = <
                  item
                    Description = 'INCLUS'#195'O'
                    ImageIndex = 0
                    Value = 'I'
                  end
                  item
                    Description = 'ALTERA'#199#195'O'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'EXCLUS'#195'O'
                    ImageIndex = 2
                    Value = 'E'
                  end
                  item
                    Description = 'CANCELAMENTO'
                    ImageIndex = 3
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 45
              end
              object cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DT_LANCAMENTO'
                Width = 135
              end
              object cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_TABELA_DESC'
                Width = 213
              end
              object cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DESC_REGISTRO'
                Width = 295
              end
              object cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_USUARIO'
                Width = 82
              end
              object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 320
              end
            end
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO_ITEM
              DataController.DetailKeyFieldNames = 'AUDI_AUDITORIA'
              DataController.KeyFieldNames = 'AUDI_AUDITORIA'
              DataController.MasterKeyFieldNames = 'AUD_SEQUENCIA'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor2
              Styles.ContentEven = cxstylCor1
              Styles.Selection = cxstylCorSel
              object cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_CAMPO_DESC'
                Width = 200
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                Width = 235
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                Width = 235
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = cxgrdbtblvw2
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
    end
    object grpTotalizadores: TGroupBox
      AlignWithMargins = True
      Left = 5
      Top = 544
      Width = 1067
      Height = 56
      Align = alBottom
      Caption = '| Totalizadores |'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object lbl8: TLabel
        Left = 593
        Top = 10
        Width = 70
        Height = 13
        Caption = 'Total Pedido'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl6: TLabel
        Left = 478
        Top = 10
        Width = 53
        Height = 13
        Caption = 'Desconto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl7: TLabel
        Left = 363
        Top = 10
        Width = 59
        Height = 13
        Caption = 'Acr'#233'scimo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl9: TLabel
        Left = 248
        Top = 10
        Width = 50
        Height = 13
        Caption = 'SubTotal'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl18: TLabel
        Left = 708
        Top = 10
        Width = 83
        Height = 13
        Caption = 'Total Atendido'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbedtRECP_TOTAL_VENDA: TcxDBCurrencyEdit
        Left = 593
        Top = 25
        DataBinding.DataField = 'FC_TOTAL_VENDA'
        DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsFlat
        Style.Color = 12713860
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.HotTrack = True
        Style.Shadow = False
        Style.TextColor = clDefault
        Style.IsFontAssigned = True
        TabOrder = 0
        Width = 112
      end
      object dbedtRECP_DESCONTO: TcxDBCurrencyEdit
        Left = 478
        Top = 25
        DataBinding.DataField = 'FC_TOTAL_DESCONTO'
        DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsFlat
        Style.Color = clCream
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.HotTrack = True
        Style.Shadow = False
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 112
      end
      object dbedtRECP_ACRESCIMO: TcxDBCurrencyEdit
        Left = 363
        Top = 25
        DataBinding.DataField = 'FC_TOTAL_ACRESCIMO'
        DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsFlat
        Style.Color = clCream
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.HotTrack = True
        Style.Shadow = False
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 112
      end
      object dbedtRECP_SUB_TOTAL: TcxDBCurrencyEdit
        Left = 248
        Top = 25
        DataBinding.DataField = 'FC_SUB_TOTAL'
        DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsFlat
        Style.Color = clCream
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.HotTrack = True
        Style.Shadow = False
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 112
      end
      object dbedtFC_TOTAL_ATENDIDO: TcxDBCurrencyEdit
        Left = 708
        Top = 25
        DataBinding.DataField = 'FC_TOTAL_ATENDIDO'
        DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsFlat
        Style.Color = 16758897
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.HotTrack = True
        Style.Shadow = False
        Style.TextColor = clDefault
        Style.IsFontAssigned = True
        TabOrder = 4
        Width = 112
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 496
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 488
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 144
    Top = 496
    PixelsPerInch = 96
    object cxstylCor4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 12713860
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object cxstylCor5: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 16758897
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clDefault
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object ilPedido: TImageList
    ColorDepth = cd32Bit
    Left = 856
    Top = 472
    Bitmap = {
      494C010107000001FC0010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000060808092F3D3E405570777E6A8EA2C06D96
      B1D81116191C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001C262B334D666E7781A7ADB0A2D2D7D7B4E9EEEEB0E5F1FB8FBED9FF86B6
      D4FF84B2C2D74660697700000000000000000000000000000000000000000099
      CCFF0099CCFF99CCFFFF65CCFFFF65CCFFFF65CCFFFF3299CCFF0099CCFF0000
      00000000000000000000000000000000000000000000000000002B88B0D80071
      ABFF0075AFFF0076AFFF0077AFFF0078AFFF0078AFFF0079B0FF007AB0FF007A
      B0FF007BB1FF005C88D800000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000303040B658B
      A4D194C4DDFFA5D9EBFFADE6F5FFA4E0F4FF9AD8F0FF8AC6E5FF6BA0CBFF679C
      C8FF8BC5E2FF84B4C9E000000000000000000000000000000000000000000099
      CCFF0099CCFF65CCFFFF65CCFFFF65CCFFFF6599CCFF99CCFFFF65CCFFFF0000
      00000000000000000000000000000000000000000000000000005CB9DCFF9AE0
      FFFF9CDFFFFF90DAFDFF82D3FBFF72BEE5FF6FC0E9FF63C4F7FF53BEF5FF4BBA
      F5FF3FB4EEFF006DA1FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000090A0C236F9D
      C3FF73A9D0FF7EB9DCFF94D2EDFFA1DEF3FFAAE6F6FFA3DBEFFF85B5D5FF84B6
      D5FF90CBE6FF6DA0BDDA00000000000000000000000000000000000000003299
      CCFF3299CCFF99CCFFFF99CCFFFF6599CCFF3299CCFF65CCFFFF65CCFFFF65CC
      FFFF0099CCFF000000000000000000000000000000000000000058B8DCFF8ED8
      FBFF94DAFAFF8CD7F8FF7ED1F6FF505A60FF3B322EFF68C9F8FF56BFF2FF4CBA
      F0FF4CBAF3FF006DA0FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000007090C1F618F
      B9F586B8D7FFA0D5E8FFABE5F5FFA3E0F4FF9AD8F1FF8AC6E6FF6B9FCBFF6CA2
      CCFF96D1EAFF84B2C2D200000000000000000000000000000000000000003299
      CCFF3299CCFF99FFFFFF99FFFFFF3299CCFF006599FF65CCFFFF65CCFFFF65CC
      FFFF0099CCFF000000000000000000000000000000000000000058B8DCFF8ED8
      FBFF95DBFBFF91D9F9FF84D3F7FF515F66FF3E3A38FF6DCAF8FF5CC1F3FF51BC
      F1FF52BDF4FF006DA0FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000006080A106B98
      BEF573A8D0FF7DB9DCFF93D1ECFFA0DDF3FFAAE6F6FFA4DDEFFF86B6D5FF8BBD
      DAFF9AD6EEFF73A6C3DA000000000000000000000000000000000000000032CC
      FFFF3299CCFFF0FBFFFFCCFFFFFF99FFFFFF329999FF99CCFFFF65CCFFFF65CC
      FFFF0099CCFF000000000000000000000000000000000000000058B8DCFF8ED8
      FBFF95DBFBFF96DCFBFF89CAE8FF464C4FFF3D3A38FF70C4ECFF67C5F4FF5DC1
      F3FF5EC2F6FF006CA0FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000306080C608E
      B8F485B7D6FFA5DAEBFFBFF7FDFFC2FCFFFFC1FAFFFFB2E8F4FF8AB9D6FF96C8
      E0FFBDF6FDFF93C1C8D0000000000000000000000000000000000000000032CC
      CCFF3299CCFF99CCFFFF65CCCCFF65CCFFFF99CCFFFF99CCFFFF99CCFFFF65CC
      FFFF0099CCFF000000000000000000000000000000000000000058B8DCFF8CD7
      FBFF95DBFBFF96DDFDFF82B8D1FF3F3E3FFF372F2CFF77BCDBFF74CEF7FF6AC8
      F4FF6DCAF7FF006CA0FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000406090C78A2
      C2F494C4DDFFA9DEEFFFB4EAF6FFBAF1FAFFBFF6FDFFB6EDF8FF93C6DFFF8AB9
      D4FFB6F0FAFF9FD1DAE0000000000000000000000000000000000000000065FF
      FFFF65CCCCFF006565FF65CCCCFF32CCCCFF32CCCCFF0099CCFF0099CCFF65CC
      FFFF0099CCFF000000000000000000000000000000000000000054B6DCFFACE3
      FDFF9DDEFCFF9CDEFCFF9BDDFAFF8EC5DEFF90C9E3FF95DBFAFF89D6F9FF80D1
      F7FF83D3FAFF036DA1FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000407090D81B0
      D0FF8EC3DDFF89BCD6FF98CDE3FF9DD5E9FF99D1E6FF91CCE5FF8EB1C2F9A09D
      9FFF6B8C9DB74E6B727A00000000000000000000000000000000000000000099
      CCFF3299CCFF65CCCCFF99FFFFFF65CCFFFF32CCCCFF0099CCFF0099CCFF0099
      CCFF0099CCFF000000000000000000000000000000000000000032A9D9FFF8FF
      FFFFF0FCFFFFF0FCFFFFEFFCFFFFEEFAFFFFEFFBFFFFEFFCFFFFEEFCFFFFEDFB
      FFFFF4FFFFFF2C86B2FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000202033C55
      616D8996A1ED8E9BA8F0587D8FA2415A68782A3A434F141D22284E4E4E73B2AF
      ACFF111110110000000000000000000000000000000000000000000000000000
      00000000000000000000000000000099CCFF0099CCFF0099CCFF006599FF0099
      CCFF000000000000000000000000000000000000000000000000000B12190029
      425A0018283A001F303900233646002B455E002B455E005F91C333ADE2FF0063
      9BF800314F70000F141900000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000969290CE969491C30000000000000000000000000000000045444365ADAB
      ABFF1E1D1D220000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000099CCFF006599FF0000
      0000000000000000000000000000000000000000000000000000000000000012
      19200091C9FF207CADFF004163B70000000000000000005277A087D5FEFF0059
      87F500090F1C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A19F9FD3989696C5000000000000000000000000000000004746466BACAB
      ABFF1B1B1B210000000000000000000000000000000000000000000000000000
      000000000000006599FF0000000000000000000000000099CCFF006599FF0000
      000000000000000000000000000000000000000000000000000000000000000F
      151C0087BEF588DBFFFF002E4B9F00000000000000000050769F8DD8FFFF0059
      87F500090F1C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A2A0A0D0A2A0A0D000000000000000000000000000000000818181C2B1B0
      B0FD0707070A0000000000000000000000000000000000000000000000000000
      0000000000003299CCFF0000000000000000000000000099CCFF006599FF0000
      000000000000000000000000000000000000000000000000000000000000000F
      151C0087BEF593DEFFFF00244097000000000000000000496E9791D9FFFF0059
      87F500090F1C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000065656491CAC8C7FF3636363F000000000E0E0E0E6969698B919090FF5F5F
      5E93000000000000000000000000000000000000000000000000000000000000
      00000000000065CCCCFF65FFFFFF006599FF006599FF0099CCFF006599FF0000
      0000000000000000000000000000000000000000000000000000000000000011
      1920008EC7FFDFF2FFFF59B6E3FF002341960023419662BFE9FF70CBF7FF005D
      8EFF000B11200000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000050505105C5C5BC1A2A1A1FFA7A5A5E0B3B2B1F39B9B9AFF515151970000
      0001000000000000000000000000000000000000000000000000000000000000
      000000000000006599FF32CCCCFF65FFFFFF65CCFFFF0099CCFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002D9CCBF0A8DBF2FFC2F1FFFFC2F0FFFF87C3E2FF1776A5EF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000003434243A0A6A5A5FF8E8C8CDC3B3A3A5C000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000354A5E0090C8FF0090C8FF00354A5E000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000070202021A0606062D0606062D0202021A000000070000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000000000000C0303031D0404042302020219000000080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000A040404231111114411111144040404230000000A0000
      0000000000000000000000000000000000000000000000000000000000000000
      0002000000000000000105050009070700140707001405050009000000010000
      0000000000030000000000000000000000000000000000000000000000000000
      00010E0F0E462A372A96315634CE386639E4426C43E4446245CE2F3A30960E0F
      0E45000000010000000000000000000000000000000000000000000000000000
      0000020202182323266842425CAB42427FD044448BDB505080CD4444549F1818
      1954000000080000000000000000000000000000000000000000000000000000
      00071C1C1C56696665A994756CDD976256ED9E6B60ED9C847DDD6A6867A91C1C
      1C56000000070000000000000000000000000000000000000000000000000000
      00001A1A00334949007B787802B48F8F0ACC929216CC7E7E17B44A4A0B7B1818
      003300000000000000000000000000000000000000000000000000000006242D
      2581236526FC206823FF2F7131FF458448FF5D935EFF71A373FF6DA06FFF4782
      4AFD242D25820000000600000000000000000000000000000000000000000606
      062845456BB902029BFF01019FFF1919A8FF3636B3FF4F4FBDFF5454BFFF3535
      B0FF4040549E01010112000000000000000000000000000000000000000E5B59
      599B731000FF751000FF852008FF933824FFA1503CFFAD6656FFAE6352FF943B
      27FF5B59599B0000000E00000000000000000000000000000000000000004848
      0066AEAE00F1BCBC00FFC0C00EFFC7C727FFCECE41FFD4D456FFD2D24FFFB8B8
      23F14949036600000000000000000000000000000000000000022A372A922167
      24FF206723FF1F6523FF2E6F2FFF418042FF528C55FF619763FF6A9D6CFF6297
      63FF3A793DFF29362A92000000020000000000000000000000000303031F3B3B
      84D6000099FF000098FF04049DFF1A1AA6FF2E2EAEFF3E3EB4FF4747B6FF3F3F
      B5FF1E1EA8FF45456AB70000000B0000000000000000000000076A6665A97412
      00FF741200FF731000FF811B04FF8D2F1AFF98422DFF9D4E3AFFA25342FFA151
      3FFF8D2F15FF6A6666A9000000070000000000000000000000005F5F0084BABA
      00FFBBBB00FFBABA00FFC0C00DFFC7C724FFCCCC37FFD2D248FFD5D551FFD3D3
      44FFCACA1AFF666602840000000000000000000000001011104B216522FF2065
      22FF226624FF1F6421FF256826FF397338FF468247FF4E864DFF4C854CFF4C85
      4CFF417A41FF286A29FF1011104B00000000000000000000000542425DA80000
      98FF000098FF000099FF00009AFF0A0A9FFF1E1EA6FF2626A9FF2828A9FF2828
      AAFF1919A5FF05059DFF2A2A2F73000000000000000023232360741100FF7310
      00FF731100FF730F00FF751200FF83220BFF8D301CFF903623FF8F3622FF9035
      22FF8A2B16FF761400FF2323236000000000000000003939004DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C803FFCECE16FFD3D327FFD5D52FFFD7D72EFFD8D8
      2DFFD7D720FFD2D205FF3F3F004D0000000000000006314A31B8256927FF2469
      27FF206622FF226725FF1E6622FF226A27FF2E7232FF337639FF38793CFF3679
      3BFF2A7231FF206C29FF314C33B800000006000000000F0F0F4008089DFD0000
      99FF00009AFF00009AFF00009AFF00009AFF06069FFF0C0CA2FF0E0EA3FF0D0D
      A4FF0404A1FF00009CFF2E2E91E40303031F010101118E7B76CF801900FF7617
      00FF731000FF751400FF741200FF761400FF831E03FF872408FF87270CFF8725
      09FF831B00FF801800FF8F7D76CF01010111060600099F9F00CACCCC04FFCFCF
      04FFCFCF00FFD1D100FFD2D200FFD5D504FFD9D911FFDBDB17FFDCDC16FFDEDE
      15FFDDDD09FFDDDD01FFAFAF00CA060600090B0C0B3D256D32F3328241FF3081
      3EFF1A722AFF1C742CFF1B762FFF207A33FF247C38FF24803AFF1F7B34FF1D7B
      34FF1B7B34FF1A7B34FF247738F30B0C0B3D000000093F3F549D0808A6FF2323
      B0FF0606A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF34343F851E1E1E59842502FE943714FF8F30
      0CFF851E00FF882300FF882200FF8B2300FF8A2500FF8B2800FF8C2700FF8C29
      00FF8E2900FF8F2C00FF8E3300FE1E1E1E594A4A0059D4D402FEDCDC1BFFDCDC
      0FFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      01FFE6E600FFE8E800FFE8E800FE525200591E2720731F883DFF449D5EFF3998
      55FF108332FF158839FF339853FF45A262FF45A264FF44A363FF329953FF188D
      3FFF138D3EFF178F40FF179041FF1E292273020202193B3B91DB2121B8FF5858
      CBFF1111B4FF0000A9FF0707B2FF1C1CBAFF1F1FBBFF1F1FBBFF1010B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF45458DD157565497973701FFA75524FFA14A
      13FF932F00FF953200FF9F4409FFA7531AFFA7551CFFA8551AFFA14809FF993B
      00FF9C3D00FF9D4000FF9D4100FF575654978E8E00A4E2E208FFE8E836FFE8E8
      21FFE4E400FFE7E700FFE9E90AFFECEC1AFFEEEE19FFEFEF18FFEFEF08FFEFEF
      00FFF1F100FFF4F400FFF4F400FF9E9E00A4202E257A1C9648FF219B4FFF1095
      43FF209B4FFF30A45CFF4BB172FF6ABF8DFF70C293FF6BC190FF52B679FF2AA7
      5AFF109B48FF129E4AFF14A04EFF202F277A0303031D2B2BA7EC1B1BC0FF1E1E
      C1FF0101B7FF0D0DBCFF2222C4FF4545CFFF5050D1FF5050D2FF3B3BCDFF1010
      C3FF0000BBFF0000BDFF0000BEFF3636A7E663615FA2A34A00FFA64E06FFA344
      00FFA74D02FFAA550AFFB76C29FFC28A47FFC48E4DFFC58C49FFBC7431FFAF5A
      08FFA84D00FFAB5200FFAC5300FF64625FA2A9A900B9ECEC09FFEFEF19FFEFEF
      01FFF0F007FFF4F40AFFF7F72CFFF9F949FFFAFA4CFFFBFB49FFFBFB32FFFBFB
      0CFFFBFB00FFFEFE00FFFEFE03FFB8B805B91115134F149E51FA08A049FF36B4
      6CFF8DD4AEFF86D2A8FF6BCA97FF8AD5ACFF9EDCBBFF8ED7B0FF63CA93FF37BB
      72FF19B05EFF12B05BFF14AC5AFA1115134F0101011445458BCB0000BDFF0303
      BDFF6161DCFF9494E7FF5959DBFF6565DEFF8383E3FF7979E3FF5353DCFF2424
      D0FF0101C7FF0000C7FF0000C9FF4A4A7DBD30303070AE5600FFAC5300FFBC70
      1FFFD3A663FFD2A25EFFCE9C51FFD7AE6EFFDDB886FFD9B173FFCF9A4CFFC181
      1EFFB96700FFB96700FFBA6700FF303030708989008EF7F700FFF8F800FFFAFA
      27FFFEFE74FFFEFE60FFFFFF51FFFFFF73FFFFFF82FFFFFF78FFFFFF58FFFFFF
      31FFFFFF17FFFFFF19FFFFFF1DFF8E8E128E01010114208250D137C37AFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF79DCADFF53D4
      96FF2FCC80FF12C46CFF238B59D101010114000000032E2E387B0202CCFF7777
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7474E7FF4C4C
      E0FF2323D9FF0000D2FF0000D4FF1D1D205C04040423B08E5CE6C88B22FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB466FFD49F
      3CFFCD8D19FFC78300FFB4965CE60404042335350035F6F603F6FFFF35FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      64FFFFFF4AFFFFFF3BFFF6F638F635350D35000000001A2A226E1FD180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF60E1
      A7FF27D788FF05D475FF1B2B246E0000000000000000050505252323BEED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7777
      EEFF3737E4FF0000DEFF40408CC5000000090000000046464587D39719FFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C674FFE0B3
      4DFFD89C18FFD49200FF464645870000000000000000A1A10FA1FFFF52FFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF66FFFFFF54FFA1A136A100000000000000000000000E218553C72BE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3CE5
      9DFF05E284FF218D5DC70000000E000000000000000000000000292932740F0F
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7171
      F1FF1515E9FF0000E8FF1111124600000000000000000202021AAC9871D9E3B0
      31FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC767FFE6B5
      34FFE1A600FFAE9E71D90202021A000000000000000025250725E8E833E8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF70FFE7E762E7252510250000000000000000000000000303031E2380
      51BD24EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF70F6BFFF30F3A2FF04F1
      8DFF23855BBD0303031E00000000000000000000000000000000000000083939
      58991414EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7575F6FF1F1F
      F4FF0000F2FF29293172000000000000000000000000000000000808082EAA9A
      73D6EDBD2DFFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5AFFF0C12BFFEDB7
      01FFAD9F73D60808082E000000000000000000000000000000003F3F113FE6E6
      4DE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFE6E678E63E3E203E00000000000000000000000000000000000000000101
      011218292068239966C824E795F526FDA7FF1EFCA4FF16E993F5209A68C81829
      2268010101120000000000000000000000000000000000000000000000000000
      00071F1F24613939A8D32C2CF9FF4848FCFF4848FCFF2D2DFCFF0D0DFAFF3F3F
      8FC11414154B0000000000000000000000000000000000000000000000000303
      031D3C3C3C7DB5A672DAF8C81CFFFACE24FFF9CB18FFF9C807FFB5A770DA3C3C
      3C7D0303031D0000000000000000000000000000000000000000000000002424
      0C2491913C91E8E87CE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFE8E88AE89191
      5491242416240000000000000000000000000000000000000000000000000000
      0000000000000000000F0D110F441C342A741C342A740D120F440000000F0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000202021B2A2A357542429BC73131CAE3464689BB1E1E235F0000
      000E000000000000000000000000000000000000000000000000000000000000
      0000000000020303031F272727655C5B579A5D5C599B28282866040303200000
      0002000000000000000000000000000000000000000000000000000000000000
      000004040204262615267B7B477BB0B065B0B0B065B07B7B487B262616260404
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF00FE070000FFFF0000F0030000C0030000
      C0030000C0030000C0030000C0030000C0030000C0030000C0030000C0030000
      C0030000C0030000C0030000C0030000C0030000C0030000C0070000C0030000
      F3C70000E1870000F3C70000E1870000F3C70000E1870000F10F0000E0070000
      F00F0000F81F0000F83F0000FC3F0000000000000000E817000000000000F00F
      000000000000E007000000000000C00300000000000080010000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000080010000000000008001000000000000C003
      000000000000E007000000000000F00F00000000000000000000000000000000
      000000000000}
  end
end
