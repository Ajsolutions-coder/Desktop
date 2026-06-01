inherited FrmManProdMarca: TFrmManProdMarca
  Caption = 'Manuten'#231#227'o de Marca de Produtos'
  ClientHeight = 203
  ClientWidth = 576
  ExplicitWidth = 592
  ExplicitHeight = 242
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 143
    Width = 576
    ExplicitTop = 143
    ExplicitWidth = 576
    inherited btnCancelar: TcxButton
      Left = 271
      LookAndFeel.SkinName = ''
      ExplicitLeft = 271
    end
    inherited btnConfirmar: TcxButton
      Left = 372
      LookAndFeel.SkinName = ''
      ExplicitLeft = 372
    end
    inherited btnFechar: TcxButton
      Left = 473
      LookAndFeel.SkinName = ''
      ExplicitLeft = 473
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 576
    Height = 143
    ExplicitWidth = 576
    ExplicitHeight = 143
    inherited pgcManutencao: TPageControl
      Width = 572
      Height = 139
      ExplicitWidth = 572
      ExplicitHeight = 139
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 564
        ExplicitHeight = 111
        inherited pnlDadosPrincipais: TPanel
          Width = 564
          Height = 111
          ExplicitWidth = 564
          ExplicitHeight = 111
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
            Left = 17
            Top = 60
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtPMAR_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtPMAR_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'PMAR_DESCRICAO'
            DataBinding.DataSource = DMProdMarca.dsTB_MARCA
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            Width = 528
          end
          object dbedtPMAR_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'PMAR_ID'
            DataBinding.DataSource = DMProdMarca.dsTB_MARCA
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
          object chckPMAR_APLICA_AJUSTE: TcxDBCheckBox
            Left = 144
            Top = 34
            Caption = 'Aplicar Ajuste'
            DataBinding.DataField = 'PMAR_APLICA_AJUSTE'
            DataBinding.DataSource = DMProdMarca.dsTB_MARCA
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            TabOrder = 1
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 216
    Top = 160
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 24
    Top = 160
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 160
    PixelsPerInch = 96
  end
end
