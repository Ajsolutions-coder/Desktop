inherited frmRelOrdemProducaoSintetico: TfrmRelOrdemProducaoSintetico
  Caption = 'Relat'#243'rio Ordem Produ'#231#227'o'
  ClientHeight = 166
  ClientWidth = 346
  ExplicitWidth = 352
  ExplicitHeight = 195
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 120
    Width = 346
    ExplicitTop = 120
    ExplicitWidth = 346
    inherited btnCancelar: TBitBtn
      Left = 89
      ExplicitLeft = 89
    end
    inherited btnConfirmar: TBitBtn
      Left = 213
      OnClick = btnConfirmarClick
      ExplicitLeft = 213
    end
  end
  inherited pnlDados: TPanel
    Width = 346
    Height = 120
    ExplicitWidth = 346
    ExplicitHeight = 120
    inherited pgcManutencao: TPageControl
      Width = 342
      Height = 116
      ExplicitWidth = 342
      ExplicitHeight = 116
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 334
        ExplicitHeight = 88
        inherited pnlFiltros: TPanel
          Width = 334
          Height = 88
          ExplicitWidth = 334
          ExplicitHeight = 88
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 330
            Height = 83
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpRelatorio: TGroupBox
              AlignWithMargins = True
              Left = 8
              Top = 8
              Width = 107
              Height = 67
              Align = alLeft
              Caption = '| Tipo |'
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
              TabOrder = 0
              DesignSize = (
                107
                67)
              object cbbTipo: TJvComboBox
                Left = 10
                Top = 34
                Width = 85
                Height = 19
                Style = csOwnerDrawVariable
                Anchors = [akLeft, akTop, akRight]
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'SINTETICO'
                Items.Strings = (
                  'SINTETICO'
                  'ANALITICO'
                  'PRODUZIDO')
                ItemIndex = 0
              end
            end
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 121
              Top = 8
              Width = 200
              Height = 67
              Align = alLeft
              Caption = 'Per'#237'odo da consulta |'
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
              object lbl1: TLabel
                Left = 10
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
              object lbl2: TLabel
                Left = 103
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
                Width = 87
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
                Left = 103
                Top = 37
                Width = 87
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
        ExplicitWidth = 334
        ExplicitHeight = 88
        inherited pnlConfRDPrint: TPanel
          Width = 334
          Height = 88
          ExplicitWidth = 334
          ExplicitHeight = 88
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 304
    Top = 384
  end
end
