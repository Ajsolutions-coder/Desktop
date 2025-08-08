object frmContratoCompraVenda: TfrmContratoCompraVenda
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Impress'#227'o de Contrato de Promessa de Compra e Venda'
  ClientHeight = 641
  ClientWidth = 734
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 104
    Top = 8
    Width = 511
    Height = 19
    Caption = 'CONTRATO PARTICULAR DE PROMESSA DE COMPRA E VENDA'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object grpCliente: TGroupBox
    Left = 8
    Top = 111
    Width = 718
    Height = 154
    Caption = ' | Dados do Cliente | '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object Label5: TLabel
      Left = 16
      Top = 15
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
    object Label8: TLabel
      Left = 16
      Top = 61
      Width = 45
      Height = 13
      Caption = 'Endere'#231'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 449
      Top = 15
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
    object Label7: TLabel
      Left = 576
      Top = 15
      Width = 34
      Height = 13
      Caption = 'IE / RG'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 449
      Top = 61
      Width = 65
      Height = 13
      Caption = 'Complemento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 16
      Top = 107
      Width = 28
      Height = 13
      Caption = 'Bairro'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 265
      Top = 107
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
    object Label12: TLabel
      Left = 505
      Top = 107
      Width = 19
      Height = 13
      Caption = 'CEP'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 633
      Top = 107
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
    object dbedtCliente: TDBEdit
      Left = 16
      Top = 34
      Width = 427
      Height = 21
      DataField = 'CLI_RSOCIAL_NOME'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbedtEndedreco: TDBEdit
      Left = 16
      Top = 80
      Width = 427
      Height = 21
      DataField = 'CLI_ENDERECO'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object dbedtCNPJ: TDBEdit
      Left = 449
      Top = 34
      Width = 121
      Height = 21
      DataField = 'CLI_CNPJ_CPF'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object dbedtRG: TDBEdit
      Left = 576
      Top = 34
      Width = 121
      Height = 21
      DataField = 'CLI_IE_RG'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object dbedtComplemento: TDBEdit
      Left = 449
      Top = 80
      Width = 248
      Height = 21
      DataField = 'CLI_COMPLEMENTO'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object dbedtBairro: TDBEdit
      Left = 16
      Top = 126
      Width = 243
      Height = 21
      DataField = 'CLI_BAIRRO'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object dbedtCidade: TDBEdit
      Left = 265
      Top = 126
      Width = 234
      Height = 21
      DataField = 'CID_NOME'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object dbedtCEP: TDBEdit
      Left = 505
      Top = 126
      Width = 122
      Height = 21
      DataField = 'CLI_CEP'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object dbedtUF: TDBEdit
      Left = 633
      Top = 126
      Width = 64
      Height = 21
      DataField = 'EST_SIGLA'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
  end
  object grpNF: TGroupBox
    Left = 8
    Top = 33
    Width = 718
    Height = 72
    Caption = ' | Dados da Nota Fiscal | '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object Label3: TLabel
      Left = 449
      Top = 22
      Width = 67
      Height = 13
      Caption = 'Data de Sa'#237'da'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 322
      Top = 22
      Width = 79
      Height = 13
      Caption = 'Data de Emiss'#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 223
      Top = 22
      Width = 65
      Height = 13
      Caption = 'Total da Nota'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 16
      Top = 22
      Width = 107
      Height = 13
      Caption = 'N'#250'mero da Nota Fiscal'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lbl1: TLabel
      Left = 576
      Top = 22
      Width = 74
      Height = 13
      Caption = 'Meses Garantia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object dbedtDataSaida: TDBEdit
      Left = 449
      Top = 41
      Width = 121
      Height = 21
      DataField = 'NF_DATA_SAIDA'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object dbedtDataEmissao: TDBEdit
      Left = 322
      Top = 41
      Width = 121
      Height = 21
      DataField = 'NF_DT_EMISSAO'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object dbedtTotalNota: TDBEdit
      Left = 223
      Top = 41
      Width = 93
      Height = 21
      DataField = 'NF_VALOR_TOTAL'
      DataSource = DMContrato.dtsNOTA_FISCAL
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object edtNumNfe: TEdit
      Left = 16
      Top = 41
      Width = 121
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object btnOK: TBitBtn
      Left = 143
      Top = 39
      Width = 74
      Height = 25
      Caption = 'OK'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        76060000424D7606000000000000360400002800000018000000180000000100
        0800000000004002000000000000000000000001000000010000FF00FF000066
        000008790F000B7E1300118D1D00148D21001A902A001D952E001F99310012AA
        210014AB230014AB240015AC260018AE2A001CB22F001EB432001FB5340021A3
        350020AA350024A53A0027A73E0022AC380024AD3A0026AE3D0026BA3E0028B0
        40002FB34A0031B04D0036BC55003ABF5B002EC04A002FC14C0037C857003FCE
        630040CF640047CF6D0048D56F004FDA790050DB7B0055E0820059E289005BE4
        8A00000000000000000000000000000000000000000000000000000000000000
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
        0000010000000000000000000000000000000000000000000001110100000000
        0000000000000000000000000000000001130919010000000000000000000000
        000000000000000113100D091701000000000000000000000000000000000108
        1F18100D0917010000000000000000000000000000010721201F130119091701
        00000000000000000000000001072524221A0100011009170100000000000000
        00000000012827261C01000000010509170100000000000000000000011B281D
        0100000000000001091701000000000000000000000123010000000000000000
        010D090100000000000000000000010000000000000000000001030901000000
        0000000000000000000000000000000000000001040100000000000000000000
        0000000000000000000000000102010000000000000000000000000000000000
        0000000000000101000000000000000000000000000000000000000000000000
        0100000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      ParentFont = False
      TabOrder = 1
      OnClick = btnOKClick
    end
    object edtMesesGarantia: TJvCalcEdit
      Left = 576
      Top = 41
      Width = 121
      Height = 21
      DecimalPlaceRound = True
      DecimalPlaces = 0
      DisplayFormat = ',0'
      TabOrder = 5
      DecimalPlacesAlwaysShown = False
    end
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 271
    Width = 718
    Height = 98
    Caption = ' | Dados do Produto Vendido | '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object dbgrdProduto: TDBGrid
      Left = 16
      Top = 19
      Width = 681
      Height = 73
      DataSource = DMContrato.dtsITEM_NF
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'PRD_DESCRICAO'
          Title.Caption = 'Produto'
          Width = 331
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NFIV_CHASSI'
          Title.Caption = 'Chassi'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NFIV_COR_DESCRICAO'
          Title.Caption = 'Cor'
          Width = 88
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NFIV_NUMERO_MOTOR'
          Title.Caption = 'N'#186' do Motor'
          Width = 64
          Visible = True
        end>
    end
  end
  object btnImprimir: TBitBtn
    Left = 104
    Top = 604
    Width = 235
    Height = 33
    Caption = 'Imprimir Contrato'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = [fsBold]
    Glyph.Data = {
      F6060000424DF606000000000000360000002800000018000000180000000100
      180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF86848486
      8484868484FF00FFFF00FFFF00FFFF00FF868484868484FF00FFFF00FFFF00FF
      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
      FF868484C1BFBFABA8A9A4A1A2868484868484999697868484E5E4E4DBDADA86
      8484868484868484FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
      FF00FFFF00FF868484DFDEDED3D1D1B5B3B3B5B3B3B5B3B39B999A777676CBCB
      CBD9D9D9DADADADCDCDCDDDDDDD6D5D5868484868484868484FF00FFFF00FFFF
      00FFFF00FFFF00FFFF00FF868484E1E0E0E7E6E6CECDCDB5B3B3B5B3B3B5B3B3
      7C7B7B000000000000282828787878BBBBBBD6D6D6D6D6D6D6D6D6D6D6D6CFCE
      CE868484868484868484FF00FFFF00FF868484DDDDDDDEDDDDDADADAA3A1A199
      9797999797999797868484262626131313000000000000000000282828787878
      BBBBBBD6D6D6D6D6D6C7C6C6C7C6C6868484FF00FF868484D6D6D6D6D6D6D3D3
      D3A4A3A3C8C5C5C6C4C4B5B3B3B5B3B3B3B1B1AEACACA9A6A79A98986D6B6B43
      42421313130000000000002828287E7E7E999697868484FF00FFFF00FF868484
      D6D6D6D2D2D2A4A3A3E0DEDEF9F8F8F8F7F7F5F4F4E7E6E6D6D4D4C6C5C5B8B6
      B6B5B3B3B5B3B3B2AFB0A9A6A7827F803938390A09092D2D2DAEACAC868484FF
      00FFFF00FF868484D2D2D2A4A3A3EDECECF9F8F8F9F8F8F8F7F7F5F4F4F2F1F1
      EFEFEFEDECECEAE9E9DEDDDDD0CFCFC0BFBFB5B3B3B5B3B3AEACAC9A98988684
      84B3B1B1868484FF00FFFF00FF868484A4A3A3F3F2F2F9F8F8F9F8F8F9F8F8F8
      F7F7DFDDDE9D9496AAA2A4CFCDCDE5E4E4E7E7E7E4E4E4E1E1E1DCDCDCD0CFCF
      C3C1C1B5B3B3B0AEAE868484868484FF00FFFF00FF868484D9D7D8F9F8F8F9F8
      F8F9F8F8F9F8F8DAD7D8C0BEBFBFBDBDB2ADAD9B92948E8385A09899BDB8B9D4
      D3D3DFDFDFDCDCDCD9D9D9D5D4D4CAC9C9B9B7B7868484FF00FFFF00FFFF00FF
      868484868484D9D7D8F1F0F0C0B7B885787A8F84869B9193B0ABACBEBCBCC3C1
      C1BDBABBADA7A89990919C9395A9A3A4CDCDCDD7D7D7D6D6D6CECECE868484FF
      00FFFF00FFFF00FFFF00FFFF00FF868484868484CC9A99C0A18C95796C806F71
      7F6F7287797C87797CA09899B4AFB0C0BEBFC3C1C1B7B3B4D6D5D6D7D7D7C7C6
      C6868484FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCC9A99FF
      DEBDFFDBB5FFD7ADDFB894B5917794807A7B6B6E807174897C7FA49D9ED9D8D8
      DADADAB8B7B7868484FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
      FFFF00FFCC9A99FFE2C3FFDEBBFFDAB4FFD6ACFFD3A4FFCF9DFFCD99FFCE9CCC
      9A99868484868484868484868484FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
      FF00FFFF00FFFF00FFFF00FFCC9A99FFE5C9FFE1C2FFDDBAFFD9B2FFD6ABFFD2
      A3FFCE9CFFCE9CCC9A99FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
      00FFFF00FFFF00FFFF00FFFF00FFFF00FFCC9A99FFEBD7FFE8D0FFE4C8FFE0C0
      FFDDB9FFD9B1FFD5AAFFD1A2CC9A99FF00FFFF00FFFF00FFFF00FFFF00FFFF00
      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCC9A99FFEFDEFF
      EBD6FFE7CEFFE3C7FFE0BFFFDCB8FFD8B0FFD4A8CC9A99FF00FFFF00FFFF00FF
      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
      FFCC9A99FFF2E4FFEEDCFFEAD5FFE7CDFFE3C6FFDFBEFFDBB6F9D0ACCC9A99FF
      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
      FF00FFFF00FFCC9A99FFF9F2FFF5EAFFF1E3FFEDDBFFEAD4FFE6CCFFE2C4FFDE
      BDCC9A99FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
      00FFFF00FFFF00FFFF00FFCC9A99FFFBF6FFFBF6FFF8F1FFF4E9FFF0E2FFEDDA
      FFE9D2FFE5CBF5D4BBCC9A99FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCC9A99CC9A99CC9A99CC9A99FF
      F7F0FFF4E8FFF0E0FFECD9FCE4CECC9A99FF00FFFF00FFFF00FFFF00FFFF00FF
      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
      FFFF00FFFF00FFCC9A99CC9A99CC9A99CC9A99CC9A99FF00FFFF00FFFF00FFFF
      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
    ParentFont = False
    TabOrder = 1
    OnClick = btnImprimirClick
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 474
    Width = 718
    Height = 126
    Caption = ' | Dados de Cheques | '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    object DBGrid1: TDBGrid
      Left = 16
      Top = 19
      Width = 681
      Height = 101
      DataSource = DMContrato.dtsCHEQUE
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'CHR_NUMERO_CHEQUE'
          Title.Caption = 'N'#186' Cheque'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHR_BANCO'
          Title.Caption = 'Banco'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHR_NUMERO_AGENCIA'
          Title.Caption = 'Ag'#234'ncia'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHR_NUMERO_CONTA'
          Title.Caption = 'Conta'
          Width = 64
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHR_VALOR_CHEQUE'
          Title.Caption = 'Valor'
          Width = 94
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHR_DT_EMISSAO'
          Title.Caption = 'Emiss'#227'o'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CHR_DT_VENCIMENTO'
          Title.Caption = 'Vencimento'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'EMT_RSOCIAL_NOME'
          Title.Caption = 'Emitente'
          Width = 288
          Visible = True
        end>
    end
  end
  object btnImprimirTermoGarantia: TBitBtn
    Left = 383
    Top = 603
    Width = 235
    Height = 33
    Caption = 'Imprimir Termo de Garantia'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = [fsBold]
    Glyph.Data = {
      56060000424D5606000000000000160400002800000018000000180000000100
      08000000000040020000120B0000120B0000F8000000F800000000000000FFFF
      FF000E0C9A001D1C9E005755B900605EBC006C6BC4006E6DC4006E6DC300221D
      8F006965BB006C69BD007876C5008A87CA009896D1006560B800A5A2D500ACA9
      D900B1AED900BCB9DF006D64B4007B73B900332274007D70B0008578B400AFA4
      CA00725C9B009786B500AA9BC0006A5D6B00D1C4D2004D224E00FF00FF00FEFD
      FE00825F7D00BDA7B800A27E90005E404E00AF8B9700B18B96006F6063006C4D
      5200723D3C0069343100ECE0DF007E494400AA7F7A00A97E7900896C6900DCC2
      BF00946C6700AD837D00AE868100B58A810091787200BB8E8200E6D0CA00A67B
      6D00B48C7F009D685600AF806F00C0938400FEFBFA00FCF9F800B27D6900C08E
      7900BE928100C3968500CE9F8900C99C8700C5998500BC846700F4E4DC00FBF5
      F200FBF9F800D5A68B00D2A38A00D9B09A00DBB7A400DCA88700DEAD8E00DDAC
      8E00DCAB8E00D9A98D00D6A88C00D5A78C00F6EBE400C1896300CD946F00EABF
      A300FDFAF800FCF9F700E9AD8100F4D7BF00FAE1CC00F9CA9E00FBD4B000FCDC
      BF00FBE0C700F8DFC900F9EADC00FDF4EC00FECA9600FCC99900FAC89800F9CE
      A500FAD8B700FFE9D300FFEBD800F9E6D400FEFBF800FBF9F700FFCE9A00FECF
      9D00FFDCB500FFE1C200FEE3C700FFE7CD00FFEFDE00FFF2E400E9BF8D00FFD1
      9B00F4CA9A00FFE0BC00FFE6C900F1B97000EEC48E00FFE6C500F3A63900F3B1
      5500FFF0DA00FFD89C00FFE7C200FFEBCC00FFEBC700FFEFD000FFF1CA00FEF5
      DD00FFF4D300FFFAEB00FFFDF700FEFDFA00FFFCE400FFFCDC00FFFFF2007F85
      840096FFFF008FE5E70087F9FF0084C5CA007D92940075B5BF007CA3A90079AA
      B50076DCF70076D2ED006DD3FB006EA3B800757E820065C1F10067A8CA006A9E
      BA00708C9B005CB1E6003FAFFF0060A9DF005E829E0069849A00339EFD003B97
      EC004998E0005B9DD800398BE5005980AC005277A300387ED700407BC5004578
      BC006F778200496EAA00546C9700FCFDFF00626D84001F53D4003F71FF004174
      FF004374FF004271FE00043AFF001A4DFF002255FF00345FFF003B62ED003C62
      EB006586FF007795FF0085A0FF0091AAFF00A1B5FF00D9E1FE000032FF000A3C
      FF001140FF001034CE001B45F0001C43EA003A62FF00385DE900456CFF005275
      FF00718CFD00BECBFF00C1CEFF00DDE3FC00002AFF0046539500CDD5FC000025
      FF000027FF000029FF000022E7002642D5000020FF001F37D200001AFF000F23
      BE001324BC00A7AFEC000213C4001522B5001827BC0056597C00EAEBF7001923
      B400060DA8000B119700DDDEF30000009A004040B3004949B5006B6CC6008687
      D000A1A1D900B7B8E40066667D00C5C5E900D4D4EF00FAFAFD00203434343434
      343434343434343434343434342202EAE420202F5D616A606069695F71676868
      686868702602E2C1DDE4202E637C737B7272693B586683717070797A03E1C1BA
      BEE4202E5E7574737B603925B630475C70838327E5CFBBBEBCE4202E6D6B7574
      7F3CA6A7A09C9D9132241AE9CFBABEBCDC20202E6D34343434399798A294929B
      EBEDE1C0B9CDE4E42020202E64766C6B8A4298959E9292ABEDE6C1BACC091F20
      2020202E5677766C824DA7A1299695A5E2C0B8BDCBAAB42B2020203356657776
      825D29B69FA0B22816DFBDDCB7A4A8A8E72020356534343434342DB6A09A9493
      98D70309AFA8A8A8E7202035498C908B8E89634E3A3691999B9CA3ADE7E7B1B1
      252020374A0110040F19488E8F7C5946321DAEA9A8ACB3B32B20203D8DF1EFF2
      F20D0A151C38878A84594132F4B3B0252020204413EED5C3C2C6D8F50E0B141B
      318684725F402A20202020550D0CC6E0D9D6C9D0C5D5EC11EE1734347B572020
      2020205412EFC7BFC8D9DBDBDACAD1C6E80423847B5720202020204C3FF008EC
      D4C4CEBCDBDBDADEC3F318887F5720202020204B6EB5F2040510ECC7C6BFC8DA
      D213188562572020202020535B0101F7F5F1060C11F6D3E35757575757572020
      202020523F0101010101B5F6F20C0717577E7D8180202020202020505A010101
      010101010121E81E577E7D8120202020202020505A0101010101010101010156
      577E7D202020202020202050493E5A5A3F5B5B5B6F6F3E2C5778202020202020
      2020204F50505051534B4C444546433757202020202020202020}
    ParentFont = False
    TabOrder = 5
    OnClick = btnImprimirTermoGarantiaClick
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 374
    Width = 718
    Height = 98
    Caption = ' | Recebimentos | '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    object DBGrid2: TDBGrid
      Left = 16
      Top = 20
      Width = 681
      Height = 73
      DataSource = DMContrato.dtsRECEBIMENTO
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'REC_STATUS'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REC_DT_VENCIMENTO'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REC_DOCUMENTO'
          Width = 79
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALOR_DOCUMENTO'
          Width = 97
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALOR_ABERTO'
          Width = 76
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REC_VALOR'
          Title.Caption = 'Valor Recebido'
          Width = 101
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REC_ORIGEM'
          Title.Caption = 'Origem do Recebimento'
          Width = 124
          Visible = True
        end>
    end
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 16
    Top = 336
  end
end
