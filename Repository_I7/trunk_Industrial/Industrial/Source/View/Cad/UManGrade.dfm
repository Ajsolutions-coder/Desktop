inherited FrmManGrade: TFrmManGrade
  Caption = 'Manuten'#231#227'o Grade de Produtos'
  ClientHeight = 192
  ClientWidth = 432
  ExplicitWidth = 438
  ExplicitHeight = 221
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 146
    Width = 432
    ExplicitTop = 146
    ExplicitWidth = 432
    inherited btnFechar: TBitBtn
      Left = 300
      ExplicitLeft = 300
    end
    inherited btnConfirmar: TBitBtn
      Left = 299
      ExplicitLeft = 299
    end
    inherited btnCancelar: TBitBtn
      Left = 171
      ExplicitLeft = 171
    end
  end
  inherited pnlDados: TPanel
    Width = 432
    Height = 146
    ExplicitWidth = 432
    ExplicitHeight = 146
    inherited pgcManutencao: TPageControl
      Width = 428
      Height = 142
      ExplicitWidth = 428
      ExplicitHeight = 142
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 420
        ExplicitHeight = 114
        inherited pnlDadosPrincipais: TPanel
          Width = 420
          Height = 114
          ExplicitWidth = 420
          ExplicitHeight = 114
          object Label1: TLabel
            Left = 13
            Top = 19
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
            Left = 13
            Top = 61
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtGRA_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtGRA_ID: TcxDBTextEdit
            Left = 13
            Top = 35
            DataBinding.DataField = 'GRA_ID'
            DataBinding.DataSource = DMGrade.dsTB_GRADE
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
            Width = 121
          end
          object dbedtGRA_DESCRICAO: TcxDBTextEdit
            Left = 13
            Top = 77
            DataBinding.DataField = 'GRA_DESCRICAO'
            DataBinding.DataSource = DMGrade.dsTB_GRADE
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 389
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
