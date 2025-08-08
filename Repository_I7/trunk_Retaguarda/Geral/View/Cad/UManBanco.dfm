inherited FrmManBanco: TFrmManBanco
  Caption = 'Manuten'#231#227'o de Bancos'
  ClientHeight = 276
  ClientWidth = 593
  ExplicitWidth = 599
  ExplicitHeight = 305
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 230
    Width = 593
    ExplicitTop = 230
    ExplicitWidth = 593
    inherited btnFechar: TBitBtn
      Left = 461
      ExplicitLeft = 461
    end
    inherited btnCancelar: TBitBtn
      Left = 332
      ExplicitLeft = 332
    end
    inherited btnConfirmar: TBitBtn
      Left = 460
      ExplicitLeft = 460
    end
  end
  inherited pnlDados: TPanel
    Width = 593
    Height = 230
    ExplicitWidth = 593
    ExplicitHeight = 230
    inherited pgcManutencao: TPageControl
      Width = 589
      Height = 226
      ExplicitWidth = 589
      ExplicitHeight = 226
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 581
        ExplicitHeight = 198
        inherited pnlDadosPrincipais: TPanel
          Width = 581
          Height = 198
          ExplicitWidth = 581
          ExplicitHeight = 198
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
            Top = 55
            Width = 27
            Height = 13
            Caption = 'Nome'
            FocusControl = dbedtBCO_NOME_BANCO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 17
            Top = 97
            Width = 88
            Height = 13
            Caption = 'Nome Institucional'
            FocusControl = dbedtBCO_NOME_INSTITUICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 17
            Top = 139
            Width = 18
            Height = 13
            Caption = 'Site'
            FocusControl = dbedtBCO_SITE
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtBCO_NOME_BANCO: TcxDBTextEdit
            Left = 17
            Top = 71
            DataBinding.DataField = 'BCO_NOME_BANCO'
            DataBinding.DataSource = DMBanco.dsTB_BANCO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            OnKeyPress = dbedtBCO_NOME_BANCOKeyPress
            Width = 540
          end
          object dbedtBCO_CODIGO_BANCO: TcxDBTextEdit
            Left = 17
            Top = 29
            DataBinding.DataField = 'BCO_CODIGO_BANCO'
            DataBinding.DataSource = DMBanco.dsTB_BANCO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Color = clWindow
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            OnKeyPress = dbedtBCO_CODIGO_BANCOKeyPress
            Width = 121
          end
          object dbedtBCO_NOME_INSTITUICAO: TcxDBTextEdit
            Left = 17
            Top = 113
            DataBinding.DataField = 'BCO_NOME_INSTITUICAO'
            DataBinding.DataSource = DMBanco.dsTB_BANCO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            OnKeyPress = dbedtBCO_NOME_INSTITUICAOKeyPress
            Width = 540
          end
          object dbedtBCO_SITE: TcxDBTextEdit
            Left = 17
            Top = 155
            DataBinding.DataField = 'BCO_SITE'
            DataBinding.DataSource = DMBanco.dsTB_BANCO
            Properties.ReadOnly = False
            TabOrder = 3
            Width = 540
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
