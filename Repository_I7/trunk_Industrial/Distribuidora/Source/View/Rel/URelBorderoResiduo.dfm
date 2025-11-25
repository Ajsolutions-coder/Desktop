inherited frmRelBorderoResiduo: TfrmRelBorderoResiduo
  Caption = 'Relat'#243'rio Border'#244' Res'#237'duo'
  ClientHeight = 248
  ClientWidth = 260
  ExplicitWidth = 266
  ExplicitHeight = 277
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 202
    Width = 260
    ExplicitTop = 202
    ExplicitWidth = 260
    inherited btnCancelar: TBitBtn
      Left = 6
      ExplicitLeft = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 130
      Width = 124
      OnClick = btnConfirmarClick
      ExplicitLeft = 130
      ExplicitWidth = 124
    end
  end
  inherited pnlDados: TPanel
    Width = 260
    Height = 202
    ExplicitWidth = 260
    ExplicitHeight = 202
    inherited pgcManutencao: TPageControl
      Width = 256
      Height = 198
      ExplicitWidth = 256
      ExplicitHeight = 198
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 248
        ExplicitHeight = 170
        inherited pnlFiltros: TPanel
          Width = 248
          Height = 170
          ExplicitWidth = 248
          ExplicitHeight = 170
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 244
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
              Width = 112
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
                Width = 92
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
                Text = 'ATIVOS'
                Items.Strings = (
                  'ATIVOS'
                  'CANCELADOS')
                ItemIndex = 0
              end
            end
            object grpTipo: TGroupBox
              AlignWithMargins = True
              Left = 125
              Top = 7
              Width = 112
              Height = 69
              Align = alRight
              Caption = '| Tipo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbTipo: TJvComboBox
                Left = 10
                Top = 32
                Width = 92
                Height = 21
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
                  'DUPLICATAS'
                  'CR'#201'DITOS'
                  'JUROS')
                ItemIndex = 0
              end
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 85
            Width = 244
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpDataEmissao: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 230
              Height = 69
              Align = alClient
              Caption = '| Data da Baixa |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl1: TLabel
                Left = 10
                Top = 19
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Color = clNavy
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 118
                Top = 19
                Width = 22
                Height = 13
                Caption = 'Final'
                Color = clNavy
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 35
                Width = 102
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
                Top = 35
                Width = 102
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
        ExplicitWidth = 248
        ExplicitHeight = 170
        inherited pnlConfRDPrint: TPanel
          Width = 248
          Height = 170
          ExplicitWidth = 248
          ExplicitHeight = 170
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 264
    Top = 355
  end
end
