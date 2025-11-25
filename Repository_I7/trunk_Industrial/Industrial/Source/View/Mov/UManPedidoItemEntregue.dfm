inherited frmManPedidoItemEntregue: TfrmManPedidoItemEntregue
  Caption = 'Manuten'#231#227'o de Item de Pedido Venda Entregue'
  ClientHeight = 149
  ClientWidth = 734
  ExplicitWidth = 740
  ExplicitHeight = 178
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 103
    Width = 734
    ExplicitTop = 103
    ExplicitWidth = 734
    inherited btnFechar: TBitBtn
      Left = 602
      ExplicitLeft = 602
    end
    inherited btnCancelar: TBitBtn
      Left = 476
      ExplicitLeft = 476
    end
    inherited btnConfirmar: TBitBtn
      Left = 601
      ExplicitLeft = 601
    end
  end
  inherited pnlDados: TPanel
    Width = 734
    Height = 103
    ExplicitWidth = 734
    ExplicitHeight = 103
    inherited pgcManutencao: TPageControl
      Width = 730
      Height = 99
      ExplicitWidth = 730
      ExplicitHeight = 99
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 722
        ExplicitHeight = 71
        inherited pnlDadosPrincipais: TPanel
          Width = 722
          Height = 71
          ExplicitWidth = 722
          ExplicitHeight = 71
          object lbl50: TLabel
            Left = 311
            Top = 19
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl5: TLabel
            Left = 114
            Top = 19
            Width = 71
            Height = 13
            Caption = 'Qtde Entregue'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl2: TLabel
            Left = 10
            Top = 19
            Width = 64
            Height = 13
            Caption = 'Data Entrega'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 242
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
          object edtDescricao: TcxTextEdit
            Left = 311
            Top = 35
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 3
            Width = 400
          end
          object dbedtPEVE_QUANTIDADE: TJvDBCalcEdit
            Left = 114
            Top = 35
            Width = 121
            Height = 21
            DecimalPlaceRound = True
            DecimalPlaces = 3
            DisplayFormat = ',0.000'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            DecimalPlacesAlwaysShown = True
            DataField = 'PEVE_QUANTIDADE'
            DataSource = DMPedidoVenda.dsTB_PED_VENDA_ITEM_ENTREGUE
          end
          object dbedtPEVE_DATA_ENTREGA: TJvDBDateEdit
            Left = 10
            Top = 35
            Width = 98
            Height = 21
            DataField = 'PEVE_DATA_ENTREGA'
            DataSource = DMPedidoVenda.dsTB_PED_VENDA_ITEM_ENTREGUE
            CheckOnExit = True
            DefaultToday = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 0
            DisabledTextColor = clWindowText
          end
          object edtCodigo: TcxTextEdit
            Left = 242
            Top = 35
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 2
            Width = 63
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 208
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 128
    Top = 384
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 376
    PixelsPerInch = 96
  end
end
