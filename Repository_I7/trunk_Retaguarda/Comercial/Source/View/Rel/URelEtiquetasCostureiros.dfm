inherited FrmRelEtiquetasCostureiro: TFrmRelEtiquetasCostureiro
  Caption = 'FrmRelEtiquetasCostureiro'
  ClientHeight = 178
  ClientWidth = 292
  OnClose = FormClose
  ExplicitWidth = 298
  ExplicitHeight = 207
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 132
    Width = 292
    inherited btnCancelar: TBitBtn
      Left = 22
      ExplicitLeft = 22
    end
    inherited btnConfirmar: TBitBtn
      Left = 150
      OnClick = btnConfirmarClick
      ExplicitLeft = 150
    end
  end
  inherited pnlDados: TPanel
    Width = 292
    Height = 132
    inherited pgcManutencao: TPageControl
      Width = 288
      Height = 128
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlFiltros: TPanel
          Width = 280
          Height = 100
          object grpGondolaPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 7
            Top = 7
            Width = 258
            Height = 76
            Caption = 'Per'#237'odo'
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
            object Llbl3: TLabel
              Left = 5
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
            object Llbl4: TLabel
              Left = 135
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
              Left = 5
              Top = 37
              Width = 115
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
              Left = 135
              Top = 37
              Width = 115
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
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlConfRDPrint: TPanel
          Width = 280
          Height = 100
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 304
    Top = 376
  end
end
