inherited FrmManProdutoTributos: TFrmManProdutoTributos
  Caption = 'Manuten'#231#227'o de Produtos - Tributos '
  ClientHeight = 254
  ClientWidth = 654
  ExplicitWidth = 660
  ExplicitHeight = 283
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 208
    Width = 654
    ExplicitTop = 208
    ExplicitWidth = 654
    inherited btnFechar: TBitBtn
      Left = 522
      ExplicitLeft = 522
    end
    inherited btnCancelar: TBitBtn
      Left = 393
      ExplicitLeft = 393
    end
    inherited btnConfirmar: TBitBtn
      Left = 521
      ExplicitLeft = 521
    end
  end
  inherited pnlDados: TPanel
    Width = 654
    Height = 208
    ExplicitWidth = 654
    ExplicitHeight = 208
    inherited pgcManutencao: TPageControl
      Width = 650
      Height = 204
      ExplicitWidth = 650
      ExplicitHeight = 204
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 642
        ExplicitHeight = 176
        inherited pnlDadosPrincipais: TPanel
          Width = 642
          Height = 176
          ExplicitWidth = 642
          ExplicitHeight = 176
          object lbl11: TLabel
            Left = 274
            Top = 10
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
          object lbl1: TLabel
            Left = 10
            Top = 9
            Width = 33
            Height = 13
            Caption = 'Estado'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl2: TLabel
            Left = 230
            Top = 9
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
          object dbcbbPTUF_ICMS_CST: TJvDBComboBox
            Left = 274
            Top = 25
            Width = 355
            Height = 22
            Style = csOwnerDrawVariable
            DataField = 'PTUF_ICMS_CST'
            DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '2'
            Font.Style = []
            Items.Strings = (
              '00 - TRIBUTADA INTEGRALMENTE '
              '10 - TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST TRIBUT'#193'RIA '
              '20 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO '
              '30 - ISENTA OU N'#195'O TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST '
              '40 - ISENTA '
              '41 - N'#195'O TRIBUTADA '
              '50 - SUSPENS'#195'O '
              '51 - DIFERIMENTO '
              '60 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA '
              '70 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO E COBRAN'#199'A DO ICMS POR ST '
              '90 - OUTRAS  ')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '00'
              '10'
              '20'
              '30'
              '40'
              '41'
              '50'
              '51'
              '60'
              '70'
              '90')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbPTUF_ESTADO: TcxDBLookupComboBox
            Left = 10
            Top = 25
            DataBinding.DataField = 'PTUF_ESTADO'
            DataBinding.DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'EST_ID'
            Properties.ListColumns = <
              item
                FieldName = 'EST_NOME'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = DMCidade.dsLISTA_ESTADO
            TabOrder = 0
            Width = 214
          end
          object pnl1: TPanel
            Left = 2
            Top = 50
            Width = 638
            Height = 124
            Align = alBottom
            BevelOuter = bvNone
            Caption = 'pnl1'
            ShowCaption = False
            TabOrder = 3
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 263
              Top = 3
              Width = 372
              Height = 118
              Align = alClient
              Caption = '| ICMS ST |'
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
              object lbl3: TLabel
                Left = 10
                Top = 62
                Width = 86
                Height = 13
                Caption = 'Al'#237'q. ICMS ST (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 250
                Top = 63
                Width = 108
                Height = 13
                Caption = 'Red. BC. ICMS ST (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl6: TLabel
                Left = 10
                Top = 20
                Width = 117
                Height = 13
                Caption = 'Modalidade BC. ICMS ST'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl7: TLabel
                Left = 130
                Top = 63
                Width = 86
                Height = 13
                Caption = 'MVA ICMS ST (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbedtPTUF_ICMS_ST_ALIQ: TJvDBCalcEdit
                Left = 10
                Top = 78
                Width = 114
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
                DataField = 'PTUF_ICMS_ST_ALIQ'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
              end
              object dbedtPTUF_ICMS_ST_RED_BC: TJvDBCalcEdit
                Left = 250
                Top = 78
                Width = 114
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
                DecimalPlacesAlwaysShown = True
                DataField = 'PTUF_ICMS_ST_RED_BC'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
              end
              object dbcbbPTUF_ICMS_ST_MOD_BC: TJvDBComboBox
                Left = 10
                Top = 36
                Width = 354
                Height = 22
                Style = csOwnerDrawVariable
                DataField = 'PTUF_ICMS_ST_MOD_BC'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                Items.Strings = (
                  '0 '#8211' PRE'#199'O TABELADO OU M'#193'XIMO SUGERIDO'
                  '1 - LISTA NEGATIVA (VALOR)'
                  '2 - LISTA POSITIVA (VALOR)'
                  '3 - LISTA NEUTRA (VALOR)'
                  '4 - MARGEM VALOR AGREGADO (%)'
                  '5 - PAUTA (VALOR)')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '0'
                  '1'
                  '2'
                  '3'
                  '4'
                  '5')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtPTUF_ICMS_ST_MVA: TJvDBCalcEdit
                Left = 130
                Top = 78
                Width = 114
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                DataField = 'PTUF_ICMS_ST_MVA'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
              end
            end
            object grpICMS: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 254
              Height = 118
              Align = alLeft
              Caption = '| ICMS |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 1
              object lbl12: TLabel
                Left = 10
                Top = 62
                Width = 89
                Height = 13
                Caption = 'Al'#237'quota ICMS (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl18: TLabel
                Left = 130
                Top = 64
                Width = 93
                Height = 13
                Caption = 'Red. BC. ICMS (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 10
                Top = 20
                Width = 102
                Height = 13
                Caption = 'Modalidade BC. ICMS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPTUF_ICMS_ALIQ: TJvDBCalcEdit
                Left = 10
                Top = 78
                Width = 114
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
                DataField = 'PTUF_ICMS_ALIQ'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
              end
              object dbedtPTUF_ICMS_RED_BC: TJvDBCalcEdit
                Left = 130
                Top = 78
                Width = 114
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                DataField = 'PTUF_ICMS_RED_BC'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
              end
              object dbcbbPTUF_ICMS_MOD_BC: TJvDBComboBox
                Left = 10
                Top = 36
                Width = 234
                Height = 22
                Style = csOwnerDrawVariable
                DataField = 'PTUF_ICMS_MOD_BC'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO_UF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                Items.Strings = (
                  ' 0 - MARGEM VALOR AGREGADO (%)'
                  ' 1 - PAUTA (VALOR)'
                  ' 2 - PRE'#199'O TABELADO M'#193'X. (VALOR)'
                  ' 3 - VALOR DA OPERA'#199#195'O')
                ParentFont = False
                TabOrder = 0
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
            end
          end
          object edtUF: TcxTextEdit
            Left = 230
            Top = 25
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clRed
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 1
            Width = 38
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
