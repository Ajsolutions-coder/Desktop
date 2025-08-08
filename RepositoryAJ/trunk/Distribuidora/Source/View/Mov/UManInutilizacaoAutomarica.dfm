inherited frmManInutilizacaoAutomatica: TfrmManInutilizacaoAutomatica
  Caption = 'Inutiliza'#231#227'o Autom'#225'tica de NFC-e'
  ClientHeight = 283
  ClientWidth = 310
  ExplicitWidth = 316
  ExplicitHeight = 312
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 237
    Width = 310
    ExplicitTop = 225
    ExplicitWidth = 465
    inherited btnFechar: TBitBtn
      Left = 177
      ExplicitLeft = 332
    end
    inherited btnCancelar: TBitBtn
      Left = 52
      ExplicitLeft = 207
    end
    inherited btnConfirmar: TBitBtn
      Left = 177
      ExplicitLeft = 332
    end
  end
  inherited pnlDados: TPanel
    Width = 310
    Height = 237
    ExplicitWidth = 465
    ExplicitHeight = 225
    inherited pgcManutencao: TPageControl
      Width = 306
      Height = 233
      ExplicitWidth = 461
      ExplicitHeight = 221
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 453
        ExplicitHeight = 193
        inherited pnlDadosPrincipais: TPanel
          Width = 298
          Height = 205
          ExplicitWidth = 453
          ExplicitHeight = 193
          object grpFiltro: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 288
            Height = 195
            Align = alClient
            Caption = '| Informe os filtros |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 443
            ExplicitHeight = 183
            object pnlTopo: TPanel
              AlignWithMargins = True
              Left = 5
              Top = 107
              Width = 278
              Height = 83
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 1
              ExplicitLeft = 2
              ExplicitTop = 98
              ExplicitWidth = 439
              object grpPerido: TGroupBox
                AlignWithMargins = True
                Left = 7
                Top = 7
                Width = 264
                Height = 69
                Align = alClient
                Caption = '| Informe o Per'#237'odo da Consulta |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                ExplicitLeft = 201
                ExplicitWidth = 231
                object lbl1: TLabel
                  Left = 10
                  Top = 17
                  Width = 27
                  Height = 13
                  Caption = 'Inicial'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl2: TLabel
                  Left = 135
                  Top = 17
                  Width = 22
                  Height = 13
                  Caption = 'Final'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtDataInicial: TJvDateEdit
                  Left = 10
                  Top = 32
                  Width = 119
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
                  Left = 135
                  Top = 32
                  Width = 119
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
            end
            object Panel1: TPanel
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 278
              Height = 83
              Align = alTop
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 0
              ExplicitLeft = 2
              ExplicitTop = 15
              ExplicitWidth = 439
              object grpSerie: TGroupBox
                AlignWithMargins = True
                Left = 7
                Top = 7
                Width = 68
                Height = 69
                Align = alLeft
                Caption = '| S'#233'rie |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object edtSerie: TcxTextEdit
                  Left = 10
                  Top = 32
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
                  Width = 48
                end
              end
              object grpPreVenda: TGroupBox
                AlignWithMargins = True
                Left = 81
                Top = 7
                Width = 190
                Height = 69
                Align = alClient
                Caption = '| N'#186' Pr'#233'-Venda |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                ExplicitLeft = 7
                ExplicitWidth = 188
                object lbl3: TLabel
                  Left = 10
                  Top = 17
                  Width = 27
                  Height = 13
                  Caption = 'Inicial'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label1: TLabel
                  Left = 100
                  Top = 17
                  Width = 22
                  Height = 13
                  Caption = 'Final'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPreVendaInicial: TcxTextEdit
                  Left = 10
                  Top = 32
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
                  Width = 84
                end
                object edtPreVendaFinal: TcxTextEdit
                  Left = 100
                  Top = 32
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
                  Width = 80
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 288
    Top = 384
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 200
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 88
    Top = 384
    PixelsPerInch = 96
  end
end
