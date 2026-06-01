inherited FrmManCargaMotagem: TFrmManCargaMotagem
  Caption = 'Montagem de Carga'
  ClientHeight = 588
  ClientWidth = 1284
  OnClose = FormClose
  ExplicitWidth = 1300
  ExplicitHeight = 627
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 528
    Width = 1284
    ExplicitTop = 528
    ExplicitWidth = 1284
    inherited btnCancelar: TcxButton
      Left = 979
      LookAndFeel.SkinName = ''
      ExplicitLeft = 979
    end
    inherited btnConfirmar: TcxButton
      Left = 1080
      Caption = 'Adicionar [F12]'
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1080
    end
    inherited btnFechar: TcxButton
      Left = 1181
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1181
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
    object btnAlterarPedido: TcxButton
      Left = 777
      Top = 2
      Width = 101
      Height = 56
      Align = alRight
      Caption = 'Alterar [F3]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAlterarPedidoClick
      ExplicitLeft = 979
    end
    object btnExcluirItem: TcxButton
      Left = 878
      Top = 2
      Width = 101
      Height = 56
      Align = alRight
      Caption = 'Excluir [F10]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 2
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnExcluirItemClick
      ExplicitLeft = 872
      ExplicitTop = 0
    end
  end
  inherited pnlDados: TPanel
    Width = 1284
    Height = 528
    ExplicitWidth = 1284
    ExplicitHeight = 528
    inherited pgcManutencao: TPageControl
      Width = 1280
      Height = 524
      ExplicitWidth = 1280
      ExplicitHeight = 524
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1272
        ExplicitHeight = 496
        inherited pnlDadosPrincipais: TPanel
          Width = 1272
          Height = 496
          ExplicitWidth = 1272
          ExplicitHeight = 496
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 1262
            Height = 75
            Align = alTop
            Caption = '| Filtrar Pedidos de Venda |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object pnl1: TPanel
              Left = 2
              Top = 15
              Width = 1258
              Height = 58
              Align = alClient
              BevelOuter = bvNone
              TabOrder = 0
              object grpPerido: TGroupBox
                AlignWithMargins = True
                Left = 945
                Top = 3
                Width = 217
                Height = 52
                Align = alRight
                Caption = '| Data Emiss'#227'o |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 3
                ExplicitLeft = 943
                object Label1: TLabel
                  Left = 10
                  Top = 11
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
                object Label2: TLabel
                  Left = 113
                  Top = 11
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
                  Top = 26
                  Width = 97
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
                  Left = 113
                  Top = 26
                  Width = 97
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
              object grpVendedor: TGroupBox
                AlignWithMargins = True
                Left = 343
                Top = 3
                Width = 338
                Height = 52
                Align = alLeft
                Caption = '| Vendedor |'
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
                DesignSize = (
                  338
                  52)
                object edtVendedor: TJvComboEdit
                  Left = 10
                  Top = 20
                  Width = 79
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
                  OnButtonClick = edtVendedorButtonClick
                  OnExit = edtVendedorExit
                end
                object edtNomeVendedor: TcxTextEdit
                  Left = 92
                  Top = 20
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
                  Width = 235
                end
              end
              object grpRegiao: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 334
                Height = 52
                Align = alLeft
                Caption = '| Regi'#227'o |'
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
                DesignSize = (
                  334
                  52)
                object edtRegiao: TJvComboEdit
                  Left = 10
                  Top = 20
                  Width = 79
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
                  OnButtonClick = edtRegiaoButtonClick
                  OnExit = edtRegiaoExit
                end
                object edtNomeRegiao: TcxTextEdit
                  Left = 92
                  Top = 20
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
                  Width = 232
                end
              end
              object grpCidade: TGroupBox
                AlignWithMargins = True
                Left = 687
                Top = 3
                Width = 252
                Height = 52
                Align = alClient
                Caption = '| Cidade |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                ExplicitWidth = 250
                DesignSize = (
                  252
                  52)
                object cbbCidade: TcxLookupComboBox
                  Left = 10
                  Top = 20
                  Anchors = [akLeft, akTop, akRight]
                  ParentFont = False
                  Properties.KeyFieldNames = 'CID_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'CID_NOME'
                    end
                    item
                      FieldName = 'EST_SIGLA'
                    end>
                  Properties.ListOptions.SyncMode = True
                  Properties.ListSource = DMCidade.dsLISTA_CIDADE
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  ExplicitWidth = 228
                  Width = 230
                end
              end
              object btnFiltrar: TBitBtn
                AlignWithMargins = True
                Left = 1166
                Top = 1
                Width = 89
                Height = 54
                Margins.Left = 1
                Margins.Top = 1
                Align = alRight
                Caption = 'Filtrar [F1]'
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
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFABA7A68C8888C09596FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBC9E9E9EBEBE
                  BEFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFACA8A7
                  86868A2A669A4B7BA0C09494FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFBDBDBD9C9C9C767676898989BEBEBEFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF9B9D9D5492C22E99FF1B7CCB557A97C19595FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB0B0B09F9F9FAAAAAA8787
                  878A8A8ABFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF3DADFF
                  57C1FF4DB1FF3196FA197CC9537997C19495FF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFB2B2B2BFBFBFBABABAA9A9A9858585898989BEBEBEFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FF41ABFF5DBFFE4DAFFF3196FA197BC85A
                  7A97C29594FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABA
                  BAA9A9A98484848C8C8CBFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF42ABFE5CC0FE4DAFFF3096FA197AC8587A96C19494FF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABABAA9A9A98484848B8B8BBEBEBE
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF42ACFE5CC0FE4DAFFF2E
                  94FA187AC75F7C97BB9396FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4
                  B4C1C1C1BABABAA8A8A88383838F8F8FBBBBBBFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FF44ADFE5CBFFE4DB0FF2D94F81979C6437397FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5B5C1C1C1BABABAA6A6A6838383
                  818181FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF46AEFE5C
                  BFFE4CB0FF3F97ED577B94FF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                  AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFB6B6B6C1C1C1B9B9B9AAAAAA898989FF00FFFF00FFFF00FFA1A1A1A1
                  A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF46AFFE66C5FFA3CCF1BEB3AB867170A980
                  7AAE837EE5D8BDFFFFE2FFFFE2FFFFE0EEDFC6AE837EAE837EFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB6B6B6C6C6C6CACACA
                  B4B4B47B7B7B979797A1A1A1D1D1D1F0F0F0F0F0F0EFEFEFDADADAA1A1A1A1A1
                  A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFDCBFB8C69E8ED8BDA3FFFFDDFFFFDDFFFFDBFFFFDAFFFFDB
                  FFFFDDFFFFE9DEC9B7AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFCACACAAAAAAABDBDBDEEEEEEEEEEEEED
                  EDEDECECECEDEDEDEEEEEEF4F4F4CACACAA1A1A1FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE857FDEC0A5FFF3
                  C1FCF1C8FFFFDAFFFFD9FFFFDAFFFFE0FFFFE4FFFFEFFFFFFFDDCAC8AE837EFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  A2A2A2C1C1C1E0E0E0E2E2E2ECECECECECECECECECEFEFEFF1F1F1F7F7F7FFFF
                  FFD2D2D2A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFAE837EFFEFB9F5D4A5FBF0C6FFFFDBFFFFDAFFFFDDFFFFEB
                  FFFFF5FFFFFBFFFFFDFFFFFEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1DCDCDCCDCDCDE0E0E0EDEDEDEC
                  ECECEEEEEEF5F5F5FAFAFAFDFDFDFEFEFEFEFEFEA1A1A1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4F8D6A2F2C9
                  97FCEDC4FFFFDBFFFFDAFFFFE0FFFFF0FFFFFEFFFFFDFFFFF5FFFFEBE1D3B8AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  D0D0D0CDCDCDC4C4C4E0E0E0EDEDEDECECECEFEFEFF7F7F7FEFEFEFEFEFEFAFA
                  FAF5F5F5CCCCCCA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFAE837EFFF3BFF4CB95F0C18EF9E5BAFEFDD7FFFFDCFFFFDFFFFFEC
                  FFFFF8FFFFF8FFFFECFFFFE0FFFFE3AE837EFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFA1A1A1DFDFDFC4C4C4BFBFBFD9D9D9EAEAEAED
                  EDEDEFEFEFF5F5F5FBFBFBFBFBFBF5F5F5EFEFEFF1F1F1A1A1A1FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EFFF4C0F3C994EEB8
                  84F5D5A5FDF3CBFFFFDCFFFFDDFFFFE2FFFFE8FFFFE9FFFFE2FFFFDDFFFFE3AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  DFDFDFC3C3C3B9B9B9CDCDCDE4E4E4EDEDEDEEEEEEF0F0F0F3F3F3F4F4F4F0F0
                  F0EEEEEEF1F1F1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFAE837EFFF5C3F6D19CEEB27DF1C593F7E0B3FDF7D0FFFFDCFFFFDD
                  FFFFDDFFFFDDFFFFDBFFFFDAFFFFE1AE837EFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFA1A1A1E1E1E1C9C9C9B5B5B5C2C2C2D5D5D5E6
                  E6E6EDEDEDEEEEEEEEEEEEEEEEEEEDEDEDECECECF0F0F0A1A1A1FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4FDE6B2F3C9
                  96F2C792F3D09CF8E3B5FCF5CDFFFFDAFFFFDCFFFFDBFFFFDBFFFFDCE2D3B8AE
                  837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                  D0D0D0D7D7D7C4C4C4C2C2C2C7C7C7D6D6D6E4E4E4ECECECEDEDEDEDEDEDEDED
                  EDEDEDEDCDCDCDA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFAE837EFFFED0FCF0D6F8E0BEF4CF9DF3CD9AF6D8AAFBEABF
                  FDF4CBFCF7CFFEF8D1FFFFDEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1E7E7E7E9E9E9DBDBDBC8C8C8C6
                  C6C6D0D0D0DDDDDDE4E4E4E5E5E5E7E7E7EEEEEEA1A1A1FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EE0CAB2FFFF
                  FFFEF9F2F8E1BEF1C48DEEBA85F1C491F4D1A1F8DEB0FFF7C6DDC7AEAE837EFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  A1A1A1C9C9C9FFFFFFF8F8F8DBDBDBBFBFBFB9B9B9C1C1C1CACACAD4D4D4E2E2
                  E2C5C5C5A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFAE837ED9C6C0FFFFFFFFF7D7F8DAA6F4CB95F5CD99
                  F9D9A6FFF1BBDEC2A9AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1CCCCCCFFFFFFEBEBEBCF
                  CFCFC4C4C4C7C7C7CFCFCFDDDDDDC3C3C3A1A1A1FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE83
                  7EAE837EE8D5B4FFF9C5FFF5C0FFF5C2EED8B7AE837EAE837EFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFA1A1A1A1A1A1CECECEE2E2E2DFDFDFE0E0E0D2D2D2A1A1A1A1A1
                  A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                  AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1A1
                  A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FF}
                Layout = blGlyphTop
                NumGlyphs = 2
                ParentFont = False
                TabOrder = 4
                OnClick = btnFiltrarClick
                ExplicitTop = 8
                ExplicitHeight = 47
              end
            end
          end
          object grpProdutos: TGroupBox
            Left = 2
            Top = 83
            Width = 1268
            Height = 411
            Align = alClient
            BiDiMode = bdLeftToRight
            Caption = '| Pedidos da Carga  |'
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
            object cxgrdItens: TcxGrid
              Left = 5
              Top = 15
              Width = 1258
              Height = 339
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              PopupMenu = pmPedidos
              TabOrder = 0
              object cxgrdbtblvwItens: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnCustomDrawCell = cxgrdbtblvwItensCustomDrawCell
                DataController.DataSource = DMCarga.dsSELECIONAR_PEDIDOS
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'CARGI_SEQUENCIA'
                    Column = cxgrdbtblvwItensPEV_ID
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_VOLUME'
                    Column = cxgrdbtblvwItensPEV_VOLUME
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_PESO_BRUTO'
                    Column = cxgrdbtblvwItensPEV_PESO_BRUTO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_PESO_LIQUIDO'
                    Column = cxgrdbtblvwItensPEV_PESO_LIQUIDO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_VALOR_TOTAL'
                    Column = cxgrdbtblvwItensPEV_VALOR_TOTAL
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Clique aqui para definir filtro'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracDelayed
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsCustomize.DataRowSizing = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbtblvwItensPEV_SELECIONADO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_SELECIONADO'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Width = 20
                end
                object gridItensDBTableView1PEV_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_STATUS'
                  Width = 65
                end
                object cxgrdbtblvwItensPEV_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_ID'
                  Options.Editing = False
                  Width = 79
                end
                object cxgrdbtblvwItensPEV_DT_EMISSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_DT_EMISSAO'
                  Options.Editing = False
                  Width = 74
                end
                object cxgrdbtblvwItensPEV_DT_ENTREGA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_DT_ENTREGA'
                  Width = 74
                end
                object cxgrdbtblvwItensNOP_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'NOP_DESCRICAO'
                  Width = 115
                end
                object cxgrdbtblvwItensPEV_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_VALOR_TOTAL'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 86
                end
                object cxgrdbtblvwItensPEV_CLIENTE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_CLIENTE'
                  Options.Editing = False
                  Width = 66
                end
                object cxgrdbtblvwItensCLI_RSOCIAL_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                  Options.Editing = False
                  Width = 219
                end
                object cxgrdbtblvwItensREG_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'REG_DESCRICAO'
                  Options.Editing = False
                  Width = 161
                end
                object cxgrdbtblvwItensCID_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'CID_NOME'
                  Options.Editing = False
                  Width = 184
                end
                object cxgrdbtblvwItensEST_SIGLA: TcxGridDBColumn
                  DataBinding.FieldName = 'EST_SIGLA'
                  Options.Editing = False
                  Width = 26
                end
                object cxgrdbtblvwItensPEV_VENDEDOR: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_VENDEDOR'
                  Options.Editing = False
                  Width = 61
                end
                object cxgrdbtblvwItensVDR_FANTASIA_APELIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
                  Options.Editing = False
                  Width = 137
                end
                object cxgrdbtblvwItensPEV_PESO_BRUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_PESO_BRUTO'
                  Options.Editing = False
                  Width = 74
                end
                object cxgrdbtblvwItensPEV_PESO_LIQUIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_PESO_LIQUIDO'
                  Options.Editing = False
                  Width = 79
                end
                object cxgrdbtblvwItensPEV_METRAGEM_CUBICA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_METRAGEM_CUBICA'
                  Options.Editing = False
                  Width = 92
                end
                object cxgrdbtblvwItensPEV_VOLUME: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_VOLUME'
                  Options.Editing = False
                  Width = 53
                end
                object cxgrdbtblvwItensPRODUTO_NEGATIVO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRODUTO_NEGATIVO'
                  Visible = False
                end
                object cxgrdbtblvwItensPEV_AJUSTE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_AJUSTE'
                  Visible = False
                  Width = 72
                end
                object cxgrdbtblvwItensCLI_ENDERECO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_ENDERECO'
                  Visible = False
                  Width = 347
                end
                object cxgrdbtblvwItensCLI_NUMERO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_NUMERO'
                  Visible = False
                  Width = 74
                end
                object cxgrdbtblvwItensCLI_BAIRRO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_BAIRRO'
                  Visible = False
                  Width = 119
                end
                object cxgrdbtblvwItensCLI_COMPLEMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_COMPLEMENTO'
                  Visible = False
                end
                object cxgrdbtblvwItensCLI_REGIAO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_REGIAO'
                  Visible = False
                end
                object cxgrdbtblvwItensPEV_FORMA_PAGAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_FORMA_PAGAMENTO'
                  Visible = False
                  Width = 92
                end
                object cxgrdbtblvwItensFPG_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'FPG_DESCRICAO'
                  Visible = False
                  Width = 208
                end
                object cxgrdbtblvwItensPEV_TRANSPORTADOR: TcxGridDBColumn
                  DataBinding.FieldName = 'PEV_TRANSPORTADOR'
                  Visible = False
                  Width = 112
                end
                object cxgrdbtblvwItensTRANSP_RSOCIAL_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'TRANSP_RSOCIAL_NOME'
                  Visible = False
                  Width = 279
                end
              end
              object cxgrdItensDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                Navigator.Buttons.First.Visible = True
                Navigator.Buttons.PriorPage.Visible = True
                Navigator.Buttons.Prior.Visible = True
                Navigator.Buttons.Next.Visible = True
                Navigator.Buttons.NextPage.Visible = True
                Navigator.Buttons.Last.Visible = True
                Navigator.Buttons.Insert.Visible = True
                Navigator.Buttons.Append.Visible = False
                Navigator.Buttons.Delete.Visible = True
                Navigator.Buttons.Edit.Visible = True
                Navigator.Buttons.Post.Visible = True
                Navigator.Buttons.Cancel.Visible = True
                Navigator.Buttons.Refresh.Visible = True
                Navigator.Buttons.SaveBookmark.Visible = True
                Navigator.Buttons.GotoBookmark.Visible = True
                Navigator.Buttons.Filter.Visible = True
                ScrollbarAnnotations.CustomAnnotations = <>
                OnCustomDrawCell = cxgrdItensDBTableView1CustomDrawCell
                DataController.DataSource = DMCarga.dsSEL_PEDIDO_VENDA_ITEM
                DataController.DetailKeyFieldNames = 'PEVI_PEDIDO_VENDA'
                DataController.KeyFieldNames = 'PEVI_PEDIDO_VENDA; PEVI_SEQUENCIA'
                DataController.MasterKeyFieldNames = 'PEV_ID'
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsBehavior.FocusCellOnTab = True
                OptionsBehavior.IncSearch = True
                OptionsBehavior.FocusCellOnCycle = True
                OptionsCustomize.ColumnFiltering = False
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnHorzSizing = False
                OptionsCustomize.ColumnMoving = False
                OptionsCustomize.ColumnSorting = False
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.HideFocusRectOnExit = False
                OptionsSelection.HideSelection = True
                OptionsView.CellAutoHeight = True
                OptionsView.ColumnAutoWidth = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_SEQUENCIA'
                end
                object cxgrdItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_PRODUTO'
                end
                object cxgrdItensDBTableView1PEVI_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_DESCRICAO'
                end
                object cxgrdItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_UN_VENDA'
                end
                object cxgrdItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QUANTIDADE'
                end
                object cxgrdItensDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_UNITARIO'
                end
                object cxgrdItensDBTableView1PEVI_VALOR_DESCONTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_DESCONTO'
                end
                object cxgrdItensDBTableView1PEVI_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_TOTAL'
                end
                object cxgrdItensDBTableView1PEVI_QTDE_ESTOQUE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QTDE_ESTOQUE'
                end
                object cxgrdItensDBTableView1ESTOQUE_NF: TcxGridDBColumn
                  DataBinding.FieldName = 'ESTOQUE_NF'
                end
                object cxgrdItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'GRA_DESCRICAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_EMPRESA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_EMPRESA'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_FRETE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_FRETE'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_GRADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_GRADE'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_SUB_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_SUB_TOTAL'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_COMISSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_COMISSAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_DESCONTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_DESCONTO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_ACRESCIMO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_ACRESCIMO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_FRETE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_FRETE'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_ACRESCIMO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_ACRESCIMO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_COMISSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_COMISSAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_FATOR_CONVERSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_FATOR_CONVERSAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_QTDE_CONVERSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QTDE_CONVERSAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_TIPO_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_TIPO_PRODUTO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_UNITARIO_NF: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_UNITARIO_NF'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_TOTAL_NF: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_TOTAL_NF'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_SELECIONADO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_SELECIONADO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_DESC_RATEADO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_DESC_RATEADO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_ACRESC_RATEADO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_ACRESC_RATEADO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_PESO_BRUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_PESO_BRUTO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_PESO_LIQUIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_PESO_LIQUIDO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_METRAGEM: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_METRAGEM'
                  Visible = False
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvwItens
                object cxgrdItensLevel1: TcxGridLevel
                  GridView = cxgrdItensDBTableView1
                end
              end
            end
            object pnlTotais: TPanel
              Left = 5
              Top = 354
              Width = 1258
              Height = 52
              Align = alBottom
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlTotais'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Padding.Left = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              ShowCaption = False
              TabOrder = 1
              Visible = False
              DesignSize = (
                1258
                52)
              object lbl15: TLabel
                Left = 1133
                Top = 4
                Width = 82
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Total da Carga'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label3: TLabel
                Left = 595
                Top = 4
                Width = 74
                Height = 13
                Alignment = taCenter
                Anchors = [akTop, akRight]
                Caption = 'Qtde Pedidos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label4: TLabel
                Left = 695
                Top = 4
                Width = 48
                Height = 13
                Alignment = taCenter
                Anchors = [akTop, akRight]
                Caption = 'Volumes'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label5: TLabel
                Left = 907
                Top = 4
                Width = 61
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Peso Bruto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label6: TLabel
                Left = 1020
                Top = 6
                Width = 70
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Peso L'#237'quido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label7: TLabel
                Left = 794
                Top = 4
                Width = 99
                Height = 13
                Alignment = taCenter
                Anchors = [akTop, akRight]
                Caption = 'Metragem C'#250'bica'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object dbedtFC_VALOR_VENDA: TcxDBCurrencyEdit
                Left = 1133
                Top = 19
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'CARG_VALOR_TOTAL'
                DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                TabOrder = 4
                Width = 116
              end
              object dbedtFC_QTDE_PEDIDOS: TcxDBCurrencyEdit
                Left = 595
                Top = 19
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'FC_QTDE_PEDIDOS'
                DataBinding.DataSource = DMCarga.dsTB_CARGA
                ParentFont = False
                Properties.Alignment.Horz = taCenter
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
                TabOrder = 0
                Width = 93
              end
              object dbedtFC_VOLUMES: TcxDBCurrencyEdit
                Left = 695
                Top = 19
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'FC_VOLUMES'
                DataBinding.DataSource = DMCarga.dsTB_CARGA
                ParentFont = False
                Properties.Alignment.Horz = taCenter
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
                Width = 93
              end
              object dbedtFC_PESO_BRUTO: TcxDBCurrencyEdit
                Left = 907
                Top = 19
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'FC_PESO_BRUTO'
                DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                Width = 107
              end
              object dbedtFC_PESO_LIQUIDO: TcxDBCurrencyEdit
                Left = 1020
                Top = 19
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'FC_PESO_LIQUIDO'
                DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                Width = 107
              end
              object dbedtFC_METRAGEM: TcxDBCurrencyEdit
                Left = 794
                Top = 19
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'FC_METRAGEM'
                DataBinding.DataSource = DMCarga.dsTB_CARGA
                ParentFont = False
                Properties.Alignment.Horz = taCenter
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
                TabOrder = 5
                Width = 107
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 312
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object pmPedidos: TPopupMenu
    Left = 632
    Top = 296
    object SelecionarTodos1: TMenuItem
      Caption = 'Selecionar Todos'
      OnClick = SelecionarTodos1Click
    end
    object DesmarcarTodos1: TMenuItem
      Caption = 'Desmarcar Todos'
      OnClick = DesmarcarTodos1Click
    end
    object SalvarGrade1: TMenuItem
      Caption = 'Salvar Grade'
      OnClick = SalvarGrade1Click
    end
    object ResetarGrade1: TMenuItem
      Caption = 'Resetar Grade'
      OnClick = ResetarGrade1Click
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxgrdItens
    PopupMenus = <>
    AlwaysFireOnPopup = True
    Left = 440
    Top = 392
  end
end
