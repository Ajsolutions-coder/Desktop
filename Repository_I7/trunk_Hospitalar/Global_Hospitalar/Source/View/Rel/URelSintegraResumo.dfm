inherited frmRelSintegraResumo: TfrmRelSintegraResumo
  Caption = 'Relt'#243'rio Resumo Sintegra'
  ClientHeight = 248
  ClientWidth = 266
  ExplicitWidth = 272
  ExplicitHeight = 277
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 202
    Width = 266
    ExplicitTop = 202
    ExplicitWidth = 266
    inherited btnCancelar: TBitBtn
      Left = 9
      ExplicitLeft = 9
    end
    inherited btnConfirmar: TBitBtn
      Left = 137
      OnClick = btnConfirmarClick
      ExplicitLeft = 137
    end
  end
  inherited pnlDados: TPanel
    Width = 266
    Height = 202
    ExplicitWidth = 266
    ExplicitHeight = 202
    inherited pgcManutencao: TPageControl
      Width = 262
      Height = 198
      ExplicitWidth = 262
      ExplicitHeight = 198
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 254
        ExplicitHeight = 170
        inherited pnlFiltros: TPanel
          Width = 254
          Height = 170
          ExplicitWidth = 254
          ExplicitHeight = 170
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 250
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpFiltro: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 150
              Height = 69
              Align = alLeft
              Caption = '| Filtrar por |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbFiltro: TJvComboBox
                Left = 10
                Top = 32
                Width = 130
                Height = 19
                Style = csOwnerDrawVariable
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'ENTRADAS'
                Items.Strings = (
                  'ENTRADAS'
                  'SA'#205'DAS'
                  'CUPONS'
                  'CUPONS + SA'#205'DAS'
                  'NFC-E')
                ItemIndex = 0
              end
            end
            object grpCFOP: TGroupBox
              AlignWithMargins = True
              Left = 163
              Top = 7
              Width = 80
              Height = 69
              Align = alRight
              Caption = '| CFOP |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtCFOP: TcxTextEdit
                Left = 10
                Top = 31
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
                Width = 60
              end
            end
          end
          object pnl3: TPanel
            Left = 2
            Top = 85
            Width = 250
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 236
              Height = 69
              Align = alClient
              Caption = '| Per'#237'odo da consulta |'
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
              TabOrder = 0
              object lbl3: TLabel
                Left = 11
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
              object lbl4: TLabel
                Left = 122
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
                Width = 105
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
                Left = 121
                Top = 37
                Width = 105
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
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 254
        ExplicitHeight = 170
        inherited pnlConfRDPrint: TPanel
          Width = 254
          Height = 170
          ExplicitWidth = 254
          ExplicitHeight = 170
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 428
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 428
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 428
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 288
    Top = 451
  end
end
