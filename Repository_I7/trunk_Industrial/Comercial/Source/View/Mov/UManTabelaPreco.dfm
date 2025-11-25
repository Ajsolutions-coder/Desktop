inherited frmManTabelaPreco: TfrmManTabelaPreco
  Caption = 'Manuten'#231#227'o de Tabela de Pre'#231'o'
  ClientHeight = 225
  ClientWidth = 456
  ExplicitWidth = 462
  ExplicitHeight = 254
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 179
    Width = 456
    ExplicitTop = 179
    ExplicitWidth = 456
    inherited btnFechar: TBitBtn
      Left = 324
      ExplicitLeft = 324
    end
    inherited btnConfirmar: TBitBtn
      Left = 324
      ExplicitLeft = 324
    end
    inherited btnCancelar: TBitBtn
      Left = 197
      ExplicitLeft = 197
    end
  end
  inherited pnlDados: TPanel
    Width = 456
    Height = 179
    ExplicitWidth = 456
    ExplicitHeight = 179
    inherited pgcManutencao: TPageControl
      Width = 452
      Height = 175
      ExplicitWidth = 452
      ExplicitHeight = 175
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 444
        ExplicitHeight = 147
        inherited pnlDadosPrincipais: TPanel
          Width = 444
          Height = 147
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 444
          ExplicitHeight = 147
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 428
            Height = 131
            Align = alClient
            Caption = 'Dados Tabela de Pre'#231'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 17
              Top = 31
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
              Left = 69
              Top = 31
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtTBP_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl44: TLabel
              Left = 301
              Top = 73
              Width = 63
              Height = 13
              Caption = 'Porcentagem'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl37: TLabel
              Left = 148
              Top = 73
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
              Left = 17
              Top = 73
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
            object dbedtTBP_ID: TcxDBTextEdit
              Left = 17
              Top = 47
              DataBinding.DataField = 'TBP_ID'
              DataBinding.DataSource = DMTabelaPreco.dsTB_TABELA_PRECO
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
              TabOrder = 0
              Width = 46
            end
            object dbedtTBP_DESCRICAO: TcxDBTextEdit
              Left = 69
              Top = 47
              DataBinding.DataField = 'TBP_DESCRICAO'
              DataBinding.DataSource = DMTabelaPreco.dsTB_TABELA_PRECO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 341
            end
            object dbedtTBP_DESCONTO_ACRESCIMO: TJvDBCalcEdit
              Left = 301
              Top = 89
              Width = 109
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              DecimalPlacesAlwaysShown = True
              DataField = 'TBP_DESCONTO_ACRESCIMO'
              DataSource = DMTabelaPreco.dsTB_TABELA_PRECO
            end
            object dbcbbTBP_TIPO: TJvDBComboBox
              Left = 148
              Top = 89
              Width = 147
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'TBP_TIPO'
              DataSource = DMTabelaPreco.dsTB_TABELA_PRECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ACRESCIMO'
                'DESCONTO')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'D')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbTBP_STATUS: TJvDBComboBox
              Left = 17
              Top = 89
              Width = 125
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'TBP_STATUS'
              DataSource = DMTabelaPreco.dsTB_TABELA_PRECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'I')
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
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 224
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
