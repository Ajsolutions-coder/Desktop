inherited FrmManCascalho: TFrmManCascalho
  Caption = 'Cadastro de Cascalhos'
  ClientHeight = 198
  ClientWidth = 484
  ExplicitWidth = 490
  ExplicitHeight = 227
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 152
    Width = 484
    ExplicitTop = 152
    ExplicitWidth = 484
    inherited btnFechar: TBitBtn
      Left = 354
      Top = 57
      ExplicitLeft = 354
      ExplicitTop = 57
    end
    inherited btnCancelar: TBitBtn
      Left = 119
      ExplicitLeft = 119
    end
    inherited btnConfirmar: TBitBtn
      Left = 244
      ExplicitLeft = 244
    end
  end
  inherited pnlDados: TPanel
    Width = 484
    Height = 152
    ExplicitWidth = 484
    ExplicitHeight = 152
    inherited pgcManutencao: TPageControl
      Width = 480
      Height = 148
      ExplicitWidth = 480
      ExplicitHeight = 148
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 472
        ExplicitHeight = 120
        inherited pnlDadosPrincipais: TPanel
          Width = 472
          Height = 120
          ExplicitWidth = 472
          ExplicitHeight = 120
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
            FocusControl = dbedtCAS_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 333
            Top = 60
            Width = 31
            Height = 13
            Caption = 'Status'
            FocusControl = dbedtCAS_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCAS_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'CAS_CASCALHO_ID'
            DataBinding.DataSource = DMCascalho.dsTB_CASCALHO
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
          object dbedtCAS_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'CAS_DESCRICAO'
            DataBinding.DataSource = DMCascalho.dsTB_CASCALHO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 280
          end
          object dbcbbCAS_STATUS: TDBComboBox
            Left = 333
            Top = 76
            Width = 118
            Height = 21
            DataField = 'CAS_STATUS'
            DataSource = DMCascalho.dsTB_CASCALHO
            Items.Strings = (
              'DESTINO'
              'ORIGEM')
            TabOrder = 2
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 130
    Top = 5
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 208
    Top = 5
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 296
    Top = 5
    PixelsPerInch = 96
  end
end
