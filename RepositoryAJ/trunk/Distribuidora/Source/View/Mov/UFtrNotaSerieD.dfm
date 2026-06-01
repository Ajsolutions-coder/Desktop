inherited frmFtrNotaSerieD: TfrmFtrNotaSerieD
  Caption = 'Filtros de Notas S'#233'rie D'
  ClientHeight = 181
  ClientWidth = 455
  ExplicitWidth = 471
  ExplicitHeight = 220
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 121
    Width = 455
    ExplicitTop = 105
    ExplicitWidth = 455
    inherited btnCancelar: TcxButton
      Left = 150
      LookAndFeel.SkinName = ''
      ExplicitLeft = 150
    end
    inherited btnConfirmar: TcxButton
      Left = 251
      LookAndFeel.SkinName = ''
      ExplicitLeft = 251
    end
    inherited btnFechar: TcxButton
      Left = 352
      LookAndFeel.SkinName = ''
      ExplicitLeft = 352
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 455
    Height = 121
    ExplicitWidth = 455
    ExplicitHeight = 105
    inherited pgcManutencao: TPageControl
      Width = 451
      Height = 117
      ExplicitWidth = 451
      ExplicitHeight = 101
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 443
        ExplicitHeight = 89
        inherited pnlDadosPrincipais: TPanel
          Width = 443
          Height = 89
          ExplicitWidth = 443
          ExplicitHeight = 73
          object pnlDiversos: TPanel
            Left = 2
            Top = 2
            Width = 439
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpNumero: TGroupBox
              AlignWithMargins = True
              Left = 119
              Top = 7
              Width = 105
              Height = 69
              Align = alLeft
              Caption = '| N'#250'mero |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtNumero: TcxTextEdit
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
                Width = 85
              end
            end
            object grpDataEmissao: TGroupBox
              AlignWithMargins = True
              Left = 230
              Top = 7
              Width = 202
              Height = 69
              Align = alRight
              Caption = '| Data Venda |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object lbl1: TLabel
                Left = 10
                Top = 22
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
                Left = 104
                Top = 22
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
                Top = 38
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
              object edtEmissaoFinal: TJvDateEdit
                Left = 104
                Top = 38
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
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 106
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
                Top = 32
                Width = 86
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
                  'ATIVO'
                  'CANCELADO')
                ItemIndex = 0
              end
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
