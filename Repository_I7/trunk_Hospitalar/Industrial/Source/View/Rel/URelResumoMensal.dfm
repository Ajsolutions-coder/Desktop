inherited FrmRelResumoMensal: TFrmRelResumoMensal
  Caption = 'Relat'#243'rio de Resumo Mensal'
  ClientHeight = 187
  ClientWidth = 393
  ExplicitWidth = 399
  ExplicitHeight = 216
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 141
    Width = 393
    ExplicitTop = 124
    ExplicitWidth = 393
    inherited btnCancelar: TBitBtn
      Left = 132
      ExplicitLeft = 132
    end
    inherited btnConfirmar: TBitBtn
      Left = 260
      OnClick = btnConfirmarClick
      ExplicitLeft = 260
    end
  end
  inherited pnlDados: TPanel
    Width = 393
    Height = 141
    ExplicitWidth = 393
    ExplicitHeight = 124
    inherited pgcManutencao: TPageControl
      Width = 389
      Height = 137
      ExplicitWidth = 389
      ExplicitHeight = 120
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 381
        ExplicitHeight = 92
        inherited pnlFiltros: TPanel
          Width = 381
          Height = 109
          ExplicitLeft = 56
          ExplicitTop = 64
          ExplicitWidth = 381
          ExplicitHeight = 92
          object lbl1: TLabel
            Left = 2
            Top = 76
            Width = 377
            Height = 31
            Align = alBottom
            Alignment = taCenter
            AutoSize = False
            Caption = 
              'S'#227'o listados todos os recebimentos, inclusive os boletos. Ao com' +
              'parar com o relat'#243'rio de contas a receber, lembrar de listar os ' +
              'boletos tamb'#233'm.'
            Layout = tlCenter
            WordWrap = True
            ExplicitTop = 79
          end
          object grpPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 0
            Top = 4
            Width = 241
            Height = 70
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
            object Label3: TLabel
              Left = 10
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
            object Label4: TLabel
              Left = 118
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
              Left = 10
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
            end
            object edtDataFinal: TJvDateEdit
              Left = 118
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
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 247
            Top = 4
            Width = 122
            Height = 70
            Caption = '| Data Base |'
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
            object Label1: TLabel
              Left = 10
              Top = 22
              Width = 49
              Height = 13
              Caption = 'Data Base'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDataBase: TJvDateEdit
              Left = 10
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
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 381
        ExplicitHeight = 92
        inherited pnlConfRDPrint: TPanel
          Width = 381
          Height = 109
          ExplicitWidth = 381
          ExplicitHeight = 92
          inherited chkRemalina: TCheckBox
            Left = 151
            Top = 16
            ExplicitLeft = 151
            ExplicitTop = 16
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 544
    Top = 24
  end
end
