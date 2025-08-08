inherited frmManConvenio: TfrmManConvenio
  Caption = 'Manuten'#231#227'o de Conv'#234'nio'
  ClientHeight = 203
  ClientWidth = 576
  ExplicitWidth = 582
  ExplicitHeight = 232
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 157
    Width = 576
    ExplicitTop = 157
    ExplicitWidth = 576
    inherited btnFechar: TBitBtn
      Left = 443
      ExplicitLeft = 443
    end
    inherited btnCancelar: TBitBtn
      Left = 318
      ExplicitLeft = 318
    end
    inherited btnConfirmar: TBitBtn
      Left = 443
      ExplicitLeft = 443
    end
  end
  inherited pnlDados: TPanel
    Width = 576
    Height = 157
    ExplicitWidth = 576
    ExplicitHeight = 157
    inherited pgcManutencao: TPageControl
      Width = 572
      Height = 153
      ExplicitWidth = 572
      ExplicitHeight = 153
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 564
        ExplicitHeight = 125
        inherited pnlDadosPrincipais: TPanel
          Width = 564
          Height = 125
          ExplicitWidth = 564
          ExplicitHeight = 125
          object lbl1: TLabel
            Left = 17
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
          object lbl2: TLabel
            Left = 17
            Top = 62
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtCON_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCON_ID: TcxDBTextEdit
            Left = 17
            Top = 35
            DataBinding.DataField = 'CON_ID'
            DataBinding.DataSource = DMConvenio.dsTB_CONVENIO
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
          object dbedtCON_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 78
            DataBinding.DataField = 'CON_DESCRICAO'
            DataBinding.DataSource = DMConvenio.dsTB_CONVENIO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 528
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 243
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 291
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 347
    PixelsPerInch = 96
  end
end
