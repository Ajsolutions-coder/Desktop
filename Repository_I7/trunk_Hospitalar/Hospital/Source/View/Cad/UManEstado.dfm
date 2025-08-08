inherited frmManEstado: TfrmManEstado
  Caption = 'Manuten'#231#227'o de Estado'
  ClientHeight = 238
  ClientWidth = 525
  ExplicitWidth = 531
  ExplicitHeight = 267
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 192
    Width = 525
    ExplicitTop = 143
    ExplicitWidth = 518
    inherited btnFechar: TBitBtn
      Left = 393
      ExplicitLeft = 386
    end
    inherited btnConfirmar: TBitBtn
      Left = 392
      ExplicitLeft = 385
    end
    inherited btnCancelar: TBitBtn
      Left = 267
      ExplicitLeft = 260
    end
  end
  inherited pnlDados: TPanel
    Width = 525
    Height = 192
    ExplicitWidth = 518
    ExplicitHeight = 143
    inherited pgcManutencao: TPageControl
      Width = 521
      Height = 188
      ExplicitWidth = 514
      ExplicitHeight = 139
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 506
        ExplicitHeight = 111
        inherited pnlDadosPrincipais: TPanel
          Width = 513
          Height = 160
          ExplicitWidth = 506
          ExplicitHeight = 111
          object lbl1: TLabel
            Left = 10
            Top = 18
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
            Left = 59
            Top = 18
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtEST_NOME
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 10
            Top = 61
            Width = 33
            Height = 13
            Caption = 'Regi'#227'o'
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
            Left = 10
            Top = 105
            Width = 19
            Height = 13
            Caption = 'Pa'#237's'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl5: TLabel
            Left = 421
            Top = 18
            Width = 22
            Height = 13
            Caption = 'Sigla'
            FocusControl = dbedtEST_NOME
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl64: TLabel
            Left = 255
            Top = 61
            Width = 49
            Height = 13
            Caption = 'Al'#237'q. ICMS'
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
            Left = 338
            Top = 61
            Width = 74
            Height = 13
            Caption = 'Al'#237'q. Cons.Final'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl7: TLabel
            Left = 421
            Top = 61
            Width = 41
            Height = 13
            Hint = 'Fundo de Combate a Pobreza'
            Caption = 'FCP (%)'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtEST_ID: TcxDBTextEdit
            Left = 10
            Top = 34
            DataBinding.DataField = 'EST_ID'
            DataBinding.DataSource = DMEstado.dsTB_ESTADO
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
            Width = 43
          end
          object dbedtEST_NOME: TcxDBTextEdit
            Left = 59
            Top = 34
            DataBinding.DataField = 'EST_NOME'
            DataBinding.DataSource = DMEstado.dsTB_ESTADO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 356
          end
          object dbedtEST_SIGLA: TcxDBTextEdit
            Left = 421
            Top = 34
            DataBinding.DataField = 'EST_SIGLA'
            DataBinding.DataSource = DMEstado.dsTB_ESTADO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            Width = 77
          end
          object dbcbbEST_REGIAO: TJvDBComboBox
            Left = 10
            Top = 77
            Width = 239
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'EST_REGIAO'
            DataSource = DMEstado.dsTB_ESTADO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'CENTRO-OESTE'
              'NORDESTE'
              'NORTE'
              'SUDESTE'
              'SUL'
              'EXTERIOR')
            ParentFont = False
            TabOrder = 3
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'CENTRO-OESTE'
              'NORDESTE'
              'NORTE'
              'SUDESTE'
              'SUL'
              'EXTERIOR')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbEST_PAIS: TcxDBLookupComboBox
            Left = 10
            Top = 121
            DataBinding.DataField = 'EST_PAIS'
            DataBinding.DataSource = DMEstado.dsTB_ESTADO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'PAI_ID'
            Properties.ListColumns = <
              item
                FieldName = 'PAI_NOME'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = DMEstado.dsLISTA_PAIS
            TabOrder = 7
            Width = 488
          end
          object dbedtEST_ICMS_ALIQ: TJvDBCalcEdit
            Left = 255
            Top = 77
            Width = 77
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            DisabledTextColor = clDefault
            DisabledColor = clCream
            DecimalPlacesAlwaysShown = True
            DataField = 'EST_ICMS_ALIQ'
            DataSource = DMEstado.dsTB_ESTADO
          end
          object dbedtEST_ICMS_ALIQ_CONS_FINAL: TJvDBCalcEdit
            Left = 338
            Top = 77
            Width = 77
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            DisabledTextColor = clDefault
            DisabledColor = clCream
            DecimalPlacesAlwaysShown = True
            DataField = 'EST_ICMS_ALIQ_CONS_FINAL'
            DataSource = DMEstado.dsTB_ESTADO
          end
          object dbedtEST_FCP_ALIQ: TJvDBCalcEdit
            Left = 421
            Top = 77
            Width = 77
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            DisabledTextColor = clDefault
            DisabledColor = clCream
            DecimalPlacesAlwaysShown = True
            DataField = 'EST_FCP_ALIQ'
            DataSource = DMEstado.dsTB_ESTADO
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 240
    Top = 452
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 168
    Top = 444
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 88
    Top = 444
    PixelsPerInch = 96
  end
end
