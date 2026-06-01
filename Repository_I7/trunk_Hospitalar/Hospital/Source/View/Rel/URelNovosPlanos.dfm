inherited frmRelNovosPlanos: TfrmRelNovosPlanos
  Caption = 'Relat'#243'rio de Novos Planos'
  ClientHeight = 171
  ClientWidth = 391
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 407
  ExplicitHeight = 210
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 111
    Width = 391
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 111
    ExplicitWidth = 391
    inherited btnCancelar: TBitBtn
      Left = 145
      DoubleBuffered = True
      ExplicitLeft = 145
      ExplicitTop = 2
    end
    inherited btnConfirmar: TBitBtn
      Left = 267
      DoubleBuffered = True
      OnClick = btnConfirmarClick
      ExplicitLeft = 273
      ExplicitTop = 0
    end
    object chkDependentes: TCheckBox
      Left = 14
      Top = 24
      Width = 118
      Height = 17
      Caption = 'Listar Dependentes'
      TabOrder = 2
    end
  end
  inherited pnlDados: TPanel
    Width = 391
    Height = 111
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 391
    ExplicitHeight = 111
    inherited pgcManutencao: TPageControl
      Width = 387
      Height = 107
      ExplicitWidth = 387
      ExplicitHeight = 107
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 379
        ExplicitHeight = 79
        inherited pnlFiltros: TPanel
          Width = 379
          Height = 79
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 379
          ExplicitHeight = 79
          object grpPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 144
            Top = 5
            Width = 230
            Height = 69
            Align = alLeft
            Caption = '| Per'#237'odo do cadastro |'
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
              Left = 118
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
              Left = 11
              Top = 37
              Width = 101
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
              Left = 118
              Top = 37
              Width = 101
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
            Left = 5
            Top = 5
            Width = 133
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
              Width = 113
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
              Text = 'PARTICULAR'
              Items.Strings = (
                'PARTICULAR'
                'EMPRESARIAL')
              ItemIndex = 0
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 379
        ExplicitHeight = 79
        inherited pnlConfRDPrint: TPanel
          Width = 379
          Height = 79
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 379
          ExplicitHeight = 79
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
