inherited FrmManProdGrupo: TFrmManProdGrupo
  Caption = 'Manuten'#231#227'o de Grupo de Produtos '
  ClientHeight = 183
  ClientWidth = 561
  ExplicitWidth = 567
  ExplicitHeight = 212
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 137
    Width = 561
    ExplicitTop = 137
    ExplicitWidth = 776
    inherited btnFechar: TBitBtn
      Left = 429
      ExplicitLeft = 644
    end
    inherited btnCancelar: TBitBtn
      Left = 305
      ExplicitLeft = 520
    end
    inherited btnConfirmar: TBitBtn
      Left = 428
      ExplicitLeft = 643
    end
  end
  inherited pnlDados: TPanel
    Width = 561
    Height = 137
    ExplicitWidth = 776
    ExplicitHeight = 137
    inherited pgcManutencao: TPageControl
      Width = 557
      Height = 133
      ExplicitWidth = 772
      ExplicitHeight = 133
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 764
        ExplicitHeight = 105
        inherited pnlDadosPrincipais: TPanel
          Width = 549
          Height = 105
          ExplicitWidth = 764
          ExplicitHeight = 105
          object Label1: TLabel
            Left = 10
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
          object Label2: TLabel
            Left = 10
            Top = 60
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtPGRU_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtPGRU_DESCRICAO: TcxDBTextEdit
            Left = 10
            Top = 76
            DataBinding.DataField = 'PGRU_DESCRICAO'
            DataBinding.DataSource = DMProdGrupo.dsTB_GRUPO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 528
          end
          object dbedtPGRU_ID: TcxDBTextEdit
            Left = 10
            Top = 34
            DataBinding.DataField = 'PGRU_ID'
            DataBinding.DataSource = DMProdGrupo.dsTB_GRUPO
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
            Width = 63
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 192
    Top = 352
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 112
    Top = 352
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 352
    PixelsPerInch = 96
  end
  object dlgPictureGrupo: TOpenPictureDialog
    Left = 222
    Top = 139
  end
end
