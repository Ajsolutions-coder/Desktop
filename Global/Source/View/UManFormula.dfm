inherited FrmManFormula: TFrmManFormula
  Caption = 'Manuten'#231#227'o de F'#243'rmula'
  ClientHeight = 563
  ClientWidth = 616
  ExplicitWidth = 632
  ExplicitHeight = 602
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 503
    Width = 616
    ExplicitTop = 501
    ExplicitWidth = 616
    inherited btnCancelar: TcxButton
      Left = 311
      LookAndFeel.SkinName = ''
      ExplicitLeft = 311
    end
    inherited btnConfirmar: TcxButton
      Left = 412
      LookAndFeel.SkinName = ''
      ExplicitLeft = 412
    end
    inherited btnFechar: TcxButton
      Left = 513
      LookAndFeel.SkinName = ''
      ExplicitLeft = 513
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 616
    Height = 503
    ExplicitWidth = 616
    ExplicitHeight = 501
    inherited pgcManutencao: TPageControl
      Width = 612
      Height = 499
      ExplicitWidth = 612
      ExplicitHeight = 497
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 604
        ExplicitHeight = 471
        inherited pnlDadosPrincipais: TPanel
          Width = 604
          Height = 471
          ExplicitWidth = 604
          ExplicitHeight = 469
          object Label1: TLabel
            Left = 8
            Top = 8
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label2: TLabel
            Left = 225
            Top = 8
            Width = 26
            Height = 13
            Caption = 'T'#237'tulo'
            Color = clBtnFace
            FocusControl = dbedtFRM_TITULO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label21: TLabel
            Left = 107
            Top = 8
            Width = 31
            Height = 13
            Caption = 'Status'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtFRM_ID: TcxDBTextEdit
            Left = 8
            Top = 24
            DataBinding.DataField = 'FRM_ID'
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 93
          end
          object dbedtFRM_TITULO: TcxDBTextEdit
            Left = 225
            Top = 24
            DataBinding.DataField = 'FRM_TITULO'
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Color = clWhite
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 2
            Width = 363
          end
          object dbcbbFRM_STATUS: TJvDBComboBox
            Left = 107
            Top = 24
            Width = 112
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'FRM_STATUS'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'ATIVO'
              'INATIVO')
            ParentFont = False
            TabOrder = 1
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'A'
              'I')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object grpComandoSQL: TGroupBox
            Left = 2
            Top = 169
            Width = 600
            Height = 300
            Align = alBottom
            Anchors = [akLeft, akTop, akRight, akBottom]
            Caption = 
              '| Sql com retorno (VALOR)   -  Vari'#225'veis s'#227'o os campos da tabela' +
              ' onde f'#243'rmula ser'#225' usada '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
            ExplicitHeight = 298
            object dbmmoFRM_FORMULA: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'FRM_FORMULA'
              ParentFont = False
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              ExplicitHeight = 275
              Height = 277
              Width = 590
            end
          end
          object grpDescricaoDetalhada: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 51
            Width = 594
            Height = 115
            Align = alBottom
            Caption = '| Descri'#231#227'o Detalhada |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object dbmmoFRM_DESCRICAO: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'FRM_DESCRICAO'
              ParentFont = False
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              ExplicitHeight = 113
              Height = 92
              Width = 584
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
