inherited FrmManCfopGrupo: TFrmManCfopGrupo
  Caption = 'Manuten'#231#227'o de Grupo de CFOP'
  ClientHeight = 199
  ClientWidth = 511
  ExplicitWidth = 517
  ExplicitHeight = 228
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 153
    Width = 511
    ExplicitTop = 145
    ExplicitWidth = 592
    inherited btnFechar: TBitBtn
      Left = 379
      ExplicitLeft = 460
    end
    inherited btnConfirmar: TBitBtn
      Left = 378
      ExplicitLeft = 459
    end
    inherited btnCancelar: TBitBtn
      Left = 250
      ExplicitLeft = 331
    end
  end
  inherited pnlDados: TPanel
    Width = 511
    Height = 153
    ExplicitWidth = 592
    ExplicitHeight = 145
    inherited pgcManutencao: TPageControl
      Width = 507
      Height = 149
      ExplicitWidth = 588
      ExplicitHeight = 141
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 580
        ExplicitHeight = 113
        inherited pnlDadosPrincipais: TPanel
          Width = 499
          Height = 121
          ExplicitLeft = -3
          ExplicitWidth = 580
          ExplicitHeight = 113
          object Label1: TLabel
            Left = 17
            Top = 13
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
            Top = 61
            Width = 27
            Height = 13
            Caption = 'Nome'
            FocusControl = dbedtCFOPG_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 119
            Top = 13
            Width = 20
            Height = 13
            Caption = 'Tipo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCFOPG_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 77
            DataBinding.DataField = 'CFOPG_DESCRICAO'
            DataBinding.DataSource = DMCfopGrupo.dsTB_CFOP_GRUPO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 0
            Width = 449
          end
          object dbedtCFOPG_ID: TcxDBTextEdit
            Left = 17
            Top = 29
            DataBinding.DataField = 'CFOPG_ID'
            DataBinding.DataSource = DMCfopGrupo.dsTB_CFOP_GRUPO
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
            Width = 96
          end
          object dbcbbCFOP_ENTRADA_SAIDA: TJvDBComboBox
            Left = 119
            Top = 29
            Width = 128
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'CFOPG_ENTRADA_SAIDA'
            DataSource = DMCfopGrupo.dsTB_CFOP_GRUPO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'ENTRADA'
              'SA'#205'DA')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'E'
              'S')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
