inherited FrmManMovProdutoTipo: TFrmManMovProdutoTipo
  Caption = 'Manuten'#231#227'o de Tipos de Movimentos de Estoque'
  ClientHeight = 148
  ClientWidth = 471
  ExplicitWidth = 477
  ExplicitHeight = 177
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 102
    Width = 471
    ExplicitTop = 102
    ExplicitWidth = 471
    inherited btnFechar: TBitBtn
      Left = 339
      ExplicitLeft = 339
    end
    inherited btnConfirmar: TBitBtn
      Left = 338
      ExplicitLeft = 338
    end
    inherited btnCancelar: TBitBtn
      Left = 210
      Top = 6
      ExplicitLeft = 210
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 471
    Height = 102
    ExplicitWidth = 471
    ExplicitHeight = 102
    inherited pgcManutencao: TPageControl
      Width = 467
      Height = 98
      ExplicitWidth = 467
      ExplicitHeight = 98
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 459
        ExplicitHeight = 70
        inherited pnlDadosPrincipais: TPanel
          Width = 459
          Height = 70
          ExplicitWidth = 459
          ExplicitHeight = 70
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
            Left = 119
            Top = 13
            Width = 27
            Height = 13
            Caption = 'Nome'
            FocusControl = dbedtMVPT_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtMVPT_DESCRICAO: TcxDBTextEdit
            Left = 119
            Top = 29
            DataBinding.DataField = 'MVPT_DESCRICAO'
            DataBinding.DataSource = DMMovProdutoTipo.dsTB_MOV_PRODUTO_TIPO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 319
          end
          object dbedtCFOPG_ID: TcxDBTextEdit
            Left = 17
            Top = 29
            DataBinding.DataField = 'MVPT_ID'
            DataBinding.DataSource = DMMovProdutoTipo.dsTB_MOV_PRODUTO_TIPO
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
            Width = 96
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
