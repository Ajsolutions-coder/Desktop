inherited FrmManPedidoVendaImprimirOS: TFrmManPedidoVendaImprimirOS
  Caption = 'Impress'#227'o Pedido Venda com OS'
  ClientHeight = 335
  ClientWidth = 330
  ExplicitWidth = 336
  ExplicitHeight = 364
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 297
    Width = 330
    Height = 38
    ExplicitTop = 297
    ExplicitWidth = 330
    ExplicitHeight = 38
    inherited btnFechar: TBitBtn
      Left = 161
      Top = 4
      ExplicitLeft = 161
      ExplicitTop = 4
    end
    inherited btnCancelar: TBitBtn
      Left = 41
      Top = 4
      ExplicitLeft = 41
      ExplicitTop = 4
    end
    inherited btnConfirmar: TBitBtn
      Left = 161
      Top = 4
      ExplicitLeft = 161
      ExplicitTop = 4
    end
  end
  inherited pnlDados: TPanel
    Width = 330
    Height = 297
    ExplicitWidth = 330
    ExplicitHeight = 297
    inherited pgcManutencao: TPageControl
      Width = 326
      Height = 293
      ExplicitWidth = 326
      ExplicitHeight = 293
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 318
        ExplicitHeight = 265
        inherited pnlDadosPrincipais: TPanel
          Width = 318
          Height = 265
          ExplicitWidth = 318
          ExplicitHeight = 265
          object PageControl1: TPageControl
            Left = 2
            Top = 2
            Width = 314
            Height = 261
            ActivePage = TabSheet1
            Align = alClient
            TabOrder = 0
            object TabSheet1: TTabSheet
              Caption = 'Dados Principais'
              TabVisible = False
              object Panel1: TPanel
                Left = 0
                Top = 0
                Width = 306
                Height = 251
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
                  Width = 296
                  Height = 241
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
                    Left = 151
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
                    Width = 106
                  end
                  object edtCodigoFinal: TcxTextEdit
                    Left = 151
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
                    Width = 106
                  end
                  object grpEstoque: TGroupBox
                    AlignWithMargins = True
                    Left = 35
                    Top = 98
                    Width = 222
                    Height = 135
                    Caption = '|Op'#231#245'es de Impress'#227'o|'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Padding.Left = 3
                    Padding.Right = 3
                    Padding.Bottom = 3
                    ParentFont = False
                    TabOrder = 2
                    object cxrdgrpOpcoesImpressao: TcxRadioGroup
                      Left = 5
                      Top = 15
                      Alignment = alCenterCenter
                      ParentFont = False
                      Properties.Items = <
                        item
                          Caption = 'Ordem de Servi'#231'o'
                        end
                        item
                          Caption = 'Proposta Comercial Sem Itens'
                        end
                        item
                          Caption = 'Proposta Comercial Com Itens'
                        end>
                      ItemIndex = 0
                      Style.BorderStyle = ebsNone
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.TextColor = clNavy
                      Style.TextStyle = []
                      Style.IsFontAssigned = True
                      TabOrder = 0
                      Height = 106
                      Width = 184
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 112
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 208
    Top = 392
    PixelsPerInch = 96
  end
end
