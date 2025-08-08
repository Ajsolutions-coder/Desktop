inherited frmRelSuprimentoSangria: TfrmRelSuprimentoSangria
  Caption = 'Relat'#243'rio Suprimento/Sangria'
  ClientHeight = 162
  ClientWidth = 420
  ExplicitWidth = 426
  ExplicitHeight = 191
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 116
    Width = 420
    inherited btnCancelar: TBitBtn
      Left = 161
      ExplicitLeft = 161
    end
    inherited btnConfirmar: TBitBtn
      Left = 287
      OnClick = btnConfirmarClick
    end
  end
  inherited pnlDados: TPanel
    Width = 420
    Height = 116
    inherited pgcManutencao: TPageControl
      Width = 416
      Height = 112
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlFiltros: TPanel
          Width = 408
          Height = 84
          object pnl5: TPanel
            Left = 2
            Top = 2
            Width = 404
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitLeft = 4
            ExplicitTop = 10
            ExplicitWidth = 616
            object grpDataEmissao: TGroupBox
              AlignWithMargins = True
              Left = 163
              Top = 7
              Width = 234
              Height = 69
              Align = alClient
              Caption = '| Data Emiss'#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitLeft = 365
              ExplicitWidth = 244
              object lbl4: TLabel
                Left = 10
                Top = 23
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
              object lbl5: TLabel
                Left = 119
                Top = 23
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
              object edtEmissaoInicial: TJvDateEdit
                Left = 10
                Top = 39
                Width = 104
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
              object edtEmissaoFinal: TJvDateEdit
                Left = 119
                Top = 39
                Width = 104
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
              Width = 150
              Height = 69
              Align = alLeft
              Caption = '| Tipo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbTipo: TJvComboBox
                Left = 10
                Top = 32
                Width = 130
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
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'SANGRIA'
                  'SUPRIMENTO')
                ItemIndex = 0
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlConfRDPrint: TPanel
          Width = 408
          Height = 84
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
