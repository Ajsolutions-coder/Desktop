inherited FrmManCostureiro: TFrmManCostureiro
  Caption = 'Cadastro Costureiros'
  ClientHeight = 206
  ClientWidth = 468
  OnKeyPress = FormKeyPress
  ExplicitWidth = 474
  ExplicitHeight = 235
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 160
    Width = 468
    ExplicitTop = 160
    ExplicitWidth = 468
    inherited btnFechar: TBitBtn
      Left = 335
      ExplicitLeft = 335
    end
    inherited btnCancelar: TBitBtn
      Left = 210
      ExplicitLeft = 210
    end
    inherited btnConfirmar: TBitBtn
      Left = 335
      ExplicitLeft = 335
    end
  end
  inherited pnlDados: TPanel
    Width = 468
    Height = 160
    ExplicitWidth = 468
    ExplicitHeight = 160
    inherited pgcManutencao: TPageControl
      Width = 464
      Height = 156
      ExplicitWidth = 464
      ExplicitHeight = 156
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 456
        ExplicitHeight = 128
        inherited pnlDadosPrincipais: TPanel
          Width = 456
          Height = 128
          ExplicitWidth = 456
          ExplicitHeight = 128
          object Label1: TLabel
            Left = 17
            Top = 15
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
          object Label2: TLabel
            Left = 161
            Top = 18
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtCAS_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCAS_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'COST_ID'
            DataBinding.DataSource = DMCostureiro.dsTB_COSTUREIRO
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
            Width = 121
          end
          object dbedtCAS_DESCRICAO: TcxDBTextEdit
            Left = 161
            Top = 34
            DataBinding.DataField = 'COST_NOME'
            DataBinding.DataSource = DMCostureiro.dsTB_COSTUREIRO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 280
          end
          object cxDBRadioGroup1: TcxDBRadioGroup
            Left = 17
            Top = 61
            Caption = 'Local'
            DataBinding.DataField = 'COST_LOCAL'
            DataBinding.DataSource = DMCostureiro.dsTB_COSTUREIRO
            Properties.Columns = 3
            Properties.Items = <
              item
                Caption = 'Costureiro 01'
              end
              item
                Caption = 'Costureiro 02'
              end
              item
                Caption = 'Fechamento'
              end>
            TabOrder = 2
            Height = 49
            Width = 424
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 328
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 120
    Top = 8
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 208
    Top = 0
    PixelsPerInch = 96
  end
end
