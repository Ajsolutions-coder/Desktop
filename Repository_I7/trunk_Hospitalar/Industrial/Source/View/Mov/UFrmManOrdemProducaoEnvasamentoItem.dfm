inherited frmFrmManOrdemProducaoEnvasamentoItem: TfrmFrmManOrdemProducaoEnvasamentoItem
  Caption = 'Manuten'#231#227'o Ordem Produ'#231#227'o Envasamento Item'
  ClientHeight = 269
  ClientWidth = 698
  ExplicitWidth = 704
  ExplicitHeight = 298
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 223
    Width = 698
    ExplicitTop = 223
    ExplicitWidth = 698
    inherited btnFechar: TBitBtn
      Left = 565
      ExplicitLeft = 565
    end
    inherited btnCancelar: TBitBtn
      Left = 440
      ExplicitLeft = 440
    end
    inherited btnConfirmar: TBitBtn
      Left = 565
      ExplicitLeft = 565
    end
  end
  inherited pnlDados: TPanel
    Width = 698
    Height = 223
    ExplicitWidth = 698
    ExplicitHeight = 223
    inherited pgcManutencao: TPageControl
      Width = 694
      Height = 219
      ExplicitWidth = 694
      ExplicitHeight = 219
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 686
        ExplicitHeight = 191
        inherited pnlDadosPrincipais: TPanel
          Width = 686
          Height = 191
          ExplicitWidth = 686
          ExplicitHeight = 191
          object grpItem: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 676
            Height = 181
            Align = alClient
            Caption = '| Dados Envasamento |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl3: TLabel
              Left = 93
              Top = 27
              Width = 87
              Height = 13
              Caption = 'Descri'#231#227'o Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 520
              Top = 27
              Width = 39
              Height = 13
              Caption = 'Unidade'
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
              Left = 19
              Top = 27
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
              Left = 13
              Top = 115
              Width = 74
              Height = 13
              Caption = 'Qtde Produzida'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 402
              Top = 115
              Width = 79
              Height = 13
              Caption = 'Qtde deste Item'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtOPI_UNIDADE: TcxDBTextEdit
              Left = 520
              Top = 43
              DataBinding.DataField = 'OPE_UNIDADE'
              Enabled = False
              Properties.CharCase = ecUpperCase
              Style.TextStyle = []
              StyleDisabled.TextColor = clBlack
              TabOrder = 0
              Width = 43
            end
            object edtOPI_LOTE: TDBEdit
              Left = 13
              Top = 43
              Width = 68
              Height = 21
              DataField = 'OPE_PRODUTO'
              TabOrder = 1
            end
            object edtOPI_LOTE1: TDBEdit
              Left = 13
              Top = 133
              Width = 157
              Height = 21
              DataField = 'OP_QUANTIDADE'
              DataSource = DMOrdemProducao.dsTB_ORDEM_PRODUCAO
              TabOrder = 2
            end
            object cxDBTextEdit1: TcxDBTextEdit
              Left = 93
              Top = 43
              DataBinding.DataField = 'PRD_DESCRICAO'
              Enabled = False
              Properties.CharCase = ecUpperCase
              Style.TextStyle = []
              StyleDisabled.TextColor = clBlack
              TabOrder = 3
              Width = 404
            end
            object edtOPE_QUANTIDADE: TJvDBCalcEdit
              Left = 402
              Top = 134
              Width = 121
              Height = 21
              TabOrder = 4
              DecimalPlacesAlwaysShown = False
              DataField = 'OPE_QUANTIDADE'
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
