inherited frmManECFRelGerencial: TfrmManECFRelGerencial
  Caption = 'Manuten'#231#227'o Relatorio Gerencial'
  ClientHeight = 148
  ClientWidth = 317
  ExplicitWidth = 323
  ExplicitHeight = 177
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 102
    Width = 317
    ExplicitTop = 102
    ExplicitWidth = 317
    inherited btnFechar: TBitBtn
      Left = 184
      ExplicitLeft = 184
    end
    inherited btnCancelar: TBitBtn
      Left = 59
      Top = 7
      ExplicitLeft = 59
      ExplicitTop = 7
    end
    inherited btnConfirmar: TBitBtn
      Left = 184
      Top = 7
      ExplicitLeft = 184
      ExplicitTop = 7
    end
  end
  inherited pnlDados: TPanel
    Width = 317
    Height = 102
    ExplicitWidth = 317
    ExplicitHeight = 102
    inherited pgcManutencao: TPageControl
      Width = 313
      Height = 98
      ExplicitWidth = 313
      ExplicitHeight = 98
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 305
        ExplicitHeight = 70
        inherited pnlDadosPrincipais: TPanel
          Width = 305
          Height = 70
          ExplicitWidth = 305
          ExplicitHeight = 70
          object lblCodigo: TLabel
            Left = 10
            Top = 20
            Width = 45
            Height = 13
            Caption = 'C'#243'd. ECF'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl1: TLabel
            Left = 76
            Top = 19
            Width = 29
            Height = 13
            Caption = #205'ndice'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lblDescricao: TLabel
            Left = 138
            Top = 20
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtECFR_ECF: TcxDBTextEdit
            Left = 10
            Top = 36
            DataBinding.DataField = 'ECFR_ECF'
            DataBinding.DataSource = DMECF.dsTB_ECF_REL_GERENCIAL
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.BorderColor = clWindowFrame
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 58
          end
          object dbedtECFR_INDICE: TcxDBTextEdit
            Left = 74
            Top = 36
            DataBinding.DataField = 'ECFR_INDICE'
            DataBinding.DataSource = DMECF.dsTB_ECF_REL_GERENCIAL
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.BorderColor = clWindowFrame
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 58
          end
          object dbedtECFR_DESCRICAO: TcxDBTextEdit
            Left = 138
            Top = 36
            DataBinding.DataField = 'ECFR_DESCRICAO'
            DataBinding.DataSource = DMECF.dsTB_ECF_REL_GERENCIAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 2
            Width = 156
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 326
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 374
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 430
    PixelsPerInch = 96
  end
end
