object frmPedidos: TfrmPedidos
  Left = 0
  Top = 0
  Caption = 'Pedidos Whatsapp'
  ClientHeight = 467
  ClientWidth = 866
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 860
    Height = 461
    Align = alClient
    DataSource = BotDAO.ds_pedidos
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'PEDIDO_ID'
        Title.Caption = 'N'#250'mero'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PEDIDO_CLIENTE_FONE'
        Title.Caption = 'Celular'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PEDIDO_NOME_CLIENTE'
        Title.Caption = 'Nome'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PEDIDO_STATUS'
        Title.Caption = 'Status'
        Width = 93
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PEDIDO_FORMA_PGT'
        Title.Caption = 'Pagamento'
        Width = 114
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PEDIDO_VALOR_TOTAL'
        Title.Caption = 'Total'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PEDIDO_DATA'
        Title.Caption = 'Data'
        Width = 125
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PEDIDO_OBS'
        Title.Caption = 'OBS'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PEDIDO_LOCALENTREGA'
        Title.Caption = 'Local Entrega'
        Width = 200
        Visible = True
      end>
  end
end
