inherited frmURelAberturaFechamentoRCPEP3: TfrmURelAberturaFechamentoRCPEP3
  Caption = 'Imprimir Abertura e Fechamento RCPE'
  ClientHeight = 330
  ClientWidth = 595
  ExplicitWidth = 611
  ExplicitHeight = 369
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 284
    Width = 595
    ExplicitTop = 285
    ExplicitWidth = 599
    inherited btnCancelar: TBitBtn
      Left = 338
      ExplicitLeft = 338
    end
    inherited btnConfirmar: TBitBtn
      Left = 466
      OnClick = btnConfirmarClick
      ExplicitLeft = 466
    end
  end
  inherited pnlDados: TPanel
    Width = 595
    Height = 284
    ExplicitWidth = 599
    ExplicitHeight = 285
    inherited pgcManutencao: TPageControl
      Width = 595
      Height = 281
      ExplicitWidth = 595
      ExplicitHeight = 281
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 587
        ExplicitHeight = 253
        inherited pnlFiltros: TPanel
          Width = 587
          Height = 253
          ExplicitWidth = 587
          ExplicitHeight = 253
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 583
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpLivro: TGroupBox
              AlignWithMargins = True
              Left = 213
              Top = 7
              Width = 92
              Height = 69
              Align = alLeft
              Caption = '| N'#186' Livro |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtLivro: TcxCalcEdit
                Left = 10
                Top = 32
                EditValue = 0.000000000000000000
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 72
              end
            end
            object grpQtdeFolha: TGroupBox
              AlignWithMargins = True
              Left = 311
              Top = 7
              Width = 92
              Height = 69
              Align = alLeft
              Caption = '| Qtd Folhas |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object edtQtdeFolhas: TcxCalcEdit
                Left = 10
                Top = 32
                EditValue = 0.000000000000000000
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                OnExit = edtQtdeFolhasExit
                Width = 72
              end
            end
            object grpDataRCPE: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 200
              Height = 69
              Align = alLeft
              Caption = '| Data RCPE |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl4: TLabel
                Left = 10
                Top = 21
                Width = 43
                Height = 13
                Caption = 'Abertura'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 103
                Top = 21
                Width = 59
                Height = 13
                Caption = 'Fechamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataAbertura: TJvDateEdit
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
              object edtDataFechamento: TJvDateEdit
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
            object grpFolha: TGroupBox
              AlignWithMargins = True
              Left = 406
              Top = 7
              Width = 170
              Height = 69
              Align = alRight
              Caption = '| Folha |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object lbl1: TLabel
                Left = 10
                Top = 21
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 88
                Top = 22
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtFolhaInicial: TcxCalcEdit
                Left = 10
                Top = 37
                EditValue = 0.000000000000000000
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 72
              end
              object edtFolhafinal: TcxCalcEdit
                Left = 88
                Top = 37
                EditValue = 0.000000000000000000
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 1
                Width = 72
              end
            end
          end
          object pnl3: TPanel
            Left = 2
            Top = 168
            Width = 583
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grp2: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 569
              Height = 69
              Align = alClient
              Caption = '| Contador Respons'#225'vel |'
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
                565
                69)
              object Label2: TLabel
                Left = 10
                Top = 24
                Width = 27
                Height = 13
                Caption = 'Nome'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label3: TLabel
                Left = 418
                Top = 24
                Width = 19
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'CPF'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 422
              end
              object edtContador: TEdit
                Left = 10
                Top = 40
                Width = 402
                Height = 21
                Anchors = [akLeft, akTop, akRight]
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 406
              end
              object edtContadorCPF: TcxMaskEdit
                Left = 418
                Top = 40
                Anchors = [akTop, akRight]
                Properties.EditMask = '###.###.###-##'
                TabOrder = 1
                Text = '   .   .   -  '
                ExplicitLeft = 422
                Width = 137
              end
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 85
            Width = 579
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 2
            ExplicitWidth = 583
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 569
              Height = 69
              Align = alClient
              Caption = '| Respons'#225'vel Empresa |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                565
                69)
              object lbl3: TLabel
                Left = 10
                Top = 24
                Width = 27
                Height = 13
                Caption = 'Nome'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label1: TLabel
                Left = 418
                Top = 24
                Width = 19
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'CPF'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 336
              end
              object edtProprietario: TEdit
                Left = 10
                Top = 40
                Width = 402
                Height = 21
                Anchors = [akLeft, akTop, akRight]
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 406
              end
              object edtProprietarioCPF: TcxMaskEdit
                Left = 418
                Top = 40
                Anchors = [akTop, akRight]
                Properties.EditMask = '###.###.###-##'
                TabOrder = 1
                Text = '   .   .   -  '
                ExplicitLeft = 422
                Width = 137
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 583
        ExplicitHeight = 252
        inherited pnlConfRDPrint: TPanel
          Width = 587
          Height = 253
          ExplicitWidth = 587
          ExplicitHeight = 253
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
