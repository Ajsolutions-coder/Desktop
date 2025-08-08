object FrmScravUP: TFrmScravUP
  Left = 0
  Top = 0
  Caption = 'Chatbot delivery'
  ClientHeight = 454
  ClientWidth = 837
  Color = clScrollBar
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  DesignSize = (
    837
    454)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 47
    Width = 52
    Height = 21
    Caption = 'Bebidas'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -16
    Font.Name = 'Segoe UI Light'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 8
    Top = 235
    Width = 100
    Height = 21
    Caption = 'Pizzas/Lanches'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -16
    Font.Name = 'Segoe UI Light'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 416
    Top = 298
    Width = 121
    Height = 21
    Caption = 'Log atendimentos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -16
    Font.Name = 'Segoe UI Light'
    Font.Style = []
    ParentFont = False
  end
  object lblStatus: TLabel
    Left = 8
    Top = 4
    Width = 105
    Height = 37
    Caption = 'OFFLINE'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -27
    Font.Name = 'Segoe UI Light'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object SpeedButton1: TSpeedButton
    Left = 640
    Top = 14
    Width = 95
    Height = 29
    Caption = 'Iniciar servi'#231'o'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
    OnClick = SpeedButton1Click
  end
  object SpeedButton2: TSpeedButton
    Left = 343
    Top = 41
    Width = 67
    Height = 29
    Caption = 'Carregar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    OnClick = SpeedButton2Click
  end
  object SpeedButton4: TSpeedButton
    Left = 343
    Top = 231
    Width = 67
    Height = 29
    Caption = 'Carregar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    OnClick = SpeedButton4Click
  end
  object Image1: TImage
    Left = 416
    Top = 49
    Width = 402
    Height = 246
    Anchors = [akLeft, akTop, akRight, akBottom]
    Proportional = True
    Stretch = True
  end
  object SpeedButton3: TSpeedButton
    Left = 416
    Top = 14
    Width = 177
    Height = 29
    Caption = 'Carregar Tabela de Pre'#231'os'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    OnClick = SpeedButton3Click
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 76
    Width = 402
    Height = 143
    Color = clWhite
    DataSource = BotDAO.ds_bebida
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'BEBIDA_ID'
        Title.Caption = 'ID UP'
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'BEBIDA_ID_MENU'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Title.Alignment = taCenter
        Title.Caption = 'Menu'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BEBIDA_DESCRICAO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Title.Caption = 'Descri'#231#227'o'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BEBIDA_VALOR'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Title.Caption = 'Valor R$'
        Visible = True
      end>
  end
  object DBGrid2: TDBGrid
    Left = 8
    Top = 266
    Width = 402
    Height = 155
    Anchors = [akLeft, akTop, akBottom]
    DataSource = BotDAO.ds_pizza
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PIZZA_ID'
        Title.Caption = 'ID UP'
        Width = 58
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'PIZZA_ID_MENU'
        Title.Alignment = taCenter
        Title.Caption = 'Menu'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PIZZA_DESCRICAO'
        Title.Caption = 'Descri'#231#227'o'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PIZZA_VALORGRANDE'
        Title.Caption = 'Valor R$'
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'STATUS'
        Title.Alignment = taCenter
        Title.Caption = 'Divide'
        Width = 36
        Visible = True
      end>
  end
  object Memo1: TMemo
    Left = 416
    Top = 325
    Width = 402
    Height = 96
    ReadOnly = True
    TabOrder = 2
  end
  object cxLookupComboBox1: TcxLookupComboBox
    Left = 109
    Top = 45
    Properties.DropDownAutoSize = True
    Properties.KeyFieldNames = 'PGRU_ID'
    Properties.ListColumns = <
      item
        FieldName = 'PGRU_DESCRICAO'
      end>
    Properties.ListSource = DsGrupos
    Properties.ReadOnly = False
    EditValue = 0
    TabOrder = 3
    Width = 232
  end
  object cxLookupComboBox2: TcxLookupComboBox
    Left = 109
    Top = 236
    Properties.DropDownAutoSize = True
    Properties.KeyFieldNames = 'PGRU_ID'
    Properties.ListColumns = <
      item
        FieldName = 'PGRU_DESCRICAO'
      end>
    Properties.ListSource = DsGrupos
    Properties.ReadOnly = False
    EditValue = 0
    TabOrder = 4
    Width = 232
  end
  object Inject1: TInject
    InjectJS.AutoUpdateTimeOut = 10
    Config.AutoDelay = 0
    AjustNumber.LengthPhone = 8
    AjustNumber.DDIDefault = 55
    FormQrCodeType = Ft_Http
    OnGetUnReadMessages = Inject1GetUnReadMessages
    OnGetStatus = Inject1GetStatus
    OnConnected = Inject1Connected
    Left = 32
    Top = 128
  end
  object OpenPictureDialog1: TOpenPictureDialog
    Left = 184
    Top = 8
  end
  object MainMenu1: TMainMenu
    Left = 144
    Top = 8
    object Menu1: TMenuItem
      Caption = 'Menu'
      object Pedidoswhatsapp1: TMenuItem
        Caption = 'Pedidos Whatsapp'
        OnClick = Pedidoswhatsapp1Click
      end
      object Bloqueados1: TMenuItem
        Caption = 'Black List'
        OnClick = Bloqueados1Click
      end
      object Sai1: TMenuItem
        Caption = 'Sair'
        OnClick = Sai1Click
      end
    end
  end
  object Timer1: TTimer
    Interval = 15000
    Left = 32
    Top = 176
  end
  object RESTClient1: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://maps.googleapis.com/maps/api/distancematrix/json?origins' +
      '=Avenida%20doutor%20Aniceto%20Varej%C3%A3o,%201100,%20Piedade,%2' +
      '0Jabot%C3%A3o%20dos%20guararapes,%20Pernambuco&destinations=Rua%' +
      '20anequim,%20Bras%C3%ADlia%20Teimosa,%20Recife,%20Pernambuco&mod' +
      'e=driving&language=pt-BR&key=SUAKEY'
    Params = <>
    RaiseExceptionOn500 = False
    Left = 472
    Top = 280
  end
  object RESTResponse1: TRESTResponse
    Left = 472
    Top = 352
  end
  object RESTRequest1: TRESTRequest
    Client = RESTClient1
    Params = <>
    Response = RESTResponse1
    SynchronizedEvents = False
    Left = 592
    Top = 360
  end
  object RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter
    FieldDefs = <>
    Response = RESTResponse1
    Left = 592
    Top = 280
  end
  object DsGrupos: TDataSource
    DataSet = BotDAO.qry_grupos
    Left = 496
    Top = 168
  end
end
