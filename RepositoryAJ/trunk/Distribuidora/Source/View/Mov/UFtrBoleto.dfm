inherited FrmFtrBoleto: TFrmFtrBoleto
  Caption = 'Filtros de Boletos'
  ClientHeight = 331
  ClientWidth = 391
  ExplicitWidth = 403
  ExplicitHeight = 369
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 271
    Width = 391
    ExplicitTop = 270
    ExplicitWidth = 387
    inherited btnCancelar: TcxButton
      Left = 86
      LookAndFeel.SkinName = ''
      ExplicitLeft = 82
    end
    inherited btnConfirmar: TcxButton
      Left = 187
      LookAndFeel.SkinName = ''
      ExplicitLeft = 183
    end
    inherited btnFechar: TcxButton
      Left = 288
      LookAndFeel.SkinName = ''
      ExplicitLeft = 284
    end
  end
  inherited pnlDados: TPanel
    Width = 391
    Height = 271
    ExplicitWidth = 387
    ExplicitHeight = 270
    inherited pgcManutencao: TPageControl
      Width = 387
      Height = 267
      ExplicitWidth = 383
      ExplicitHeight = 266
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 379
        ExplicitHeight = 239
        inherited pnlDadosPrincipais: TPanel
          Width = 379
          Height = 239
          ExplicitWidth = 375
          ExplicitHeight = 238
          object pnlDados1: TPanel
            Left = 2
            Top = 2
            Width = 375
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitWidth = 371
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 129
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
                Width = 109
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
              Left = 258
              Top = 7
              Width = 112
              Height = 69
              Align = alLeft
              Caption = '| Documento |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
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
                Width = 95
              end
            end
            object grpRecebimento: TGroupBox
              AlignWithMargins = True
              Left = 142
              Top = 7
              Width = 110
              Height = 69
              Align = alLeft
              Caption = '| Recebimento |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtRecebimento: TcxTextEdit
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
          end
          object pnlDados3: TPanel
            Left = 2
            Top = 168
            Width = 375
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            ExplicitWidth = 371
            object grpData: TGroupBox
              AlignWithMargins = True
              Left = 123
              Top = 7
              Width = 246
              Height = 69
              Align = alLeft
              Caption = '| Informe o Per'#237'odo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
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
              Left = 7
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
              TabOrder = 0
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
          end
          object pnlDados2: TPanel
            Left = 2
            Top = 85
            Width = 375
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            ExplicitWidth = 371
            object grpOrigem: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 129
              Height = 69
              Align = alLeft
              Caption = '| Origem |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbOrigem: TJvComboBox
                Left = 10
                Top = 31
                Width = 109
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
            object grpCodigoOrigem: TGroupBox
              AlignWithMargins = True
              Left = 142
              Top = 7
              Width = 110
              Height = 69
              Align = alLeft
              Caption = '| C'#243'digo Origem |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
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
                Width = 95
              end
            end
            object grpRemessa: TGroupBox
              AlignWithMargins = True
              Left = 258
              Top = 7
              Width = 112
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
