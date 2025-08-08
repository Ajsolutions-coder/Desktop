inherited frmRelSaldoContasDiario: TfrmRelSaldoContasDiario
  Caption = 'Relat'#243'rio Saldo de Contas Di'#225'rio'
  ClientHeight = 248
  ClientWidth = 280
  ExplicitWidth = 286
  ExplicitHeight = 277
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 202
    Width = 280
    ExplicitTop = 119
    ExplicitWidth = 407
    inherited btnCancelar: TBitBtn
      Left = 19
      ExplicitLeft = 146
    end
    inherited btnConfirmar: TBitBtn
      Left = 147
      OnClick = btnConfirmarClick
      ExplicitLeft = 274
    end
  end
  inherited pnlDados: TPanel
    Width = 280
    Height = 202
    ExplicitWidth = 407
    ExplicitHeight = 119
    inherited pgcManutencao: TPageControl
      Width = 276
      Height = 198
      ExplicitWidth = 403
      ExplicitHeight = 115
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 395
        ExplicitHeight = 87
        inherited pnlFiltros: TPanel
          Width = 268
          Height = 170
          ExplicitWidth = 395
          ExplicitHeight = 87
          object pnlPeriodo: TPanel
            Left = 2
            Top = 2
            Width = 264
            Height = 83
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            TabOrder = 0
            ExplicitWidth = 391
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 8
              Top = 8
              Width = 248
              Height = 67
              Align = alClient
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
              TabOrder = 0
              ExplicitWidth = 249
              object lbl1: TLabel
                Left = 10
                Top = 22
                Width = 53
                Height = 13
                Caption = 'Data Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 128
                Top = 22
                Width = 48
                Height = 13
                Caption = 'Data Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 37
                Width = 111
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
                Left = 127
                Top = 37
                Width = 111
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
          object pnlDiversos: TPanel
            Left = 2
            Top = 85
            Width = 264
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            ExplicitWidth = 391
            object grpSaldoInicial: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 134
              Height = 69
              Align = alLeft
              Caption = '| Saldo Inicial |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object edtSaldoInicial: TJvCalcEdit
                Left = 10
                Top = 32
                Width = 114
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = False
              end
            end
            object grpSistema: TGroupBox
              AlignWithMargins = True
              Left = 148
              Top = 7
              Width = 109
              Height = 69
              Align = alRight
              Caption = '| Sistema |'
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
              TabOrder = 1
              ExplicitLeft = 146
              object cbbSistema: TJvComboBox
                Left = 10
                Top = 29
                Width = 88
                Height = 21
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'SIM'
                  'N'#195'O')
                ItemIndex = 0
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 395
        ExplicitHeight = 192
        inherited pnlConfRDPrint: TPanel
          Width = 268
          Height = 170
          ExplicitWidth = 395
          ExplicitHeight = 192
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 304
    Top = 368
  end
end
