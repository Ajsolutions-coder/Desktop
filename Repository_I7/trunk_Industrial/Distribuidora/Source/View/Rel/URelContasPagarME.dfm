inherited frmRelContasPagarME: TfrmRelContasPagarME
  Caption = 'Relat'#243'rio Contas a Pagar'
  ClientHeight = 316
  ClientWidth = 703
  OnClose = FormClose
  ExplicitWidth = 709
  ExplicitHeight = 345
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 270
    Width = 703
    ExplicitTop = 270
    ExplicitWidth = 703
    inherited btnCancelar: TBitBtn
      Left = 445
      ExplicitLeft = 445
    end
    inherited btnConfirmar: TBitBtn
      Left = 570
      OnClick = btnConfirmarClick
      ExplicitLeft = 570
    end
  end
  inherited pnlDados: TPanel
    Width = 703
    Height = 270
    ExplicitWidth = 703
    ExplicitHeight = 270
    inherited pgcManutencao: TPageControl
      Width = 699
      Height = 266
      ExplicitWidth = 699
      ExplicitHeight = 266
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 691
        ExplicitHeight = 238
        inherited pnlFiltros: TPanel
          Width = 691
          Height = 238
          ExplicitWidth = 691
          ExplicitHeight = 238
          object pnlFiltro1: TPanel
            Left = 2
            Top = 85
            Width = 687
            Height = 75
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpTipo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 121
              Height = 61
              Align = alLeft
              Caption = '| Informe o Tipo |'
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
              object cbbTipoRelatorio: TJvComboBox
                Left = 10
                Top = 33
                Width = 101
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
                Text = 'SINT'#201'TICO'
                Items.Strings = (
                  'SINT'#201'TICO'
                  'ANAL'#205'TICO')
                ItemIndex = 0
              end
            end
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 460
              Top = 7
              Width = 220
              Height = 61
              Align = alClient
              Caption = '| Informe o per'#237'odo da consulta |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 4
              object lbl5: TLabel
                Left = 8
                Top = 17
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
              object lbl7: TLabel
                Left = 112
                Top = 17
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
              object edtDataInicial: TJvDateEdit
                Left = 8
                Top = 33
                Width = 98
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
                Left = 112
                Top = 33
                Width = 98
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
            object grpFiltrar: TGroupBox
              AlignWithMargins = True
              Left = 338
              Top = 7
              Width = 116
              Height = 61
              Align = alLeft
              Caption = '| Filtrar por |'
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
              TabOrder = 3
              object cbbTipoData: TJvComboBox
                Left = 10
                Top = 33
                Width = 96
                Height = 21
                Style = csOwnerDrawVariable
                BiDiMode = bdLeftToRight
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                ParentBiDiMode = False
                ParentFont = False
                TabOrder = 0
                Text = 'EMISS'#195'O'
                Items.Strings = (
                  'EMISS'#195'O'
                  'VENCIMENTO'
                  'PAGAMENTO')
                ItemIndex = 0
              end
            end
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 220
              Top = 7
              Width = 112
              Height = 61
              Align = alLeft
              Caption = '| Status |'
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
              TabOrder = 2
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 33
                Width = 95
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
                  'ABERTO'
                  'BAIXADO')
                ItemIndex = 0
              end
            end
            object grpSistema: TGroupBox
              AlignWithMargins = True
              Left = 134
              Top = 7
              Width = 80
              Height = 61
              Align = alLeft
              Caption = '| Sistema |'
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
              object cbbSistema: TJvComboBox
                Left = 6
                Top = 33
                Width = 67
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
                  'SIM'
                  'N'#195'O')
                ItemIndex = 0
              end
            end
          end
          object pnlFiltro2: TPanel
            Left = 2
            Top = 160
            Width = 687
            Height = 75
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            object grpFornecedor: TGroupBox
              AlignWithMargins = True
              Left = 134
              Top = 7
              Width = 546
              Height = 61
              Align = alClient
              Caption = '| Informe o Fornecedor |'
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
              object edtNomeFornecedor: TEdit
                Left = 84
                Top = 32
                Width = 452
                Height = 21
                TabStop = False
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
              end
              object edtCodigoFornecedor: TJvComboEdit
                Left = 11
                Top = 32
                Width = 69
                Height = 21
                Alignment = taCenter
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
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
                TabOrder = 1
                Text = ''
                OnButtonClick = edtCodigoFornecedorButtonClick
                OnExit = edtCodigoFornecedorExit
              end
            end
            object grpOrdem: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 121
              Height = 61
              Align = alLeft
              Caption = '| Quebrar por |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbQuebra: TJvComboBox
                Left = 10
                Top = 33
                Width = 101
                Height = 21
                Style = csOwnerDrawVariable
                BiDiMode = bdLeftToRight
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                ParentBiDiMode = False
                ParentFont = False
                TabOrder = 0
                Text = 'FORNECEDOR'
                Items.Strings = (
                  'FORNECEDOR'
                  'EMISS'#195'O'
                  'VENCIMENTO'
                  'PAGAMENTO')
                ItemIndex = 0
              end
            end
          end
          object pnlEmpresa: TPanel
            Left = 2
            Top = 2
            Width = 687
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpEmpresa: TGroupBox
              AlignWithMargins = True
              Left = 100
              Top = 7
              Width = 580
              Height = 69
              Align = alClient
              Caption = '| Empresa |'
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
              object cbbEmpresa: TcxLookupComboBox
                Left = 10
                Top = 32
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.KeyFieldNames = 'EMP_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'EMP_FANTASIA'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListOptions.SyncMode = True
                Properties.ListSource = DMEmpresa.dsLISTA_EMPRESA
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clDefault
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 560
              end
            end
            object grpStatusEmpresa: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 87
              Height = 69
              Align = alLeft
              Caption = '| Status |'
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
              object cbbStatusEmpresa: TJvComboBox
                Left = 10
                Top = 33
                Width = 67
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
                OnChange = cbbStatusEmpresaChange
                Items.Strings = (
                  'TODOS'
                  'ATIVO'
                  'INATIVO')
                ItemIndex = 0
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 691
        ExplicitHeight = 238
        inherited pnlConfRDPrint: TPanel
          Width = 691
          Height = 238
          ExplicitWidth = 691
          ExplicitHeight = 238
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 328
    Top = 376
  end
end
