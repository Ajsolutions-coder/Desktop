inherited frmRelVendasNayna: TfrmRelVendasNayna
  Caption = 'Relat'#243'rio de Vendas'
  ClientHeight = 250
  ClientWidth = 359
  ExplicitWidth = 365
  ExplicitHeight = 279
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 204
    Width = 359
    ExplicitTop = 204
    ExplicitWidth = 359
    inherited btnCancelar: TBitBtn
      Left = 101
      ExplicitLeft = 101
    end
    inherited btnConfirmar: TBitBtn
      Left = 226
      OnClick = btnConfirmarClick
      ExplicitLeft = 226
    end
  end
  inherited pnlDados: TPanel
    Width = 359
    Height = 204
    ExplicitWidth = 359
    ExplicitHeight = 204
    inherited pgcManutencao: TPageControl
      Width = 355
      Height = 200
      ExplicitWidth = 355
      ExplicitHeight = 200
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 347
        ExplicitHeight = 172
        inherited pnlFiltros: TPanel
          Width = 347
          Height = 172
          ExplicitWidth = 347
          ExplicitHeight = 172
          object pnlDadosPrincipais: TPanel
            Left = 2
            Top = 2
            Width = 343
            Height = 168
            Align = alClient
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object pnl1: TPanel
              Left = 1
              Top = 1
              Width = 341
              Height = 83
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 0
              object grpEmpresa: TGroupBox
                AlignWithMargins = True
                Left = 7
                Top = 7
                Width = 327
                Height = 69
                Align = alClient
                Caption = '| Empresa |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object cbbEmpresa: TcxLookupComboBox
                  Left = 10
                  Top = 32
                  ParentFont = False
                  Properties.ImmediatePost = True
                  Properties.KeyFieldNames = 'EMP_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'EMP_FANTASIA'
                    end>
                  Properties.ListOptions.SyncMode = True
                  Properties.ListSource = DMEmpresa.dsLISTA_EMPRESA
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  Width = 306
                end
              end
            end
            object pnl2: TPanel
              Left = 1
              Top = 84
              Width = 341
              Height = 83
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 1
              object grpPeriodo: TGroupBox
                AlignWithMargins = True
                Left = 131
                Top = 7
                Width = 203
                Height = 69
                Align = alRight
                Caption = '| Informe o per'#237'odo da consulta |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 3
                Padding.Top = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ParentFont = False
                TabOrder = 1
                object lbl1: TLabel
                  Left = 10
                  Top = 22
                  Width = 53
                  Height = 13
                  Caption = 'Data Inicial'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl2: TLabel
                  Left = 104
                  Top = 22
                  Width = 48
                  Height = 13
                  Caption = 'Data Final'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtDataInicial: TJvDateEdit
                  Left = 10
                  Top = 37
                  Width = 88
                  Height = 21
                  CheckOnExit = True
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowNullDate = False
                  TabOrder = 0
                end
                object edtDataFinal: TJvDateEdit
                  Left = 104
                  Top = 37
                  Width = 88
                  Height = 21
                  CheckOnExit = True
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowNullDate = False
                  TabOrder = 1
                end
              end
              object grpTipo: TGroupBox
                AlignWithMargins = True
                Left = 7
                Top = 7
                Width = 118
                Height = 69
                Align = alLeft
                Caption = '| Escolha |'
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
                object cbbEscolha: TJvComboBox
                  Left = 10
                  Top = 34
                  Width = 96
                  Height = 19
                  Style = csOwnerDrawVariable
                  CharCase = ecUpperCase
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 13
                  ParentFont = False
                  TabOrder = 0
                  Text = 'GRUPO'
                  Items.Strings = (
                    'GRUPO'
                    'MARCA')
                  ItemIndex = 0
                end
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 347
        ExplicitHeight = 172
        inherited pnlConfRDPrint: TPanel
          Width = 347
          Height = 172
          ExplicitWidth = 347
          ExplicitHeight = 172
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    OnNewPage = RDprintNewPage
    Left = 248
    Top = 65520
  end
end
