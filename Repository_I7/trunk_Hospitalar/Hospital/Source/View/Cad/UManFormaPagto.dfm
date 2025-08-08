inherited FrmManFormaPagto: TFrmManFormaPagto
  Caption = 'Manuten'#231#227'o de Forma de Pagamento'
  ClientHeight = 195
  ClientWidth = 433
  ExplicitWidth = 439
  ExplicitHeight = 224
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 135
    Width = 433
    ExplicitTop = 135
    ExplicitWidth = 433
    inherited btnCancelar: TcxButton
      Left = 128
      LookAndFeel.SkinName = ''
      ExplicitLeft = 128
    end
    inherited btnConfirmar: TcxButton
      Left = 229
      LookAndFeel.SkinName = ''
      ExplicitLeft = 229
    end
    inherited btnFechar: TcxButton
      Left = 330
      LookAndFeel.SkinName = ''
      ExplicitLeft = 330
    end
  end
  inherited pnlDados: TPanel
    Width = 433
    Height = 135
    ExplicitWidth = 433
    ExplicitHeight = 135
    inherited pgcManutencao: TPageControl
      Width = 429
      Height = 131
      ExplicitWidth = 429
      ExplicitHeight = 131
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 421
        ExplicitHeight = 103
        inherited pnlDadosPrincipais: TPanel
          Width = 421
          Height = 103
          ExplicitWidth = 421
          ExplicitHeight = 103
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 417
            Height = 103
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 10
              Top = 8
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
            object Label5: TLabel
              Left = 10
              Top = 51
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtFPG_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 114
              Top = 8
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
            object lbl6: TLabel
              Left = 232
              Top = 8
              Width = 71
              Height = 13
              Caption = 'Esp'#233'cie moeda'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 334
              Top = 8
              Width = 66
              Height = 13
              Caption = 'Intervalo dias'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFPG_ID: TcxDBTextEdit
              Left = 10
              Top = 24
              DataBinding.DataField = 'FPG_ID'
              DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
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
              Width = 98
            end
            object dbedtFPG_DESCRICAO: TcxDBTextEdit
              Left = 10
              Top = 67
              DataBinding.DataField = 'FPG_DESCRICAO'
              DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 4
              Width = 392
            end
            object dbcbbFPG_STATUS: TJvDBComboBox
              Left = 114
              Top = 24
              Width = 112
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FPG_STATUS'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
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
            object dbcbbFPG_ESPECIE_MOEDA: TJvDBComboBox
              Left = 232
              Top = 24
              Width = 96
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FPG_ESPECIE_MOEDA'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'DINHEIRO'
                'CARTAO CRE'
                'CARTAO DEB '
                'BOLETO'
                'PIX'
                'MANUAL')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'DN'
                'CC'
                'CD'
                'BL'
                'PX'
                'MN')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtFPG_INTERVALO: TJvDBCalcEdit
              Left = 334
              Top = 24
              Width = 68
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 0
              DisplayFormat = ',0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = True
              DataField = 'FPG_INTERVALO'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              EmptyIsNull = False
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 80
    Top = 480
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 424
    PixelsPerInch = 96
  end
end
