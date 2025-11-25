inherited frmManCadProdutoRapido: TfrmManCadProdutoRapido
  Caption = 'Cadastro de Produto R'#225'pido'
  ClientHeight = 262
  ClientWidth = 612
  ExplicitWidth = 618
  ExplicitHeight = 291
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 216
    Width = 612
    ExplicitTop = 216
    ExplicitWidth = 910
    inherited btnFechar: TBitBtn
      Left = 479
      ExplicitLeft = 777
    end
    inherited btnCancelar: TBitBtn
      Left = 354
      ExplicitLeft = 652
    end
    inherited btnConfirmar: TBitBtn
      Left = 479
      ExplicitLeft = 777
    end
  end
  inherited pnlDados: TPanel
    Width = 612
    Height = 216
    ExplicitWidth = 910
    ExplicitHeight = 216
    inherited pgcManutencao: TPageControl
      Width = 608
      Height = 212
      ExplicitWidth = 906
      ExplicitHeight = 212
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 898
        ExplicitHeight = 184
        inherited pnlDadosPrincipais: TPanel
          Width = 600
          Height = 184
          ExplicitWidth = 898
          ExplicitHeight = 184
          object pnlTopoEsquerda: TPanel
            Left = 2
            Top = 2
            Width = 596
            Height = 180
            Align = alClient
            BevelOuter = bvNone
            Caption = 'pnlTopoEsquerda'
            ShowCaption = False
            TabOrder = 0
            ExplicitWidth = 894
            object grpDadosProduto: TGroupBox
              Tag = 1
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 590
              Height = 174
              Align = alTop
              Caption = '| Dados Produto |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 67
              ExplicitTop = -2
              object lbl36: TLabel
                Left = 10
                Top = 79
                Width = 46
                Height = 13
                Caption = 'Descri'#231#227'o'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl41: TLabel
                Left = 10
                Top = 36
                Width = 33
                Height = 13
                Caption = 'C'#243'digo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl44: TLabel
                Left = 10
                Top = 122
                Width = 60
                Height = 13
                Caption = 'Pre'#231'o Venda'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label1: TLabel
                Left = 137
                Top = 36
                Width = 82
                Height = 13
                Caption = 'C'#243'digo de Barras'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtCodigo: TcxTextEdit
                Left = 10
                Top = 52
                Enabled = False
                TabOrder = 0
                Width = 121
              end
              object edtDescricao: TcxTextEdit
                Left = 10
                Top = 95
                Properties.CharCase = ecUpperCase
                TabOrder = 1
                Width = 570
              end
              object edtPrecoVenda: TJvCalcEdit
                Left = 10
                Top = 138
                Width = 121
                Height = 21
                DisplayFormat = ',0.00'
                TabOrder = 2
                DecimalPlacesAlwaysShown = False
              end
              object edtBarras: TcxTextEdit
                Left = 137
                Top = 52
                Enabled = False
                StyleDisabled.TextColor = clBtnText
                TabOrder = 3
                Width = 160
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 80
    Top = 432
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 480
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 80
    Top = 536
    PixelsPerInch = 96
  end
end
