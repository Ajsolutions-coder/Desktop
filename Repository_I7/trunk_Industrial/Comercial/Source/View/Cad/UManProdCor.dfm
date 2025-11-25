inherited FrmManProdCor: TFrmManProdCor
  Caption = 'Manuten'#231#227'o de Cor de Produto'
  ClientHeight = 198
  ClientWidth = 431
  ExplicitWidth = 437
  ExplicitHeight = 227
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 152
    Width = 431
    ExplicitTop = 152
    ExplicitWidth = 431
    inherited btnFechar: TBitBtn
      Left = 299
      ExplicitLeft = 299
    end
    inherited btnConfirmar: TBitBtn
      Left = 298
      ExplicitLeft = 298
    end
    inherited btnCancelar: TBitBtn
      Left = 170
      ExplicitLeft = 170
    end
  end
  inherited pnlDados: TPanel
    Width = 431
    Height = 152
    ExplicitWidth = 431
    ExplicitHeight = 152
    inherited pgcManutencao: TPageControl
      Width = 427
      Height = 148
      ExplicitWidth = 427
      ExplicitHeight = 148
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 419
        ExplicitHeight = 120
        inherited pnlDadosPrincipais: TPanel
          Width = 419
          Height = 120
          ParentFont = False
          ExplicitWidth = 419
          ExplicitHeight = 120
          object Label1: TLabel
            Left = 12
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
            Left = 12
            Top = 61
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtPCOR_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 139
            Top = 19
            Width = 31
            Height = 13
            Caption = 'Status'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtPCOR_DESCRICAO: TcxDBTextEdit
            Left = 12
            Top = 77
            DataBinding.DataField = 'PCOR_DESCRICAO'
            DataBinding.DataSource = DMProdCor.dsTB_COR
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            Width = 389
          end
          object dbedtPCOR_ID: TcxDBTextEdit
            Left = 12
            Top = 35
            DataBinding.DataField = 'PCOR_ID'
            DataBinding.DataSource = DMProdCor.dsTB_COR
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
          object dbcbbPCOR_STATUS: TJvDBComboBox
            Left = 139
            Top = 35
            Width = 142
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'PCOR_STATUS'
            DataSource = DMProdCor.dsTB_COR
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'ATIVO'
              'INATIVO')
            ParentFont = False
            TabOrder = 1
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'A'
              'I')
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
