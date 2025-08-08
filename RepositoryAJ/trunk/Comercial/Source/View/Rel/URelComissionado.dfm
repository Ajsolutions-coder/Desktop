inherited FrmRelComissionado: TFrmRelComissionado
  Caption = 'Relat'#243'rio de Comissionados.'
  ClientHeight = 166
  ClientWidth = 276
  ExplicitWidth = 282
  ExplicitHeight = 195
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 120
    Width = 276
    ExplicitTop = 120
    ExplicitWidth = 276
    inherited btnCancelar: TBitBtn
      Left = 15
      ExplicitLeft = 15
    end
    inherited btnConfirmar: TBitBtn
      Left = 143
      OnClick = btnConfirmarClick
      ExplicitLeft = 143
    end
  end
  inherited pnlDados: TPanel
    Width = 276
    Height = 120
    ExplicitWidth = 276
    ExplicitHeight = 120
    inherited pgcManutencao: TPageControl
      Width = 272
      Height = 116
      ExplicitWidth = 272
      ExplicitHeight = 116
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 264
        ExplicitHeight = 88
        inherited pnlFiltros: TPanel
          Width = 264
          Height = 88
          ExplicitWidth = 264
          ExplicitHeight = 88
          object grpPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 254
            Height = 78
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
            object lbl1: TLabel
              Left = 22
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
              Left = 130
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
              Left = 22
              Top = 37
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
              OnExit = edtDataInicialExit
            end
            object edtDataFinal: TJvDateEdit
              Left = 130
              Top = 37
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
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 264
        ExplicitHeight = 88
        inherited pnlConfRDPrint: TPanel
          Width = 264
          Height = 88
          ExplicitWidth = 264
          ExplicitHeight = 88
          inherited chkVisualizar: TCheckBox
            Top = 11
            ExplicitTop = 11
          end
          inherited chkZebrado: TCheckBox
            Top = 31
            ExplicitTop = 31
          end
          inherited chkRemalina: TCheckBox
            Top = 51
            ExplicitTop = 51
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    OnNewPage = RDprintNewPage
    Left = 120
    Top = 40
  end
end
