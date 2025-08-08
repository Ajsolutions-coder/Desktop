inherited frmManClienteAlterarVarios: TfrmManClienteAlterarVarios
  Caption = 'Manuten'#231#227'o de Clientes - Selecionar para Altera'#231#227'o'
  ClientHeight = 581
  ClientWidth = 1185
  OnClose = FormClose
  ExplicitWidth = 1191
  ExplicitHeight = 610
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 521
    Width = 1185
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ExplicitTop = 498
    ExplicitWidth = 1185
    inherited btnCancelar: TcxButton
      Left = 776
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 776
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btnConfirmar: TcxButton
      Left = 978
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 978
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btnFechar: TcxButton
      Left = 1079
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1079
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    object btnAlterar: TcxButton
      Left = 877
      Top = 5
      Width = 101
      Height = 50
      Align = alRight
      Caption = 'Alterar [F3]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAlterarClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1185
    Height = 521
    ExplicitWidth = 1185
    ExplicitHeight = 498
    inherited pgcManutencao: TPageControl
      Width = 1181
      Height = 517
      ExplicitWidth = 1181
      ExplicitHeight = 494
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1173
        ExplicitHeight = 466
        inherited pnlDadosPrincipais: TPanel
          Width = 1173
          Height = 489
          ExplicitWidth = 1173
          ExplicitHeight = 466
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 1169
            Height = 485
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            ExplicitHeight = 462
            object pnl1: TPanel
              Left = 2
              Top = 2
              Width = 1043
              Height = 126
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Padding.Left = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 0
              ExplicitHeight = 103
              object pnl3: TPanel
                Left = 5
                Top = 2
                Width = 1033
                Height = 60
                Align = alTop
                BevelOuter = bvNone
                TabOrder = 1
                object grpStatus: TGroupBox
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 97
                  Height = 54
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
                    Top = 20
                    Width = 77
                    Height = 21
                    Style = csOwnerDrawVariable
                    CharCase = ecUpperCase
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    ParentFont = False
                    TabOrder = 0
                    Text = 'TODOS'
                    Items.Strings = (
                      'TODOS'
                      'ATIVOS'
                      'INATIVOS')
                    ItemIndex = 0
                  end
                end
                object grpGrupo: TGroupBox
                  AlignWithMargins = True
                  Left = 416
                  Top = 3
                  Width = 304
                  Height = 54
                  Align = alLeft
                  Caption = '| Grupo do Cliente |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 2
                  DesignSize = (
                    304
                    54)
                  object edtCodigoGrupo: TJvComboEdit
                    Left = 10
                    Top = 25
                    Width = 59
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
                    OnButtonClick = edtCodigoGrupoButtonClick
                    OnExit = edtCodigoGrupoExit
                    OnKeyDown = edtCodigoGrupoKeyDown
                  end
                  object edtDescricaoGrupo: TcxTextEdit
                    Left = 73
                    Top = 25
                    Anchors = [akLeft, akTop, akRight]
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 1
                    Width = 221
                  end
                end
                object grpRegiao: TGroupBox
                  AlignWithMargins = True
                  Left = 726
                  Top = 3
                  Width = 304
                  Height = 54
                  Align = alRight
                  Caption = '| Regi'#227'o |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 3
                  DesignSize = (
                    304
                    54)
                  object edtCodigoRegiao: TJvComboEdit
                    Left = 10
                    Top = 25
                    Width = 59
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
                    OnButtonClick = edtCodigoRegiaoButtonClick
                    OnExit = edtCodigoRegiaoExit
                    OnKeyDown = edtCodigoRegiaoKeyDown
                  end
                  object edtDescricaoRegiao: TcxTextEdit
                    Left = 73
                    Top = 25
                    Anchors = [akLeft, akTop, akRight]
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 1
                    Width = 221
                  end
                end
                object grpCidade: TGroupBox
                  AlignWithMargins = True
                  Left = 106
                  Top = 3
                  Width = 304
                  Height = 54
                  Align = alLeft
                  Caption = '| Cidade |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  DesignSize = (
                    304
                    54)
                  object edtCodigoCidade: TJvComboEdit
                    Left = 10
                    Top = 25
                    Width = 59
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
                    OnButtonClick = edtCodigoCidadeButtonClick
                    OnExit = edtCodigoCidadeExit
                    OnKeyDown = edtCodigoCidadeKeyDown
                  end
                  object edtNomeCidade: TcxTextEdit
                    Left = 73
                    Top = 25
                    Anchors = [akLeft, akTop, akRight]
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 1
                    Width = 221
                  end
                end
              end
              object pnl4: TPanel
                Left = 108
                Top = 62
                Width = 930
                Height = 59
                Align = alRight
                BevelOuter = bvNone
                TabOrder = 2
                ExplicitHeight = 36
                object grpTabelaPreco: TGroupBox
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 459
                  Height = 53
                  Align = alLeft
                  Caption = '| Tabela de Pre'#231'o |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  ExplicitHeight = 30
                  DesignSize = (
                    459
                    53)
                  object edtCodigoTabela: TJvComboEdit
                    Left = 10
                    Top = 20
                    Width = 59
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
                    OnButtonClick = edtCodigoTabelaButtonClick
                    OnExit = edtCodigoTabelaExit
                    OnKeyDown = edtCodigoTabelaKeyDown
                  end
                  object edtDescricaoTabela: TcxTextEdit
                    Left = 73
                    Top = 20
                    Anchors = [akLeft, akTop, akRight]
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 1
                    Width = 376
                  end
                end
                object grpVendedor: TGroupBox
                  AlignWithMargins = True
                  Left = 468
                  Top = 3
                  Width = 459
                  Height = 53
                  Align = alRight
                  Caption = '| Vendedor |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  ExplicitHeight = 30
                  DesignSize = (
                    459
                    53)
                  object edtCodigoVendedor: TJvComboEdit
                    Left = 10
                    Top = 20
                    Width = 59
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
                    OnButtonClick = edtCodigoVendedorButtonClick
                    OnExit = edtCodigoVendedorExit
                    OnKeyDown = edtCodigoVendedorKeyDown
                  end
                  object edtNomeVendedor: TcxTextEdit
                    Left = 73
                    Top = 20
                    Anchors = [akLeft, akTop, akRight]
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 1
                    Width = 376
                  end
                end
              end
              object pnl6: TPanel
                Left = 5
                Top = 62
                Width = 100
                Height = 59
                Align = alLeft
                BevelOuter = bvNone
                TabOrder = 0
                ExplicitHeight = 36
                object grpMarcar: TGroupBox
                  AlignWithMargins = True
                  Left = 3
                  Top = 0
                  Width = 97
                  Height = 56
                  Margins.Top = 0
                  Align = alLeft
                  Caption = '| Selecionar |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Padding.Top = 3
                  ParentFont = False
                  TabOrder = 0
                  ExplicitHeight = 33
                  object btnDesmarcar: TBitBtn
                    Left = 49
                    Top = 23
                    Width = 25
                    Height = 21
                    Hint = 'Desmarcar Todos'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      DE010000424DDE01000000000000760000002800000024000000120000000100
                      0400000000006801000000000000000000001000000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                      333333333333333333333333000033338833333333333333333F333333333333
                      0000333911833333983333333388F333333F3333000033391118333911833333
                      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
                      911118111118333338F3338F833338F3000033333911111111833333338F3338
                      3333F8330000333333911111183333333338F333333F83330000333333311111
                      8333333333338F3333383333000033333339111183333333333338F333833333
                      00003333339111118333333333333833338F3333000033333911181118333333
                      33338333338F333300003333911183911183333333383338F338F33300003333
                      9118333911183333338F33838F338F33000033333913333391113333338FF833
                      38F338F300003333333333333919333333388333338FFF830000333333333333
                      3333333333333333333888330000333333333333333333333333333333333333
                      0000}
                    NumGlyphs = 2
                    ParentFont = False
                    ParentShowHint = False
                    ShowHint = True
                    TabOrder = 0
                    OnClick = btnDesmarcarClick
                  end
                  object btnMarcar: TBitBtn
                    Left = 22
                    Top = 23
                    Width = 25
                    Height = 21
                    Hint = 'Marcar Todos'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      DE010000424DDE01000000000000760000002800000024000000120000000100
                      0400000000006801000000000000000000001000000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                      3333333333333333333333330000333333333333333333333333F33333333333
                      00003333344333333333333333388F3333333333000033334224333333333333
                      338338F3333333330000333422224333333333333833338F3333333300003342
                      222224333333333383333338F3333333000034222A22224333333338F338F333
                      8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                      33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                      0000333333333A222433333333333338F338F33300003333333333A222433333
                      333333338F338F33000033333333333A222433333333333338F338F300003333
                      33333333A222433333333333338F338F00003333333333333A22433333333333
                      3338F38F000033333333333333A223333333333333338F830000333333333333
                      333A333333333333333338330000333333333333333333333333333333333333
                      0000}
                    NumGlyphs = 2
                    ParentFont = False
                    ParentShowHint = False
                    ShowHint = True
                    TabOrder = 1
                    OnClick = btnMarcarClick
                  end
                end
              end
            end
            object cxgrdCadastro: TcxGrid
              Left = 2
              Top = 128
              Width = 1165
              Height = 355
              Align = alBottom
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Images = DMBase.ilCirculosStatus
              ParentFont = False
              PopupMenu = pmOpcoes
              TabOrder = 1
              ExplicitTop = 105
              object cxgrdCadastroDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataModeController.GridModeBufferCount = 50
                DataController.DataSource = DMCliente.dsLISTA_CLIENTE_ALTERAR
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PRD_ID'
                    Sorted = True
                  end
                  item
                    Kind = skCount
                    Column = cxgrdCadastroDBTableView1CLI_ID
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Clique aqui para definir filtro'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracDelayed
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdCadastroDBTableView1CLI_SELECIONADO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_SELECIONADO'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  VisibleForEditForm = bFalse
                  Width = 24
                end
                object cxgrdCadastroDBTableView1CLI_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'ATIVO'
                      ImageIndex = 0
                      Value = 'A'
                    end
                    item
                      Description = 'INATIVO'
                      ImageIndex = 2
                      Value = 'I'
                    end>
                  Properties.ShowDescriptions = False
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  HeaderGlyphAlignmentHorz = taCenter
                  Width = 49
                end
                object cxgrdCadastroDBTableView1CLI_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_ID'
                  FooterAlignmentHorz = taCenter
                  Width = 51
                end
                object cxgrdCadastroDBTableView1CLI_TIPO_PESSOA: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_TIPO_PESSOA'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Items = <
                    item
                      Description = 'F'#205'SICA'
                      ImageIndex = 0
                      Value = 'F'
                    end
                    item
                      Description = 'JUR'#205'DICA'
                      Value = 'J'
                    end
                    item
                      Description = 'CONSUMIDOR'
                      Value = 'C'
                    end>
                  Width = 75
                end
                object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                  Width = 352
                end
                object cxgrdCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_FANTASIA_APELIDO'
                  Width = 274
                end
                object cxgrdCadastroDBTableView1CLI_CNPJ_CPF: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_CNPJ_CPF'
                  Width = 102
                end
                object cxgrdCadastroDBTableView1CLI_IE_RG: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_IE_RG'
                end
                object cxgrdCadastroDBTableView1CLI_ENDERECO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_ENDERECO'
                  Width = 435
                end
                object cxgrdCadastroDBTableView1CLI_COMPLEMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_COMPLEMENTO'
                end
                object cxgrdCadastroDBTableView1CLI_NUMERO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_NUMERO'
                  Width = 55
                end
                object cxgrdCadastroDBTableView1CLI_BAIRRO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_BAIRRO'
                  Width = 166
                end
                object cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'CID_NOME'
                  Width = 207
                end
                object cxgrdCadastroDBTableView1CLI_CEP: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_CEP'
                  Width = 74
                end
                object cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn
                  DataBinding.FieldName = 'EST_SIGLA'
                  Width = 32
                end
                object cxgrdCadastroDBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_LIMITE_CREDITO'
                  Width = 83
                end
                object cxgrdCadastroDBTableView1CLI_VENDEDOR: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_VENDEDOR'
                  Width = 72
                end
                object cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
                  Width = 234
                end
                object cxgrdCadastroDBTableView1CLI_REGIAO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_REGIAO'
                  Width = 77
                end
                object cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'REG_DESCRICAO'
                  Width = 205
                end
                object cxgrdCadastroDBTableView1CLI_GRUPO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_GRUPO'
                  Width = 73
                end
                object cxgrdCadastroDBTableView1CLIG_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'CLIG_DESCRICAO'
                  Width = 217
                end
              end
              object cxgrdCadastroLevel1: TcxGridLevel
                GridView = cxgrdCadastroDBTableView1
              end
            end
            object pnl5: TPanel
              Left = 1045
              Top = 2
              Width = 122
              Height = 126
              Align = alRight
              TabOrder = 2
              ExplicitHeight = 103
              object btnFiltrar: TBitBtn
                Left = 1
                Top = 1
                Width = 120
                Height = 124
                Margins.Top = 8
                Align = alClient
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
                TabOrder = 0
                OnClick = btnFiltrarClick
                ExplicitHeight = 101
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 240
    Top = 512
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 184
    Top = 520
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 512
    PixelsPerInch = 96
  end
  object pmOpcoes: TPopupMenu
    Images = ilImagem
    Left = 216
    Top = 224
    object Exportar1: TMenuItem
      Caption = 'Exportar'
      ImageIndex = 0
      object ImprimirDados: TMenuItem
        Caption = 'Imprimir Dados'
        OnClick = ImprimirDadosClick
      end
      object ExportarrExcel: TMenuItem
        Caption = 'Exportar Excel'
        OnClick = ExportarrExcelClick
      end
      object ExportarTexto1: TMenuItem
        Caption = 'Exportar Texto'
        OnClick = ExportarTexto1Click
      end
      object ExportarHTML: TMenuItem
        Caption = 'Exportar HTML'
        OnClick = ExportarHTMLClick
      end
    end
    object ExpandirAgrupamentos1: TMenuItem
      Caption = 'Expandir Agrupamentos'
      ImageIndex = 1
      OnClick = ExpandirAgrupamentos1Click
    end
    object FecharGrupos1: TMenuItem
      Caption = 'Fechar Agrupamentos'
      ImageIndex = 2
      OnClick = FecharGrupos1Click
    end
    object SalvarGrade1: TMenuItem
      Caption = 'Salvar Grade'
      ImageIndex = 5
      OnClick = SalvarGrade1Click
    end
    object RestaurarGradeDefault1: TMenuItem
      Caption = 'Resetar Grade'
      ImageIndex = 6
      OnClick = RestaurarGradeDefault1Click
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 216
    Top = 280
  end
  object ilImagem: TImageList
    ColorDepth = cd32Bit
    Left = 216
    Top = 336
    Bitmap = {
      494C010108002000740010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003000000001002000000000000030
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000993232FF996565FFCCCC
      CCFFCCCCCCFFC0C0C0FF996565FF993232FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000003299FF003299FF003299FF003299FF003299FF003299FF0032
      99FF003299FF003299FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000065
      99FF006599FF006599FF006599FF0000000000000000C16866FFD06464FFC45B
      5BFFA27373FFD5CCCCFFD1C0BFFFF6F0EDFFF6F1EFFFE3E7E6FFE3E7E6FF932A
      29FF9A3636FFBF5E5FFF97423EFF00000000CC6565FFCC6565FF996565FF9965
      65FFD7D7D7FFF8F8F8FFCC6565FFCC6565FFCC6565FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000032
      99FF32CCFFFF00CCFFFF0099FFFF0099CCFF0099CCFF0099CCFF0099CCFF0099
      CCFF0099FFFF0099FFFF0099FFFF000000000000000000000000000000000000
      00000000000000000000000000000000000000000000006599FF65FFFFFF00CC
      FFFF32CCFFFF65CCFFFF3299CCFF006599FF00000000C46B69FFD06464FFCA5F
      60FFA25556FF922829FF922829FFF7EDEAFFFFFFFDFFF3F8F6FFF3F8F6FF9226
      26FF9A3535FFC46262FF97423EFF00000000CC6565FFCC6565FF996565FF9932
      32FFB2B2B2FFFFFFFFFFCC6565FFCC6565FFCC6565FF00000000000000000000
      00000000000000000000000000000000000000000000000000000000000032CC
      CCFF32FFFFFF006599FF003265FF003265FF003265FF003265FF003265FF0032
      65FF003265FF0099FFFF0099FFFF003299FF0000000000000000000000000000
      00000000000000000000000000000000000000000000006599FF65FFFFFF00CC
      FFFF32CCFFFF65CCFFFF3299CCFF006599FF00000000C36A68FFD06464FFC75D
      5DFFA55A5AFF922829FF922829FFDACECDFFF0EFEDFFFFFFFFFFFDFFFFFF9226
      26FF9A3535FFC36161FF97423EFF00000000CC6565FFCC6565FFCC6565FFCC65
      65FFCC6565FFCC6565FFCC6565FF008000FF008000FF009900FF009900FF0080
      00FF00000000000000000000000000000000993200FFF1F1F1FFF1F1F1FF65FF
      FFFF65FFFFFFC0C0C0FFFFECCCFFCC6500FFFFECCCFF003299FF00CCFFFFCC65
      00FFFFCC99FF006599FF0099FFFF003299FF993200FFF1F1F1FFFFECCCFF0065
      00FFFFECCCFFFFECCCFFF0CAA6FF006500FFFFCC99FF006599FF99FFFFFFCCFF
      FFFFCCFFFFFFCCFFFFFF99CCFFFF006599FF00000000C36A68FFD06464FFC75D
      5DFFA75C5BFF922829FF922829FFC1B4B3FFDEDEDCFFFFFFFFFFFDFFFFFF9125
      25FF9B3535FFC36161FF97423EFF00000000CC6565FFCC6565FFCC9999FFCC99
      99FFCC9999FFCC9999FFCC9999FFCC6565FFCC6565FF008000FF009900FF0099
      00FF008000FF000000000000000000000000993200FFF8F8F8FFF8F8F8FF65FF
      FFFF65FFFFFF90A9ADFFFFECCCFFCC9932FF656599FF00CCFFFF00CCFFFFCC99
      32FFF0CAA6FF006599FF0099FFFF003299FF993200FFF1F1F1FFF1F1F1FF0065
      00FFFFECCCFFFFECCCFFFFECCCFF006500FFF0CAA6FF006599FF99FFFFFF0099
      CCFF0099CCFF3299CCFF006599FF006599FF00000000C36A68FFD06464FFC75E
      5EFFB05A5BFFE9E2E2FFE9E2E2FFE9E2E2FFE9E2E2FFE9E2E2FFE9E2E2FF9B30
      30FFA33D3DFFC36061FF97423EFF00000000CC6565FFF1F1F1FFF1F1F1FFEAEA
      EAFFF1F1F1FFEAEAEAFFF1F1F1FFCC6565FF996565FFCC9999FFCC9999FF0099
      32FF009900FFCC9999FFCC9999FFCC9999FF993200FFCC6500FFCC9932FF0032
      99FF65FFFFFF65FFFFFF3299CCFF3299CCFF32FFFFFF32CCFFFF32CCFFFF0065
      99FF0065CCFF0099FFFF0099FFFF00000000993200FF006500FF006500FF0065
      00FF006500FF006500FF006500FF006500FF006500FF006599FF65FFFFFF00CC
      FFFF32CCFFFF65CCFFFF3299CCFF006599FF00000000C36B68FFD06464FFCC64
      63FFC76060FFD99090FFDB9494FFD98889FFD78686FFD18282FFCE7474FFC45A
      5AFFC65D5DFFC25F60FF97423EFF00000000CC6565FFF1F1F1FFE3E3E3FFD7D7
      D7FFD7D7D7FFD7D7D7FFE3E3E3FFCC6565FFCC6565FFFFECCCFFF0CAA6FF0099
      32FF009932FFF0CAA6FFF0CAA6FFCC9999FF993200FFFFFFFFFFFFFFFFFF4C4C
      4CFF006599FF65FFFFFF65FFFFFF65FFFFFF65FFFFFF32FFFFFF32CCFFFF00CC
      FFFF00CCFFFF0099FFFF006599FF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF1F1F1FFF1F1F1FFFFECCCFF006500FFFFECCCFF006599FF65FFFFFF00CC
      FFFF32CCFFFF65CCFFFF3299CCFF006599FF00000000D06464FFD06464FFD6A3
      A1FFD7A5A3FFD8A6A4FFD8A6A4FFD8A6A4FFD8A6A4FFD8A6A5FFD8A6A5FFD8A7
      A5FFD7A6A4FFD06464FF97423EFF00000000CC6565FFF1F1F1FFE3E3E3FFDDDD
      DDFFDDDDDDFFD7D7D7FFE3E3E3FFCC6565FF996565FF008000FF006500FF32CC
      65FF32CC32FF008000FF008000FFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFF8F8F8FFF8F8F8FF003265FF65FFFFFF65FFFFFF65FFFFFFCC99
      32FFFFECCCFFFFECCCFFFFECCCFF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF1F1F1FFF1F1F1FF006500FFFFECCCFF006599FF65FFFFFF65FF
      FFFF65FFFFFF99FFFFFF32CCFFFF006599FF00000000D06464FFD06464FFFEFD
      FDFFFEFDFDFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFFDFC
      FCFFE5C7C6FFD06464FF97423EFF00000000CC6565FFF1F1F1FFF8F8F8FFF1F1
      F1FFF1F1F1FFF1F1F1FFF1F1F1FFCC6565FF996565FF329932FF329965FF32CC
      65FF32CC65FF329932FF329932FFCC9999FF993200FFCC6500FFCC6500FFCC65
      00FFCC6500FFCC6500FFCC6500FFCC9932FF003265FF65FFFFFF65FFFFFFCC99
      32FFCC6500FFCC6500FFCC6500FF00000000993200FF006500FF006500FF0065
      00FF006500FF006500FF006500FF006500FF006500FF006599FFF8F8F8FFCCFF
      FFFF99FFFFFF99FFFFFF99FFFFFF006599FF00000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFF1F1F1FF006500FF65FF
      99FF65CC99FF008000FFF0CAA6FFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFFFFFFFFFFFFFFFFFCC6500FFF8F8F8FF006599FF65FFFFFFCC65
      00FFFFECCCFFFFECCCFFF0CAA6FF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF8F8F8FFF8F8F8FF006500FFF1F1F1FFF1F1F1FFF1F1F1FF0065
      99FF006599FF006599FF006599FF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFF1F1F1FFF1F1F1FF32CC
      65FF65CC65FFFFECCCFFF0CAA6FFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFFFFFFFFFFFFFFFFFCC6500FFF8F8F8FFF8F8F8FF006599FFCC65
      00FFFFECCCFFFFECCCFFFFECCCFF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF8F8F8FFF8F8F8FF006500FFF8F8F8FFF1F1F1FFF1F1F1FF0065
      00FFFFECCCFFFFECCCFFFFECCCFF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFFFFFFFFFF8F8F8FFF1F1
      F1FFFFECCCFFFFECCCFFFFECCCFFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFFFFFFFFFFFFFFFFFCC6500FFFFFFFFFFF8F8F8FFF8F8F8FFCC65
      00FFF1F1F1FFFFECCCFFFFECCCFF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF8F8F8FFF8F8F8FF006500FFF8F8F8FFF8F8F8FFF8F8F8FF0065
      00FFF1F1F1FFFFECCCFFFFECCCFF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFFFFFFFFFFFFFFFFFF1F1
      F1FFF1F1F1FFFFECCCFFD7D7D7FFCC9999FF993200FFFFFFFFFFFFFFFFFFCC65
      00FFFFFFFFFFFFFFFFFFFFFFFFFFCC6500FFFFFFFFFFFFFFFFFFFFFFFFFFCC65
      00FFF1F1F1FFFFECCCFFFFECCCFF00000000993200FFF8F8F8FFF8F8F8FF0065
      00FFF8F8F8FFF8F8F8FFF8F8F8FF006500FFF8F8F8FFF8F8F8FFF8F8F8FF0065
      00FFF1F1F1FFFFECCCFFFFECCCFF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFCDCDCDFFFEFE
      FEFFE5C7C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000CC9999FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFCC9965FFFF9965FFCC9965FF993200FF993200FF993200FF9932
      00FF993200FF993200FF993200FF993200FF993200FF993200FF993200FF9932
      00FF993200FF993200FF993200FF00000000993200FF993200FF993200FF9932
      00FF993200FF993200FF993200FF993200FF993200FF993200FF993200FF9932
      00FF993200FF993200FF993200FF0000000000000000D06464FFD06464FFFEFE
      FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
      FEFFE5C8C6FFD06464FF97423EFF000000000000000000000000000000000000
      0000000000000000000000000000F0CAA6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFCC9965FFFFCC65FF00000000CC6500FFFF6532FFFF6532FFFF65
      32FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF65
      32FFFF6532FFFF6532FFFF6532FF00000000CC6500FFFF6532FFFF6532FFFF65
      32FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF6532FFFF65
      32FFFF6532FFFF6532FFFF6532FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F0CAA6FFCC9999FFCC9999FFCC9999FFCC99
      99FFCC9999FFCC9965FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000996565FF996565FF9965
      65FF996565FF996565FF996565FF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFCCFFFFCCCCFF3232
      FFFF0032FFFF656599FFFFCC99FF996565FF0000000000000000CC3200FFCC32
      00FFCC3200FFCC6500FFCC6500FFFF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000CC3200FFCC32
      00FFCC3200FFCC6500FFCC6500FFFF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F8F8F8FF9999CCFF0032
      FFFF0032FFFF0032FFFF656599FF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      000000000000000000000000000000000000006500FF006500FF006500FF0065
      00FF00000000000099FF000099FF000099FF000099FF000099FF000099FF0000
      99FF000099FF000099FF000099FF000099FF0000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFFFF0032FFFF0032
      FFFF0032FFFF0032FFFF0032FFFF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      000000000000000000000000000000000000006500FF32CC65FF32CC65FF0065
      00FF00000000000099FF0032FFFF0032FFFF3232FFFF6565FFFF6599FFFFCCCC
      FFFFF0FBFFFFFFFFFFFFFFFFFFFF000099FF0000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFFFF3265FFFF0032
      FFFF0032FFFF0032FFFF3232FFFF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000FF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000FF9965FFFF9965FFCC6532FFCC6500FF0000
      000000000000000000000000000000000000006500FF65CC99FF32CC65FF0065
      00FF00000000000099FF0032FFFF0032FFFF3232FFFF6565FFFF6599FFFFCCCC
      FFFFF0FBFFFFFFFFFFFFFFFFFFFF000099FF0000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFFFFFFFFFFFF3265
      FFFF0032FFFF6599CCFFCC9999FF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000993200FF993200FF993200FF993200FF0000
      000000000000000000000000000000000000006500FF006500FF006500FF0065
      00FF00000000000099FF000099FF000099FF000099FF000099FF000099FF0000
      99FF000099FF000099FF000099FF000099FF0000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFCC9999FF996565FF996565FF0000000000000000CC3200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000996565FFF0CAA6FFF0CAA6FFFFCC
      99FFFFCC99FFFFCC99FFFFCC99FF996565FF00000000F8F8F8FFF1F1F1FFF1F1
      F1FFF8F8F8FF996565FFCC6565FF000000000000000000000000CC3200FF0000
      0000000000000000000000000000FF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000FF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000006500FF65CC
      99FF006500FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000996565FFFFCCCCFFF0CAA6FFF0CA
      A6FFF0CAA6FFFFCC65FFFFCC99FF996565FF00000000CC9965FFCC9965FFCC99
      65FFCC9965FF006500FF00000000000000000000000000000000CC3200FFCC32
      00FFCC3200FFCC6500FFCC3200FFFF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000CC3200FFCC32
      00FFCC3200FFCC6500FFCC3200FFFF9965FFFF9965FFCC6532FFCC6500FF0000
      0000000000000000000000000000000000000000000000000000006500FF65CC
      99FF65CC99FF006500FF006500FF000000000000000000000000000000000000
      000000000000006500FF006500FF00000000996565FF996532FF800000FF8000
      00FF800000FF993200FFCC9965FF996565FF0000000000000000000000000065
      00FF009932FF32FF65FF32CC65FF000000000000000000000000CC3200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CC3200FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000006500FF32CC65FF32CC
      65FF32CC65FF006500FF006500FF000000000000000000000000000000000000
      0000006500FF329932FF006500FF00000000996565FFF0CAA6FF993200FF8000
      00FF800000FF996532FFFFCC99FF996565FF0000000000000000000000000080
      00FF32CC65FF32CC65FF009932FF006500FF993200FF993200FF993200FF9932
      00FF993200FF0000000000000000000000000000000000000000000000000000
      0000326500FF326500FF0000000000000000993200FF993200FF993200FF9932
      00FF993200FF0000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000009932FF32CC32FF32CC
      32FF32CC65FF006500FF00000000000000000000000000000000000000000065
      00FF65CC65FF006500FF0000000000000000CC9965FFF8F8F8FFEAEAEAFF8000
      00FF800000FFF0CAA6FFF0CAA6FF996565FF0000000000000000000000000000
      0000003200FF32CC32FF006500FF00000000993200FFFF9965FFCC9932FFCC65
      32FF993200FF0000000000000000000000000000000000000000000000000000
      0000326500FF326500FF0000000000000000993200FFFF9965FFCC9932FFCC65
      32FF993200FF0000000000000000000000000000000000000000000000000000
      CCFF0000CCFF0000CCFF0000CCFF000000000000000000000000000000000065
      00FF009932FF32CC32FF329932FF006500FF006500FF006500FF32CC65FF65CC
      65FF006500FF000000000000000000000000CC9965FFFFFFFFFFFFFFFFFF8000
      00FF993200FFFFECCCFFF0CAA6FF996565FF0000000000000000000000000000
      0000006500FF009932FF006500FF00000000993200FF993200FF993200FF9932
      00FF993200FF0000000000000000000000000000000000000000326500FF3265
      00FF326500FF326500FF326500FF326500FF993200FF993200FF993200FF9932
      00FF993200FF0000000000000000000000000000000000000000000000000000
      CCFF0000CCFF0000CCFF0000CCFF000000000000000000000000000000000065
      00FF006500FF009932FF329932FF32CC32FF32CC32FF32CC65FF32CC65FF0065
      00FF00000000000000000000000000000000CC9965FFFFFFFFFFFFFFFFFFEAEA
      EAFFFFFFFFFF996565FF996565FF996565FF0000000000000000000000000000
      0000006500FF008000FF006500FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000326500FF3265
      00FF326500FF326500FF326500FF326500FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      CCFF0000CCFF0000CCFF0000CCFF000000000000000000000000000000000000
      000000000000006500FF329932FF009932FF009932FF006500FF006500FF0000
      000000000000000000000000000000000000FF9965FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF996565FFCC9965FF000000000000000000000000000000000065
      00FF009900FF006500FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000326500FF326500FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      CCFF0000CCFF0000CCFF0000CCFF000000000000000000000000000000000000
      00000000000000000000006500FF006500FF006500FF00000000000000000000
      000000000000000000000000000000000000FF9965FFCC9965FFCC9965FFCC99
      65FFCC9965FF996565FF0000000000000000006500FF006500FF006500FF0065
      00FF006500FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000326500FF326500FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000300000000100010000000000800100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
  object dxComponentPrinter: TdxComponentPrinter
    CurrentLink = dxComponentPrinterLink1
    PreviewOptions.ShowExplorer = True
    Version = 0
    Left = 72
    Top = 216
    object dxComponentPrinterLink1: TdxGridReportLink
      Component = cxgrdCadastro
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.PageHeader.LeftTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 42514.445729884260000000
      OptionsCards.AutoWidth = True
      OptionsCards.InterCardsSpaceHorz = 2
      OptionsCards.InterCardsSpaceVert = 2
      OptionsCards.KeepSameHeight = False
      OptionsSelection.ProcessExactSelection = True
      BuiltInReportLink = True
    end
  end
end
