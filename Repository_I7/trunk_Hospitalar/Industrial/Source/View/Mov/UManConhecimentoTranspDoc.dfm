inherited FrmManConhecimentoTranspDoc: TFrmManConhecimentoTranspDoc
  Caption = 'Manuten'#231#227'o de Documentos de Conhecimento de Transporte'
  ClientHeight = 398
  ClientWidth = 670
  ExplicitWidth = 676
  ExplicitHeight = 427
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 352
    Width = 670
    ExplicitTop = 352
    ExplicitWidth = 670
    inherited btnFechar: TBitBtn
      Left = 538
      ExplicitLeft = 538
    end
    inherited btnCancelar: TBitBtn
      Left = 409
      ExplicitLeft = 409
    end
    inherited btnConfirmar: TBitBtn
      Left = 537
      ExplicitLeft = 537
    end
  end
  inherited pnlDados: TPanel
    Width = 670
    Height = 352
    ExplicitWidth = 670
    ExplicitHeight = 352
    inherited pgcManutencao: TPageControl
      Width = 666
      Height = 348
      ExplicitWidth = 666
      ExplicitHeight = 348
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 658
        ExplicitHeight = 320
        inherited pnlDadosPrincipais: TPanel
          Width = 658
          Height = 320
          ExplicitWidth = 658
          ExplicitHeight = 320
          object lbl1: TLabel
            Left = 10
            Top = 10
            Width = 49
            Height = 13
            Caption = 'Sequ'#234'ncia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl49: TLabel
            Left = 11
            Top = 52
            Width = 52
            Height = 13
            Caption = 'Nota Fiscal'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl9: TLabel
            Left = 79
            Top = 10
            Width = 20
            Height = 13
            Caption = 'Tipo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 295
            Top = 52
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
          object lbl5: TLabel
            Left = 415
            Top = 52
            Width = 23
            Height = 13
            Caption = 'Peso'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 529
            Top = 52
            Width = 24
            Height = 13
            Caption = 'Valor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label14: TLabel
            Left = 251
            Top = 52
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
          object lbl16: TLabel
            Left = 119
            Top = 52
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
          object dbedtCTD_SEQUENCIA: TcxDBTextEdit
            Left = 10
            Top = 26
            DataBinding.DataField = 'CTD_SEQUENCIA'
            DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clBackground
            TabOrder = 0
            Width = 63
          end
          object dbedtCTD_NOTA_FISCAL: TJvDBComboEdit
            Left = 10
            Top = 68
            Width = 103
            Height = 21
            DataField = 'CTD_NOTA_FISCAL'
            DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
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
            TabOrder = 1
          end
          object dbcbbCTD_TIPO: TJvDBComboBox
            Left = 79
            Top = 26
            Width = 202
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'CTD_TIPO'
            DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'NFe - Nota Fiscal Eletr'#244'nica'
              'NF - Nota Fiscal '
              'Outros Documentos'
              '')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'NFE'
              'NF'
              'OUT')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtCTD_NUMERO: TcxDBTextEdit
            Left = 295
            Top = 68
            DataBinding.DataField = 'CTD_NUMERO'
            DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clDefault
            TabOrder = 3
            Width = 114
          end
          object dbedtCTD_PESO: TJvDBCalcEdit
            Left = 415
            Top = 68
            Width = 108
            Height = 21
            DecimalPlaceRound = True
            DecimalPlaces = 3
            DisplayFormat = ',0.000'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            DecimalPlacesAlwaysShown = True
            DataField = 'CTD_PESO'
            DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
          end
          object dbedtCTD_VALOR_TOTAL: TJvDBCalcEdit
            Left = 529
            Top = 68
            Width = 108
            Height = 21
            DecimalPlaceRound = True
            DecimalPlaces = 3
            DisplayFormat = ',0.000'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            DecimalPlacesAlwaysShown = True
            DataField = 'CTD_VALOR_TOTAL'
            DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
          end
          object cxPageControl1: TcxPageControl
            Left = 2
            Top = 102
            Width = 654
            Height = 216
            Align = alBottom
            TabOrder = 6
            Properties.ActivePage = tsOutrosDocs
            Properties.CustomButtons.Buttons = <>
            ClientRectBottom = 212
            ClientRectLeft = 4
            ClientRectRight = 650
            ClientRectTop = 24
            object tsNFe: TcxTabSheet
              Caption = 'NF-e'
              ImageIndex = 0
              object pnlNFE: TPanel
                Left = 0
                Top = 0
                Width = 646
                Height = 188
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlNFE'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object lbl4: TLabel
                  Left = 5
                  Top = 10
                  Width = 68
                  Height = 13
                  Caption = 'Chave Acesso'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label3: TLabel
                  Left = 313
                  Top = 10
                  Width = 67
                  Height = 13
                  Caption = 'PIN - Suframa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtCTD_CHAVE_ACESSO: TcxDBTextEdit
                  Left = 5
                  Top = 26
                  DataBinding.DataField = 'CTD_CHAVE_ACESSO'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clDefault
                  TabOrder = 0
                  Width = 302
                end
                object dbedtCTD_PIN: TcxDBTextEdit
                  Left = 313
                  Top = 26
                  DataBinding.DataField = 'CTD_PIN'
                  DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clDefault
                  TabOrder = 1
                  Width = 112
                end
              end
            end
            object tsNF: TcxTabSheet
              Caption = 'NF'
              ImageIndex = 1
              object pnlNF: TPanel
                Left = 0
                Top = 0
                Width = 646
                Height = 188
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlNFE'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
              end
            end
            object tsOutrosDocs: TcxTabSheet
              Caption = 'Outros Documentos'
              ImageIndex = 2
              object pnlOutDocs: TPanel
                Left = 0
                Top = 0
                Width = 646
                Height = 188
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlNFE'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
              end
            end
          end
          object dbedtCTD_SERIE: TcxDBTextEdit
            Left = 252
            Top = 68
            DataBinding.DataField = 'CTD_SERIE'
            DataBinding.DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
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
            Width = 37
          end
          object dbcbbCTD_MODELO: TJvDBComboBox
            Left = 118
            Top = 68
            Width = 127
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'CTD_MODELO'
            DataSource = DMConhecimentoTransp.dsTB_CONHECIMENTO_TRANSP_DOCS
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '55 - ELETR'#212'NICA'
              '01 - NORMAL'
              '57 - CON. TRANSPORTE'
              '06 - ENERGIA EL'#201'TRICA'
              '29 - '#193'GUA')
            ParentFont = False
            TabOrder = 8
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '55'
              '01'
              '57'
              '06'
              '29')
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
    Left = 32
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 104
    Top = 400
    PixelsPerInch = 96
  end
end
