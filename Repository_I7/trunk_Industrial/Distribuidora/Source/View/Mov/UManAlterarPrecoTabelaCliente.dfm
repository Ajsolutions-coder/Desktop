inherited frmManAlterarPrecoTabelaCliente: TfrmManAlterarPrecoTabelaCliente
  Anchors = [akLeft, akTop, akRight]
  Caption = 'Manuten'#231#227'o Pre'#231'o Tabela Cliente'
  ClientHeight = 149
  ClientWidth = 277
  ExplicitWidth = 283
  ExplicitHeight = 178
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 103
    Width = 277
    ExplicitTop = 103
    ExplicitWidth = 277
    inherited btnFechar: TBitBtn
      Left = 144
      ExplicitLeft = 144
    end
    inherited btnCancelar: TBitBtn
      Left = 19
      ExplicitLeft = 19
    end
    inherited btnConfirmar: TBitBtn
      Left = 144
      ExplicitLeft = 144
    end
  end
  inherited pnlDados: TPanel
    Width = 277
    Height = 103
    ExplicitWidth = 277
    ExplicitHeight = 103
    inherited pgcManutencao: TPageControl
      Width = 273
      Height = 99
      ExplicitWidth = 273
      ExplicitHeight = 99
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 265
          Height = 71
          ExplicitWidth = 359
          ExplicitHeight = 78
          object grpTipo: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 133
            Height = 61
            Align = alLeft
            Caption = '| Tipo |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 75
            object cbbTipo: TJvComboBox
              Left = 10
              Top = 32
              Width = 113
              Height = 19
              Style = csOwnerDrawVariable
              CharCase = ecUpperCase
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 13
              ParentFont = False
              TabOrder = 0
              Text = 'AUMENTAR'
              Items.Strings = (
                'AUMENTAR'
                'DIMINUIR')
              ItemIndex = 0
            end
          end
          object grpPorcentagem: TGroupBox
            AlignWithMargins = True
            Left = 144
            Top = 5
            Width = 116
            Height = 61
            Align = alRight
            Caption = '| Valor (%) |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object edtPorcentagem: TJvCalcEdit
              Left = 10
              Top = 32
              Width = 96
              Height = 21
              Alignment = taCenter
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = False
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 72
    Top = 368
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 72
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 472
    PixelsPerInch = 96
  end
end
