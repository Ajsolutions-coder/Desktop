inherited FrmManImpressora: TFrmManImpressora
  Caption = 'Manuten'#231#227'o Impressora'
  ClientHeight = 197
  ClientWidth = 646
  ExplicitWidth = 658
  ExplicitHeight = 235
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 137
    Width = 646
    ExplicitTop = 160
    ExplicitWidth = 410
    inherited btnCancelar: TcxButton
      Left = 341
      LookAndFeel.SkinName = ''
      ExplicitLeft = 105
    end
    inherited btnConfirmar: TcxButton
      Left = 442
      LookAndFeel.SkinName = ''
      ExplicitLeft = 206
      ExplicitTop = 2
    end
    inherited btnFechar: TcxButton
      Left = 543
      LookAndFeel.SkinName = ''
      ExplicitLeft = 307
    end
  end
  inherited pnlDados: TPanel
    Width = 646
    Height = 137
    ExplicitWidth = 410
    ExplicitHeight = 160
    inherited pgcManutencao: TPageControl
      Width = 642
      Height = 133
      ExplicitWidth = 406
      ExplicitHeight = 156
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 634
        ExplicitHeight = 105
        inherited pnlDadosPrincipais: TPanel
          Width = 634
          Height = 105
          ExplicitWidth = 398
          ExplicitHeight = 128
          object Label3: TLabel
            Left = 10
            Top = 53
            Width = 54
            Height = 13
            Caption = 'Impressora'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl37: TLabel
            Left = 119
            Top = 10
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
          object Label2: TLabel
            Left = 246
            Top = 10
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtIMP_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 10
            Top = 10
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
          object dbedtIMP_ID: TcxDBTextEdit
            Left = 10
            Top = 26
            DataBinding.DataField = 'IMP_ID'
            DataBinding.DataSource = DMImpressora.dsTB_IMPRESSORA
            ParentFont = False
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
            Width = 103
          end
          object dbedtIMP_CAMINHO: TJvDBComboEdit
            Left = 10
            Top = 69
            Width = 613
            Height = 21
            CharCase = ecUpperCase
            DataField = 'IMP_CAMINHO'
            DataSource = DMImpressora.dsTB_IMPRESSORA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageIndex = 3
            Images = DMBase.ilOpcoes
            ParentFont = False
            TabOrder = 3
            OnButtonClick = dbedtIMP_CAMINHOButtonClick
          end
          object dbcbbIMP_STATUS: TJvDBComboBox
            Left = 119
            Top = 26
            Width = 121
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'IMP_STATUS'
            DataSource = DMImpressora.dsTB_IMPRESSORA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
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
          object dbedtIMP_DESCRICAO: TcxDBTextEdit
            Left = 246
            Top = 26
            DataBinding.DataField = 'IMP_DESCRICAO'
            DataBinding.DataSource = DMImpressora.dsTB_IMPRESSORA
            Properties.Alignment.Horz = taLeftJustify
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            Width = 377
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 264
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 312
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 368
    PixelsPerInch = 96
  end
end
