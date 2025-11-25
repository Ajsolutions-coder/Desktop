inherited FrmManConhecimentoTransp: TFrmManConhecimentoTransp
  Caption = 'Manuten'#231#227'o de Conhecimento de Transporte'
  ClientHeight = 506
  ClientWidth = 863
  ExplicitWidth = 869
  ExplicitHeight = 535
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 460
    Width = 863
    ExplicitTop = 460
    ExplicitWidth = 863
    inherited btnFechar: TBitBtn
      Left = 731
      ExplicitLeft = 731
    end
    inherited btnCancelar: TBitBtn
      Left = 605
      ExplicitLeft = 605
    end
    inherited btnConfirmar: TBitBtn
      Left = 730
      ExplicitLeft = 730
    end
  end
  inherited pnlDados: TPanel
    Width = 863
    Height = 460
    ExplicitWidth = 863
    ExplicitHeight = 460
    inherited pgcManutencao: TPageControl
      Width = 859
      Height = 456
      OnChange = pgcManutencaoChange
      ExplicitWidth = 859
      ExplicitHeight = 456
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 851
        ExplicitHeight = 428
        inherited pnlDadosPrincipais: TPanel
          Width = 851
          Height = 428
          ExplicitWidth = 851
          ExplicitHeight = 428
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 841
            Height = 108
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label6: TLabel
              Left = 279
              Top = 20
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
            object Label21: TLabel
              Left = 119
              Top = 20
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
            object Label3: TLabel
              Left = 390
              Top = 20
              Width = 94
              Height = 13
              Caption = 'Natureza Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 495
              Top = 20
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
            object Label19: TLabel
              Left = 571
              Top = 20
              Width = 158
              Height = 13
              Caption = 'Descri'#231#227'o Natureza de Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 168
              Top = 61
              Width = 24
              Height = 13
              Caption = 'S'#233'rie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 203
              Top = 61
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label17: TLabel
              Left = 9
              Top = 20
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
            object lbl8: TLabel
              Left = 295
              Top = 61
              Width = 40
              Height = 13
              Caption = 'Tipo Cte'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl16: TLabel
              Left = 9
              Top = 61
              Width = 34
              Height = 13
              Caption = 'Modelo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 430
              Top = 61
              Width = 54
              Height = 13
              Caption = 'Modalidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 565
              Top = 61
              Width = 58
              Height = 13
              Caption = 'Tipo Servi'#231'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label75: TLabel
              Left = 763
              Top = 61
              Width = 34
              Height = 13
              Caption = 'RNTRC'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCTE_DT_EMISSAO: TJvDBDateEdit
              Left = 279
              Top = 36
              Width = 105
              Height = 21
              DataField = 'CTE_DT_EMISSAO'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              CheckOnExit = True
              DefaultToday = True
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
            object dbcbbCTE_STATUS: TJvDBComboBox
              Left = 119
              Top = 36
              Width = 154
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CTE_STATUS'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'DIGITADA'
                'GERADA'
                'VALIDADA'
                'ASSINADA'
                'TRANSMITIDA'
                'PENDENTE DE RETORNO'
                'ENVIADA POR EMAIL'
                'CANCELADA'
                'DENEGADA')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'G'
                'V'
                'A'
                'T'
                'S'
                'E'
                'C'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtCTE_NATUREZA_OPERACAO: TJvDBComboEdit
              Left = 390
              Top = 36
              Width = 99
              Height = 21
              DataField = 'CTE_NATUREZA_OPERACAO'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
              TabOrder = 3
              OnButtonClick = dbedtCTE_NATUREZA_OPERACAOButtonClick
              OnExit = dbedtCTE_NATUREZA_OPERACAOExit
              OnKeyDown = dbedtCTE_NATUREZA_OPERACAOKeyDown
            end
            object edtDescricaoNatOp: TcxTextEdit
              Left = 571
              Top = 36
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 5
              Width = 264
            end
            object dbedtCTE_NUMERO: TJvDBComboEdit
              Left = 203
              Top = 77
              Width = 86
              Height = 21
              CharCase = ecUpperCase
              DataField = 'CTE_NUMERO'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF006600006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0066001EB2311FB13300
                6600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF00660031C24F22B7381AB02D21B437006600FF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF00660047D36D3BCB5E25A83B0066001B
                A92E1DB132006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF006600
                4FD67953DE7F31B54D006600FF00FF006600179D271EAE31006600FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF00660041C563006600FF00FFFF00FFFF
                00FFFF00FF00660019AA2B006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF006600149D210066
                00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FF006600006600FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FF006600006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              ReadOnly = True
              TabOrder = 8
              OnButtonClick = dbedtCTE_NUMEROButtonClick
              OnKeyDown = dbedtCTE_NUMEROKeyDown
            end
            object dbedtCTE_SERIE: TcxDBTextEdit
              Left = 168
              Top = 77
              DataBinding.DataField = 'CTE_SERIE'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 29
            end
            object dbedtCTE_ID: TcxDBTextEdit
              Left = 9
              Top = 36
              DataBinding.DataField = 'CTE_ID'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
              Width = 104
            end
            object dbcbbCTE_TIPO: TJvDBComboBox
              Left = 295
              Top = 77
              Width = 129
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CTE_TIPO'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'NORMAL'
                'COMPLEMENTAR'
                'ANULA'#199#195'O'
                'SUBSTITUTO')
              ParentFont = False
              TabOrder = 9
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '3')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCTE_MODELO: TJvDBComboBox
              Left = 9
              Top = 77
              Width = 153
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CTE_MODELO'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                '57 - CON. TRANSPORTE')
              ParentFont = False
              TabOrder = 6
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '57')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCTE_MODALIDADE: TJvDBComboBox
              Left = 430
              Top = 77
              Width = 129
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CTE_MODALIDADE'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'RODOVI'#193'RIO'
                'A'#201'REO'
                'AQUAVI'#193'RIO'
                'RERROVI'#193'RIO'
                'DUTOVI'#193'RIO'
                'MULTIMODAL')
              ParentFont = False
              TabOrder = 10
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '4'
                '5'
                '6')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCTE_TIPO_SERV: TJvDBComboBox
              Left = 565
              Top = 77
              Width = 192
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CTE_TIPO_SERV'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'NORMAL'
                'SUBCONTRATA'#199#195'O'
                'REDESPACHO'
                'REDESPACHO INTERMEDI'#193'RIO'
                'SERVI'#199'O VINCULADO MULTIMODAL'
                'TRANSPORTE DE PESSOAS'
                'TRANSPORTE DE VALORES'
                'EXCESSO DE BAGAGEM')
              ParentFont = False
              TabOrder = 11
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '3'
                '4'
                '6'
                '7'
                '8')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtCTE_CFOP: TJvDBComboEdit
              Left = 495
              Top = 36
              Width = 69
              Height = 21
              DataField = 'CTE_CFOP'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
              TabOrder = 4
              OnButtonClick = dbedtCTE_CFOPButtonClick
              OnExit = dbedtCTE_CFOPExit
            end
            object dbedtCTE_RNTRC: TcxDBTextEdit
              Left = 763
              Top = 77
              DataBinding.DataField = 'CTE_RNTRC'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 12
              Width = 72
            end
          end
          object pgcConhecimento: TcxPageControl
            Left = 2
            Top = 116
            Width = 847
            Height = 310
            Align = alClient
            TabOrder = 1
            Properties.ActivePage = tsInfCarga
            Properties.CustomButtons.Buttons = <>
            OnChange = pgcConhecimentoChange
            ClientRectBottom = 306
            ClientRectLeft = 4
            ClientRectRight = 843
            ClientRectTop = 24
            object tsGeral: TcxTabSheet
              Caption = 'Geral'
              ImageIndex = 0
              object pnlGeral: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 282
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlGeral'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object grpTomador: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 178
                  Width = 829
                  Height = 99
                  Align = alBottom
                  Caption = '| Tomador do Servi'#231'o |'
                  Color = clBtnFace
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentBackground = False
                  ParentColor = False
                  ParentDoubleBuffered = False
                  ParentFont = False
                  TabOrder = 0
                  object Label7: TLabel
                    Left = 10
                    Top = 52
                    Width = 33
                    Height = 13
                    Caption = 'Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object btnAlterarCliente: TSpeedButton
                    Left = 139
                    Top = 68
                    Width = 25
                    Height = 21
                    Hint = 'Editar Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                      A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                      69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                      F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                      69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                      BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                      F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                      69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                      A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                      F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                      69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                      7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                      F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                      67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                      81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                      FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                      5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                      ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                      FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                      54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                      C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                      FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                      4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                      CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                      3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                      8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                      423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                      D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                      9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                      F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                      F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                      FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                      DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                      FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                      BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                      F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                      D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                      FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                      B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    OnClick = btnAlterarClienteClick
                  end
                  object btnIncluirCliente: TSpeedButton
                    Left = 113
                    Top = 68
                    Width = 25
                    Height = 21
                    Hint = 'Incluir Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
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
                    OnClick = btnIncluirClienteClick
                  end
                  object Label8: TLabel
                    Left = 165
                    Top = 52
                    Width = 97
                    Height = 13
                    Caption = 'Nome / Raz'#227'o Social'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label37: TLabel
                    Left = 459
                    Top = 52
                    Width = 116
                    Height = 13
                    Caption = 'Nome Fantasia / Apelido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label38: TLabel
                    Left = 692
                    Top = 52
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
                  object dbedtCTE_TOMARDOR: TJvDBComboEdit
                    Left = 10
                    Top = 68
                    Width = 102
                    Height = 21
                    DataField = 'CTE_TOMARDOR'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                    TabOrder = 0
                    OnButtonClick = dbedtCTE_TOMARDORButtonClick
                    OnExit = dbedtCTE_TOMARDORExit
                    OnKeyDown = dbedtCTE_TOMARDORKeyDown
                  end
                  object edtNomeTomador: TcxTextEdit
                    Left = 165
                    Top = 68
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 1
                    Width = 286
                  end
                  object dbrdgCTE_IND_TOMADOR: TcxDBRadioGroup
                    AlignWithMargins = True
                    Left = 5
                    Top = 15
                    Margins.Top = 0
                    Align = alTop
                    Alignment = alCenterCenter
                    DataBinding.DataField = 'CTE_IND_TOMADOR'
                    DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    Properties.Columns = 5
                    Properties.ImmediatePost = True
                    Properties.Items = <
                      item
                        Caption = 'Remetente'
                        Value = '0'
                      end
                      item
                        Caption = 'Expedidor'
                        Value = '1'
                      end
                      item
                        Caption = 'Recebedor'
                        Value = '2'
                      end
                      item
                        Caption = 'Destinat'#225'rio'
                        Value = '3'
                      end
                      item
                        Caption = 'Outros'
                        Value = '4'
                      end>
                    Properties.OnEditValueChanged = dbrdgCTE_IND_TOMADORPropertiesEditValueChanged
                    Style.TextColor = clNavy
                    TabOrder = 2
                    Height = 35
                    Width = 819
                  end
                  object edtFantasiaTomador: TcxTextEdit
                    Left = 458
                    Top = 68
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 3
                    Width = 228
                  end
                  object edtCNPJCPFTomador: TcxTextEdit
                    Left = 692
                    Top = 68
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 4
                    Width = 129
                  end
                end
                object pgcPessoas: TcxPageControl
                  Left = 2
                  Top = 2
                  Width = 537
                  Height = 173
                  Align = alLeft
                  TabOrder = 1
                  Properties.ActivePage = tsRemetente
                  Properties.CustomButtons.Buttons = <>
                  ClientRectBottom = 169
                  ClientRectLeft = 4
                  ClientRectRight = 533
                  ClientRectTop = 24
                  object tsRemetente: TcxTabSheet
                    Caption = 'Remetente'
                    ImageIndex = 3
                    object pnlRemetente: TPanel
                      Left = 0
                      Top = 0
                      Width = 529
                      Height = 145
                      Align = alClient
                      BevelInner = bvRaised
                      BevelOuter = bvLowered
                      ParentBackground = False
                      ShowCaption = False
                      TabOrder = 0
                      object Label16: TLabel
                        Left = 10
                        Top = 10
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
                      object Label18: TLabel
                        Left = 383
                        Top = 52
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
                      object Label22: TLabel
                        Left = 10
                        Top = 52
                        Width = 116
                        Height = 13
                        Caption = 'Nome Fantasia / Apelido'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label26: TLabel
                        Left = 10
                        Top = 94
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
                      object Label27: TLabel
                        Left = 383
                        Top = 94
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
                      object btnAlterarRemetente: TSpeedButton
                        Left = 139
                        Top = 26
                        Width = 25
                        Height = 21
                        Hint = 'Editar Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
                        Glyph.Data = {
                          36060000424D3606000000000000360000002800000020000000100000000100
                          18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                          A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                          69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                          9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                          F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                          69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                          BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                          F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                          69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                          A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                          F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                          69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                          7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                          F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                          67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                          81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                          FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                          5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                          ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                          FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                          54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                          C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                          FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                          4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                          CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                          3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                          8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                          423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                          D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                          9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                          F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                          F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                          FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                          DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                          FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                          FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                          BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                          F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                          D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                          FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                          B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                        NumGlyphs = 2
                        ParentFont = False
                        OnClick = btnAlterarRemetenteClick
                      end
                      object btnIncluirRemetente: TSpeedButton
                        Left = 113
                        Top = 26
                        Width = 25
                        Height = 21
                        Hint = 'Incluir Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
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
                        OnClick = btnIncluirRemetenteClick
                      end
                      object Label28: TLabel
                        Left = 165
                        Top = 10
                        Width = 97
                        Height = 13
                        Caption = 'Nome / Raz'#227'o Social'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label35: TLabel
                        Left = 416
                        Top = 94
                        Width = 79
                        Height = 13
                        Caption = 'C'#243'digo Municipio'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object edtCNPJCPFRemetente: TcxTextEdit
                        Left = 383
                        Top = 68
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 3
                        Width = 134
                      end
                      object edtFantasiaRemetente: TcxTextEdit
                        Left = 10
                        Top = 68
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 2
                        Width = 367
                      end
                      object edtCidadeRemetente: TcxTextEdit
                        Left = 10
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 4
                        Width = 367
                      end
                      object edtUFRemetente: TcxTextEdit
                        Left = 383
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 5
                        Width = 27
                      end
                      object dbedtCTE_REMETENTE: TJvDBComboEdit
                        Left = 10
                        Top = 26
                        Width = 102
                        Height = 21
                        DataField = 'CTE_REMETENTE'
                        DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                        TabOrder = 0
                        OnButtonClick = dbedtCTE_REMETENTEButtonClick
                        OnExit = dbedtCTE_REMETENTEExit
                      end
                      object edtNomeRemetente: TcxTextEdit
                        Left = 165
                        Top = 26
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 1
                        Width = 352
                      end
                      object edtCodMunicipioRemetente: TcxTextEdit
                        Left = 416
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 6
                        Width = 101
                      end
                    end
                  end
                  object tsDestinatario: TcxTabSheet
                    Caption = 'Destinat'#225'rio'
                    ImageIndex = 0
                    object pnlDestinatario: TPanel
                      Left = 0
                      Top = 0
                      Width = 529
                      Height = 145
                      Align = alClient
                      BevelInner = bvRaised
                      BevelOuter = bvLowered
                      ParentBackground = False
                      ShowCaption = False
                      TabOrder = 0
                      object Label9: TLabel
                        Left = 10
                        Top = 10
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
                      object Label30: TLabel
                        Left = 383
                        Top = 52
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
                      object Label31: TLabel
                        Left = 10
                        Top = 52
                        Width = 116
                        Height = 13
                        Caption = 'Nome Fantasia / Apelido'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label32: TLabel
                        Left = 10
                        Top = 94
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
                      object Label33: TLabel
                        Left = 383
                        Top = 94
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
                      object btnAlterarDestinatario: TSpeedButton
                        Left = 139
                        Top = 26
                        Width = 25
                        Height = 21
                        Hint = 'Editar Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
                        Glyph.Data = {
                          36060000424D3606000000000000360000002800000020000000100000000100
                          18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                          A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                          69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                          9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                          F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                          69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                          BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                          F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                          69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                          A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                          F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                          69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                          7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                          F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                          67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                          81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                          FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                          5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                          ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                          FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                          54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                          C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                          FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                          4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                          CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                          3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                          8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                          423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                          D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                          9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                          F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                          F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                          FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                          DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                          FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                          FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                          BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                          F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                          D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                          FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                          B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                        NumGlyphs = 2
                        ParentFont = False
                        OnClick = btnAlterarDestinatarioClick
                      end
                      object btnIncluirDestinatario: TSpeedButton
                        Left = 113
                        Top = 26
                        Width = 25
                        Height = 21
                        Hint = 'Incluir Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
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
                        OnClick = btnIncluirRemetenteClick
                      end
                      object Label34: TLabel
                        Left = 165
                        Top = 10
                        Width = 97
                        Height = 13
                        Caption = 'Nome / Raz'#227'o Social'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label36: TLabel
                        Left = 416
                        Top = 94
                        Width = 79
                        Height = 13
                        Caption = 'C'#243'digo Municipio'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object edtCNPJCPFDestinatario: TcxTextEdit
                        Left = 383
                        Top = 67
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 3
                        Width = 134
                      end
                      object edtFantasiaDestinatario: TcxTextEdit
                        Left = 10
                        Top = 68
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 2
                        Width = 367
                      end
                      object edtCidadeDestinatario: TcxTextEdit
                        Left = 10
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 4
                        Width = 367
                      end
                      object edtUFDestinatario: TcxTextEdit
                        Left = 383
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 5
                        Width = 27
                      end
                      object dbedtCTE_DESTINATARIO: TJvDBComboEdit
                        Left = 10
                        Top = 26
                        Width = 102
                        Height = 21
                        DataField = 'CTE_DESTINATARIO'
                        DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                        TabOrder = 0
                        OnButtonClick = dbedtCTE_DESTINATARIOButtonClick
                        OnExit = dbedtCTE_DESTINATARIOExit
                      end
                      object edtNomeDestinatario: TcxTextEdit
                        Left = 165
                        Top = 26
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 1
                        Width = 352
                      end
                      object edtCodMunicipioDestinatario: TcxTextEdit
                        Left = 416
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 6
                        Width = 101
                      end
                    end
                  end
                  object tsExpedidor: TcxTabSheet
                    Caption = 'Expedidor'
                    ImageIndex = 2
                    object pnlExpedidor: TPanel
                      Left = 0
                      Top = 0
                      Width = 529
                      Height = 145
                      Align = alClient
                      BevelInner = bvRaised
                      BevelOuter = bvLowered
                      ParentBackground = False
                      ShowCaption = False
                      TabOrder = 0
                      object Label39: TLabel
                        Left = 10
                        Top = 10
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
                      object Label40: TLabel
                        Left = 383
                        Top = 52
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
                      object Label41: TLabel
                        Left = 10
                        Top = 52
                        Width = 116
                        Height = 13
                        Caption = 'Nome Fantasia / Apelido'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label42: TLabel
                        Left = 10
                        Top = 94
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
                      object Label43: TLabel
                        Left = 383
                        Top = 94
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
                      object btnAlterarExpedidor: TSpeedButton
                        Left = 139
                        Top = 26
                        Width = 25
                        Height = 21
                        Hint = 'Editar Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
                        Glyph.Data = {
                          36060000424D3606000000000000360000002800000020000000100000000100
                          18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                          A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                          69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                          9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                          F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                          69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                          BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                          F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                          69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                          A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                          F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                          69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                          7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                          F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                          67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                          81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                          FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                          5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                          ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                          FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                          54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                          C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                          FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                          4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                          CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                          3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                          8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                          423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                          D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                          9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                          F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                          F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                          FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                          DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                          FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                          FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                          BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                          F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                          D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                          FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                          B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                        NumGlyphs = 2
                        ParentFont = False
                        OnClick = btnAlterarExpedidorClick
                      end
                      object btnIncluirExpedidor: TSpeedButton
                        Left = 113
                        Top = 26
                        Width = 25
                        Height = 21
                        Hint = 'Incluir Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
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
                        OnClick = btnIncluirRemetenteClick
                      end
                      object Label44: TLabel
                        Left = 165
                        Top = 10
                        Width = 97
                        Height = 13
                        Caption = 'Nome / Raz'#227'o Social'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label45: TLabel
                        Left = 416
                        Top = 94
                        Width = 79
                        Height = 13
                        Caption = 'C'#243'digo Municipio'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object edtCNPJExpedidor: TcxTextEdit
                        Left = 383
                        Top = 67
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 2
                        Width = 134
                      end
                      object edtFantasiaExpedidor: TcxTextEdit
                        Left = 10
                        Top = 68
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 1
                        Width = 367
                      end
                      object edtCidadeExpedidor: TcxTextEdit
                        Left = 10
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 3
                        Width = 367
                      end
                      object edtUFExpedidor: TcxTextEdit
                        Left = 383
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 4
                        Width = 27
                      end
                      object dbedtCTE_EXPEDIDOR: TJvDBComboEdit
                        Left = 10
                        Top = 25
                        Width = 102
                        Height = 21
                        DataField = 'CTE_EXPEDIDOR'
                        DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                        TabOrder = 0
                        OnButtonClick = dbedtCTE_EXPEDIDORButtonClick
                        OnExit = dbedtCTE_EXPEDIDORExit
                      end
                      object edtCodMunicipioExpedidor: TcxTextEdit
                        Left = 416
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 5
                        Width = 101
                      end
                      object edtNomeExpedidor: TcxTextEdit
                        Left = 165
                        Top = 26
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 6
                        Width = 352
                      end
                    end
                  end
                  object tsRecebedor: TcxTabSheet
                    Caption = 'Recebedor'
                    ImageIndex = 4
                    object pnlRecebedor: TPanel
                      Left = 0
                      Top = 0
                      Width = 529
                      Height = 145
                      Align = alClient
                      BevelInner = bvRaised
                      BevelOuter = bvLowered
                      ParentBackground = False
                      ShowCaption = False
                      TabOrder = 0
                      object Label46: TLabel
                        Left = 10
                        Top = 10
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
                      object Label47: TLabel
                        Left = 383
                        Top = 52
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
                      object Label48: TLabel
                        Left = 10
                        Top = 52
                        Width = 116
                        Height = 13
                        Caption = 'Nome Fantasia / Apelido'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label49: TLabel
                        Left = 10
                        Top = 94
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
                      object Label50: TLabel
                        Left = 383
                        Top = 94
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
                      object btnAlterarRecebedor: TSpeedButton
                        Left = 139
                        Top = 26
                        Width = 25
                        Height = 21
                        Hint = 'Editar Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
                        Glyph.Data = {
                          36060000424D3606000000000000360000002800000020000000100000000100
                          18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                          A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                          69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                          9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                          F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                          69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                          BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                          F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                          69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                          A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                          F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                          69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                          7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                          F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                          67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                          81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                          FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                          5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                          ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                          FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                          54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                          C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                          FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                          4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                          CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                          3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                          8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                          423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                          D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                          9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                          F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                          F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                          FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                          DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                          FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                          FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                          BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                          F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                          D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                          FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                          B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                        NumGlyphs = 2
                        ParentFont = False
                        OnClick = btnAlterarRecebedorClick
                      end
                      object btnIncluirRecebedor: TSpeedButton
                        Left = 113
                        Top = 26
                        Width = 25
                        Height = 21
                        Hint = 'Incluir Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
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
                        OnClick = btnIncluirRemetenteClick
                      end
                      object Label51: TLabel
                        Left = 165
                        Top = 10
                        Width = 97
                        Height = 13
                        Caption = 'Nome / Raz'#227'o Social'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label52: TLabel
                        Left = 416
                        Top = 94
                        Width = 79
                        Height = 13
                        Caption = 'C'#243'digo Municipio'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object edtCNPJRecebedor: TcxTextEdit
                        Left = 383
                        Top = 67
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 2
                        Width = 134
                      end
                      object edtFantasiaRecebedor: TcxTextEdit
                        Left = 10
                        Top = 68
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 1
                        Width = 367
                      end
                      object edtCidadeRecebedor: TcxTextEdit
                        Left = 10
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 3
                        Width = 367
                      end
                      object edtUFRecebedor: TcxTextEdit
                        Left = 383
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 4
                        Width = 27
                      end
                      object dbedtCTE_RECEBEDOR: TJvDBComboEdit
                        Left = 10
                        Top = 26
                        Width = 102
                        Height = 21
                        DataField = 'CTE_RECEBEDOR'
                        DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                        TabOrder = 0
                        OnButtonClick = dbedtCTE_RECEBEDORButtonClick
                        OnExit = dbedtCTE_RECEBEDORExit
                      end
                      object edtCodMunicipioRecebedor: TcxTextEdit
                        Left = 416
                        Top = 110
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 5
                        Width = 101
                      end
                      object edtNomeRecebedor: TcxTextEdit
                        Left = 165
                        Top = 26
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 6
                        Width = 352
                      end
                    end
                  end
                end
                object pnlCidades: TPanel
                  AlignWithMargins = True
                  Left = 542
                  Top = 5
                  Width = 292
                  Height = 167
                  Align = alClient
                  BevelOuter = bvNone
                  Caption = 'pnlCidades'
                  ShowCaption = False
                  TabOrder = 2
                  object grpCidadeOrigem: TGroupBox
                    Left = 0
                    Top = 61
                    Width = 292
                    Height = 106
                    Align = alClient
                    Caption = '| Cidades de Inicio e Fim do Servi'#231'o |'
                    Color = clBtnFace
                    DoubleBuffered = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentBackground = False
                    ParentColor = False
                    ParentDoubleBuffered = False
                    ParentFont = False
                    TabOrder = 1
                    object Label20: TLabel
                      Left = 10
                      Top = 15
                      Width = 61
                      Height = 13
                      Caption = 'Cidade In'#237'cio'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label23: TLabel
                      Left = 256
                      Top = 15
                      Width = 16
                      Height = 13
                      Caption = 'UF '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label24: TLabel
                      Left = 10
                      Top = 57
                      Width = 52
                      Height = 13
                      Caption = 'Cidade Fim'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label25: TLabel
                      Left = 256
                      Top = 57
                      Width = 16
                      Height = 13
                      Caption = 'UF '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbcbbCTE_CIDADE_ORIG: TcxDBLookupComboBox
                      Left = 10
                      Top = 31
                      DataBinding.DataField = 'CTE_CIDADE_ORIG'
                      DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Properties.DropDownSizeable = True
                      Properties.GridMode = True
                      Properties.KeyFieldNames = 'CID_ID'
                      Properties.ListColumns = <
                        item
                          Width = 200
                          FieldName = 'CID_NOME'
                        end
                        item
                          FieldName = 'est_sigla'
                        end
                        item
                          FieldName = 'CID_CODIGO_MUNICIPIO'
                        end>
                      Properties.ListSource = DMCidade.dsPESQUISA_CIDADE
                      TabOrder = 0
                      OnExit = dbcbbCTE_CIDADE_ORIGExit
                      Width = 239
                    end
                    object dbedtCTE_UF_ORIG: TcxDBTextEdit
                      Left = 256
                      Top = 32
                      DataBinding.DataField = 'CTE_UF_ORIG'
                      DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                      StyleDisabled.TextColor = clBlack
                      TabOrder = 1
                      Width = 28
                    end
                    object dbcbbCTE_CIDADE_DEST: TcxDBLookupComboBox
                      Left = 10
                      Top = 73
                      DataBinding.DataField = 'CTE_CIDADE_DEST'
                      DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Properties.DropDownSizeable = True
                      Properties.GridMode = True
                      Properties.KeyFieldNames = 'CID_ID'
                      Properties.ListColumns = <
                        item
                          Width = 200
                          FieldName = 'CID_NOME'
                        end
                        item
                          FieldName = 'est_sigla'
                        end
                        item
                          FieldName = 'CID_CODIGO_MUNICIPIO'
                        end>
                      Properties.ListSource = DMCidade.dsPESQUISA_CIDADE
                      TabOrder = 2
                      OnExit = dbcbbCTE_CIDADE_DESTExit
                      Width = 239
                    end
                    object dbedtCTE_UF_DEST: TcxDBTextEdit
                      Left = 256
                      Top = 73
                      DataBinding.DataField = 'CTE_UF_DEST'
                      DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                      StyleDisabled.TextColor = clBlack
                      TabOrder = 3
                      Width = 28
                    end
                  end
                  object grpCidadeEmissao: TGroupBox
                    Left = 0
                    Top = 0
                    Width = 292
                    Height = 61
                    Align = alTop
                    Caption = '| Cidade de Emiss'#227'o do Documento |'
                    Color = clBtnFace
                    DoubleBuffered = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentBackground = False
                    ParentColor = False
                    ParentDoubleBuffered = False
                    ParentFont = False
                    TabOrder = 0
                    object Label4: TLabel
                      Left = 10
                      Top = 15
                      Width = 63
                      Height = 13
                      Caption = 'Nome Cidade'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label5: TLabel
                      Left = 256
                      Top = 15
                      Width = 16
                      Height = 13
                      Caption = 'UF '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbcbbCTE_CIDADE_EMIT: TcxDBLookupComboBox
                      Left = 10
                      Top = 31
                      DataBinding.DataField = 'CTE_CIDADE_EMIT'
                      DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Properties.DropDownSizeable = True
                      Properties.GridMode = True
                      Properties.KeyFieldNames = 'CID_ID'
                      Properties.ListColumns = <
                        item
                          Width = 200
                          FieldName = 'CID_NOME'
                        end
                        item
                          FieldName = 'EST_SIGLA'
                        end
                        item
                          FieldName = 'CID_CODIGO_MUNICIPIO'
                        end>
                      Properties.ListSource = DMCidade.dsPESQUISA_CIDADE
                      TabOrder = 0
                      OnExit = dbcbbCTE_CIDADE_EMITExit
                      Width = 239
                    end
                    object cxDBTextEdit1: TcxDBTextEdit
                      Left = 256
                      Top = 31
                      DataBinding.DataField = 'CTE_UF_EMIT'
                      DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                      StyleDisabled.TextColor = clBlack
                      TabOrder = 1
                      Width = 28
                    end
                  end
                end
              end
            end
            object tsInfCarga: TcxTabSheet
              Caption = 'Informa'#231#245'es Carga'
              ImageIndex = 4
              object pnlInfCarga: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 282
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object Panel11: TPanel
                  Left = 2
                  Top = 2
                  Width = 381
                  Height = 278
                  Align = alLeft
                  BevelOuter = bvNone
                  Caption = 'pnlComponentesServico'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 0
                  object Label83: TLabel
                    Left = 6
                    Top = 2
                    Width = 156
                    Height = 13
                    Caption = 'Descri'#231#227'o produto predominante'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label84: TLabel
                    Left = 6
                    Top = 44
                    Width = 105
                    Height = 13
                    Caption = 'Outras caract'#233'risticas'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtCTE_PROD_PRED: TcxDBTextEdit
                    Left = 6
                    Top = 18
                    DataBinding.DataField = 'CTE_PROD_PRED'
                    DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 0
                    Width = 365
                  end
                  object dbedtCTE_OUT_CAT: TcxDBTextEdit
                    Left = 6
                    Top = 60
                    DataBinding.DataField = 'CTE_OUT_CAT'
                    DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 1
                    Width = 365
                  end
                  object GroupBox4: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 89
                    Width = 375
                    Height = 186
                    Align = alBottom
                    Caption = '| Quantidades da Carga |'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 2
                    object cxGrid2: TcxGrid
                      Left = 2
                      Top = 64
                      Width = 371
                      Height = 120
                      Align = alClient
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '3'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      object cxGridDBTableView4: TcxGridDBTableView
                        Navigator.Buttons.CustomButtons = <>
                        DataController.DataSource = DMConhecimentoTransp.dsLISTA_CONHECIMENTO_TRANSP_QTDES
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <
                          item
                            Format = ',0'
                            Kind = skCount
                            FieldName = 'NFI_SEQUENCIA'
                          end
                          item
                            Format = ',0.00'
                            Kind = skSum
                            FieldName = 'NFI_VALOR_TOTAL'
                          end
                          item
                            Format = ',0.00'
                            Kind = skSum
                            FieldName = 'NFI_ICMS_ST_VALOR'
                          end
                          item
                            Format = ',0.0000'
                            Kind = skSum
                            FieldName = 'NFI_VALOR_DESCONTO'
                          end>
                        DataController.Summary.SummaryGroups = <>
                        OptionsData.CancelOnExit = False
                        OptionsData.Deleting = False
                        OptionsData.DeletingConfirmation = False
                        OptionsData.Editing = False
                        OptionsData.Inserting = False
                        OptionsSelection.CellSelect = False
                        OptionsView.GroupByBox = False
                        OptionsView.Indicator = True
                        Styles.Content = cxstylCor1
                        Styles.ContentEven = cxstylCor2
                        object cxGridDBTableView4CTQ_SEQUENCIA: TcxGridDBColumn
                          DataBinding.FieldName = 'CTQ_SEQUENCIA'
                          Width = 39
                        end
                        object cxGridDBTableView4CTQ_UNIDADE: TcxGridDBColumn
                          DataBinding.FieldName = 'CTQ_UNIDADE'
                          Width = 47
                        end
                        object cxGridDBTableView4CTQ_DESC_MEDIDA: TcxGridDBColumn
                          DataBinding.FieldName = 'CTQ_DESC_MEDIDA'
                          Width = 168
                        end
                        object cxGridDBTableView4CTQ_QUANTIDADE: TcxGridDBColumn
                          DataBinding.FieldName = 'CTQ_QUANTIDADE'
                          Styles.Content = cxstylCor3
                          Width = 93
                        end
                      end
                      object cxGridLevel4: TcxGridLevel
                        GridView = cxGridDBTableView4
                      end
                    end
                    object Panel12: TPanel
                      Left = 2
                      Top = 15
                      Width = 371
                      Height = 49
                      Align = alTop
                      BevelInner = bvRaised
                      BevelOuter = bvLowered
                      Caption = 'pnlComponentesServico'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      ShowCaption = False
                      TabOrder = 1
                      DesignSize = (
                        371
                        49)
                      object btnIncluirMedida: TSpeedButton
                        Left = 312
                        Top = 21
                        Width = 25
                        Height = 21
                        Hint = 'Incluir Documento'
                        Anchors = [akTop, akRight]
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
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
                        OnClick = btnIncluirMedidaClick
                        ExplicitLeft = 257
                      end
                      object Label85: TLabel
                        Left = 73
                        Top = 5
                        Width = 98
                        Height = 13
                        Caption = 'Descri'#231#227'o da Medida'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object btnExcluirMedida: TSpeedButton
                        Left = 338
                        Top = 21
                        Width = 25
                        Height = 21
                        Hint = 'Excluir Documento'
                        Anchors = [akTop, akRight]
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        Glyph.Data = {
                          AE030000424DAE03000000000000AE0200002800000010000000100000000100
                          08000000000000010000120B0000120B00009E0000009E00000000000000FFFF
                          FF00FF00FF00FFF0EA00FFBD9000FCAF7400FFB47D00FFCEAA00FFD4B500F8B0
                          7500FBB57E00FBB67E00FAC59800EDA56500EDA76700F3AA6B00F0AC6E00EEAB
                          6D00F0AC6F00FABC8300FABF8800F8C09000F8C29300F7C29200FCD0A900EB9C
                          4C00EB9D4F00EB9F5500EFAB6800EEAC6D00EFB07000EEAD6F00F0B17300EFB0
                          7200EFB27500F0B27700F2B47900F2B77E00F7BC8300FAC08700FAC08800FAC0
                          8900F3BF8A00FCCA9900FCD4AC00FCD4AD00EDA35400EFAC6600EEAF6E00F0B5
                          7700F2B77A00F2BB8100F2BC8100F6C79200FFD8AC00F3BF8000F3C08600F3C2
                          8A00F3C48A00FCD3A000FBD09F00FFD9AD00FFE0BA00F4C07D00F4C17F00F6C9
                          9000F3C99000F3C99100F4CC9600FED9A700FEE0B800F6CF9900FEE2BA00FEE3
                          BC00FBDCA900F7D8A600EBCA9100F8DAA300F7D8A300FBDEAC00FADDAB00F8DD
                          AC00F8DEAF00FFEAC400FCE5B500FCE9BD00FFF2D100FBEBBD00FFEFC500FFF0
                          C900FEF2D000FCEFC400FCF0C400FFF3CA00FFF4CB00FFF4CC00FEF2C500FEF3
                          C900FEF4CB00FFF8D700FEF6CC00FEF7CC00FFFBD500FFFBD300FFFBD400FEFA
                          D300FFFCD400FFFED700BCBB7900D9D9AC00FFFFD800FFFFD900FFFFDA00FFFF
                          DD00FFFFE000FFFFE100FFFFE700FFFFEB00B8BC7900A3AF5E00A9B86E00EAF3
                          C700C2D5A50084AB5400B5D19500B5D5980082B05B0077B45D007AB460009ACB
                          87005DA9460057A74300D9EED50048A138002B9120002E9823002C962200E0F2
                          DE003DA335006FBC69002B9924002A962400067F0400188A16002798240056B1
                          5300007B00000079000000700000006E0000037F03000A82090041A641004BAF
                          4B0080C78000058206006ABF6B00F4FEFB000202020202020202020202020202
                          020202020202333A3421302202020202020202020257614F420B062B3D453102
                          020202020269654A4C787B868379551F020202020D395C543C88929B8E8A5A20
                          02020202110E1E413687959C0385770502020202242523120A80988B019D6C0F
                          02020202170C16152A7A018491997609020202352D2C181808829A8990947E04
                          1D020235534948463E6D978F96937F071D020250665F5D5958567D8D8C817C3E
                          3202025B6E676A67686A73757472635E38020262716F6F706B644D3F404E6071
                          4302024452514B47372F1A191B10273B29020202020202020202022E1C261413
                          130202020202020202020202022828280202}
                        ParentFont = False
                        ParentShowHint = False
                        ShowHint = True
                        OnClick = btnExcluirMedidaClick
                        ExplicitLeft = 283
                      end
                      object Label86: TLabel
                        Left = 222
                        Top = 5
                        Width = 56
                        Height = 13
                        Anchors = [akTop, akRight]
                        Caption = 'Quantidade'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        ExplicitLeft = 255
                      end
                      object Label87: TLabel
                        Left = 8
                        Top = 5
                        Width = 39
                        Height = 13
                        Caption = 'Unidade'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object edtDescricaoMedida: TcxTextEdit
                        Left = 73
                        Top = 21
                        Anchors = [akLeft, akTop, akRight]
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.CharCase = ecUpperCase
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
                        Width = 142
                      end
                      object edtQuantidadeMedida: TJvCalcEdit
                        Left = 222
                        Top = 21
                        Width = 89
                        Height = 21
                        DecimalPlaces = 4
                        DisplayFormat = ',0.####'
                        Anchors = [akTop, akRight]
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = False
                        OnKeyDown = edtValorServicoKeyDown
                      end
                      object cbbUN: TJvComboBox
                        Left = 8
                        Top = 21
                        Width = 59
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
                        TabOrder = 2
                        Text = 'M3'
                        Items.Strings = (
                          'M3'
                          'KG'
                          'TON'
                          'UN'
                          'LT'
                          'MMBTU'
                          'CX'
                          'FD')
                        ItemIndex = 0
                      end
                    end
                  end
                end
                object pnlModal: TPanel
                  Left = 383
                  Top = 2
                  Width = 454
                  Height = 278
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 1
                  object Label73: TLabel
                    Left = 8
                    Top = 4
                    Width = 33
                    Height = 13
                    Caption = 'Ve'#237'culo'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object btnAlterarVeiculo: TSpeedButton
                    Left = 120
                    Top = 20
                    Width = 25
                    Height = 21
                    Hint = 'Editar Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                      A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                      69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                      F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                      69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                      BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                      F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                      69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                      A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                      F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                      69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                      7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                      F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                      67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                      81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                      FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                      5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                      ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                      FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                      54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                      C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                      FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                      4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                      CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                      3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                      8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                      423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                      D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                      9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                      F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                      F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                      FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                      DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                      FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                      BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                      F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                      D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                      FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                      B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    OnClick = btnAlterarVeiculoClick
                  end
                  object btnIncluirVeiculo: TSpeedButton
                    Left = 94
                    Top = 20
                    Width = 25
                    Height = 21
                    Hint = 'Incluir Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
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
                    OnClick = btnIncluirVeiculoClick
                  end
                  object Label74: TLabel
                    Left = 147
                    Top = 4
                    Width = 97
                    Height = 13
                    Caption = 'Nome / Raz'#227'o Social'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label88: TLabel
                    Left = 8
                    Top = 44
                    Width = 29
                    Height = 13
                    Caption = 'Retira'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtCTE_VEICULO: TJvDBComboEdit
                    Left = 8
                    Top = 20
                    Width = 85
                    Height = 21
                    DataField = 'CTE_VEICULO'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                    TabOrder = 0
                    OnButtonClick = dbedtCTE_VEICULOButtonClick
                    OnExit = dbedtCTE_VEICULOExit
                  end
                  object grpObservacao: TGroupBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 87
                    Width = 444
                    Height = 186
                    Align = alBottom
                    Caption = '| Informa'#231#245'es Detalhadas do Retira |'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 2
                    object dbmmoCTE_DETALHE_RETIRA: TcxDBMemo
                      AlignWithMargins = True
                      Left = 5
                      Top = 18
                      Align = alClient
                      DataBinding.DataField = 'CTE_DETALHE_RETIRA'
                      DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.IsFontAssigned = True
                      TabOrder = 0
                      Height = 163
                      Width = 434
                    end
                  end
                  object dbcbbCTE_RETIRA: TJvDBComboBox
                    Left = 8
                    Top = 60
                    Width = 86
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'CTE_RETIRA'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'N'#195'O'
                      'SIM')
                    ParentFont = False
                    TabOrder = 1
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      '1'
                      '0')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object edtNomeVEiculo: TcxTextEdit
                    Left = 147
                    Top = 20
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 3
                    Width = 294
                  end
                end
              end
            end
            object tsDocFiscais: TcxTabSheet
              Caption = 'Documentos Fiscais'
              ImageIndex = 1
              object pnlDocumentosMDFe: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 282
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object cxgrdDocumentos: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 835
                  Height = 240
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = '3'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdbtblvw2: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    DataController.DataSource = DMConhecimentoTransp.dsLISTA_CONHECIMENTO_TRANSP_DOCS
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'NFI_SEQUENCIA'
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'NFI_VALOR_TOTAL'
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'NFI_ICMS_ST_VALOR'
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'NFI_VALOR_DESCONTO'
                      end>
                    DataController.Summary.SummaryGroups = <>
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    object cxgrdbtblvw2CTD_SEQUENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CTD_SEQUENCIA'
                    end
                    object cxgrdbtblvw2CTD_TIPO: TcxGridDBColumn
                      DataBinding.FieldName = 'CTD_TIPO'
                      Width = 62
                    end
                    object cxgrdbtblvw2CTD_NOTA_FISCAL: TcxGridDBColumn
                      DataBinding.FieldName = 'CTD_NOTA_FISCAL'
                      Width = 86
                    end
                    object cxgrdbtblvw2CTD_NUMERO: TcxGridDBColumn
                      DataBinding.FieldName = 'CTD_NUMERO'
                      Width = 75
                    end
                    object cxgrdbtblvw2CTD_VALOR_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'CTD_VALOR_TOTAL'
                    end
                    object cxgrdbtblvw2CTD_PESO: TcxGridDBColumn
                      DataBinding.FieldName = 'CTD_PESO'
                      Width = 110
                    end
                    object cxgrdbtblvw2CTD_CHAVE_ACESSO: TcxGridDBColumn
                      DataBinding.FieldName = 'CTD_CHAVE_ACESSO'
                      Width = 277
                    end
                  end
                  object cxgrdlvl2: TcxGridLevel
                    GridView = cxgrdbtblvw2
                  end
                end
                object pnlControlesItens: TPanel
                  Left = 2
                  Top = 242
                  Width = 835
                  Height = 38
                  Align = alBottom
                  Caption = 'pnlControlesItens'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Padding.Left = 3
                  Padding.Top = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  object Label71: TLabel
                    Left = 642
                    Top = 11
                    Width = 60
                    Height = 13
                    Caption = 'Valor Carga:'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object btnVisualizarItem: TBitBtn
                    Left = 4
                    Top = 4
                    Width = 127
                    Height = 30
                    Align = alLeft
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
                  object btnIncluirItem: TBitBtn
                    Left = 131
                    Top = 4
                    Width = 127
                    Height = 30
                    Align = alLeft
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
                    Left = 258
                    Top = 4
                    Width = 127
                    Height = 30
                    Align = alLeft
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
                    Left = 385
                    Top = 4
                    Width = 127
                    Height = 30
                    Align = alLeft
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
                  object dbedtCTE_VALOR_CARGA: TJvDBCalcEdit
                    AlignWithMargins = True
                    Left = 709
                    Top = 7
                    Width = 119
                    Height = 24
                    Align = alRight
                    Color = clCream
                    DecimalPlaceRound = True
                    DecimalPlaces = 4
                    DisplayFormat = ',0.0000'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 4
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_VALOR_TOTALExit
                    DataField = 'CTE_VALOR_CARGA'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                end
              end
            end
            object tsValorServico: TcxTabSheet
              Caption = 'Valor Servi'#231'o'
              ImageIndex = 3
              object Panel1: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 282
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlTributacaoNormal'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object grpFinanceiro: TGroupBox
                  AlignWithMargins = True
                  Left = 325
                  Top = 5
                  Width = 509
                  Height = 272
                  Align = alRight
                  Caption = '| Financeiro |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object cxGrid1: TcxGrid
                    Left = 2
                    Top = 66
                    Width = 505
                    Height = 204
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    object cxGridDBTableView2: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      DataController.DataSource = DMPedidoVenda.dsLISTA_RECEBIMENTO
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'REC_ID'
                          Column = cxGridDBColumn1
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'REC_VALOR'
                          Column = cxGridDBColumn5
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'VALOR_ABERTO'
                          Column = cxGridDBColumn6
                        end>
                      DataController.Summary.SummaryGroups = <>
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Inserting = False
                      OptionsView.Footer = True
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      object cxGridDBColumn1: TcxGridDBColumn
                        DataBinding.FieldName = 'REC_STATUS'
                        PropertiesClassName = 'TcxImageComboBoxProperties'
                        Properties.Images = DMBase.ilCirculosStatus
                        Properties.Items = <
                          item
                            Description = 'ABERTO'
                            ImageIndex = 0
                            Value = 'AB'
                          end
                          item
                            Description = 'CANCELADO'
                            ImageIndex = 2
                            Value = 'CN'
                          end
                          item
                            Description = 'BAIXADO'
                            ImageIndex = 1
                            Value = 'BX'
                          end
                          item
                            Description = 'PARCIALMENTE BAIXADO'
                            ImageIndex = 5
                            Value = 'PB'
                          end
                          item
                            Description = 'PAGO NO CART'#195'O'
                            ImageIndex = 6
                            Value = 'PC'
                          end
                          item
                            Description = 'BOLETO'
                            ImageIndex = 3
                            Value = 'BL'
                          end>
                        Properties.PopupAlignment = taCenter
                        Properties.ShowDescriptions = False
                        Options.Editing = False
                        Width = 46
                      end
                      object cxGridDBColumn2: TcxGridDBColumn
                        DataBinding.FieldName = 'REC_ID'
                        Width = 75
                      end
                      object cxGridDBColumn3: TcxGridDBColumn
                        DataBinding.FieldName = 'REC_DOCUMENTO'
                        Options.Editing = False
                        Width = 94
                      end
                      object cxGridDBColumn4: TcxGridDBColumn
                        DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                        Width = 81
                      end
                      object cxGridDBColumn5: TcxGridDBColumn
                        Caption = 'Valor '#224' receber'
                        DataBinding.FieldName = 'REC_VALOR'
                        Options.Editing = False
                        Styles.Content = cxstylCor3
                        Width = 94
                      end
                      object cxGridDBColumn6: TcxGridDBColumn
                        DataBinding.FieldName = 'VALOR_ABERTO'
                        Options.Editing = False
                        Styles.Content = cxstylCor3
                        Width = 94
                      end
                    end
                    object cxGridLevel2: TcxGridLevel
                      GridView = cxGridDBTableView2
                    end
                  end
                  object pnlFormaPagto: TPanel
                    Left = 2
                    Top = 15
                    Width = 505
                    Height = 51
                    Align = alTop
                    BevelInner = bvRaised
                    BevelOuter = bvLowered
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentBackground = False
                    ParentFont = False
                    ShowCaption = False
                    TabOrder = 1
                    object Label69: TLabel
                      Left = 11
                      Top = 5
                      Width = 87
                      Height = 13
                      Caption = 'Forma Pagamento'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label70: TLabel
                      Left = 119
                      Top = 5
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
                    object cxTextEdit2: TcxTextEdit
                      Left = 119
                      Top = 21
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
                      Width = 210
                    end
                    object JvDBComboEdit1: TJvDBComboEdit
                      Left = 11
                      Top = 21
                      Width = 102
                      Height = 21
                      DataField = 'PEV_FORMA_PAGAMENTO'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                      Enabled = False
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
                      TabOrder = 1
                      DisabledTextColor = clDefault
                    end
                  end
                end
                object Panel10: TPanel
                  Left = 2
                  Top = 2
                  Width = 320
                  Height = 278
                  Align = alClient
                  BevelOuter = bvNone
                  Caption = 'pnlComponentesServico'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  object grpComponentesServico: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 3
                    Width = 314
                    Height = 201
                    Align = alClient
                    Caption = '| Componentes do Servi'#231'o |'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 0
                    object cxgrdServicos: TcxGrid
                      Left = 2
                      Top = 64
                      Width = 310
                      Height = 135
                      Align = alClient
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '3'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      object cxGridDBTableView1: TcxGridDBTableView
                        Navigator.Buttons.CustomButtons = <>
                        DataController.DataSource = DMConhecimentoTransp.dsLISTA_CONHECIMENTO_TRANSP_SERV
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <
                          item
                            Format = ',0'
                            Kind = skCount
                            FieldName = 'NFI_SEQUENCIA'
                          end
                          item
                            Format = ',0.00'
                            Kind = skSum
                            FieldName = 'NFI_VALOR_TOTAL'
                          end
                          item
                            Format = ',0.00'
                            Kind = skSum
                            FieldName = 'NFI_ICMS_ST_VALOR'
                          end
                          item
                            Format = ',0.0000'
                            Kind = skSum
                            FieldName = 'NFI_VALOR_DESCONTO'
                          end>
                        DataController.Summary.SummaryGroups = <>
                        OptionsData.CancelOnExit = False
                        OptionsData.Deleting = False
                        OptionsData.DeletingConfirmation = False
                        OptionsData.Editing = False
                        OptionsData.Inserting = False
                        OptionsSelection.CellSelect = False
                        OptionsView.GroupByBox = False
                        OptionsView.Indicator = True
                        Styles.Content = cxstylCor1
                        Styles.ContentEven = cxstylCor2
                        object cxGridDBTableView1CTS_SEQUENCIA: TcxGridDBColumn
                          DataBinding.FieldName = 'CTS_SEQUENCIA'
                          Width = 32
                        end
                        object cxGridDBTableView1CTS_DESCRICAO: TcxGridDBColumn
                          DataBinding.FieldName = 'CTS_DESCRICAO'
                          Width = 174
                        end
                        object cxGridDBTableView1CTS_VALOR: TcxGridDBColumn
                          DataBinding.FieldName = 'CTS_VALOR'
                          Styles.Content = cxstylCor3
                          Width = 76
                        end
                      end
                      object cxGridLevel1: TcxGridLevel
                        GridView = cxGridDBTableView1
                      end
                    end
                    object pnlComponentesServico: TPanel
                      Left = 2
                      Top = 15
                      Width = 310
                      Height = 49
                      Align = alTop
                      BevelInner = bvRaised
                      BevelOuter = bvLowered
                      Caption = 'pnlComponentesServico'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      ShowCaption = False
                      TabOrder = 1
                      DesignSize = (
                        310
                        49)
                      object btnIncluirDocumentos: TSpeedButton
                        Left = 251
                        Top = 21
                        Width = 25
                        Height = 21
                        Hint = 'Incluir Documento'
                        Anchors = [akTop, akRight]
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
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
                        OnClick = btnIncluirDocumentosClick
                        ExplicitLeft = 257
                      end
                      object lbl38: TLabel
                        Left = 8
                        Top = 5
                        Width = 99
                        Height = 13
                        Caption = 'Descri'#231#227'o do Servi'#231'o'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object btnExcluirDocumentos: TSpeedButton
                        Left = 277
                        Top = 21
                        Width = 25
                        Height = 21
                        Hint = 'Excluir Documento'
                        Anchors = [akTop, akRight]
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        Glyph.Data = {
                          AE030000424DAE03000000000000AE0200002800000010000000100000000100
                          08000000000000010000120B0000120B00009E0000009E00000000000000FFFF
                          FF00FF00FF00FFF0EA00FFBD9000FCAF7400FFB47D00FFCEAA00FFD4B500F8B0
                          7500FBB57E00FBB67E00FAC59800EDA56500EDA76700F3AA6B00F0AC6E00EEAB
                          6D00F0AC6F00FABC8300FABF8800F8C09000F8C29300F7C29200FCD0A900EB9C
                          4C00EB9D4F00EB9F5500EFAB6800EEAC6D00EFB07000EEAD6F00F0B17300EFB0
                          7200EFB27500F0B27700F2B47900F2B77E00F7BC8300FAC08700FAC08800FAC0
                          8900F3BF8A00FCCA9900FCD4AC00FCD4AD00EDA35400EFAC6600EEAF6E00F0B5
                          7700F2B77A00F2BB8100F2BC8100F6C79200FFD8AC00F3BF8000F3C08600F3C2
                          8A00F3C48A00FCD3A000FBD09F00FFD9AD00FFE0BA00F4C07D00F4C17F00F6C9
                          9000F3C99000F3C99100F4CC9600FED9A700FEE0B800F6CF9900FEE2BA00FEE3
                          BC00FBDCA900F7D8A600EBCA9100F8DAA300F7D8A300FBDEAC00FADDAB00F8DD
                          AC00F8DEAF00FFEAC400FCE5B500FCE9BD00FFF2D100FBEBBD00FFEFC500FFF0
                          C900FEF2D000FCEFC400FCF0C400FFF3CA00FFF4CB00FFF4CC00FEF2C500FEF3
                          C900FEF4CB00FFF8D700FEF6CC00FEF7CC00FFFBD500FFFBD300FFFBD400FEFA
                          D300FFFCD400FFFED700BCBB7900D9D9AC00FFFFD800FFFFD900FFFFDA00FFFF
                          DD00FFFFE000FFFFE100FFFFE700FFFFEB00B8BC7900A3AF5E00A9B86E00EAF3
                          C700C2D5A50084AB5400B5D19500B5D5980082B05B0077B45D007AB460009ACB
                          87005DA9460057A74300D9EED50048A138002B9120002E9823002C962200E0F2
                          DE003DA335006FBC69002B9924002A962400067F0400188A16002798240056B1
                          5300007B00000079000000700000006E0000037F03000A82090041A641004BAF
                          4B0080C78000058206006ABF6B00F4FEFB000202020202020202020202020202
                          020202020202333A3421302202020202020202020257614F420B062B3D453102
                          020202020269654A4C787B868379551F020202020D395C543C88929B8E8A5A20
                          02020202110E1E413687959C0385770502020202242523120A80988B019D6C0F
                          02020202170C16152A7A018491997609020202352D2C181808829A8990947E04
                          1D020235534948463E6D978F96937F071D020250665F5D5958567D8D8C817C3E
                          3202025B6E676A67686A73757472635E38020262716F6F706B644D3F404E6071
                          4302024452514B47372F1A191B10273B29020202020202020202022E1C261413
                          130202020202020202020202022828280202}
                        ParentFont = False
                        ParentShowHint = False
                        ShowHint = True
                        OnClick = btnExcluirDocumentosClick
                        ExplicitLeft = 283
                      end
                      object Label11: TLabel
                        Left = 161
                        Top = 5
                        Width = 27
                        Height = 13
                        Anchors = [akTop, akRight]
                        Caption = 'Valor '
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        ExplicitLeft = 167
                      end
                      object edtDescricaoServico: TcxTextEdit
                        Left = 8
                        Top = 21
                        Anchors = [akLeft, akTop, akRight]
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.CharCase = ecUpperCase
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
                        Width = 147
                      end
                      object edtValorServico: TJvCalcEdit
                        Left = 161
                        Top = 21
                        Width = 89
                        Height = 21
                        Anchors = [akTop, akRight]
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = False
                        OnKeyDown = edtValorServicoKeyDown
                      end
                    end
                  end
                  object grpTotalServico: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 210
                    Width = 314
                    Height = 65
                    Align = alBottom
                    Caption = 'Total Servi'#231'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 1
                    object Label54: TLabel
                      Left = 190
                      Top = 15
                      Width = 73
                      Height = 13
                      Caption = 'Valor a receber'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label13: TLabel
                      Left = 65
                      Top = 15
                      Width = 89
                      Height = 13
                      Caption = 'Valor Total Servi'#231'o'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtCTE_VALOR_RECEBER: TJvDBCalcEdit
                      Left = 188
                      Top = 31
                      Width = 119
                      Height = 24
                      Color = clCream
                      DecimalPlaceRound = True
                      DecimalPlaces = 4
                      DisplayFormat = ',0.0000'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clBlack
                      Font.Height = -13
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = True
                      DataField = 'CTE_VALOR_RECEBER'
                      DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    end
                    object dbedtCTE_VALOR_TOTAL: TJvDBCalcEdit
                      Left = 65
                      Top = 31
                      Width = 119
                      Height = 24
                      Color = clCream
                      DecimalPlaceRound = True
                      DecimalPlaces = 4
                      DisplayFormat = ',0.0000'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clBlack
                      Font.Height = -13
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 1
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtCTE_VALOR_TOTALExit
                      DataField = 'CTE_VALOR_TOTAL'
                      DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    end
                  end
                end
              end
            end
            object tsImpostos: TcxTabSheet
              Caption = 'Impostos'
              ImageIndex = 3
              object pnlImpostos: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 282
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlTributacaoNormal'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object grpICMS: TGroupBox
                  Left = 2
                  Top = 2
                  Width = 835
                  Height = 114
                  Align = alTop
                  Caption = '| ICMS |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object Label58: TLabel
                    Left = 403
                    Top = 61
                    Width = 76
                    Height = 13
                    Caption = 'Al'#237'q.Cr'#233'd.ICMS '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label59: TLabel
                    Left = 504
                    Top = 61
                    Width = 90
                    Height = 13
                    Caption = 'Valor Cr'#233'dito ICMS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label29: TLabel
                    Left = 107
                    Top = 61
                    Width = 70
                    Height = 13
                    Caption = 'Al'#237'quota ICMS '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label55: TLabel
                    Left = 208
                    Top = 61
                    Width = 52
                    Height = 13
                    Caption = 'Valor ICMS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl7: TLabel
                    Left = 6
                    Top = 61
                    Width = 88
                    Height = 13
                    Caption = 'Base C'#225'lculo ICMS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label56: TLabel
                    Left = 309
                    Top = 61
                    Width = 61
                    Height = 13
                    Caption = 'Red. BC (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label57: TLabel
                    Left = 7
                    Top = 20
                    Width = 155
                    Height = 13
                    Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtCTE_ICMS_CRED_VALOR: TJvDBCalcEdit
                    Left = 504
                    Top = 76
                    Width = 95
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_CRED_VALORExit
                    DataField = 'CTE_ICMS_CRED_VALOR'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_CRED_ALIQ: TJvDBCalcEdit
                    Left = 403
                    Top = 76
                    Width = 95
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_CRED_ALIQExit
                    DataField = 'CTE_ICMS_CRED_ALIQ'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_BC: TJvDBCalcEdit
                    Left = 6
                    Top = 76
                    Width = 95
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 2
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_BCExit
                    DataField = 'CTE_ICMS_BC'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_VALOR: TJvDBCalcEdit
                    Left = 208
                    Top = 76
                    Width = 95
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_VALORExit
                    DataField = 'CTE_ICMS_VALOR'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_ALIQ: TJvDBCalcEdit
                    Left = 107
                    Top = 76
                    Width = 95
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 4
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_ALIQExit
                    DataField = 'CTE_ICMS_ALIQ'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_RED_ALIQ: TJvDBCalcEdit
                    Left = 309
                    Top = 76
                    Width = 88
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 5
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_RED_ALIQExit
                    DataField = 'CTE_ICMS_RED_ALIQ'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbcbbCTE_ICMS_CST: TJvDBComboBox
                    Left = 6
                    Top = 35
                    Width = 593
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'CTE_ICMS_CST'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '2'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      '00 - TRIBUTA'#199#195'O NORMAL ICMS'
                      '20 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO '
                      '40 - ISENTA '
                      '41 - N'#195'O TRIBUTADA '
                      '51 - DIFERIMENTO '
                      '60 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA '
                      '90 - OUTRAS  '
                      '90 - ICMS OUTRA UF'
                      'SN - ICMS SIMPLES NACIONAL')
                    ParentFont = False
                    TabOrder = 6
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      '00'
                      '20'
                      '40'
                      '41'
                      '51'
                      '60'
                      '90'
                      'UF'
                      'SN')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                end
                object GroupBox1: TGroupBox
                  Left = 2
                  Top = 116
                  Width = 835
                  Height = 117
                  Align = alTop
                  Caption = '| Partilha ICMS entre UF |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  object Label60: TLabel
                    Left = 123
                    Top = 21
                    Width = 80
                    Height = 13
                    Caption = 'Al'#237'q. ICMS Inter.'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label61: TLabel
                    Left = 349
                    Top = 21
                    Width = 48
                    Height = 13
                    Caption = 'Valor Difal'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label62: TLabel
                    Left = 9
                    Top = 21
                    Width = 70
                    Height = 13
                    Caption = 'BC ICMS Dest.'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label63: TLabel
                    Left = 236
                    Top = 21
                    Width = 94
                    Height = 13
                    Caption = 'Aliq. ICMS UF Dest.'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label64: TLabel
                    Left = 462
                    Top = 21
                    Width = 100
                    Height = 13
                    Caption = 'Part. ICMS Dest.(%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label65: TLabel
                    Left = 236
                    Top = 68
                    Width = 43
                    Height = 13
                    Caption = 'Aliq. FCP'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label66: TLabel
                    Left = 349
                    Top = 68
                    Width = 46
                    Height = 13
                    Caption = 'Valor FCP'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label67: TLabel
                    Left = 10
                    Top = 68
                    Width = 105
                    Height = 13
                    Caption = 'Valor ICMS UF Origem'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label68: TLabel
                    Left = 123
                    Top = 68
                    Width = 93
                    Height = 13
                    Caption = 'Valor ICMS UF Dest'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object dbedtCTE_ICMS_BC_DEST: TJvDBCalcEdit
                    Left = 9
                    Top = 37
                    Width = 107
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_BC_DESTExit
                    DataField = 'CTE_ICMS_BC_DEST'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_VALOR_DIFAL: TJvDBCalcEdit
                    Left = 349
                    Top = 37
                    Width = 107
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    DataField = 'CTE_ICMS_VALOR_DIFAL'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_ALIQ_INTER: TJvDBCalcEdit
                    Left = 123
                    Top = 37
                    Width = 107
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 2
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_BC_DESTExit
                    DataField = 'CTE_ICMS_ALIQ_INTER'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_ALIQ_DEST: TJvDBCalcEdit
                    Left = 236
                    Top = 37
                    Width = 107
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_BC_DESTExit
                    DataField = 'CTE_ICMS_ALIQ_DEST'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_PARTILHA: TJvDBCalcEdit
                    Left = 462
                    Top = 37
                    Width = 107
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 4
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_BC_DESTExit
                    DataField = 'CTE_ICMS_PARTILHA'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_FCP_ALIQ: TJvDBCalcEdit
                    Left = 236
                    Top = 84
                    Width = 107
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 5
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtCTE_ICMS_BC_DESTExit
                    DataField = 'CTE_FCP_ALIQ'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_FCP_VALOR: TJvDBCalcEdit
                    Left = 349
                    Top = 84
                    Width = 107
                    Height = 21
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 6
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    DataField = 'CTE_FCP_VALOR'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_VALOR_ORIGEM: TJvDBCalcEdit
                    Left = 10
                    Top = 84
                    Width = 107
                    Height = 21
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 7
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    DataField = 'CTE_ICMS_VALOR_ORIGEM'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                  object dbedtCTE_ICMS_VALOR_DEST: TJvDBCalcEdit
                    Left = 123
                    Top = 84
                    Width = 107
                    Height = 21
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 8
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    DataField = 'CTE_ICMS_VALOR_DEST'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                  end
                end
              end
            end
            object tsOutrasInformacoes: TcxTabSheet
              Caption = 'Outras Informa'#231#245'es'
              ImageIndex = 6
              object Panel7: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 282
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object grpObs: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 67
                  Width = 829
                  Height = 210
                  Margins.Top = 0
                  Align = alClient
                  Caption = '| Observa'#231#227'o |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object dbmmoCTE_OBSERVACAO: TcxDBMemo
                    AlignWithMargins = True
                    Left = 5
                    Top = 18
                    Align = alClient
                    DataBinding.DataField = 'CTE_OBSERVACAO'
                    DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 0
                    Height = 187
                    Width = 819
                  end
                end
                object grpSeguradora: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 2
                  Width = 829
                  Height = 62
                  Margins.Top = 0
                  Align = alTop
                  Caption = '| Seguro |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  object Label122: TLabel
                    Left = 10
                    Top = 15
                    Width = 56
                    Height = 13
                    Caption = 'Seguradora'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object btnAlterarSeguradora: TSpeedButton
                    Left = 114
                    Top = 31
                    Width = 25
                    Height = 21
                    Hint = 'Editar Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                      A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                      69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                      F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                      69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                      BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                      F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                      69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                      A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                      F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                      69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                      7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                      F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                      67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                      81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                      FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                      5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                      ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                      FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                      54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                      C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                      FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                      4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                      CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                      3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                      8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                      423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                      D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                      9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                      F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                      F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                      FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                      DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                      FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                      BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                      F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                      D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                      FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                      B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    OnClick = btnAlterarSeguradoraClick
                  end
                  object btnIncluirSeguradora: TSpeedButton
                    Left = 88
                    Top = 31
                    Width = 25
                    Height = 21
                    Hint = 'Incluir Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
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
                    OnClick = btnIncluirSeguradoraClick
                  end
                  object Label123: TLabel
                    Left = 140
                    Top = 15
                    Width = 30
                    Height = 13
                    Caption = 'Nome '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label98: TLabel
                    Left = 365
                    Top = 16
                    Width = 28
                    Height = 13
                    Caption = 'CNPJ '
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label99: TLabel
                    Left = 499
                    Top = 15
                    Width = 34
                    Height = 13
                    Caption = 'Ap'#243'lice'
                    Color = clBtnFace
                    FocusControl = dbedtCTE_SEG_APOLICE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label115: TLabel
                    Left = 723
                    Top = 15
                    Width = 61
                    Height = 13
                    Caption = 'Respons'#225'vel'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label116: TLabel
                    Left = 611
                    Top = 15
                    Width = 52
                    Height = 13
                    Caption = 'Averba'#231#227'o'
                    Color = clBtnFace
                    FocusControl = dbedtCTE_SEG_AVERBACAO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object dbedtCTE_SEGURADORA: TJvDBComboEdit
                    Left = 10
                    Top = 31
                    Width = 77
                    Height = 21
                    DataField = 'CTE_SEGURADORA'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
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
                    OnButtonClick = dbedtCTE_SEGURADORAButtonClick
                    OnExit = dbedtCTE_SEGURADORAExit
                    OnKeyDown = dbedtCTE_SEGURADORAKeyDown
                  end
                  object dbmskCTE_SEG_CNPJ: TcxDBMaskEdit
                    Left = 365
                    Top = 31
                    DataBinding.DataField = 'CTE_SEG_CNPJ'
                    DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    ParentFont = False
                    Properties.AlwaysShowBlanksAndLiterals = True
                    Properties.IgnoreMaskBlank = True
                    Properties.IncrementalSearch = False
                    Properties.EditMask = '00\.000\.000\\0000-00;0;_'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 1
                    Width = 128
                  end
                  object dbedtCTE_SEG_APOLICE: TcxDBTextEdit
                    Left = 499
                    Top = 31
                    DataBinding.DataField = 'CTE_SEG_APOLICE'
                    DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Style.Color = clWhite
                    StyleFocused.BorderColor = clWindowFrame
                    StyleFocused.BorderStyle = ebs3D
                    TabOrder = 2
                    Width = 106
                  end
                  object dbcbbCTE_SEG_RESP: TJvDBComboBox
                    Left = 723
                    Top = 31
                    Width = 92
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'CTE_SEG_RESP'
                    DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'EMITENTE'
                      'TOMADOR')
                    ParentFont = False
                    TabOrder = 4
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      '4'
                      '5')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbedtCTE_SEG_AVERBACAO: TcxDBTextEdit
                    Left = 611
                    Top = 31
                    DataBinding.DataField = 'CTE_SEG_AVERBACAO'
                    DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Style.Color = clWhite
                    StyleFocused.BorderColor = clWindowFrame
                    StyleFocused.BorderStyle = ebs3D
                    TabOrder = 3
                    Width = 106
                  end
                  object dbedtCTE_SEG_NOME: TcxDBTextEdit
                    Left = 140
                    Top = 31
                    DataBinding.DataField = 'CTE_SEG_NOME'
                    DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Style.Color = clWhite
                    StyleDisabled.TextColor = clBlack
                    StyleFocused.BorderColor = clWindowFrame
                    StyleFocused.BorderStyle = ebs3D
                    TabOrder = 5
                    Width = 219
                  end
                end
              end
            end
          end
        end
      end
      object tsCTE: TTabSheet
        Caption = 'CT-e'
        ImageIndex = 1
        object pnlCTe: TPanel
          Left = 0
          Top = 0
          Width = 851
          Height = 428
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlCTe'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnlCTeCabecalho: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 847
            Height = 28
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'CT-e - Conhecimento de Transporte Eletr'#244'nico'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object pnlDadosCTe: TPanel
            Tag = 50
            Left = 2
            Top = 30
            Width = 847
            Height = 100
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'NFe - Nota Fiscal Eletr'#244'nica'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            DesignSize = (
              847
              100)
            object lbl1: TLabel
              Left = 15
              Top = 7
              Width = 82
              Height = 13
              Caption = 'Tipo Ambiente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl29: TLabel
              Left = 160
              Top = 7
              Width = 66
              Height = 13
              Caption = 'Status CT-e'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl30: TLabel
              Left = 220
              Top = 55
              Width = 95
              Height = 13
              Caption = 'Chave de Acesso'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl31: TLabel
              Left = 15
              Top = 55
              Width = 41
              Height = 13
              Caption = 'Modelo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl32: TLabel
              Left = 62
              Top = 55
              Width = 29
              Height = 13
              Caption = 'S'#233'rie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl33: TLabel
              Left = 106
              Top = 55
              Width = 44
              Height = 13
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl34: TLabel
              Left = 563
              Top = 55
              Width = 125
              Height = 13
              Caption = 'Protocolo Autoriza'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl35: TLabel
              Left = 701
              Top = 55
              Width = 38
              Height = 13
              Caption = 'Recibo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl36: TLabel
              Left = 330
              Top = 7
              Width = 90
              Height = 13
              Caption = 'Tipo de Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object grpStatus: TGroupBox
              Left = 474
              Top = 8
              Width = 325
              Height = 41
              Caption = 'Status de Servi'#231'o SEFAZ - MG'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object lblStatus: TLabel
                Left = 36
                Top = 18
                Width = 195
                Height = 13
                AutoSize = False
                Caption = 'STATUS N'#195'O VERIFICADO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object imgVerde: TImage
                Left = 12
                Top = 16
                Width = 18
                Height = 18
                Center = True
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003FC4944
                  4154384F6D920D50D3651CC79F99069C62D3111808C236C63B020201E345A001
                  CE898A57888B324A848DF79C146F0113227543921709042C22E5802EBBCACA82
                  65992198C22912D14905BAE55D3430DE846FCFC6DD0ECCFFDDE7FFFB3DBFE7F7
                  FBDC73CFFF4F003C96CF418C4E8144568148AB29B5346FA7B5C7F5EAF85FA176
                  7E154B31450A8FCF90BEAA39A2AD7FB80675F326A89E27DACA79D24763610318
                  AC47E7962DCA344F088B354453336E83AE291906E75A3130FB11AECE1CC7C5A9
                  24343FF042C58411941344A3D4AE102E9D3524F9BF1A097386093E508BA09EBD
                  898585054C3CBC8BD1991EDCFEF73C7A27DFC337E33968B9BF0D8A7B6628195B
                  81D2B1270D32FDEB8D1B6B2CD2AF31B42787423034D109F5F420B473F7F0F7EC
                  08EE4EF7637852857E6D07BAEE1F45DBD80154DFE1A3F0172672078DB405C3C6
                  160651A2CA589179D9125FFEA1C04F9AB3B83DDE8991C95E68A687A09E1AC4EF
                  0FAE61E09FAFF19DBA066D77327172200205D7EDF07A8F29B27A572BF422713B
                  8B29FE9839BCFF530B54F624E0C26F55F861F42CAEABBFC0E5D173F871B4157D
                  7F7D854B7FBE8FD6C11C54DD1043DE1D844397B8907499E160E7DA6189EA2926
                  D97DC63C667793F9F48E4626A29BD6A1F8E20B68FE598E77542FA3FCFBD770AE
                  BF0CE707AAD0715389535733F0D6B7221CF8C41EFBDACCF162BB39C41DAC694A
                  0C11BCBB212BAAD20AB10D6ED85EB31111954F23A68E83575BFC90F7D95E283A
                  5351DE958E72551A0A2F8891DA118A3D4D3610D59B616783057635EAC922FC23
                  1BA58125560B71B5C148688C8240C14540A9392295F688AF0F4672B308C91F6E
                  87A4458457CE844254C9439872039E2BB784E08425222A2C1704159652E2956D
                  1BEC916DA30D937B22FA58107CF3D8F0CEDD44B1817F011B5B8F3821B4C419E1
                  6FBB2048CE855F21AD175BC3BFC81A01726BF0E5D65A4A30591DEECC7090B2BB
                  DD321CE123DB0CC714369CD3387A9CD26CE19AC1864FB62BF8B99EE0E7792228
                  7F0BFC725CE121E360B3CC9646BB6E9B582E43FFF979C9DC040A1C253CE8E222
                  5424E5C1F7900FC2F242115514816D459188A431342F04BEB22D74DF9EF6B113
                  0CFF91ABC489E120E15EA160295E591E08CBDF8A9DA53BB04FB91762451CE214
                  B1741D8DC03703743D5788E35A8641A483162D28B71CA48B12277ABA6765DEF4
                  0402FD70524D22D2EB5220AD4D464CD92EB8A7BBDC328B5FA7FFAB97897470F6
                  DBADE71DE4B4E945295474D81B427914E2CBC548AB4F416643069E3FBA07EEA9
                  2E6D2482AC5F3A6B484C4C4C087D56518CAD84CF44B35FDA749A97C8E9F14877
                  1B093CEC3F12921DD8E391E47E9A196E1AADEBD1F532188B77BC4CA483C562E9
                  642B0D9B8430098BD812230ACD97D4579A9A9AEAEF661190FF004C33D7C87DD5
                  60A40000000049454E44AE426082}
                Proportional = True
              end
              object imgVermelho: TImage
                Left = 12
                Top = 16
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                  00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000003984944
                  4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
                  128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
                  838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
                  FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
                  B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
                  B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
                  5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
                  1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
                  D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
                  7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
                  8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
                  ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
                  71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
                  B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
                  12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
                  882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
                  2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
                  FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
                  076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
                  73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
                  B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
                  6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
                  DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
                  B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
                  F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
                  388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
                  B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
                  A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
                  AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
                  000049454E44AE426082}
                Proportional = True
              end
              object btnStatus: TBitBtn
                Left = 264
                Top = 9
                Width = 57
                Height = 29
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Caption = 'Status'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                OnClick = btnStatusClick
              end
            end
            object dbcbbCTE_STATUS2: TJvDBComboBox
              Left = 160
              Top = 23
              Width = 163
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'CTE_STATUS'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Items.Strings = (
                'DIGITADA'
                'GERADA'
                'VALIDADA'
                'ASSINADA'
                'TRANSMITIDA'
                'PENDENTE DE RETORNO'
                'ENVIADA POR EMAIL'
                'CANCELADA')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'G'
                'V'
                'A'
                'T'
                'S'
                'E'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtCTE_CHAVE_ACESSO: TcxDBTextEdit
              Left = 220
              Top = 71
              DataBinding.DataField = 'CTE_CHAVE_ACESSO'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 337
            end
            object dbedtCTE_MODELO: TcxDBTextEdit
              Left = 15
              Top = 71
              DataBinding.DataField = 'CTE_MODELO'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 41
            end
            object dbedtCTE_SERIE2: TcxDBTextEdit
              Left = 62
              Top = 71
              DataBinding.DataField = 'CTE_SERIE'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 38
            end
            object dbedtCTE_NUMERO2: TcxDBTextEdit
              Left = 106
              Top = 71
              DataBinding.DataField = 'CTE_NUMERO'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSPORTE
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 108
            end
            object dbedtCTE_PROTOCOLO_AUT: TcxDBTextEdit
              Left = 563
              Top = 71
              DataBinding.DataField = 'CTE_PROTOCOLO_AUT'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 132
            end
            object dbedtCTE_RECIBO: TcxDBTextEdit
              Left = 701
              Top = 71
              DataBinding.DataField = 'CTE_RECIBO'
              DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 9
              Width = 132
            end
            object btnConfNFe: TBitBtn
              Left = 803
              Top = 17
              Width = 30
              Height = 30
              Hint = 'Configura'#231#245'es NF-e'
              Anchors = [akLeft, akBottom]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                56050000424D5605000000000000160300002800000018000000180000000100
                08000000000040020000120B0000120B0000B8000000B8000000FF00FF00E3C2
                C600B68E8A0092695900E9DCD400735E4C00958A7800726B4B00C6C0A4004D5C
                35002D461600234612003E6A3000124508004E87420096B79000094102004F8B
                49000546020007490300024300000084000000830000007D0000007500000074
                000000520000005100000049000000480000004400000040000000350000018E
                0100176B1600018B030001830400035404000F5F100003930900039009000B95
                1100086C0D0006990F00079812000C7413000A9F19000D97180001680D00028A
                12000CA01C000A6B1400117B1C000EA323000FA924000D911F00017513000167
                12000A741C000D8F230011B12C000AA1250011B12D0011B02D0011A92C000B6A
                1C0013B02F00159D2D0018A432001CAF3B0017B43A001CBB41000256170030E3
                5F00076520000B9630001EC14A002ED55B0037DC650047FE7B001ACC510020C7
                520024C9550026CE5A0028D15C0035E76B0034E0670037E56B003AEA6F003FF2
                760041F4750046FF7F0014B2460023D15B002BD763002DD5620030DE680030DD
                690035E76F003CF0760041FB7E0041F4790043F87E0045FB7E0047FE81001C9E
                4A0032DC6C0047FF86004DFF8A0051FF930002532200047E3500035323001FC0
                5F002BCF6A002ACB6E0032CA750027BB6C0036BA74000968370034CC7E000F6D
                430022AA6F0040D493000F8F6300179D720044C1990021A17F0054CCB500CAFB
                FF00D8FBFF0066B0BA00A7E5F00096EDFE0095EAFB00B7F0FB00CAF6FF0011D0
                FF002ED7FF0036D7FC004EDEFF004CBDD80070E2FF00A4EDFE00C5F4FF000FCE
                FF0013C9FC0019B1DA0065D7F70064CEEB0095DEF200C0F0FE000CC0FB0049C9
                F20048C6EF005BD3F7000AB2EB0036AAD1003CB7E3000BB7F8000FB4F4000FAC
                E9001C9ED30023A3D80030B0E6001195CF0016A1E0001DA1DA0026A9E200CFF0
                FF000FA1E9001598DA0018A0E60020A4E90032B4F60013A1ED00004B8200004A
                810000477B0000467A000045790000427300FFFFFF0000000000000000000000
                1C1C00000000000000000000000000000000000000001C1C1A1C1C1C00000000
                0000000000000000000000001C1C1815151C24181C1C1C000000000000000000
                000000001C242321211C23161719301CB000000000000000000000001C272827
                271C316F481B38B1AEB2200000000000000000001C2C2C2B2B1C7DB1B5706EB2
                ADB1391DB0B00000000000001C322E2E2E1C7FB08BB3B3A1A6A2B0B094B00000
                000000001C363536361C3DB29A8A919FAAACA89E9DB00000000000001C42403F
                3F1C4B79B28C93B2B1B0ABA8B0000000000000001C46463C6983B1B2869BB32A
                293BB0ACA3B0B000000000001C4C473E76B082888795B433372FB1AFA7A499B0
                000000001C514C4C4C1CB0B0878FB34A4177B2A0A5B0B000000000001C535253
                531C507AB08196B3B4B39298B0000000000000001C5E545E531C78B09797888F
                8E8C8A919CB00000000000001C605F61611C80B097B0B084858DB0B089B00000
                000000001C555662611C7BB0B07175B090B05C7CB0B00000000000001C635763
                631C6473724974B0A9B05D1C00000000000000001C66656B6B1C6D4F5A586A7E
                B078551C00000000000000001C665647341C454D5A6866586157591C00000000
                000000001C66260C0F0F11223A434D595B66671C0000000000000000101F0505
                0201B604080E222D444E6C1C000000000000000000001012100B090601040803
                0A251C1C00000000000000000000000000001E100D0907100000000000000000
                0000000000000000000000000010141300000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 10
              OnClick = btnConfNFeClick
            end
            object dbcbbCTE_AMBIENTE: TJvDBComboBox
              Left = 15
              Top = 23
              Width = 139
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'CTE_AMBIENTE'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Items.Strings = (
                'PRODU'#199#195'O'
                'HOMOLOGA'#199#195'O')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbCTE_FORMA_EMISSAO: TJvDBComboBox
              Left = 330
              Top = 23
              Width = 139
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'CTE_FORMA_EMISSAO'
              DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Items.Strings = (
                'NORMAL'
                'CONTIG'#202'NCIA'
                'SCAN'
                'DPEC'
                'FS-DA'
                'SVC-AN'
                'EPEC')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '4'
                '5'
                '6'
                '7')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object pgcCTe: TPageControl
            Left = 2
            Top = 130
            Width = 847
            Height = 296
            ActivePage = tsEmissaoCTe
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnChange = pgcCTeChange
            object tsEmissaoCTe: TTabSheet
              Caption = 'Emiss'#227'o CT-e'
              object pnlEmissaoCTe: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 268
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlEmissaoCTe'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Padding.Left = 2
                Padding.Top = 2
                Padding.Right = 2
                Padding.Bottom = 2
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object lbl2: TLabel
                  Left = 176
                  Top = 13
                  Width = 63
                  Height = 13
                  Caption = 'Caminho XML'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl3: TLabel
                  Left = 176
                  Top = 97
                  Width = 63
                  Height = 13
                  Caption = 'Caminho PDF'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl5: TLabel
                  Left = 176
                  Top = 139
                  Width = 75
                  Height = 13
                  Caption = 'C'#243'digo Retorno'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl6: TLabel
                  Left = 279
                  Top = 139
                  Width = 93
                  Height = 13
                  Caption = 'Mensagem Retorno'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label10: TLabel
                  Left = 176
                  Top = 181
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
                object lbl13: TLabel
                  Left = 176
                  Top = 55
                  Width = 118
                  Height = 13
                  Caption = 'Caminho XML Autorizado'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl14: TLabel
                  Left = 279
                  Top = 181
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
                object pnlControlesEmissaoNFe: TPanel
                  Left = 4
                  Top = 4
                  Width = 168
                  Height = 260
                  Align = alLeft
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControlesCheque'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 0
                  object btnGerar: TBitBtn
                    Left = 2
                    Top = 2
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Gerar'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      76060000424D7606000000000000360400002800000018000000180000000100
                      0800000000004002000000000000000000000001000000010000FF00FF000066
                      000008790F000B7E1300B73D3D00C1454500C2484800C6535300C6545400C859
                      5900C95D5D00CB636300CC666600CD696900CE6D6D00D0717100D1747400D37B
                      7B00D47D7D00118D1D00148D21001A902A001D952E001F99310012AA210014AB
                      230014AB240015AC260018AE2A001CB22F001EB432001FB5340021A3350020AA
                      350024A53A0027A73E0022AC380024AD3A0026AE3D0026BA3E0028B040002FB3
                      4A0031B04D0036BC55003ABF5B002EC04A002FC14C0037C857003FCE630040CF
                      640047CF6D0048D56F004FDA790050DB7B0055E0820059E289005BE48A00D580
                      8000D8898900D98D8D00DA909000DC969600DD989800DE9D9D00E0A2A2000000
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
                      0000000000000000000000000000000000000001000000000000000000000000
                      0000000000000000000001200100000000000000000000000000000000000000
                      00012218280100000000000000000000000000000000000001221F1C18260100
                      00000000000000000000000000000001172E271F1C1826010000000000000000
                      0000000000000116302F2E220128182601000000000000000000000000011634
                      3331290100011F1826010000000000000000000000013736352B010400000114
                      18260100000000000000000000012A372C010B0F040000000118260100000000
                      0000000000040132010F0B0B0F04000000011C180100000000000000040A3A01
                      110F040F0B0F04000000010318010000000000040A3D3A3A0F0400040F0A0F04
                      0000000001130100000000043F3F3F110400000004070B0F0400000000010201
                      000000040F401104000000000000040B0B0400000000000101000000043A0400
                      00000000000000040F0A04000000000000010000000400000000000000000000
                      04060B0400000000000000000000000000000000000000000000040704000000
                      0000000000000000000000000000000000000004060400000000000000000000
                      0000000000000000000000000004040000000000000000000000000000000000
                      0000000000000004000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000}
                    ParentFont = False
                    TabOrder = 0
                    OnClick = btnGerarClick
                  end
                  object btnValidar: TBitBtn
                    Left = 2
                    Top = 38
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Validar'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      F6060000424DF606000000000000360000002800000018000000180000000100
                      180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF92635D8E5D598E5D598E5D598E5D598E5D598E5D598E5D59
                      8E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598050
                      4BFF00FFFF00FFFF00FFFF00FFFF00FF93655EEFD3B4F6DAB6F3D5ADF2D1A5F0
                      CE9EEFCB97EFC791EEC589EBC182EBC080EBC080EBC080EBC080EBC080EBC080
                      EDC180EABF7F80504BFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8F4DA
                      BBF2D5B1F0D1AAEFCFA3EECB9DEDC796EDC58FEBC188EABF82E9BD7FE9BD7FE9
                      BD7FE9BD7FE9BD7FEABF7FE7BC7E80504BFF00FFFF00FFFF00FFFF00FFFF00FF
                      93655FEED7C0F6E0C1F2D9B8F2D4B1F0D1AAEFCFA4EECB9DEDC796EDC58FEBC1
                      89EABF82E9BD7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E80504BFF00FFFF00FFFF
                      00FFFF00FFFF00FF93655FEFDAC5F7E2C7F3DCBF811E00811E00811E00811E00
                      811E00811E00811E00811E00811E00811E00811E00E9BD7FEABF7FE7BC7E8050
                      4BFF00FFFF00FFFF00FFFF00FFFF00FF936560F0DECCF8E6CFF6E0C6811E00FE
                      FEFEFEFEFEFEFEFEFEFEFED5DDFE1D41FBE9EDFEFEFEFEFEFEFE811E00E9BD7F
                      EABF7FE7BC7E80504BFF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3FAEA
                      D7F6E3CE811E00FEFEFEFEFEFEFEFEFE9AADFC082AFA011FFA899EFCFEFEFEFE
                      FEFE811E00E9BD7FEABF7FE7BC7E80504BFF00FFFF00FFFF00FFFF00FFFF00FF
                      986963F2E6DAFAEEDEF7E7D4811E00FEFEFEFEFEFE5674FB011FFA011FFA011F
                      FA1135FAFEFEFEFEFEFE811E00E9BD81EABF7FE7BC7E80504BFF00FFFF00FFFF
                      00FFFF00FFFF00FF9E6E64F4EAE1FBF2E6F8EADC811E00E9EDFE1D41FB011FFA
                      011FFA5674FB082AFA011FFA9AADFCFEFEFE811E00EBC188EABF82E7BB7E8050
                      4BFF00FFFF00FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EFE3811E0011
                      35FA011FFA082AFA9AADFCFEFEFE6681FB011FFA1135FAFEFEFE811E00EBC48E
                      EBC288E7BC8080504BFF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0FEFB
                      F6FBF3EB811E00899EFC1D41FBC1CCFCFEFEFEFEFEFEE9EDFE082AFA011FFA66
                      81FB811E00EDC795EDC58FE9BF8780504BFF00FFFF00FFFF00FFFF00FFFF00FF
                      AC7969FAF6F4FFFFFEFEF8F3811E00FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFE
                      FE899EFC011FFA011FFA631E1BEECB9CEEC996EAC18E80504BFF00FFFF00FFFF
                      00FFFF00FFFF00FFB17E6BFAF6F4FFFFFFFFFEFB811E00FEFEFEFEFEFEFEFEFE
                      FEFEFEFEFEFEFEFEFEFEFEFE3859FB011FFA041FE5DCC1A6EECB9CEBC5928050
                      4BFF00FFFF00FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFF811E00FE
                      FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEE9EDFE1D41FB011FFA1C3AEA
                      F0CFA3EDC99980504BFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4FFFF
                      FFFFFFFF811E00811E00811E00811E00811E00811E00811E00811E00811E0063
                      1E1B041FE5011FFA011FFACEB49180504BFF00FFFF00FFFF00FFFF00FFFF00FF
                      C0896FFBF7F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF2EAFAEEE2F8EB
                      DAF7E6D3F6E2CBF6DEC4F3DCBD011FFA011FFA011FFA011FFAFF00FFFF00FFFF
                      00FFFF00FFFF00FFC58C70FBF7F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFB
                      FCF8F2FBF3EAF8EEE2F8EAD9F8E7D4FAE9D0E0D0BAB8AB9A011FFA011FFA011F
                      FA011FFA011FFAFF00FFFF00FFFF00FFCB9173FBF7F4FFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFEFBFCF7F0FBF2E9FBF2E5E9D3C4A0675BA0675BA0675B
                      A0675BA0675B011FFA011FFA011FFAFF00FFFF00FFFF00FFCF9674FBF7F6FFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFAFCF7F0FFFAEFDAC0B6A0
                      675BDAA16BDD984FE2903AEA8923A5686BFF00FFFF00FFFF00FFFF00FFFF00FF
                      D49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC
                      FBFFFEF7DDC4BCA0675BEAB474EFA952F6A036A5686BFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFDDC7C2A0675BEAB273EFA751A5686BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFD49875FFFEFEFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CEA0675BEDB572A5686B
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCF8E68CF8E68CF8E
                      68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68A0
                      675BA5686BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    ParentFont = False
                    TabOrder = 1
                    OnClick = btnValidarClick
                  end
                  object btnAssinar: TBitBtn
                    Left = 2
                    Top = 74
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Assinar'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      46060000424D4606000000000000060400002800000018000000180000000100
                      08000000000040020000120B0000120B0000F4000000F400000000000000FFFF
                      FF0036343B00FF00FF001F1E1F006B60670062555D00745D65008C6D73007D52
                      54007B565800805A5C00865151008E5757008652520087535300B6757500B476
                      7600B8797900B2757500B07474008C606000CA8B8B00CE8F8F00CF909000CC8E
                      8E00EFAAA900E2A1A100E1A1A100E6A6A6005D454500E9DDDD00F3EFEF00F8F6
                      F600814947009A6A69009F605D00DD908C00E9A4A100AD888600DCCCCB008E5D
                      590088595500B5939000CAB1AF00764E4A005C403D00AA848000C0A4A100BC9D
                      9900F2EAE900E6DAD800C7AFAA00DECFCC0051332C00DDC9C400D7C4BF00D8C9
                      C400FFFCFB00FEFBFA00754E3B00F6F2F000DCB7A000BC571300F4EEEA00FFFC
                      FA00D5874C00DC8E5200EACAAF00FFFAF600FACEA500D0AC8B00B5A59600FFEB
                      D900FFEFE100F2BD8800FFC79000CEA07400FFC79100FFD3A900FFD4A900937B
                      6300FFDEBF00E2C6AB009A887600FFE3C700FFE7D000FFF0E100FBF7F300FAF6
                      F200AC8E6F00FFE0BF00FFE0C0006E625500FFE5C900FFEDD900F2E5D700E1A9
                      6700AF8453006C543700FFE9D000EDD9C200E7DED300FBF7F000FBF8F300FFFA
                      EE00FFFEFB00FFFEFA00FFFFF400FFFFFE00F3FAFA00FEFFFF00EFFEFF00F2FE
                      FF00AFD0D40082BAC20097CED500B6F6FF00B8F6FF0099C6CC00C1F7FF00B5DD
                      E300B1D5DA00D9FAFF00DDFBFF00E6FCFF00E6F6F800F7FEFF0079B7C20079B6
                      C00080BBC50084C0CA0089C6D00098D8E20083B8C10097D0D9008ABDC6008FC2
                      CB00A9E0E9008EBCC400ABE1EA00B7EFF80090BCC400A4D4DC00AAD8E000C4F6
                      FF00C4F7FF00BFEFF700BCEAF200C7F7FF00C7F4FC00CBF8FF00CEF8FF00CFF8
                      FF00CEF7FE00D0F8FF00B7D4D900C7E5EA00E0FAFE00E2FBFF00E5FBFF00E0F3
                      F600EAFCFF00EDFAFC00F8FEFF00A7E7F300B0F0FC00BCF4FF00BFF4FE00BBE6
                      EE00CEF3FA00D5F8FF00D8F3F800F0FCFF000C98BD0008C5FE0000BDFF00068F
                      C100089FD3002B91B60033A5CE0037AFDA0036ABD70038A9D3003BAFDA00F4FC
                      FF00FBFEFF002181A7002A8BB0002E95BC002B8CB10039B2E0003AB2E0002D84
                      A7003DB2E0003EB2E0003CACD8003FB2DE0040B4E00041B4E0008EADBA000081
                      BD000080BC000080BB00007FBA00007DB6000076AC00006DA000006899000066
                      96000064920000629000006390000575A900044D6D000970A0000D506F000D22
                      2B000078B100006FA4000196DE00036292000D466300165E82001F232500FCFE
                      FF00008EDE0006365100EEF6FB000263BF00BDDEFF001F81FF00161A1F003E41
                      45001031D3000320BA000318B200000F95002F45ED000C19B400010B9900010A
                      95002732D0000000810003C9C9C9C9C9C9CACCDADBD0D2D3D403030303030303
                      030303C99278A77675A6A58584828180D103030303030303030303C999979591
                      A88D8A7488867383CF03030303030303030303C97BAB9B98969490778E8B8987
                      CE03030303030303030303C99F7CC0BFB5B4BDBEBCB38F8CCD03030303030303
                      030303C9A27DA09EAC9D9C727A79A993CB03030303030303030303C97170C3C2
                      B8B704E0D9B6AA9AC92D2A2929292929292903C9A47FB9ADA37EA1DEDDE3E87B
                      C94D4B4C4E4E4E4E4E2903C901E1C7C7C6C5C4D8DF07091ED65147464F4F5050
                      4F2903C90101016FE1BA7FC80625120D025D54535C5C5B5B522903C901010101
                      01016F6E052618130F36636261615E55552903C9010101010101010120151B17
                      110E2E4864566456642903C90101010101010101C9D50A1C19140C3C6161495F
                      492903C90101010101010101C9B0B20B1D161022E957574A572903C901010101
                      01010101C9B0B0D7231A08BBAEAE43423E2903C90101010101010101C9B0C965
                      3924C1AFE2EDF33F442903C9C9C9C9C9C9C9C9C9C9C960674538B1DCEBECF05A
                      66290303030303030329416A3A416A6B3A3A6BE5EEEAF1E7E629030303030303
                      0329010101010101010101E4F2EF696C372903030303030303032931406B5859
                      59595959594168342903030303030303030303292F33016D3B3B3B3A01322B29
                      03030303030303030303030329292C2101010101352929030303030303030303
                      0303030303032927283D1F302903030303030303030303030303030303030329
                      29292929030303030303}
                    ParentFont = False
                    TabOrder = 2
                    OnClick = btnAssinarClick
                  end
                  object btnTransmitir: TBitBtn
                    Left = 2
                    Top = 110
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Transmitir '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      76060000424D7606000000000000360400002800000018000000180000000100
                      08000000000040020000120B0000120B0000000100000000000000000000FFFF
                      FF00F8F7FB00F0EFF30097969900B2B1B400E7E6E900D1CFD40093909600BAB8
                      BC0064636500A6A5A700A5A4A6009291930083828400EEEDEF00E1E0E200C6C5
                      C700C2BFC400969298006B696C0088868900A09EA100F6F4F700938E9500918E
                      92008B888C009C999D00928F93007D797E00969297008F8B9000B0ACB1008E89
                      8F00CAC5CB00FF00FF00C0B8C0009F999F0088838800D1CAD100C9C2C900BDB7
                      BD00D5CFD500C5BFC500C2BCC200C1BBC1006A676A00C4C0C400989598008E8B
                      8E005C5A5C00E6E2E600D9D5D900B8B5B80039383900EEEBEE004C4B4C004847
                      4800EBE9EB00ACABAC008B788A008C838B0092839000C7C0C600E1DAE000A6A0
                      A500D4CFD300CCC7CB00A0989E005A565900D5D1D400CEC7CC00413E40004B48
                      4A0059565800615E6000CECBCD00968E920057535500ABA3A600888183006F67
                      69003E3A3B0045414200292828002F2E2E0075737300817A770086838100C574
                      1C00645A4E00FE981400FA961400FC9E1F00FDA02200BE791C00F3A948004A3D
                      2C00FEA52500FEA72900FEA92A00FEAB3900DAAB6A00FED9A400E6D7C200FFB1
                      3500E19F3400BD862D00BD873500AD7E3100A4814800FFBA4300FFBD4A00E5AD
                      4900A17F4600F9CA7400BBA989002825200097732F00FFC25100FFC45400FFC5
                      5600BD924200FFC75A00FFCB6000C49D4C00FFCF6700FFD06A00BBAF9600FFD3
                      6D00FFD77500FFDB7C00FFE18600FEE69100BDAB6E00A9A08200FEE99600FEEB
                      9A00FEF3A7006563490088876400797A750095A3880081828100459649005890
                      5A0014961C0041894600262F27001C331F0073877D008A8E8C00595B5A004A59
                      54005873720066696900707373004B4C4C008283830046636600606364004C69
                      74003B3D3E00484A4B005254550051535400505253004C4E4F00555758009698
                      99003A5767002893EE006C7277002691F2002651790028547A001985F300187E
                      E5001E89F2001A78D4001974CE002492FA001F4B770027568300606B76004C4D
                      4E00575859001276E600147EF200157DED00115EB5001881EF001679E1001466
                      BB0048678A0057677800637282000A72F2000956B5000D74ED000C60C5000C54
                      A8000F5EBB000C4C99000E509D000F3F7A00204E86001A3F6B001E3E65002B51
                      7D00355880000752B600053A82000A6CE7000962D10007418C00073B82000B4E
                      A200093B7E000B3E800015417B00184B8B00034BB60003419A00054091000639
                      7F00073A8000484A4D004F50520078797B00555558004F4F510057575900A0A0
                      A300EEEEF100E3E3E60050505100F6F6F800EBEBED006262630055555600FBFB
                      FC00CFCFD0008E8E8F0081818200FEFEFE009393930089898900797979007575
                      75006E6E6E00656565004B4B4B002D2D2D00272727001E1E1E00232323232323
                      23232323232323232323F0F0F0F0232323232323232323232323232323232323
                      FD2E0C1B192E552323232323232323A3A3A3A3232323235310100C1B19204453
                      232323232323A3E61DA78FA3A3A323FB172031FCFC49444B2323232323A314E8
                      0EA73E3C588DA395EF4BFA0B20454A5423232323A31A41E421A79193B8FCEC35
                      434F57514E36FF23232323A31F271CA618A790929FFC2E6C6573676843352532
                      FF23A31F27291CA51EB93D9AAEDBDDB699765C5D5E6066743136A32A29290DE2
                      CEB9D2D7CAB1B2B0BBC6AA6A64635E5B5938A328292908D8DFDAD9C0B5ADB4BE
                      BEC8D3AF716F69625F39A34724291CD8D5D6BDB5ABCCDC8B7D8CB7E0A1787069
                      5F53A3272C241CD8D5C7BFADC9D0566C787E7396D47F7B6F6B48A32A2B2C08D8
                      D5C7B0B3E1E3F97A7C8284858E837E776D52A334223F13D8D5C5BCB2C1DAC37A
                      7E83888A898481797252A3404C3F04D8DED3C9D9CBDAD1578087748786867F77
                      6E55A333424030CDDDCFC2C4ACF86175FFFE39EC0A4B394A5AFFA3373A1116A8
                      0CA29EF7F3F7F69EA323FCFCFCFC94FFFF23A30F051B16A4EE9C989DBAFA0DF3
                      A3232323232323232323A337F446F2A09CE5973BE9F9BAE7A323232323232323
                      2323A3F14CF5EB093015E59C9B9BA9A9A3232323232323232323A301F1EAEA06
                      342F3B1E264D50A323232323232323232323A30101ED020FEB07122D41A3A323
                      2323232323232323232323A3A3010101033322A3A32323232323232323232323
                      2323232323A7A3A3A3A3A3232323232323232323232323232323}
                    ParentFont = False
                    TabOrder = 3
                    OnClick = btnTransmitirClick
                  end
                  object btnImprimir: TBitBtn
                    Left = 2
                    Top = 146
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Imprimir '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF817E7FABA9AA8682826F6C6DFF00FFFF00
                      FF7F7D7EB6B6B6C2C1C19A9797807D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797BCBCBC9B9B9B
                      878787FF00FFFF00FF969696C6C6C6CFCFCFADADAD969696FF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF817E7FA4A1A3EB
                      EAEAF0EFEF9591918682822A292A2D2C2D535152817F7FAAA9A9CFCECED7D7D7
                      BAB7B78C898AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF979797B6B6B6EFEFEFF3F3F3A8A8A8A4A4A45E5E5E616161808080A2A2A2BD
                      BDBDD9D9D9E0E0E0C8C8C8A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF807E7F938F90DAD9D9FFFEFEFBFAFAEAE9E9918F8F8784841E1D1F0707
                      080D0D0E1717182E2D2E524F51828080B5B4B4D9D8D8C7C6C67D7879FF00FFFF
                      00FFFF00FFFF00FFFF00FF979797A7A7A7E2E2E2FEFEFEFBFBFBEEEEEEA6A6A6
                      A5A5A55151513030303A3A3A4949496262627F7F7FA2A2A2C4C4C4E1E1E1D3D3
                      D3939393FF00FFFF00FFFF00FFFF00FF828081CCC9C9FBFAFAFAF8F8F6F4F4FA
                      F8F8E0DDDE8C89898C89896665663A393A1E1D1F0F0F0F0A0A0A0C0C0D161618
                      2D2C2D585455787676FF00FFFF00FFFF00FFFF00FFFF00FF999999D6D6D6FBFB
                      FBFAFAFAF7F7F7FAFAFAE6E6E6A1A1A1A9A9A98E8E8E6C6C6C5151513C3C3C34
                      34343939394848486161618383839C9C9CFF00FFFF00FFFF00FF757072B4B0B0
                      F3F0F0F8F6F6F0EFEFF0EFEFDAD9D9A5A4A4807E7F6F6C6D737070827F808F8A
                      8C8886866D6C6C45444526252611111209090A181718706D6EFF00FFFF00FFFF
                      00FF8C8C8CC2C2C2F5F5F5F9F9F9F3F3F3F3F3F3E2E2E2B7B7B7979797878787
                      8B8B8B989898AAAAAAA6A6A69494947575755A5A5A4040403333334949499595
                      95FF00FFFF00FFFF00FF757072E5E5E5EBEBEBE7E5E5CECCCC9C98987E797A90
                      8E8EB7B6B68E8A8A797676726E6F6E6A6C726F6F7E797A8A88878A8888787677
                      4F4E4F373738726F6FFF00FFFF00FFFF00FF8C8C8CEBEBEBF0F0F0ECECECD8D8
                      D8AEAEAE949494A5A5A5C6C6C6A2A2A29090908989898686868A8A8A949494A7
                      A7A7A8A8A89C9C9C7D7D7D6B6B6B979797FF00FFFF00FFFF00FF757072D4D3D3
                      C2C1C1918F8F7A7778918F8FBBBABBC9CBC9D1CFCFD8D7D7BDBBBBA7A4A4918F
                      8F827F80767273706D6E6F6C6D7875758681818C8989787676FF00FFFF00FFFF
                      00FF8C8C8CDDDDDDCFCFCFA6A6A6919191A6A6A6C9C9C9D6D6D6DBDBDBE0E0E0
                      CBCBCBB8B8B8A6A6A69898988D8D8D8888888787878F8F8F9B9B9BA1A1A19090
                      90FF00FFFF00FFFF00FF7570728784867A7878939191B7B7B7C4C6C6C0C0C0BA
                      BABADEDDDDF3F0F0EFEFEFE7E5E5D7D4D4C1C0C0ADABAB9A97978A88887D7979
                      737070706D6E6C6869FF00FFFF00FFFF00FF8C8C8C9D9D9D929292A8A8A8C7C7
                      C7D2D2D2CECECEC9C9C9E5E5E5F5F5F5F3F3F3ECECECDFDFDFCECECEBEBEBEAD
                      ADADA0A0A09393938B8B8B888888848484FF00FFFF00FFFF00FF757072959193
                      BAB7B7C1C1C1BCBCBCBBBBBBB6B6B6CFCFCFF0EFEFA19EA0A395A0B4B0B1CCCB
                      CBD8D8D8D9D9D9CECECEC0C0C0B0AFAFA09E9E959191797677FF00FFFF00FFFF
                      00FF8C8C8CA8A8A8C8C8C8CFCFCFCBCBCBCACACAC6C6C6DADADAF3F3F3B3B3B3
                      B0B0B0C2C2C2D7D7D7E1E1E1E2E2E2D9D9D9CECECEC0C0C0B3B3B3A8A8A89090
                      90FF00FFFF00FFFF00FF757072BBBBBBBDBDBDBBBBBBBBBBBBB7B7B7CBCBCBF0
                      EFEF9A95978187804B9C4F878C86817D7F848282959393A9A7A7BDBCBCC4C4C4
                      C4C4C4C1C1C1828181FF00FFFF00FFFF00FF8C8C8CCACACACCCCCCCACACACACA
                      CAC7C7C7D7D7D7F3F3F3ACACAC9B9B9B8B8B8BA0A0A09797979B9B9BA9A9A9BA
                      BABACBCBCBD1D1D1D1D1D1CFCFCF999999FF00FFFF00FFFF00FFFF00FF989697
                      C2C2C2BDC0C0C0C0C0D4D4D4DAD9D98E8A8A969395E9E9E7B7E7BADDE2DDD7D3
                      D4F69A829C989A8886867D7879827F809693939693958C8889FF00FFFF00FFFF
                      00FFFF00FFACACACD0D0D0CDCDCDCDCDCDDDDDDDE1E1E1A1A1A1AAAAAAEDEDED
                      DADADAE7E7E7DEDEDEC9C9C9AEAEAE9E9E9E939393989898AAAAAAAAAAAAA1A1
                      A1FF00FFFF00FFFF00FFFF00FFFF00FF8A8889A9A7A7BBBABAA3A0A0817F7FAB
                      A9A9F0EFEFF0EFEFF0E9EFE3E0E0DDDADAD9D9D9D8D8D8CECECEC0C0C0000000
                      000000000000000000000000FF00FFFF00FFFF00FFFF00FF9F9F9FB9B9B9C7C7
                      C7B3B3B3969696BABABAF2F2F2F2F2F2F0F0F0E7E7E7E3E3E3E1E1E1E1E1E1D9
                      D9D9CECECE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3EFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF706D6E939191C4C4C4ADADAD808181A7A7A7C6C4C4D4D3D3D8D7
                      D7D4D4D4D1D1D1D3D3D3CBCBCB0000007875760008E1FF00FF000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF858585A4A4A4CDCDCDBBBBBB959595B7B7B7
                      CFCFCFDBDBDBDEDEDEDCDCDCDBDBDBDCDCDCD7D7D7484848A5A5A5949494FF00
                      FF535353FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868284EFF0F0F0EFEECE
                      C9C7959191919393A0A4A5B7BCBDBABDBDBDC0C0BDBDBDA3A1A3807E7F000003
                      0007E1FF00FF0008E1000161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9696
                      96EDEDEDECECECCFCFCFA2A2A2A2A2A2B1B1B1C4C4C4C6C6C6CACACACACACAB4
                      B4B4969696595959949494FF00FF949494666666FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFE2C0BDFFDACEFFD3C1FEC9B7F6C6B6EFC4B6E7C4BBDEC7
                      C1D4CCC9C2C2C2A5A4A5FF00FF000000FF00FFFF00FFFF00FF0004D6FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFD1D1D1E2E2E2DCDCDCD7D7D7D5D5D5
                      D2D2D2D2D2D2D2D2D2D3D3D3CCCCCCB5B5B5FF00FF575757FF00FFFF00FFFF00
                      FF919191FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD3A09CFFD7C6FF
                      CCBAFFC1AFFFB7A1FFAF95FFA78EFFA488FB9C81DDB5B0FF00FFFF00FF000000
                      0000000000000000000002510004E0FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBBBBBBDBDBDBD5D5D5CFCFCFCBCBCBC5C5C5C4C4C4C3C3C3C1C1C1CDCDCDFF
                      00FFFF00FF3E3E3E4444443E3E3E4242425D5D5D808080FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD4A19CFFDDCCFFCCBAFFC1AFFFBAA4FEB098FEA98FFFA0
                      84F49078FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000C000
                      02E1FF00FFFF00FFFF00FFFF00FFFF00FFBABABADBDBDBD2D2D2CCCCCCC8C8C8
                      C3C3C3C0C0C0BEBEBEB8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF747474818181FF00FFFF00FFFF00FFFF00FFFF00FFDEADA5FFDDCCFF
                      CCBAFFC1AFFFBAA4FEB098FEA98FFFA186E58976FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFC1C1C1D9D9D9D0D0D0CACACAC6C6C6C0C0C0BEBEBEBDBDBDB0B0B0FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD8ABA5FFD9C9FFCCBAFFC1AFFFBAA4FEB098FEA98FFFA1
                      86F69A82FF00FFFF00FFFF00FF000000000000000000000000000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDD7D7D7CFCFCFC9C9C9C4C4C4
                      BFBFBFBDBDBDBDBDBDBCBCBCFF00FFFF00FFFF00FF3D3D3D3E3E3E3E3E3E3E3E
                      3E3E3E3EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFD7C6FF
                      CCBAFFC1AFFFBAA4FEB098FFA98FF69A82F69A82FF00FFFF00FFFF00FF000000
                      FF00FF0008E1FF00FF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBCBCBCD6D6D6CFCFCFC9C9C9C5C5C5C0C0C0BFBFBFB9B9B9BDBDBDFF00FFFF
                      00FFFF00FF474747FF00FF939393FF00FF535353FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFD7A7A1FFE7D9FFD7C6FFCCBAFFC1AFFEBAA4FEB198FFAB90F69A
                      82FF00FFFF00FFFF00FFFF00FF0000030007E1FF00FF0008E1000264FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBEBEBEE0E0E0D7D7D7D0D0D0CACACAC5C5C5
                      C1C1C1C1C1C1BBBBBBFF00FFFF00FFFF00FFFF00FF595959939393FF00FF9393
                      93656565FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFEBDDFFDDCCFF
                      D4C0FFC9B5FFC0A9FFB79EE79684F69A82FF00FFFF00FFFF00FFFF00FF000000
                      FF00FFFF00FFFF00FF0004D6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1
                      C1E4E4E4DBDBDBD4D4D4D0D0D0CBCBCBC7C7C7B5B5B5BEBEBEFF00FFFF00FFFF
                      00FFFF00FF575757FF00FFFF00FFFF00FF909090FF00FFFF00FFFF00FFFF00FF
                      FF00FFC08886D8ABA5D7A49ED7A198D79D93D7978FD79589D38C82F69A82FF00
                      FFFF00FFFF00FFFF00FFFF00FF0000000000000000000000000002510004E0FF
                      00FFFF00FFFF00FFFF00FFAFAFAFC3C3C3BDBDBDB9B9B9B6B6B6B4B4B4B2B2B2
                      AEAEAEBEBEBEFF00FFFF00FFFF00FFFF00FFFF00FF3F3F3F4444443E3E3E4242
                      425D5D5D808080FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF0000C00002E1FF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF747474818181}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 4
                    OnClick = btnImprimirClick
                  end
                  object btnEnviarEmail: TBitBtn
                    Left = 2
                    Top = 182
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Enviar Email'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      F6060000424DF606000000000000360000002800000018000000180000000100
                      180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874A47874A47874A47874A4
                      7874A47874A47874A47874A47874A47874A47874A47874A47874A47874A47874
                      A47874A47874A47874A47874A47874FF00FFFF00FFA47874BE9281F0C39BFFD1
                      A2FFD1A1FED1A1FFD1A2FFD1A2FFD1A1FFD1A1FFD1A2FFD1A1FFD1A1FFD1A1FF
                      D1A1FFD1A2FFD1A2FFD1A2FFD1A2FFD2A2F0C39ABE9281A47874FF00FFA47874
                      E2BA9CB98E81F9D2ABFFD7ADFED7ADFFD7AEFFD7ADFFD7AEFED7ADFFD6ADFED7
                      AEFED7AEFFD7ADFFD7AEFFD7ADFED7ADFFD7AEFFD7ADFAD2ABB98E81E2B99CA4
                      7874FF00FFA47874FEDEBCD0A996C9A191FFDEBBFFDEBCFFDEBCFFDEBCFEDEBC
                      FEDEBCFFDEBBFFDEBCFEDEBCFFDEBCFEDEBCFEDEBCFFDEBCFFDEBCFFDEBCC8A1
                      91D0A996FEDEBCA47874FF00FFA47874FEE6CCFCE3CABE988EDCBCAAFEE6CBFF
                      E5CBFFE6CBFEE6CBFEE5CCFFE5CCFFE5CCFFE6CBFEE5CCFEE6CCFEE6CBFFE5CB
                      FFE5CCDCBCAABE988DFDE3C9FFE6CBA47874FF00FFA47874FEEDDBFFEDDBF4DF
                      D0B58E87EED7C7FFEDDBFFEDDBFEEDDBFFEDDBFEEDDBFFEDDBFEEDDBFEEDDBFE
                      EDDBFEEDDBFEEDDBEDD7C8B58E87F3DFCFFEEDDBFEEDDBA47874FF00FFA47874
                      FEF4E9FEF4EAFEF4E9E5D2CAB6918CF8ECE3FFF4EAFEF4EAFEF4EAFEF4E9FEF4
                      EAFEF4E9FEF4EAFEF4E9FEF4E9F9ECE3B6918CE6D2C9FEF4E9FEF4EAFEF4E9A4
                      7874FF00FFA47874FEFAF5FEFAF6FEFAF5FFF9F6D2BAB6C5A7A3FEFAF6FEFAF6
                      FEFAF5FEF9F5FEFAF6FEFAF5FEFAF6FEFAF5FFFAF6C5A7A3D2BBB7FEF9F6FEFA
                      F6FEFAF5FEFAF5A47874FF00FFA47874FEFEFEFEFEFEFEFEFEFEFEFEFDFCFCBF
                      A09ED8C5C4FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFED6C3C1C0A29F
                      FDFCFCFEFEFEFEFEFEFEFEFEFEFEFEA47874FF00FFA47874FEFEFEFEFEFEFEFE
                      FEFDFCFCD4BFBEBE9F9CAD8582AD8582AD8582AD8582AD8582AD8582AD8582AD
                      8582AD8582D0B9B7FDFCFCFEFEFEFEFEFEFEFEFEFEFEFEA47874FF00FFA47874
                      FEFEFEFEFEFEF4F0EFBFA09DC4A7A5F7F4F4FEFEFEFEFEFEFEFEFEFEFEFEFEFE
                      FEFEFEFEFEFEFEFEFEFEF7F4F4C4A7A5BFA09DF4F0EFFEFEFEFEFEFEFEFEFEA4
                      7874FF00FFA47874FEFEFEE4D8D6B48F8CD9C6C5FEFEFEFEFEFEFEFEFEFEFEFE
                      FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFED9C6C5B48F8CE4D8
                      D6FEFEFEFEFEFEA47874FF00FFA47874D3BEBCB89693BEBEBEFEFEFEFEFEFEFE
                      FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFE
                      FEFEFEEEE6E5B89693D3BEBCFEFEFEA47874FF00FFA47874B59D9EB8ECECBEBE
                      BEFFFFFFFCFFFFFBFFFFF8FFFFF8FFFFF3FFFFF3FFFFF3FFFFF5FFFFF5FFFFF7
                      FFFFF8FFFFF7FFFFF3FFFFEDF8F8DCE8E8C5C7C7C3B1B1A47874FF00FFA47874
                      B9AAADBAFEFFBEBEBEFEFFFFFCFFFFFCFFFFFCFFFFFFFFFFFFFFFFFFFFFFFCFF
                      FFF2F9F9DFE6E7CFD8D9C6CCCDBFC4C5BEBFBFBCBFC0B5C0C4AFBEC3B6A6A8A4
                      7874FF00FFFF00FFA47874C8ABABBEBEBEFFFFFFFFFFFFFFFFFFEEF0F0D9DFE0
                      CCD2D3C2C9C9BCC0C1BCBEBFB6BFC1ACC0C5A0C0C996C0CE8CC2D881C9E792BC
                      D4B99BA0A47874FF00FFFF00FFFF00FFFF00FFA47874D3ABAABFC4C5BDC9C9BE
                      BEBEB8C6C8AFC9CBA5CDD299D5DA8FDCE387E1ED88E1F08ADEF08BDCF189E0F9
                      87E0FDA7BFD0A47874A47874FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA478
                      74AC8D8BAEC6CA8BF4FC85F8FF8AEFFB8BF0FC8BF2FD8DF3FF8DF4FF8EF1FE8F
                      EDFD89F0FF90E3F7AFBBC6A47874FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFA47874C1AAAB9DDCE285FFFF8BF8FF8DF3FF8DF3
                      FF8DF3FF8AF7FF87FAFF9ED6E2C1A8ABA47874FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874ADC9CD
                      90F0F887FCFF87FCFF88FAFF8EF2FCADC9CDA47874A47874FF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFA47874A47874B1C0C3AACACFB2BFC1A47874A47874FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874A47874FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    ParentFont = False
                    TabOrder = 5
                    OnClick = btnEnviarEmailClick
                  end
                end
                object dbedtMEM_USUARIO: TcxDBTextEdit
                  Left = 176
                  Top = 197
                  DataBinding.DataField = 'MEM_USUARIO'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 6
                  Width = 96
                end
                object dbedtCTE_COD_RETORNO: TcxDBTextEdit
                  Left = 176
                  Top = 155
                  DataBinding.DataField = 'CTE_COD_RETORNO'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 4
                  Width = 96
                end
                object dbedtCTE_MSG_RETORNO: TcxDBTextEdit
                  Left = 279
                  Top = 155
                  DataBinding.DataField = 'CTE_MSG_RETORNO'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 5
                  Width = 550
                end
                object edtCaminhoXML: TcxTextEdit
                  Left = 176
                  Top = 29
                  AutoSize = False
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
                  StyleDisabled.TextStyle = [fsBold]
                  TabOrder = 1
                  Height = 21
                  Width = 653
                end
                object edtNomeUsuario: TcxTextEdit
                  Left = 279
                  Top = 197
                  AutoSize = False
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
                  StyleDisabled.TextStyle = [fsBold]
                  TabOrder = 7
                  Height = 21
                  Width = 550
                end
                object edtCaminhoNFe: TcxTextEdit
                  Left = 176
                  Top = 71
                  AutoSize = False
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
                  StyleDisabled.TextStyle = [fsBold]
                  TabOrder = 2
                  Height = 21
                  Width = 653
                end
                object edtCaminhoPDF: TcxTextEdit
                  Left = 176
                  Top = 113
                  AutoSize = False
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
                  StyleDisabled.TextStyle = [fsBold]
                  TabOrder = 3
                  Height = 21
                  Width = 653
                end
              end
            end
            object tsConsultarCTe: TTabSheet
              Caption = 'Consultar CT-e'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageIndex = 1
              ParentFont = False
              object pnlConsultarNFe: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 268
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlEmissaoNFe'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Padding.Left = 2
                Padding.Top = 2
                Padding.Right = 2
                Padding.Bottom = 2
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object grpDadosConsulta: TGroupBox
                  Left = 172
                  Top = 4
                  Width = 663
                  Height = 260
                  Align = alClient
                  Caption = '| Dados da Consulta na SEFAZ|'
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
                  object mmoConsultaSituacaoSefaz: TcxMemo
                    Left = 5
                    Top = 15
                    Align = alClient
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.LookAndFeel.NativeStyle = True
                    Style.LookAndFeel.SkinName = 'UserSkin'
                    Style.IsFontAssigned = True
                    StyleDisabled.LookAndFeel.NativeStyle = True
                    StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
                    StyleFocused.LookAndFeel.NativeStyle = True
                    StyleFocused.LookAndFeel.SkinName = 'UserSkin'
                    StyleHot.LookAndFeel.NativeStyle = True
                    StyleHot.LookAndFeel.SkinName = 'UserSkin'
                    TabOrder = 0
                    Height = 240
                    Width = 653
                  end
                end
                object pnlControlesConsultarNFe: TPanel
                  Left = 4
                  Top = 4
                  Width = 168
                  Height = 260
                  Align = alLeft
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControlesConsultarNFe'
                  ShowCaption = False
                  TabOrder = 1
                  object btnConsultarCTe: TBitBtn
                    Left = 2
                    Top = 2
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Consultar'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      76060000424D7606000000000000360400002800000018000000180000000100
                      08000000000040020000120B0000120B0000000100000000000000000000FFFF
                      FF00706C7D00FF00FF008770780093757B008A73770079696C008F7376007A58
                      5600804A4400AA7974009E6E670097695F00A0746B00CFB6B1007A4335007D46
                      380094675C00A57469008B524300B2847800B18E8400955D4B00A67565008B62
                      5500A77B6B0068362300724534008562540070290A0057230D00682D12005B2A
                      140069351F0089563E00622607007E513B00865E4A009C66480073534100B993
                      7E00C0490100A95D2F009F6541009172600075706D00B2551500B4734600D0A7
                      8C00CDA58B00EF640000D75B0000F36B0200E5660400C65A0A00BA743F00E369
                      0200F36F0400F4700500ED6D0500F8750900F3740900E76E0900FF780D00FF7E
                      1200EE751100F77E1800C9671800BD7B4700BF7F4900D8B59900D5680300F379
                      0E00F57A0F00F47E1100F37E1200F37F1400FE841B009A541400FE963500CF7C
                      3000D3863F00EAA36500F4801300F4861C00F78B2400EA862400F5912B00FA9A
                      3B00DF893600F79A3C00FCA44B00FEA95500EBAC6C00EBAF7400EBB07600CFAF
                      9000F4983600F69E4100FCB2650081634200E3BD9500846F5900DA821B00604B
                      32006E594100D47E1000744E1A00E5A0440097744700F0C08300DAC4A700F4C7
                      8900F2CD9600EACCA000FEF4E500D08E2600F4D19900E2C79C00FBD59000E0D0
                      B500FFDE9C00EFD7A700FDE2A600F6DDA500D9B66500FFE19C00CDA94D00F7E3
                      AF00FCEBB600FFEBA700FFEDAB00FEEEB200FCEEB600F8EBB600F2EBCA007973
                      5400FEF2B200FBF4D000FDF5C300FDFAC900FFFEDB00FFFEC600FFFFCB00FFFF
                      CC00FFFFCE00FFFFD000FFFFD300FFFFD400FFFFE600FFFFEB00FFFFFA00777C
                      0C00737F12005D683D007F896200506910004D5A2D003F5F02008CAF4A00384D
                      1F00274A02001E3E030050901D005081360070BC5400548E42001B6806001A7D
                      090016540C00076E00000A7602002B9A23003A93340043973C007BC475003BAB
                      350097DE93000364000062C95E000076000000710000006D000000690000004B
                      000000410000014E0100035903000C890C000E8C0E001390130018961800187B
                      180016651600239E23002DA92D0035AE35002E882E0042B641003AA33A00348E
                      340048BB470056C4560066CF66009DF09D009CEF9C00A1F4A100007902000380
                      0500037B0500047F0500128E130019961A0026A3270028A62A0031AA320041BB
                      440046BC470046BB470049BA4B0057C7580058C7590060CE62006BD36D0071D9
                      72007FDE800083E28400027F060013951A002CA5300046BF4A005FD0650056CB
                      5D004AA4E10039A9FE0041AFFF0040ABFC004490C7008AABC600175A97001F5D
                      9700379FFF003B608200185A99002D98FF00474E55007F848900195EA6002D8C
                      F2003590EE00388CE60047688B001074F0001073EA00166DD100030303030303
                      03030303030303030303030303030302F62E0303030303030303030303030303
                      03030303030304F8F8F7030303030303032C2C27271765A5030303030306F0FD
                      EBEE03030303033845464530306EAFC8C8AE030306F4FEF2EDFB030303515252
                      5144372F4FA8C1C1C6C9C608F1FEF2EDFB0303035A5A573F3634342AA2BBB9BB
                      BCC205F3FFF5ECFA03030303574B3A3A3C36370B0C0E0E0D0ABAFCFFF5EBF903
                      030303564A3E494A424F261570888B79290907EFEAFC030303030354494D4E68
                      9D1D0F969493948E9477152DF61C03030303494D555675A99E1601968F919292
                      86846614211B250303034C555850A4E4197997959092929381717C1A221F1C03
                      03035558596DADE50D889291929293937D5F7A32101F2203030356625C80D8E6
                      128E91929292958C6F537A4711242003030358635DA0D9DC1288939393958C76
                      5E5E833269A31E030303625C64A6E9CC1D70948D8D87726F72828518A1BCA203
                      03035B5D7EB4E1E39C1A8F7C71605E7274984725AAB8B30303030380A6E8E3CF
                      B267298A7F71788F010F176CB3B70303030303B1E7CCE3CDCEB0891331737B61
                      0E142F9FB7B6030303030303D9DEE1E2E2E0CBA79B6A28232B4448ABB6030303
                      0303030303CADDDFDFCBDBC5C3D4D29A433E39A803030303030303030303C7DA
                      DAC7C5D6D5BDD099413B33030303030303030303030303D8C4D7C3C0BED1AC6B
                      3D35030303030303030303030303030303D5BFBDD3B599400303030303030303
                      0303030303030303030303030303030303030303030303030303}
                    ParentFont = False
                    TabOrder = 0
                    OnClick = btnConsultarCTeClick
                  end
                  object btnAtualizaDados: TBitBtn
                    Left = 2
                    Top = 38
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Atualizar Status'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      76060000424D7606000000000000360400002800000018000000180000000100
                      08000000000040020000120B0000120B0000000100000000000000000000FFFF
                      FF00706C7D00FF00FF008770780093757B008A73770079696C008F7376007A58
                      5600804A4400AA7974009E6E670097695F00A0746B00CFB6B1007A4335007D46
                      380094675C00A57469008B524300B2847800B18E8400955D4B00A67565008B62
                      5500A77B6B0068362300724534008562540070290A0057230D00682D12005B2A
                      140069351F0089563E00622607007E513B00865E4A009C66480073534100B993
                      7E00C0490100A95D2F009F6541009172600075706D00B2551500B4734600D0A7
                      8C00CDA58B00EF640000D75B0000F36B0200E5660400C65A0A00BA743F00E369
                      0200F36F0400F4700500ED6D0500F8750900F3740900E76E0900FF780D00FF7E
                      1200EE751100F77E1800C9671800BD7B4700BF7F4900D8B59900D5680300F379
                      0E00F57A0F00F47E1100F37E1200F37F1400FE841B009A541400FE963500CF7C
                      3000D3863F00EAA36500F4801300F4861C00F78B2400EA862400F5912B00FA9A
                      3B00DF893600F79A3C00FCA44B00FEA95500EBAC6C00EBAF7400EBB07600CFAF
                      9000F4983600F69E4100FCB2650081634200E3BD9500846F5900DA821B00604B
                      32006E594100D47E1000744E1A00E5A0440097744700F0C08300DAC4A700F4C7
                      8900F2CD9600EACCA000FEF4E500D08E2600F4D19900E2C79C00FBD59000E0D0
                      B500FFDE9C00EFD7A700FDE2A600F6DDA500D9B66500FFE19C00CDA94D00F7E3
                      AF00FCEBB600FFEBA700FFEDAB00FEEEB200FCEEB600F8EBB600F2EBCA007973
                      5400FEF2B200FBF4D000FDF5C300FDFAC900FFFEDB00FFFEC600FFFFCB00FFFF
                      CC00FFFFCE00FFFFD000FFFFD300FFFFD400FFFFE600FFFFEB00FFFFFA00777C
                      0C00737F12005D683D007F896200506910004D5A2D003F5F02008CAF4A00384D
                      1F00274A02001E3E030050901D005081360070BC5400548E42001B6806001A7D
                      090016540C00076E00000A7602002B9A23003A93340043973C007BC475003BAB
                      350097DE93000364000062C95E000076000000710000006D000000690000004B
                      000000410000014E0100035903000C890C000E8C0E001390130018961800187B
                      180016651600239E23002DA92D0035AE35002E882E0042B641003AA33A00348E
                      340048BB470056C4560066CF66009DF09D009CEF9C00A1F4A100007902000380
                      0500037B0500047F0500128E130019961A0026A3270028A62A0031AA320041BB
                      440046BC470046BB470049BA4B0057C7580058C7590060CE62006BD36D0071D9
                      72007FDE800083E28400027F060013951A002CA5300046BF4A005FD0650056CB
                      5D004AA4E10039A9FE0041AFFF0040ABFC004490C7008AABC600175A97001F5D
                      9700379FFF003B608200185A99002D98FF00474E55007F848900195EA6002D8C
                      F2003590EE00388CE60047688B001074F0001073EA00166DD100030303030303
                      03030303030303030303030303030302F62E0303030303030303030303030303
                      03030303030304F8F8F7030303030303032C2C27271765A5030303030306F0FD
                      EBEE03030303033845464530306EAFC8C8AE030306F4FEF2EDFB030303515252
                      5144372F4FA8C1C1C6C9C608F1FEF2EDFB0303035A5A573F3634342AA2BBB9BB
                      BCC205F3FFF5ECFA03030303574B3A3A3C36370B0C0E0E0D0ABAFCFFF5EBF903
                      030303564A3E494A424F261570888B79290907EFEAFC030303030354494D4E68
                      9D1D0F969493948E9477152DF61C03030303494D555675A99E1601968F919292
                      86846614211B250303034C555850A4E4197997959092929381717C1A221F1C03
                      03035558596DADE50D889291929293937D5F7A32101F2203030356625C80D8E6
                      128E91929292958C6F537A4711242003030358635DA0D9DC1288939393958C76
                      5E5E833269A31E030303625C64A6E9CC1D70948D8D87726F72828518A1BCA203
                      03035B5D7EB4E1E39C1A8F7C71605E7274984725AAB8B30303030380A6E8E3CF
                      B267298A7F71788F010F176CB3B70303030303B1E7CCE3CDCEB0891331737B61
                      0E142F9FB7B6030303030303D9DEE1E2E2E0CBA79B6A28232B4448ABB6030303
                      0303030303CADDDFDFCBDBC5C3D4D29A433E39A803030303030303030303C7DA
                      DAC7C5D6D5BDD099413B33030303030303030303030303D8C4D7C3C0BED1AC6B
                      3D35030303030303030303030303030303D5BFBDD3B599400303030303030303
                      0303030303030303030303030303030303030303030303030303}
                    ParentFont = False
                    TabOrder = 1
                    OnClick = btnAtualizaDadosClick
                  end
                end
              end
            end
            object tsCancelarCTe: TTabSheet
              Caption = 'Cancelar CT-e'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageIndex = 2
              ParentFont = False
              object pnlCancelarNFe: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 268
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlEmissaoNFe'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Padding.Left = 2
                Padding.Top = 2
                Padding.Right = 2
                Padding.Bottom = 2
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object lbl15: TLabel
                  Left = 179
                  Top = 151
                  Width = 63
                  Height = 13
                  Caption = 'Caminho XML'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label53: TLabel
                  Left = 179
                  Top = 109
                  Width = 116
                  Height = 13
                  Caption = 'Protocolo Cancelamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl17: TLabel
                  Left = 356
                  Top = 109
                  Width = 129
                  Height = 13
                  Caption = 'Data e Hora Cancelamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl23: TLabel
                  Left = 179
                  Top = 193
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
                object lbl24: TLabel
                  Left = 244
                  Top = 193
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
                object grpMoticoCancelamento: TGroupBox
                  Left = 179
                  Top = 4
                  Width = 678
                  Height = 100
                  Caption = '| Motivo do Cancelamento * |'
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
                  object lblAvisoMotivo: TLabel
                    Left = 5
                    Top = 82
                    Width = 668
                    Height = 13
                    Align = alBottom
                    Alignment = taCenter
                    Caption = 'M'#237'nimo de 15 e max'#237'mo de 255 caracteres'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitWidth = 200
                  end
                  object mmoMotivoCancelamento: TcxMemo
                    Left = 5
                    Top = 15
                    Align = alClient
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ScrollBars = ssVertical
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 0
                    Height = 67
                    Width = 668
                  end
                end
                object dbedtCTE_PROTOCOLO_CANC: TcxDBTextEdit
                  Left = 179
                  Top = 125
                  DataBinding.DataField = 'CTE_PROTOCOLO_CANC'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 1
                  Width = 170
                end
                object dbedtCTE_DATA_HORA_CANC: TcxDBTextEdit
                  Left = 356
                  Top = 125
                  DataBinding.DataField = 'CTE_DATA_HORA_CANC'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 2
                  Width = 171
                end
                object dbedtCTE_USUARIO_CANCEL: TcxDBTextEdit
                  Left = 179
                  Top = 209
                  DataBinding.DataField = 'CTE_USUARIO_CANCEL'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 3
                  Width = 60
                end
                object edtNomeUsuarioCancel: TcxTextEdit
                  Left = 245
                  Top = 209
                  AutoSize = False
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
                  StyleDisabled.TextStyle = [fsBold]
                  TabOrder = 4
                  Height = 21
                  Width = 581
                end
                object pnlControlesCancelarNFe: TPanel
                  Left = 4
                  Top = 4
                  Width = 168
                  Height = 260
                  Align = alLeft
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControlesConsultarNFe'
                  ShowCaption = False
                  TabOrder = 5
                  object btnCancelarCTe: TBitBtn
                    Left = 2
                    Top = 2
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Cancelar'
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0019EB0008C900006EFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF00006E0001D90004E100006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A59696966B6B6BFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B9696969999996B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0019EB0019EB0019EB00
                      07C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0001D60008EA
                      0008EA0006EA00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9
                      A9A9A9A9A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B
                      6B6B9696969999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E0014D90021EB0019EB0019EB0008C900006EFF00FFFF00FFFF00
                      FFFF00FF00006E0001D60008EA0006EA0008EA0007C900006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A99696966B6B6B
                      FF00FFFF00FFFF00FFFF00FF6B6B6B969696999999A5A5A59999999696966B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0014D60019EB00
                      19EB0019EB0008C900006EFF00FFFF00FF00006E0004E10008EA0008EA0008EA
                      0007C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BA5A5A5A9A9A9A9A9A9A9A9A99999996B6B6BFF00FFFF00FF6B6B6B99999999
                      9999A5A5A59999999696966B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E0014D60021EB0019EB0019EB0014D600006E0000
                      6E0004E10006EA0006EA0008EA0007C900006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9
                      9999996B6B6B6B6B6B999999999999A5A5A59999999696966B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00
                      14D60021EB0019EB0019EB0014D90006EA0008EA0006EA0008EA0001D900006E
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9A5A5A5999999A5A5A599999999
                      99999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF00006E001AD60021EB0019EB0012EB0008
                      EA0008EA0008EA0001D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1
                      A9A9A9A5A5A5A5A5A5999999A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF00006E0019DE0019EB0012EB0019EB0012EB000ED600006EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A5A5A5A5A5A5A5A5A59999996B
                      6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0020E70021EB0019EB0019
                      EB0019EB0014D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9
                      A9A9A9A9A9A9A9A9A9A5A5A5A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
                      006E032AE70129EB0021EB0021EB0021EB0019EB0021EB0014D600006EFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1B1B1A9A9A9A9A9A9A9A9A9A9A9A9A5
                      A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF00006E0428DC0931EB0129EB0129EB0019DE001A
                      D60129EB0021EB0021EB0014D600006EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9B9B9B9B1B1B1
                      B1B1B1A9A9A9A9A9A9B1B1B1A9A9A9A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E092FE009
                      31EB0931EB0E39EB0121D700006E00006E001AD60129EB0021EB0021EB0014D6
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A9A9A96B6B6B6B6B6BA5A5A5B1B1B1B1
                      B1B1A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0E36E0123EEB123EEB0E39EB0220CC00006EFF00FFFF00
                      FF00006E0015CC0129EB0021EB0021EB001AD600006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A5A5A5
                      6B6B6BFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A9A9A9A5A5A56B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E143FE61543EB123EEB12
                      3EEB0220CC00006EFF00FFFF00FFFF00FFFF00FF00006E0015CC0129EB0129EB
                      0021EB0019DE00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB9B9
                      B9C0C0C0B9B9B9C0C0C0A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FF6B6B6B99
                      9999B1B1B1B1B1B1A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E1846EA1846EA1846EA0220CC00006EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF00006E0015CC0129EB0129EB0019DE00006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BC0C0C0C0C0C0C0C0C0A5A5A56B6B6BFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A5A5A56B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E1842E20A28C900
                      006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0018CD
                      0121D700006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BB9B9B9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF6B6B6BA5A5A5A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00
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
                    TabOrder = 0
                    OnClick = btnCancelarCTeClick
                  end
                  object btnImprimirCancelamento: TBitBtn
                    Left = 2
                    Top = 38
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Imprimir '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF817E7FABA9AA8682826F6C6DFF00FFFF00
                      FF7F7D7EB6B6B6C2C1C19A9797807D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797BCBCBC9B9B9B
                      878787FF00FFFF00FF969696C6C6C6CFCFCFADADAD969696FF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF817E7FA4A1A3EB
                      EAEAF0EFEF9591918682822A292A2D2C2D535152817F7FAAA9A9CFCECED7D7D7
                      BAB7B78C898AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF979797B6B6B6EFEFEFF3F3F3A8A8A8A4A4A45E5E5E616161808080A2A2A2BD
                      BDBDD9D9D9E0E0E0C8C8C8A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF807E7F938F90DAD9D9FFFEFEFBFAFAEAE9E9918F8F8784841E1D1F0707
                      080D0D0E1717182E2D2E524F51828080B5B4B4D9D8D8C7C6C67D7879FF00FFFF
                      00FFFF00FFFF00FFFF00FF979797A7A7A7E2E2E2FEFEFEFBFBFBEEEEEEA6A6A6
                      A5A5A55151513030303A3A3A4949496262627F7F7FA2A2A2C4C4C4E1E1E1D3D3
                      D3939393FF00FFFF00FFFF00FFFF00FF828081CCC9C9FBFAFAFAF8F8F6F4F4FA
                      F8F8E0DDDE8C89898C89896665663A393A1E1D1F0F0F0F0A0A0A0C0C0D161618
                      2D2C2D585455787676FF00FFFF00FFFF00FFFF00FFFF00FF999999D6D6D6FBFB
                      FBFAFAFAF7F7F7FAFAFAE6E6E6A1A1A1A9A9A98E8E8E6C6C6C5151513C3C3C34
                      34343939394848486161618383839C9C9CFF00FFFF00FFFF00FF757072B4B0B0
                      F3F0F0F8F6F6F0EFEFF0EFEFDAD9D9A5A4A4807E7F6F6C6D737070827F808F8A
                      8C8886866D6C6C45444526252611111209090A181718706D6EFF00FFFF00FFFF
                      00FF8C8C8CC2C2C2F5F5F5F9F9F9F3F3F3F3F3F3E2E2E2B7B7B7979797878787
                      8B8B8B989898AAAAAAA6A6A69494947575755A5A5A4040403333334949499595
                      95FF00FFFF00FFFF00FF757072E5E5E5EBEBEBE7E5E5CECCCC9C98987E797A90
                      8E8EB7B6B68E8A8A797676726E6F6E6A6C726F6F7E797A8A88878A8888787677
                      4F4E4F373738726F6FFF00FFFF00FFFF00FF8C8C8CEBEBEBF0F0F0ECECECD8D8
                      D8AEAEAE949494A5A5A5C6C6C6A2A2A29090908989898686868A8A8A949494A7
                      A7A7A8A8A89C9C9C7D7D7D6B6B6B979797FF00FFFF00FFFF00FF757072D4D3D3
                      C2C1C1918F8F7A7778918F8FBBBABBC9CBC9D1CFCFD8D7D7BDBBBBA7A4A4918F
                      8F827F80767273706D6E6F6C6D7875758681818C8989787676FF00FFFF00FFFF
                      00FF8C8C8CDDDDDDCFCFCFA6A6A6919191A6A6A6C9C9C9D6D6D6DBDBDBE0E0E0
                      CBCBCBB8B8B8A6A6A69898988D8D8D8888888787878F8F8F9B9B9BA1A1A19090
                      90FF00FFFF00FFFF00FF7570728784867A7878939191B7B7B7C4C6C6C0C0C0BA
                      BABADEDDDDF3F0F0EFEFEFE7E5E5D7D4D4C1C0C0ADABAB9A97978A88887D7979
                      737070706D6E6C6869FF00FFFF00FFFF00FF8C8C8C9D9D9D929292A8A8A8C7C7
                      C7D2D2D2CECECEC9C9C9E5E5E5F5F5F5F3F3F3ECECECDFDFDFCECECEBEBEBEAD
                      ADADA0A0A09393938B8B8B888888848484FF00FFFF00FFFF00FF757072959193
                      BAB7B7C1C1C1BCBCBCBBBBBBB6B6B6CFCFCFF0EFEFA19EA0A395A0B4B0B1CCCB
                      CBD8D8D8D9D9D9CECECEC0C0C0B0AFAFA09E9E959191797677FF00FFFF00FFFF
                      00FF8C8C8CA8A8A8C8C8C8CFCFCFCBCBCBCACACAC6C6C6DADADAF3F3F3B3B3B3
                      B0B0B0C2C2C2D7D7D7E1E1E1E2E2E2D9D9D9CECECEC0C0C0B3B3B3A8A8A89090
                      90FF00FFFF00FFFF00FF757072BBBBBBBDBDBDBBBBBBBBBBBBB7B7B7CBCBCBF0
                      EFEF9A95978187804B9C4F878C86817D7F848282959393A9A7A7BDBCBCC4C4C4
                      C4C4C4C1C1C1828181FF00FFFF00FFFF00FF8C8C8CCACACACCCCCCCACACACACA
                      CAC7C7C7D7D7D7F3F3F3ACACAC9B9B9B8B8B8BA0A0A09797979B9B9BA9A9A9BA
                      BABACBCBCBD1D1D1D1D1D1CFCFCF999999FF00FFFF00FFFF00FFFF00FF989697
                      C2C2C2BDC0C0C0C0C0D4D4D4DAD9D98E8A8A969395E9E9E7B7E7BADDE2DDD7D3
                      D4F69A829C989A8886867D7879827F809693939693958C8889FF00FFFF00FFFF
                      00FFFF00FFACACACD0D0D0CDCDCDCDCDCDDDDDDDE1E1E1A1A1A1AAAAAAEDEDED
                      DADADAE7E7E7DEDEDEC9C9C9AEAEAE9E9E9E939393989898AAAAAAAAAAAAA1A1
                      A1FF00FFFF00FFFF00FFFF00FFFF00FF8A8889A9A7A7BBBABAA3A0A0817F7FAB
                      A9A9F0EFEFF0EFEFF0E9EFE3E0E0DDDADAD9D9D9D8D8D8CECECEC0C0C0000000
                      000000000000000000000000FF00FFFF00FFFF00FFFF00FF9F9F9FB9B9B9C7C7
                      C7B3B3B3969696BABABAF2F2F2F2F2F2F0F0F0E7E7E7E3E3E3E1E1E1E1E1E1D9
                      D9D9CECECE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3EFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF706D6E939191C4C4C4ADADAD808181A7A7A7C6C4C4D4D3D3D8D7
                      D7D4D4D4D1D1D1D3D3D3CBCBCB0000007875760008E1FF00FF000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF858585A4A4A4CDCDCDBBBBBB959595B7B7B7
                      CFCFCFDBDBDBDEDEDEDCDCDCDBDBDBDCDCDCD7D7D7484848A5A5A5949494FF00
                      FF535353FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868284EFF0F0F0EFEECE
                      C9C7959191919393A0A4A5B7BCBDBABDBDBDC0C0BDBDBDA3A1A3807E7F000003
                      0007E1FF00FF0008E1000161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9696
                      96EDEDEDECECECCFCFCFA2A2A2A2A2A2B1B1B1C4C4C4C6C6C6CACACACACACAB4
                      B4B4969696595959949494FF00FF949494666666FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFE2C0BDFFDACEFFD3C1FEC9B7F6C6B6EFC4B6E7C4BBDEC7
                      C1D4CCC9C2C2C2A5A4A5FF00FF000000FF00FFFF00FFFF00FF0004D6FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFD1D1D1E2E2E2DCDCDCD7D7D7D5D5D5
                      D2D2D2D2D2D2D2D2D2D3D3D3CCCCCCB5B5B5FF00FF575757FF00FFFF00FFFF00
                      FF919191FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD3A09CFFD7C6FF
                      CCBAFFC1AFFFB7A1FFAF95FFA78EFFA488FB9C81DDB5B0FF00FFFF00FF000000
                      0000000000000000000002510004E0FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBBBBBBDBDBDBD5D5D5CFCFCFCBCBCBC5C5C5C4C4C4C3C3C3C1C1C1CDCDCDFF
                      00FFFF00FF3E3E3E4444443E3E3E4242425D5D5D808080FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD4A19CFFDDCCFFCCBAFFC1AFFFBAA4FEB098FEA98FFFA0
                      84F49078FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000C000
                      02E1FF00FFFF00FFFF00FFFF00FFFF00FFBABABADBDBDBD2D2D2CCCCCCC8C8C8
                      C3C3C3C0C0C0BEBEBEB8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF747474818181FF00FFFF00FFFF00FFFF00FFFF00FFDEADA5FFDDCCFF
                      CCBAFFC1AFFFBAA4FEB098FEA98FFFA186E58976FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFC1C1C1D9D9D9D0D0D0CACACAC6C6C6C0C0C0BEBEBEBDBDBDB0B0B0FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD8ABA5FFD9C9FFCCBAFFC1AFFFBAA4FEB098FEA98FFFA1
                      86F69A82FF00FFFF00FFFF00FF000000000000000000000000000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDD7D7D7CFCFCFC9C9C9C4C4C4
                      BFBFBFBDBDBDBDBDBDBCBCBCFF00FFFF00FFFF00FF3D3D3D3E3E3E3E3E3E3E3E
                      3E3E3E3EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFD7C6FF
                      CCBAFFC1AFFFBAA4FEB098FFA98FF69A82F69A82FF00FFFF00FFFF00FF000000
                      FF00FF0008E1FF00FF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBCBCBCD6D6D6CFCFCFC9C9C9C5C5C5C0C0C0BFBFBFB9B9B9BDBDBDFF00FFFF
                      00FFFF00FF474747FF00FF939393FF00FF535353FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFD7A7A1FFE7D9FFD7C6FFCCBAFFC1AFFEBAA4FEB198FFAB90F69A
                      82FF00FFFF00FFFF00FFFF00FF0000030007E1FF00FF0008E1000264FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBEBEBEE0E0E0D7D7D7D0D0D0CACACAC5C5C5
                      C1C1C1C1C1C1BBBBBBFF00FFFF00FFFF00FFFF00FF595959939393FF00FF9393
                      93656565FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFEBDDFFDDCCFF
                      D4C0FFC9B5FFC0A9FFB79EE79684F69A82FF00FFFF00FFFF00FFFF00FF000000
                      FF00FFFF00FFFF00FF0004D6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1
                      C1E4E4E4DBDBDBD4D4D4D0D0D0CBCBCBC7C7C7B5B5B5BEBEBEFF00FFFF00FFFF
                      00FFFF00FF575757FF00FFFF00FFFF00FF909090FF00FFFF00FFFF00FFFF00FF
                      FF00FFC08886D8ABA5D7A49ED7A198D79D93D7978FD79589D38C82F69A82FF00
                      FFFF00FFFF00FFFF00FFFF00FF0000000000000000000000000002510004E0FF
                      00FFFF00FFFF00FFFF00FFAFAFAFC3C3C3BDBDBDB9B9B9B6B6B6B4B4B4B2B2B2
                      AEAEAEBEBEBEFF00FFFF00FFFF00FFFF00FFFF00FF3F3F3F4444443E3E3E4242
                      425D5D5D808080FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF0000C00002E1FF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF747474818181}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 1
                    OnClick = btnImprimirCancelamentoClick
                  end
                end
                object edtCaminhoCanc: TcxTextEdit
                  Left = 179
                  Top = 167
                  AutoSize = False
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
                  StyleDisabled.TextStyle = [fsBold]
                  TabOrder = 6
                  Height = 21
                  Width = 647
                end
              end
            end
            object tsCCE: TTabSheet
              Caption = 'Carta Corre'#231#227'o Eletr'#244'nica - CCe'
              ImageIndex = 3
              object pnlCartaCorrecao: TPanel
                Left = 0
                Top = 0
                Width = 839
                Height = 268
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlEmissaoNFe'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Padding.Left = 2
                Padding.Top = 2
                Padding.Right = 2
                Padding.Bottom = 2
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Label78: TLabel
                  Left = 9
                  Top = 196
                  Width = 63
                  Height = 13
                  Caption = 'Caminho XML'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label80: TLabel
                  Left = 691
                  Top = 196
                  Width = 105
                  Height = 13
                  Caption = 'Data e Hora Corre'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label81: TLabel
                  Left = 539
                  Top = 196
                  Width = 68
                  Height = 13
                  Caption = 'Protocolo CCe'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object grpMotivo: TGroupBox
                  Left = 4
                  Top = 91
                  Width = 829
                  Height = 98
                  Caption = '|*  Motivo do Corre'#231#227'o |'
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
                  object Label82: TLabel
                    Left = 5
                    Top = 80
                    Width = 819
                    Height = 13
                    Align = alBottom
                    Alignment = taCenter
                    Caption = 'M'#237'nimo de 15 e max'#237'mo de 255 caracteres'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitWidth = 200
                  end
                  object mmoCorrecao: TcxMemo
                    Left = 5
                    Top = 15
                    Align = alClient
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ScrollBars = ssVertical
                    TabOrder = 0
                    Height = 65
                    Width = 819
                  end
                end
                object dbedtCTE_DATA_HORA_CCE: TcxDBTextEdit
                  Left = 690
                  Top = 212
                  DataBinding.DataField = 'CTE_DATA_HORA_CCE'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 1
                  Width = 139
                end
                object dbedtCTE_PROTOCOLO_CCE: TcxDBTextEdit
                  Left = 539
                  Top = 212
                  DataBinding.DataField = 'CTE_PROTOCOLO_CCE'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_CTE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 2
                  Width = 143
                end
                object cxMemo1: TcxMemo
                  Left = 176
                  Top = 4
                  Lines.Strings = (
                    
                      'A Carta de Corre'#231#227'o '#233' disciplinada pelo '#167' 1'#186'-A do art. 7'#186' do Con' +
                      'v'#234'nio S/N, de 15 de dezembro de 1970 e pode ser utilizada para '
                    
                      'regulariza'#231#227'o de erro ocorrido na emiss'#227'o de documento fiscal, d' +
                      'esde que o erro n'#227'o esteja relacionado com:'
                    
                      '         I - as vari'#225'veis que determinam o valor do imposto tais' +
                      ' como: base de c'#225'lculo, al'#237'quota, diferen'#231'a de pre'#231'o, quantidade' +
                      ', valor da '
                    '              opera'#231#227'o ou da presta'#231#227'o;'
                    
                      '         II - a corre'#231#227'o de dados cadastrais que implique mudan'#231 +
                      'a do remetente ou do destinat'#225'rio; '
                    '         III - a data de emiss'#227'o ou de sa'#237'da.')
                  ParentFont = False
                  Properties.ReadOnly = True
                  Style.Color = clBtnFace
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clRed
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 4
                  Height = 85
                  Width = 684
                end
                object Panel3: TPanel
                  Left = 4
                  Top = 4
                  Width = 168
                  Height = 85
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControlesConsultarNFe'
                  ShowCaption = False
                  TabOrder = 3
                  object btnEmitirCCe: TBitBtn
                    Left = 2
                    Top = 2
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Emitir CC-e'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF817E7FABA9AA8682826F6C6DFF00FFFF00
                      FF7F7D7EB6B6B6C2C1C19A9797807D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797BCBCBC9B9B9B
                      878787FF00FFFF00FF969696C6C6C6CFCFCFADADAD969696FF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF817E7FA4A1A3EB
                      EAEAF0EFEF9591918682822A292A2D2C2D535152817F7FAAA9A9CFCECED7D7D7
                      BAB7B78C898AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF979797B6B6B6EFEFEFF3F3F3A8A8A8A4A4A45E5E5E616161808080A2A2A2BD
                      BDBDD9D9D9E0E0E0C8C8C8A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF807E7F938F90DAD9D9FFFEFEFBFAFAEAE9E9918F8F8784841E1D1F0707
                      080D0D0E1717182E2D2E524F51828080B5B4B4D9D8D8C7C6C67D7879FF00FFFF
                      00FFFF00FFFF00FFFF00FF979797A7A7A7E2E2E2FEFEFEFBFBFBEEEEEEA6A6A6
                      A5A5A55151513030303A3A3A4949496262627F7F7FA2A2A2C4C4C4E1E1E1D3D3
                      D3939393FF00FFFF00FFFF00FFFF00FF828081CCC9C9FBFAFAFAF8F8F6F4F4FA
                      F8F8E0DDDE8C89898C89896665663A393A1E1D1F0F0F0F0A0A0A0C0C0D161618
                      2D2C2D585455787676FF00FFFF00FFFF00FFFF00FFFF00FF999999D6D6D6FBFB
                      FBFAFAFAF7F7F7FAFAFAE6E6E6A1A1A1A9A9A98E8E8E6C6C6C5151513C3C3C34
                      34343939394848486161618383839C9C9CFF00FFFF00FFFF00FF757072B4B0B0
                      F3F0F0F8F6F6F0EFEFF0EFEFDAD9D9A5A4A4807E7F6F6C6D737070827F808F8A
                      8C8886866D6C6C45444526252611111209090A181718706D6EFF00FFFF00FFFF
                      00FF8C8C8CC2C2C2F5F5F5F9F9F9F3F3F3F3F3F3E2E2E2B7B7B7979797878787
                      8B8B8B989898AAAAAAA6A6A69494947575755A5A5A4040403333334949499595
                      95FF00FFFF00FFFF00FF757072E5E5E5EBEBEBE7E5E5CECCCC9C98987E797A90
                      8E8EB7B6B68E8A8A797676726E6F6E6A6C726F6F7E797A8A88878A8888787677
                      4F4E4F373738726F6FFF00FFFF00FFFF00FF8C8C8CEBEBEBF0F0F0ECECECD8D8
                      D8AEAEAE949494A5A5A5C6C6C6A2A2A29090908989898686868A8A8A949494A7
                      A7A7A8A8A89C9C9C7D7D7D6B6B6B979797FF00FFFF00FFFF00FF757072D4D3D3
                      C2C1C1918F8F7A7778918F8FBBBABBC9CBC9D1CFCFD8D7D7BDBBBBA7A4A4918F
                      8F827F80767273706D6E6F6C6D7875758681818C8989787676FF00FFFF00FFFF
                      00FF8C8C8CDDDDDDCFCFCFA6A6A6919191A6A6A6C9C9C9D6D6D6DBDBDBE0E0E0
                      CBCBCBB8B8B8A6A6A69898988D8D8D8888888787878F8F8F9B9B9BA1A1A19090
                      90FF00FFFF00FFFF00FF7570728784867A7878939191B7B7B7C4C6C6C0C0C0BA
                      BABADEDDDDF3F0F0EFEFEFE7E5E5D7D4D4C1C0C0ADABAB9A97978A88887D7979
                      737070706D6E6C6869FF00FFFF00FFFF00FF8C8C8C9D9D9D929292A8A8A8C7C7
                      C7D2D2D2CECECEC9C9C9E5E5E5F5F5F5F3F3F3ECECECDFDFDFCECECEBEBEBEAD
                      ADADA0A0A09393938B8B8B888888848484FF00FFFF00FFFF00FF757072959193
                      BAB7B7C1C1C1BCBCBCBBBBBBB6B6B6CFCFCFF0EFEFA19EA0A395A0B4B0B1CCCB
                      CBD8D8D8D9D9D9CECECEC0C0C0B0AFAFA09E9E959191797677FF00FFFF00FFFF
                      00FF8C8C8CA8A8A8C8C8C8CFCFCFCBCBCBCACACAC6C6C6DADADAF3F3F3B3B3B3
                      B0B0B0C2C2C2D7D7D7E1E1E1E2E2E2D9D9D9CECECEC0C0C0B3B3B3A8A8A89090
                      90FF00FFFF00FFFF00FF757072BBBBBBBDBDBDBBBBBBBBBBBBB7B7B7CBCBCBF0
                      EFEF9A95978187804B9C4F878C86817D7F848282959393A9A7A7BDBCBCC4C4C4
                      C4C4C4C1C1C1828181FF00FFFF00FFFF00FF8C8C8CCACACACCCCCCCACACACACA
                      CAC7C7C7D7D7D7F3F3F3ACACAC9B9B9B8B8B8BA0A0A09797979B9B9BA9A9A9BA
                      BABACBCBCBD1D1D1D1D1D1CFCFCF999999FF00FFFF00FFFF00FFFF00FF989697
                      C2C2C2BDC0C0C0C0C0D4D4D4DAD9D98E8A8A969395E9E9E7B7E7BADDE2DDD7D3
                      D4F69A829C989A8886867D7879827F809693939693958C8889FF00FFFF00FFFF
                      00FFFF00FFACACACD0D0D0CDCDCDCDCDCDDDDDDDE1E1E1A1A1A1AAAAAAEDEDED
                      DADADAE7E7E7DEDEDEC9C9C9AEAEAE9E9E9E939393989898AAAAAAAAAAAAA1A1
                      A1FF00FFFF00FFFF00FFFF00FFFF00FF8A8889A9A7A7BBBABAA3A0A0817F7FAB
                      A9A9F0EFEFF0EFEFF0E9EFE3E0E0DDDADAD9D9D9D8D8D8CECECEC0C0C0000000
                      000000000000000000000000FF00FFFF00FFFF00FFFF00FF9F9F9FB9B9B9C7C7
                      C7B3B3B3969696BABABAF2F2F2F2F2F2F0F0F0E7E7E7E3E3E3E1E1E1E1E1E1D9
                      D9D9CECECE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3EFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF706D6E939191C4C4C4ADADAD808181A7A7A7C6C4C4D4D3D3D8D7
                      D7D4D4D4D1D1D1D3D3D3CBCBCB0000007875760008E1FF00FF000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF858585A4A4A4CDCDCDBBBBBB959595B7B7B7
                      CFCFCFDBDBDBDEDEDEDCDCDCDBDBDBDCDCDCD7D7D7484848A5A5A5949494FF00
                      FF535353FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868284EFF0F0F0EFEECE
                      C9C7959191919393A0A4A5B7BCBDBABDBDBDC0C0BDBDBDA3A1A3807E7F000003
                      0007E1FF00FF0008E1000161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9696
                      96EDEDEDECECECCFCFCFA2A2A2A2A2A2B1B1B1C4C4C4C6C6C6CACACACACACAB4
                      B4B4969696595959949494FF00FF949494666666FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFE2C0BDFFDACEFFD3C1FEC9B7F6C6B6EFC4B6E7C4BBDEC7
                      C1D4CCC9C2C2C2A5A4A5FF00FF000000FF00FFFF00FFFF00FF0004D6FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFD1D1D1E2E2E2DCDCDCD7D7D7D5D5D5
                      D2D2D2D2D2D2D2D2D2D3D3D3CCCCCCB5B5B5FF00FF575757FF00FFFF00FFFF00
                      FF919191FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD3A09CFFD7C6FF
                      CCBAFFC1AFFFB7A1FFAF95FFA78EFFA488FB9C81DDB5B0FF00FFFF00FF000000
                      0000000000000000000002510004E0FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBBBBBBDBDBDBD5D5D5CFCFCFCBCBCBC5C5C5C4C4C4C3C3C3C1C1C1CDCDCDFF
                      00FFFF00FF3E3E3E4444443E3E3E4242425D5D5D808080FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD4A19CFFDDCCFFCCBAFFC1AFFFBAA4FEB098FEA98FFFA0
                      84F49078FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000C000
                      02E1FF00FFFF00FFFF00FFFF00FFFF00FFBABABADBDBDBD2D2D2CCCCCCC8C8C8
                      C3C3C3C0C0C0BEBEBEB8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF747474818181FF00FFFF00FFFF00FFFF00FFFF00FFDEADA5FFDDCCFF
                      CCBAFFC1AFFFBAA4FEB098FEA98FFFA186E58976FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFC1C1C1D9D9D9D0D0D0CACACAC6C6C6C0C0C0BEBEBEBDBDBDB0B0B0FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD8ABA5FFD9C9FFCCBAFFC1AFFFBAA4FEB098FEA98FFFA1
                      86F69A82FF00FFFF00FFFF00FF000000000000000000000000000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDD7D7D7CFCFCFC9C9C9C4C4C4
                      BFBFBFBDBDBDBDBDBDBCBCBCFF00FFFF00FFFF00FF3D3D3D3E3E3E3E3E3E3E3E
                      3E3E3E3EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFD7C6FF
                      CCBAFFC1AFFFBAA4FEB098FFA98FF69A82F69A82FF00FFFF00FFFF00FF000000
                      FF00FF0008E1FF00FF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBCBCBCD6D6D6CFCFCFC9C9C9C5C5C5C0C0C0BFBFBFB9B9B9BDBDBDFF00FFFF
                      00FFFF00FF474747FF00FF939393FF00FF535353FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFD7A7A1FFE7D9FFD7C6FFCCBAFFC1AFFEBAA4FEB198FFAB90F69A
                      82FF00FFFF00FFFF00FFFF00FF0000030007E1FF00FF0008E1000264FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBEBEBEE0E0E0D7D7D7D0D0D0CACACAC5C5C5
                      C1C1C1C1C1C1BBBBBBFF00FFFF00FFFF00FFFF00FF595959939393FF00FF9393
                      93656565FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFEBDDFFDDCCFF
                      D4C0FFC9B5FFC0A9FFB79EE79684F69A82FF00FFFF00FFFF00FFFF00FF000000
                      FF00FFFF00FFFF00FF0004D6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1
                      C1E4E4E4DBDBDBD4D4D4D0D0D0CBCBCBC7C7C7B5B5B5BEBEBEFF00FFFF00FFFF
                      00FFFF00FF575757FF00FFFF00FFFF00FF909090FF00FFFF00FFFF00FFFF00FF
                      FF00FFC08886D8ABA5D7A49ED7A198D79D93D7978FD79589D38C82F69A82FF00
                      FFFF00FFFF00FFFF00FFFF00FF0000000000000000000000000002510004E0FF
                      00FFFF00FFFF00FFFF00FFAFAFAFC3C3C3BDBDBDB9B9B9B6B6B6B4B4B4B2B2B2
                      AEAEAEBEBEBEFF00FFFF00FFFF00FFFF00FFFF00FF3F3F3F4444443E3E3E4242
                      425D5D5D808080FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF0000C00002E1FF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF747474818181}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 0
                  end
                  object btnImprimirCCe: TBitBtn
                    Left = 2
                    Top = 38
                    Width = 164
                    Height = 36
                    Align = alTop
                    Caption = 'Imprimir '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF817E7FABA9AA8682826F6C6DFF00FFFF00
                      FF7F7D7EB6B6B6C2C1C19A9797807D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797BCBCBC9B9B9B
                      878787FF00FFFF00FF969696C6C6C6CFCFCFADADAD969696FF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF817E7FA4A1A3EB
                      EAEAF0EFEF9591918682822A292A2D2C2D535152817F7FAAA9A9CFCECED7D7D7
                      BAB7B78C898AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF979797B6B6B6EFEFEFF3F3F3A8A8A8A4A4A45E5E5E616161808080A2A2A2BD
                      BDBDD9D9D9E0E0E0C8C8C8A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF807E7F938F90DAD9D9FFFEFEFBFAFAEAE9E9918F8F8784841E1D1F0707
                      080D0D0E1717182E2D2E524F51828080B5B4B4D9D8D8C7C6C67D7879FF00FFFF
                      00FFFF00FFFF00FFFF00FF979797A7A7A7E2E2E2FEFEFEFBFBFBEEEEEEA6A6A6
                      A5A5A55151513030303A3A3A4949496262627F7F7FA2A2A2C4C4C4E1E1E1D3D3
                      D3939393FF00FFFF00FFFF00FFFF00FF828081CCC9C9FBFAFAFAF8F8F6F4F4FA
                      F8F8E0DDDE8C89898C89896665663A393A1E1D1F0F0F0F0A0A0A0C0C0D161618
                      2D2C2D585455787676FF00FFFF00FFFF00FFFF00FFFF00FF999999D6D6D6FBFB
                      FBFAFAFAF7F7F7FAFAFAE6E6E6A1A1A1A9A9A98E8E8E6C6C6C5151513C3C3C34
                      34343939394848486161618383839C9C9CFF00FFFF00FFFF00FF757072B4B0B0
                      F3F0F0F8F6F6F0EFEFF0EFEFDAD9D9A5A4A4807E7F6F6C6D737070827F808F8A
                      8C8886866D6C6C45444526252611111209090A181718706D6EFF00FFFF00FFFF
                      00FF8C8C8CC2C2C2F5F5F5F9F9F9F3F3F3F3F3F3E2E2E2B7B7B7979797878787
                      8B8B8B989898AAAAAAA6A6A69494947575755A5A5A4040403333334949499595
                      95FF00FFFF00FFFF00FF757072E5E5E5EBEBEBE7E5E5CECCCC9C98987E797A90
                      8E8EB7B6B68E8A8A797676726E6F6E6A6C726F6F7E797A8A88878A8888787677
                      4F4E4F373738726F6FFF00FFFF00FFFF00FF8C8C8CEBEBEBF0F0F0ECECECD8D8
                      D8AEAEAE949494A5A5A5C6C6C6A2A2A29090908989898686868A8A8A949494A7
                      A7A7A8A8A89C9C9C7D7D7D6B6B6B979797FF00FFFF00FFFF00FF757072D4D3D3
                      C2C1C1918F8F7A7778918F8FBBBABBC9CBC9D1CFCFD8D7D7BDBBBBA7A4A4918F
                      8F827F80767273706D6E6F6C6D7875758681818C8989787676FF00FFFF00FFFF
                      00FF8C8C8CDDDDDDCFCFCFA6A6A6919191A6A6A6C9C9C9D6D6D6DBDBDBE0E0E0
                      CBCBCBB8B8B8A6A6A69898988D8D8D8888888787878F8F8F9B9B9BA1A1A19090
                      90FF00FFFF00FFFF00FF7570728784867A7878939191B7B7B7C4C6C6C0C0C0BA
                      BABADEDDDDF3F0F0EFEFEFE7E5E5D7D4D4C1C0C0ADABAB9A97978A88887D7979
                      737070706D6E6C6869FF00FFFF00FFFF00FF8C8C8C9D9D9D929292A8A8A8C7C7
                      C7D2D2D2CECECEC9C9C9E5E5E5F5F5F5F3F3F3ECECECDFDFDFCECECEBEBEBEAD
                      ADADA0A0A09393938B8B8B888888848484FF00FFFF00FFFF00FF757072959193
                      BAB7B7C1C1C1BCBCBCBBBBBBB6B6B6CFCFCFF0EFEFA19EA0A395A0B4B0B1CCCB
                      CBD8D8D8D9D9D9CECECEC0C0C0B0AFAFA09E9E959191797677FF00FFFF00FFFF
                      00FF8C8C8CA8A8A8C8C8C8CFCFCFCBCBCBCACACAC6C6C6DADADAF3F3F3B3B3B3
                      B0B0B0C2C2C2D7D7D7E1E1E1E2E2E2D9D9D9CECECEC0C0C0B3B3B3A8A8A89090
                      90FF00FFFF00FFFF00FF757072BBBBBBBDBDBDBBBBBBBBBBBBB7B7B7CBCBCBF0
                      EFEF9A95978187804B9C4F878C86817D7F848282959393A9A7A7BDBCBCC4C4C4
                      C4C4C4C1C1C1828181FF00FFFF00FFFF00FF8C8C8CCACACACCCCCCCACACACACA
                      CAC7C7C7D7D7D7F3F3F3ACACAC9B9B9B8B8B8BA0A0A09797979B9B9BA9A9A9BA
                      BABACBCBCBD1D1D1D1D1D1CFCFCF999999FF00FFFF00FFFF00FFFF00FF989697
                      C2C2C2BDC0C0C0C0C0D4D4D4DAD9D98E8A8A969395E9E9E7B7E7BADDE2DDD7D3
                      D4F69A829C989A8886867D7879827F809693939693958C8889FF00FFFF00FFFF
                      00FFFF00FFACACACD0D0D0CDCDCDCDCDCDDDDDDDE1E1E1A1A1A1AAAAAAEDEDED
                      DADADAE7E7E7DEDEDEC9C9C9AEAEAE9E9E9E939393989898AAAAAAAAAAAAA1A1
                      A1FF00FFFF00FFFF00FFFF00FFFF00FF8A8889A9A7A7BBBABAA3A0A0817F7FAB
                      A9A9F0EFEFF0EFEFF0E9EFE3E0E0DDDADAD9D9D9D8D8D8CECECEC0C0C0000000
                      000000000000000000000000FF00FFFF00FFFF00FFFF00FF9F9F9FB9B9B9C7C7
                      C7B3B3B3969696BABABAF2F2F2F2F2F2F0F0F0E7E7E7E3E3E3E1E1E1E1E1E1D9
                      D9D9CECECE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3EFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF706D6E939191C4C4C4ADADAD808181A7A7A7C6C4C4D4D3D3D8D7
                      D7D4D4D4D1D1D1D3D3D3CBCBCB0000007875760008E1FF00FF000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF858585A4A4A4CDCDCDBBBBBB959595B7B7B7
                      CFCFCFDBDBDBDEDEDEDCDCDCDBDBDBDCDCDCD7D7D7484848A5A5A5949494FF00
                      FF535353FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868284EFF0F0F0EFEECE
                      C9C7959191919393A0A4A5B7BCBDBABDBDBDC0C0BDBDBDA3A1A3807E7F000003
                      0007E1FF00FF0008E1000161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9696
                      96EDEDEDECECECCFCFCFA2A2A2A2A2A2B1B1B1C4C4C4C6C6C6CACACACACACAB4
                      B4B4969696595959949494FF00FF949494666666FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFE2C0BDFFDACEFFD3C1FEC9B7F6C6B6EFC4B6E7C4BBDEC7
                      C1D4CCC9C2C2C2A5A4A5FF00FF000000FF00FFFF00FFFF00FF0004D6FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFD1D1D1E2E2E2DCDCDCD7D7D7D5D5D5
                      D2D2D2D2D2D2D2D2D2D3D3D3CCCCCCB5B5B5FF00FF575757FF00FFFF00FFFF00
                      FF919191FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD3A09CFFD7C6FF
                      CCBAFFC1AFFFB7A1FFAF95FFA78EFFA488FB9C81DDB5B0FF00FFFF00FF000000
                      0000000000000000000002510004E0FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBBBBBBDBDBDBD5D5D5CFCFCFCBCBCBC5C5C5C4C4C4C3C3C3C1C1C1CDCDCDFF
                      00FFFF00FF3E3E3E4444443E3E3E4242425D5D5D808080FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD4A19CFFDDCCFFCCBAFFC1AFFFBAA4FEB098FEA98FFFA0
                      84F49078FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000C000
                      02E1FF00FFFF00FFFF00FFFF00FFFF00FFBABABADBDBDBD2D2D2CCCCCCC8C8C8
                      C3C3C3C0C0C0BEBEBEB8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF747474818181FF00FFFF00FFFF00FFFF00FFFF00FFDEADA5FFDDCCFF
                      CCBAFFC1AFFFBAA4FEB098FEA98FFFA186E58976FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFC1C1C1D9D9D9D0D0D0CACACAC6C6C6C0C0C0BEBEBEBDBDBDB0B0B0FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD8ABA5FFD9C9FFCCBAFFC1AFFFBAA4FEB098FEA98FFFA1
                      86F69A82FF00FFFF00FFFF00FF000000000000000000000000000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDD7D7D7CFCFCFC9C9C9C4C4C4
                      BFBFBFBDBDBDBDBDBDBCBCBCFF00FFFF00FFFF00FF3D3D3D3E3E3E3E3E3E3E3E
                      3E3E3E3EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFD7C6FF
                      CCBAFFC1AFFFBAA4FEB098FFA98FF69A82F69A82FF00FFFF00FFFF00FF000000
                      FF00FF0008E1FF00FF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBCBCBCD6D6D6CFCFCFC9C9C9C5C5C5C0C0C0BFBFBFB9B9B9BDBDBDFF00FFFF
                      00FFFF00FF474747FF00FF939393FF00FF535353FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFD7A7A1FFE7D9FFD7C6FFCCBAFFC1AFFEBAA4FEB198FFAB90F69A
                      82FF00FFFF00FFFF00FFFF00FF0000030007E1FF00FF0008E1000264FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBEBEBEE0E0E0D7D7D7D0D0D0CACACAC5C5C5
                      C1C1C1C1C1C1BBBBBBFF00FFFF00FFFF00FFFF00FF595959939393FF00FF9393
                      93656565FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFEBDDFFDDCCFF
                      D4C0FFC9B5FFC0A9FFB79EE79684F69A82FF00FFFF00FFFF00FFFF00FF000000
                      FF00FFFF00FFFF00FF0004D6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1
                      C1E4E4E4DBDBDBD4D4D4D0D0D0CBCBCBC7C7C7B5B5B5BEBEBEFF00FFFF00FFFF
                      00FFFF00FF575757FF00FFFF00FFFF00FF909090FF00FFFF00FFFF00FFFF00FF
                      FF00FFC08886D8ABA5D7A49ED7A198D79D93D7978FD79589D38C82F69A82FF00
                      FFFF00FFFF00FFFF00FFFF00FF0000000000000000000000000002510004E0FF
                      00FFFF00FFFF00FFFF00FFAFAFAFC3C3C3BDBDBDB9B9B9B6B6B6B4B4B4B2B2B2
                      AEAEAEBEBEBEFF00FFFF00FFFF00FFFF00FFFF00FF3F3F3F4444443E3E3E4242
                      425D5D5D808080FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF0000C00002E1FF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF747474818181}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 1
                  end
                end
                object edtCaminhoXmlCCe: TcxTextEdit
                  Left = 9
                  Top = 212
                  AutoSize = False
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
                  StyleDisabled.TextStyle = [fsBold]
                  TabOrder = 5
                  Height = 21
                  Width = 523
                end
              end
            end
            object tsXML: TTabSheet
              Caption = 'XML'
              ImageIndex = 4
              object wbXML: TWebBrowser
                Left = 0
                Top = 0
                Width = 839
                Height = 268
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Align = alClient
                TabOrder = 0
                ExplicitWidth = 909
                ExplicitHeight = 339
                ControlData = {
                  4C000000B7560000B31B00000000000000000000000000000000000000000000
                  000000004C000000000000000000000001000000E0D057007335CF11AE690800
                  2B2E126208000000000000004C0000000114020000000000C000000000000046
                  8000000000000000000000000000000000000000000000000000000000000000
                  00000000000000000100000000000000000000000000000000000000}
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 8
    Top = 616
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 640
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 632
    PixelsPerInch = 96
  end
end
