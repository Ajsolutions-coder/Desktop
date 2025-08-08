inherited frmManTaxaEntrega: TfrmManTaxaEntrega
  Caption = 'Manuten'#231#227'o Taxa de Entrega'
  ClientHeight = 209
  ClientWidth = 553
  ExplicitWidth = 559
  ExplicitHeight = 238
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 163
    Width = 553
    ExplicitTop = 163
    ExplicitWidth = 553
    inherited btnFechar: TBitBtn
      Left = 420
      ExplicitLeft = 420
    end
    inherited btnCancelar: TBitBtn
      Left = 295
      ExplicitLeft = 295
    end
    inherited btnConfirmar: TBitBtn
      Left = 420
      ExplicitLeft = 420
    end
  end
  inherited pnlDados: TPanel
    Width = 553
    Height = 163
    ExplicitWidth = 553
    ExplicitHeight = 163
    inherited pgcManutencao: TPageControl
      Width = 549
      Height = 159
      ExplicitWidth = 549
      ExplicitHeight = 159
      inherited tsDadosPrincipais: TTabSheet
        inherited pnlDadosPrincipais: TPanel
          Width = 541
          Height = 131
          ExplicitWidth = 541
          ExplicitHeight = 131
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 531
            Height = 121
            Align = alClient
            Caption = '| Dados  |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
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
              Left = 10
              Top = 74
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtTXE_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl44: TLabel
              Left = 193
              Top = 31
              Width = 51
              Height = 13
              Caption = 'Valor Taxa'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label1: TLabel
              Left = 62
              Top = 31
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
            object dbedtTXE_ID: TcxDBTextEdit
              Left = 10
              Top = 47
              DataBinding.DataField = 'TXE_ID'
              DataBinding.DataSource = DMTaxaEntrega.dsTB_TAXA_ENTREGA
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
            object dbedtTXE_DESCRICAO: TcxDBTextEdit
              Left = 10
              Top = 90
              DataBinding.DataField = 'TXE_DESCRICAO'
              DataBinding.DataSource = DMTaxaEntrega.dsTB_TAXA_ENTREGA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 511
            end
            object dbedtTXE_VALOR: TJvDBCalcEdit
              Left = 193
              Top = 47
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
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              DataField = 'TXE_VALOR'
              DataSource = DMTaxaEntrega.dsTB_TAXA_ENTREGA
            end
            object dbcbbTXE_STATUS: TJvDBComboBox
              Left = 62
              Top = 47
              Width = 125
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'TXE_STATUS'
              DataSource = DMTaxaEntrega.dsTB_TAXA_ENTREGA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 1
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
    Left = 56
    Top = 424
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 472
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 56
    Top = 528
    PixelsPerInch = 96
  end
end
