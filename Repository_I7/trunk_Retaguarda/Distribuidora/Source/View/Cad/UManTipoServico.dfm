inherited FrmManTipoServico: TFrmManTipoServico
  Caption = 'Manuten'#231#227'o de Tipos de Servi'#231'os'
  ClientHeight = 204
  ClientWidth = 594
  ExplicitWidth = 600
  ExplicitHeight = 233
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 158
    Width = 594
    ExplicitTop = 158
    ExplicitWidth = 594
    inherited btnFechar: TBitBtn
      Left = 462
      ExplicitLeft = 462
    end
    inherited btnConfirmar: TBitBtn
      Left = 461
      ExplicitLeft = 461
    end
    inherited btnCancelar: TBitBtn
      Left = 333
      ExplicitLeft = 333
    end
  end
  inherited pnlDados: TPanel
    Width = 594
    Height = 158
    ExplicitWidth = 594
    ExplicitHeight = 158
    inherited pgcManutencao: TPageControl
      Width = 590
      Height = 154
      ExplicitWidth = 590
      ExplicitHeight = 154
      inherited tsDadosPrincipais: TTabSheet
        inherited pnlDadosPrincipais: TPanel
          Width = 582
          Height = 126
          ExplicitWidth = 582
          ExplicitHeight = 126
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
            FocusControl = dbedtTPS_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtTPS_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'TPS_ID'
            DataBinding.DataSource = DMTipoServico.dsTB_TIPO_SERVICO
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
          object dbedtTPS_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'TPS_DESCRICAO'
            DataBinding.DataSource = DMTipoServico.dsTB_TIPO_SERVICO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 528
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
