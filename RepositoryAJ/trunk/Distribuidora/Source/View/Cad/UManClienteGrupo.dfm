inherited frmManClienteGrupo: TfrmManClienteGrupo
  Caption = 'Manuten'#231#227'o de Grupo de Clientes'
  ClientHeight = 209
  ClientWidth = 542
  ExplicitWidth = 554
  ExplicitHeight = 247
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 149
    Width = 542
    ExplicitTop = 148
    ExplicitWidth = 538
    inherited btnCancelar: TcxButton
      Left = 237
      LookAndFeel.SkinName = ''
      ExplicitLeft = 233
    end
    inherited btnConfirmar: TcxButton
      Left = 338
      LookAndFeel.SkinName = ''
      ExplicitLeft = 334
    end
    inherited btnFechar: TcxButton
      Left = 439
      LookAndFeel.SkinName = ''
      ExplicitLeft = 435
    end
  end
  inherited pnlDados: TPanel
    Width = 542
    Height = 149
    ExplicitWidth = 538
    ExplicitHeight = 148
    inherited pgcManutencao: TPageControl
      Width = 538
      Height = 145
      ExplicitWidth = 534
      ExplicitHeight = 144
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 530
        ExplicitHeight = 117
        inherited pnlDadosPrincipais: TPanel
          Width = 530
          Height = 117
          ExplicitWidth = 526
          ExplicitHeight = 116
          object Label1: TLabel
            Left = 15
            Top = 26
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label2: TLabel
            Left = 15
            Top = 68
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Color = clBtnFace
            FocusControl = dbedtCLIG_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtCLIG_ID: TcxDBTextEdit
            Left = 15
            Top = 42
            DataBinding.DataField = 'CLIG_ID'
            DataBinding.DataSource = DMClienteGrupo.dsTB_CLIENTE_GRUPO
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
            Width = 55
          end
          object dbedtCLIG_DESCRICAO: TcxDBTextEdit
            Left = 15
            Top = 84
            DataBinding.DataField = 'CLIG_DESCRICAO'
            DataBinding.DataSource = DMClienteGrupo.dsTB_CLIENTE_GRUPO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            TabOrder = 1
            Width = 499
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 256
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
