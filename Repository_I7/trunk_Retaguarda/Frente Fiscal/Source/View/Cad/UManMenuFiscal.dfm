inherited frmManMenuFiscal: TfrmManMenuFiscal
  Caption = 'Menu Fiscal'
  ClientHeight = 399
  ClientWidth = 647
  OnActivate = FormActivate
  ExplicitWidth = 653
  ExplicitHeight = 428
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 353
    Width = 647
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ExplicitTop = 353
    ExplicitWidth = 647
    object lblStatus: TLabel [0]
      Left = 10
      Top = 14
      Width = 373
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    inherited btnFechar: TBitBtn
      Left = 520
      Top = 5
      Height = 36
      ExplicitLeft = 520
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnCancelar: TBitBtn
      Left = 397
      Top = 5
      Height = 36
      ExplicitLeft = 397
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnConfirmar: TBitBtn
      Left = 520
      Top = 5
      Height = 36
      ExplicitLeft = 520
      ExplicitTop = 5
      ExplicitHeight = 36
    end
  end
  inherited pnlDados: TPanel
    Width = 647
    Height = 353
    ExplicitWidth = 647
    ExplicitHeight = 353
    inherited pgcManutencao: TPageControl
      Width = 643
      Height = 349
      ExplicitWidth = 643
      ExplicitHeight = 349
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Op'#231#245'es do Menu Fiscal'
        ExplicitWidth = 635
        ExplicitHeight = 321
        inherited pnlDadosPrincipais: TPanel
          Width = 635
          Height = 321
          ParentFont = False
          ExplicitWidth = 635
          ExplicitHeight = 321
          object pnlOpcao: TPanel
            Left = 2
            Top = 2
            Width = 316
            Height = 317
            Align = alLeft
            TabOrder = 0
            object grpOpcao: TGroupBox
              Left = 1
              Top = 1
              Width = 314
              Height = 167
              Align = alTop
              Caption = '| Escolha a op'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lblLX: TLabel
                Left = 7
                Top = 30
                Width = 56
                Height = 23
                Caption = '1 - LX'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblLMF: TLabel
                Left = 7
                Top = 63
                Width = 71
                Height = 23
                Caption = '2 - LMF'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblRegistro: TLabel
                Left = 7
                Top = 96
                Width = 229
                Height = 23
                Caption = '3 - Registro do PAF-ECF'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 82
                Top = 68
                Width = 77
                Height = 13
                Caption = '(Arquivo Cat52)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 7
                Top = 129
                Width = 192
                Height = 23
                Caption = '4 - Transf. de Mesas'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object seOpcaoRel: TSpinEdit
                Left = 244
                Top = 64
                Width = 60
                Height = 39
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -24
                Font.Name = 'Tahoma'
                Font.Style = []
                MaxLength = 1
                MaxValue = 4
                MinValue = 1
                ParentFont = False
                TabOrder = 0
                Value = 1
                OnChange = seOpcaoRelChange
              end
            end
            object grpTipoGeracao: TGroupBox
              Left = 1
              Top = 168
              Width = 314
              Height = 74
              Align = alTop
              Caption = '| Tipo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl4: TLabel
                Left = 10
                Top = 32
                Width = 110
                Height = 19
                Caption = '1 - Simplificada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label4: TLabel
                Left = 141
                Top = 32
                Width = 92
                Height = 19
                Caption = '2 - Completa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object seOpcaoTipo: TSpinEdit
                Left = 244
                Top = 22
                Width = 60
                Height = 39
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -24
                Font.Name = 'Tahoma'
                Font.Style = []
                MaxLength = 1
                MaxValue = 3
                MinValue = 1
                ParentFont = False
                TabOrder = 0
                Value = 1
              end
            end
            object grpDestino: TGroupBox
              Left = 1
              Top = 242
              Width = 314
              Height = 74
              Align = alTop
              Caption = '| Destino |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object lbl5: TLabel
                Left = 10
                Top = 33
                Width = 91
                Height = 19
                Caption = '1 - Impresso'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl6: TLabel
                Left = 151
                Top = 33
                Width = 81
                Height = 19
                Caption = '2 - Arquivo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object seOpcaoDestino: TSpinEdit
                Left = 241
                Top = 23
                Width = 60
                Height = 39
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -24
                Font.Name = 'Tahoma'
                Font.Style = []
                MaxLength = 1
                MaxValue = 3
                MinValue = 1
                ParentFont = False
                TabOrder = 0
                Value = 1
              end
            end
          end
          object pnlOpcoesMenu: TPanel
            Left = 318
            Top = 2
            Width = 315
            Height = 317
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 323
            ExplicitTop = 4
            object grpOpcaoIntervalo: TGroupBox
              Left = 1
              Top = 1
              Width = 313
              Height = 74
              Align = alTop
              Caption = '| Op'#231#227'o de Intervalo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl10: TLabel
                Left = 10
                Top = 33
                Width = 83
                Height = 19
                Caption = '1 - Por CRZ'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl11: TLabel
                Left = 151
                Top = 33
                Width = 86
                Height = 19
                Caption = '2 - Por Data'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object seOpcaoIntervalo: TSpinEdit
                Left = 241
                Top = 23
                Width = 60
                Height = 39
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -24
                Font.Name = 'Tahoma'
                Font.Style = []
                MaxLength = 1
                MaxValue = 3
                MinValue = 1
                ParentFont = False
                TabOrder = 0
                Value = 1
                OnChange = seOpcaoIntervaloChange
              end
            end
            object pnlCoo: TPanel
              Left = 1
              Top = 75
              Width = 313
              Height = 75
              Align = alTop
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object lbl7: TLabel
                Left = 144
                Top = 39
                Width = 21
                Height = 18
                Caption = 'at'#233
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl12: TLabel
                Left = 10
                Top = 10
                Width = 76
                Height = 19
                Caption = 'CRZ Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl13: TLabel
                Left = 169
                Top = 10
                Width = 67
                Height = 19
                Caption = 'CRZ Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object seCooInicial: TSpinEdit
                Left = 10
                Top = 32
                Width = 131
                Height = 33
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = []
                MaxLength = 6
                MaxValue = 999999
                MinValue = 1
                ParentFont = False
                TabOrder = 0
                Value = 1
              end
              object seCooFinal: TSpinEdit
                Left = 169
                Top = 32
                Width = 131
                Height = 33
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = []
                MaxLength = 6
                MaxValue = 999999
                MinValue = 1
                ParentFont = False
                TabOrder = 1
                Value = 1
              end
            end
            object pnlData: TPanel
              Left = 1
              Top = 150
              Width = 313
              Height = 75
              Align = alTop
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              object lbl1: TLabel
                Left = 144
                Top = 38
                Width = 21
                Height = 18
                Caption = 'at'#233
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl8: TLabel
                Left = 10
                Top = 10
                Width = 79
                Height = 19
                Caption = 'Data Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl9: TLabel
                Left = 169
                Top = 10
                Width = 70
                Height = 19
                Caption = 'Data Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDtInicial: TJvDateEdit
                Left = 10
                Top = 32
                Width = 129
                Height = 31
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDtFinal: TJvDateEdit
                Left = 169
                Top = 32
                Width = 131
                Height = 31
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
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
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 248
    Top = 456
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 464
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 176
    Top = 456
    PixelsPerInch = 96
  end
end
