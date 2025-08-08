object FrmRelatorios: TFrmRelatorios
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Escolha o relat'#243'rio'
  ClientHeight = 496
  ClientWidth = 585
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 0
    Width = 585
    Height = 496
    Align = alClient
    DataSource = DsRelatorios
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection]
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
        FieldName = 'CDARQUIVO'
        Title.Caption = 'C'#243'digo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOME'
        Title.Caption = 'Relat'#243'rio'
        Width = 399
        Visible = True
      end>
  end
  object DsRelatorios: TDataSource
    DataSet = Relatorios
    Left = 184
    Top = 64
  end
  object Relatorios: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select * from RELATORIOARQUIVO')
    Left = 256
    Top = 64
    object RelatoriosCDARQUIVO: TStringField
      FieldName = 'CDARQUIVO'
      Origin = 'CDARQUIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object RelatoriosNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 60
    end
  end
end
