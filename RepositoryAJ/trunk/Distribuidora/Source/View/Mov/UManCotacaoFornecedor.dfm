inherited FrmManCotacaoFornecedor: TFrmManCotacaoFornecedor
  Caption = 'Manuten'#231#227'o de Fornecedor da Cota'#231#227'o'
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 13
  inherited pnlDados: TPanel
    StyleElements = [seFont, seClient, seBorder]
    inherited pgcManutencao: TPageControl
      inherited tsDadosPrincipais: TTabSheet
        ExplicitTop = 25
        ExplicitHeight = 481
        inherited pnlDadosPrincipais: TPanel
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 852
          object lbl8: TLabel
            Left = 22
            Top = 20
            Width = 55
            Height = 13
            Caption = 'Fornecedor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 127
            Top = 21
            Width = 97
            Height = 13
            Caption = 'Raz'#227'o Social / Nome'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtDescricaoProduto: TcxTextEdit
            Left = 127
            Top = 36
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBlack
            TabOrder = 0
            Width = 265
          end
          object cxTextEdit1: TcxTextEdit
            Left = 22
            Top = 36
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBlack
            TabOrder = 1
            Width = 99
          end
        end
      end
      inherited tsCamposPersonalizados: TTabSheet
        ExplicitTop = 25
        ExplicitHeight = 481
        inherited pnlCamposPers: TPanel
          StyleElements = [seFont, seClient, seBorder]
          inherited pnlControleCamposPersLayout: TPanel
            StyleElements = [seFont, seClient, seBorder]
          end
        end
      end
      inherited tsFotosPadrao: TTabSheet
        ExplicitTop = 25
        ExplicitHeight = 481
        inherited pnlFotosPadrao: TPanel
          StyleElements = [seFont, seClient, seBorder]
          inherited pnlControleFotoPadrao: TPanel
            StyleElements = [seFont, seClient, seBorder]
          end
          inherited pnlFotosPadrao1: TPanel
            StyleElements = [seFont, seClient, seBorder]
          end
        end
      end
    end
    inherited pnlControles: TPanel
      StyleElements = [seFont, seClient, seBorder]
      inherited btnCancelar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnSalvar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnConfirmar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnFechar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnProximo: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxlytlkndflstCamposPersonalizados: TdxLayoutLookAndFeelList
    inherited dxlytstndrdlkndflCamposPersonalizados: TdxLayoutStandardLookAndFeel
      PixelsPerInch = 96
    end
  end
end
