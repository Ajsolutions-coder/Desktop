inherited frmManPedidoCompraConfig: TfrmManPedidoCompraConfig
  Caption = 'Configura'#231#227'o envio de E-Mail'
  ClientHeight = 316
  ClientWidth = 746
  ExplicitWidth = 752
  ExplicitHeight = 345
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 270
    Width = 746
    ExplicitTop = 270
    ExplicitWidth = 746
    inherited btnFechar: TBitBtn
      Left = 614
      ExplicitLeft = 614
    end
    inherited btnConfirmar: TBitBtn
      Left = 613
      ExplicitLeft = 613
    end
    inherited btnCancelar: TBitBtn
      Left = 488
      ExplicitLeft = 488
    end
  end
  inherited pnlDados: TPanel
    Width = 746
    Height = 270
    ExplicitWidth = 746
    ExplicitHeight = 270
    inherited pgcManutencao: TPageControl
      Width = 742
      Height = 266
      ExplicitWidth = 742
      ExplicitHeight = 266
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 734
        ExplicitHeight = 238
        inherited pnlDadosPrincipais: TPanel
          Width = 734
          Height = 238
          ExplicitWidth = 734
          ExplicitHeight = 238
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 730
            Height = 234
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object pnlConf: TPanel
              Left = 5
              Top = 2
              Width = 251
              Height = 227
              Align = alLeft
              BevelOuter = bvNone
              Caption = 'pnlConf'
              ShowCaption = False
              TabOrder = 0
              object grpHost: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 245
                Height = 108
                Align = alTop
                Caption = '| Host |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object lbl1: TLabel
                  Left = 10
                  Top = 20
                  Width = 22
                  Height = 13
                  Caption = 'Host'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl3: TLabel
                  Left = 10
                  Top = 62
                  Width = 26
                  Height = 13
                  Caption = 'Porta'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl2: TLabel
                  Left = 97
                  Top = 62
                  Width = 43
                  Height = 13
                  Caption = 'Time Out'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl4: TLabel
                  Left = 163
                  Top = 62
                  Width = 63
                  Height = 13
                  Caption = 'Autentica'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtPDCC_HOST: TcxDBTextEdit
                  Left = 10
                  Top = 36
                  DataBinding.DataField = 'PDCC_HOST'
                  DataBinding.DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  ParentFont = False
                  TabOrder = 0
                  Width = 225
                end
                object dbedtPDCC_PORTA: TcxDBTextEdit
                  Left = 10
                  Top = 78
                  DataBinding.DataField = 'PDCC_PORTA'
                  DataBinding.DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 1
                  Width = 81
                end
                object dbedtPDCC_TIMEOUT: TcxDBTextEdit
                  Left = 97
                  Top = 78
                  DataBinding.DataField = 'PDCC_TIMEOUT'
                  DataBinding.DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 2
                  Width = 60
                end
                object dbcbbPDCC_TIPO_AUTENTICACAO: TJvDBComboBox
                  Left = 163
                  Top = 78
                  Width = 72
                  Height = 21
                  Style = csOwnerDrawFixed
                  DataField = 'PDCC_TIPO_AUTENTICACAO'
                  DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    'TSL'
                    'SSL')
                  ParentFont = False
                  TabOrder = 3
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    'TSL'
                    'SSL')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
              end
              object grpRemetente: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 117
                Width = 245
                Height = 107
                Align = alTop
                Caption = '| Remetente |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                object lbl8: TLabel
                  Left = 10
                  Top = 20
                  Width = 28
                  Height = 13
                  Caption = 'E-mail'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl10: TLabel
                  Left = 10
                  Top = 62
                  Width = 30
                  Height = 13
                  Caption = 'Senha'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtPDCC_EMAIL: TcxDBTextEdit
                  Left = 10
                  Top = 36
                  DataBinding.DataField = 'PDCC_EMAIL'
                  DataBinding.DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  ParentFont = False
                  TabOrder = 0
                  Width = 225
                end
                object dbedtPDCC_SENHA: TcxDBTextEdit
                  Left = 10
                  Top = 78
                  DataBinding.DataField = 'PDCC_SENHA'
                  DataBinding.DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  ParentFont = False
                  Properties.PasswordChar = '*'
                  TabOrder = 1
                  Width = 225
                end
              end
            end
            object pnlDireito: TPanel
              Left = 256
              Top = 2
              Width = 469
              Height = 227
              Align = alClient
              BevelOuter = bvNone
              Caption = 'pnlDireito'
              TabOrder = 1
              object grpEmail: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 463
                Height = 150
                Align = alRight
                Caption = '| Padr'#227'o E-mail |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 3
                Padding.Top = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ParentFont = False
                TabOrder = 0
                object lbl7: TLabel
                  Left = 6
                  Top = 20
                  Width = 39
                  Height = 13
                  Caption = 'Assunto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl6: TLabel
                  Left = 6
                  Top = 62
                  Width = 51
                  Height = 13
                  Caption = 'Mensagem'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtPDCC_ASSUNTO: TcxDBTextEdit
                  Left = 6
                  Top = 36
                  DataBinding.DataField = 'PDCC_ASSUNTO'
                  DataBinding.DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 0
                  Width = 452
                end
                object cxdbmPDCC_MENSAGEM: TcxDBMemo
                  AlignWithMargins = True
                  Left = 8
                  Top = 78
                  Align = alBottom
                  DataBinding.DataField = 'PDCC_MENSAGEM'
                  DataBinding.DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 1
                  Height = 64
                  Width = 447
                end
              end
              object grp1: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 159
                Width = 463
                Height = 65
                Align = alBottom
                Caption = '| Diret'#243'rio |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                object lbl11: TLabel
                  Left = 10
                  Top = 20
                  Width = 133
                  Height = 13
                  Caption = 'Pasta dos Pedidos Enviados'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtPDCC_CAMINHO_PEDIDO_ENVIADO: TJvDBComboEdit
                  Left = 10
                  Top = 36
                  Width = 447
                  Height = 21
                  DataField = 'PDCC_CAMINHO_PEDIDO_ENVIADO'
                  DataSource = DMPedidoCompra.dsPEDIDO_COMPRA_CONF
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ImageKind = ikEllipsis
                  ParentFont = False
                  TabOrder = 0
                  OnButtonClick = dbedtPDCC_CAMINHO_PEDIDO_ENVIADOButtonClick
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 320
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 272
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 168
    Top = 400
    PixelsPerInch = 96
  end
  object JvSelectDirectory: TJvSelectDirectory
    ClassicDialog = False
    Left = 200
    Top = 264
  end
end
