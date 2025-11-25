inherited frmRelPedidoVendaImprimir: TfrmRelPedidoVendaImprimir
  Caption = 'Imprimir Etiqueta'
  ClientHeight = 178
  ClientWidth = 295
  ExplicitWidth = 301
  ExplicitHeight = 207
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 132
    Width = 295
    ExplicitTop = 132
    ExplicitWidth = 295
    inherited btnCancelar: TBitBtn
      Left = 34
      ExplicitLeft = 34
    end
    inherited btnConfirmar: TBitBtn
      Left = 162
      OnClick = btnConfirmarClick
      ExplicitLeft = 162
    end
  end
  inherited pnlDados: TPanel
    Width = 295
    Height = 132
    ExplicitWidth = 295
    ExplicitHeight = 132
    inherited pgcManutencao: TPageControl
      Width = 291
      Height = 128
      ExplicitWidth = 291
      ExplicitHeight = 128
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 283
        ExplicitHeight = 100
        inherited pnlFiltros: TPanel
          Width = 283
          Height = 100
          ExplicitWidth = 283
          ExplicitHeight = 100
          object pnlDadosPrincipais: TPanel
            Left = 2
            Top = 2
            Width = 279
            Height = 96
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object grpCodigoPedido: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 269
              Height = 86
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
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 283
        ExplicitHeight = 100
        inherited pnlConfRDPrint: TPanel
          Width = 283
          Height = 100
          ExplicitWidth = 283
          ExplicitHeight = 100
          inherited chkVisualizar: TCheckBox
            Top = 12
            ExplicitTop = 12
          end
          inherited chkZebrado: TCheckBox
            Top = 44
            ExplicitTop = 44
          end
          inherited chkRemalina: TCheckBox
            Top = 76
            ExplicitTop = 76
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    TamanhoQteLinhas = 9
    TamanhoQteColunas = 80
    OnNewPage = RDprintNewPage
    Left = 256
    Top = 40
  end
end
