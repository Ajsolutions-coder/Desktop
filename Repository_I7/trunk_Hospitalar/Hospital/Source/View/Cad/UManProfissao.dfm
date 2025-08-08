inherited frmManProfissao: TfrmManProfissao
  Caption = 'Manuten'#231#227'o de Profiss'#227'o'
  ClientHeight = 202
  ClientWidth = 578
  ExplicitWidth = 584
  ExplicitHeight = 231
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 142
    Width = 578
    inherited btnCancelar: TcxButton
      Left = 374
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      Left = 273
      LookAndFeel.SkinName = ''
    end
    inherited btnFechar: TcxButton
      Left = 475
      LookAndFeel.SkinName = ''
    end
  end
  inherited pnlDados: TPanel
    Width = 578
    Height = 142
    ExplicitLeft = 56
    ExplicitTop = 192
    inherited pgcManutencao: TPageControl
      Width = 574
      Height = 138
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 348
        inherited pnlDadosPrincipais: TPanel
          Width = 566
          Height = 110
          object lbl11: TLabel
            Left = 17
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
          object lbl21: TLabel
            Left = 17
            Top = 60
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtPRO_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtPRO_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'PRO_DESCRICAO'
            DataBinding.DataSource = DMDiversos.dsTB_PROFISSAO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 0
            Width = 528
          end
          object dbedtPRO_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'PRO_ID'
            DataBinding.DataSource = DMDiversos.dsTB_PROFISSAO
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
            TabOrder = 1
            Width = 121
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 104
    Top = 360
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 104
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 104
    Top = 464
    PixelsPerInch = 96
  end
end
