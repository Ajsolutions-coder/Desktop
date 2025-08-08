inherited FrmManPedidoVendaImprimir: TFrmManPedidoVendaImprimir
  Caption = 'Impress'#227'o Pedidos Venda'
  ClientHeight = 157
  ClientWidth = 295
  OnClose = FormClose
  ExplicitWidth = 301
  ExplicitHeight = 186
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 97
    Width = 295
    ExplicitTop = 97
    ExplicitWidth = 295
    inherited btnConfirmar: TcxButton [0]
      Left = 91
      LookAndFeel.SkinName = ''
      ExplicitLeft = 91
    end
    inherited btnFechar: TcxButton [1]
      Left = 192
      LookAndFeel.SkinName = ''
      ExplicitLeft = 192
    end
    inherited btnCancelar: TcxButton [2]
      Left = -10
      LookAndFeel.SkinName = ''
      ExplicitLeft = -10
    end
  end
  inherited pnlDados: TPanel
    Width = 295
    Height = 97
    ExplicitWidth = 295
    ExplicitHeight = 97
    inherited pgcManutencao: TPageControl
      Width = 291
      Height = 93
      ActivePage = nil
      ExplicitWidth = 291
      ExplicitHeight = 93
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 283
        ExplicitHeight = 83
        inherited pnlDadosPrincipais: TPanel
          Width = 283
          Height = 83
          ExplicitWidth = 283
          ExplicitHeight = 83
          object grpCodigoPedido: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 273
            Height = 73
            Align = alClient
            Caption = '| Intervalo de pedidos a serem Impressos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 35
              Top = 29
              Width = 17
              Height = 13
              Caption = 'De:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 141
              Top = 29
              Width = 20
              Height = 13
              Caption = 'at'#233':'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtCodigoInicio: TcxTextEdit
              Left = 35
              Top = 45
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 97
            end
            object edtCodigoFinal: TcxTextEdit
              Left = 141
              Top = 45
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 97
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
