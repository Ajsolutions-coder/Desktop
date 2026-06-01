object FrmSplashAbertura: TFrmSplashAbertura
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'FrmSplashAbertura'
  ClientHeight = 278
  ClientWidth = 400
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  DesignSize = (
    400
    278)
  TextHeight = 13
  object JvGradient1: TJvGradient
    Left = 0
    Top = 247
    Width = 400
    Height = 31
    Style = grVertical
    StartColor = clWhite
    EndColor = clScrollBar
    ExplicitLeft = -1
    ExplicitTop = 0
    ExplicitHeight = 278
  end
  object lblMsg: TLabel
    Left = 0
    Top = 253
    Width = 399
    Height = 22
    Alignment = taCenter
    Anchors = [akLeft, akRight, akBottom]
    AutoSize = False
    Caption = 'Aguarde... Carregando as tabelas!'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    Layout = tlCenter
    ExplicitTop = 325
  end
  object imgRevenda: TImage
    Left = 0
    Top = 0
    Width = 400
    Height = 247
    Align = alTop
    Transparent = True
  end
  object fdmtbDADOS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 65528
    Top = 272
    object fdmtbDADOSID: TIntegerField
      FieldName = 'ID'
    end
    object fdmtbDADOSNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 300
    end
    object fdmtbDADOSCONF: TStringField
      DisplayLabel = 'Arquivo Conf'
      FieldName = 'CONF'
      Size = 300
    end
    object fdmtbDADOSPRINCIPAL: TStringField
      DisplayLabel = 'Principal'
      FieldName = 'PRINCIPAL'
      Size = 1
    end
  end
end
