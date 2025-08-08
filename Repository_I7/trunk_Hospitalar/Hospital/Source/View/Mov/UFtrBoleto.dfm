inherited FrmFtrBoleto: TFrmFtrBoleto
  Caption = 'Filtros de Boletos'
  ClientHeight = 248
  ClientWidth = 524
  ExplicitWidth = 530
  ExplicitHeight = 277
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 188
    Width = 524
    ExplicitTop = 202
    ExplicitWidth = 524
    inherited btnCancelar: TcxButton
      Left = 263
      LookAndFeel.SkinName = ''
      ExplicitLeft = 263
    end
    inherited btnConfirmar: TcxButton
      Left = 391
      LookAndFeel.SkinName = ''
      ExplicitLeft = 391
    end
    inherited btnFechar: TcxButton
      Left = 392
      LookAndFeel.SkinName = ''
      ExplicitLeft = 392
    end
  end
  inherited pnlDados: TPanel
    Width = 524
    Height = 188
    ExplicitWidth = 524
    ExplicitHeight = 202
    inherited pgcManutencao: TPageControl
      Width = 520
      Height = 184
      ExplicitWidth = 520
      ExplicitHeight = 198
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 512
        ExplicitHeight = 170
        inherited pnlDadosPrincipais: TPanel
          Width = 512
          Height = 156
          ExplicitWidth = 512
          ExplicitHeight = 170
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 508
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 125
              Height = 69
              Align = alLeft
              Caption = '| Status |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 31
                Width = 106
                Height = 22
                Style = csOwnerDrawFixed
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'ABERTOS'
                  'BAIXADOS'
                  'ENVIADO'
                  'DESCONTADOS'
                  'CANCELADOS')
                ItemIndex = 0
              end
            end
            object grpDocumento: TGroupBox
              AlignWithMargins = True
              Left = 138
              Top = 7
              Width = 110
              Height = 69
              Align = alLeft
              Caption = '| Documento |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtDocumento: TcxTextEdit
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
                Width = 90
              end
            end
            object grpOrigem: TGroupBox
              AlignWithMargins = True
              Left = 363
              Top = 7
              Width = 137
              Height = 69
              Align = alLeft
              Caption = '| Origem |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object cbbOrigem: TJvComboBox
                Left = 10
                Top = 31
                Width = 117
                Height = 22
                Style = csOwnerDrawFixed
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'VENDA'
                  'PDV')
                ItemIndex = 0
              end
            end
            object grpRemessa: TGroupBox
              AlignWithMargins = True
              Left = 254
              Top = 7
              Width = 103
              Height = 69
              Align = alLeft
              Caption = '| Remessa |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object edtRemessa: TcxTextEdit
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
                Width = 85
              end
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 85
            Width = 508
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpData: TGroupBox
              AlignWithMargins = True
              Left = 254
              Top = 6
              Width = 246
              Height = 69
              Caption = '| Informe o Per'#237'odo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object lbl3: TLabel
                Left = 10
                Top = 20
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
              object lbl4: TLabel
                Left = 126
                Top = 20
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
                Top = 36
                Width = 110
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
                Left = 126
                Top = 36
                Width = 110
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
            object grpTipoData: TGroupBox
              AlignWithMargins = True
              Left = 138
              Top = 7
              Width = 110
              Height = 69
              Align = alLeft
              Caption = '| Tipo Data |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbTipoData: TJvComboBox
                Left = 10
                Top = 31
                Width = 90
                Height = 22
                Style = csOwnerDrawFixed
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                Text = 'BAIXA'
                Items.Strings = (
                  'BAIXA'
                  'DOCUMENTO'
                  'VENCIMENTO')
                ItemIndex = 0
              end
            end
            object grpCodigoOrigem: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 125
              Height = 69
              Align = alLeft
              Caption = '| C'#243'digo Origem |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object edtOrigemID: TcxTextEdit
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
                Width = 96
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 664
    Top = 312
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 248
    Top = 368
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 376
    PixelsPerInch = 96
  end
end
