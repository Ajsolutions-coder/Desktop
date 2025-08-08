inherited frmManAgendamentoConfig: TfrmManAgendamentoConfig
  Caption = 'Configura Agendamento'
  ClientHeight = 181
  ClientWidth = 293
  ExplicitWidth = 299
  ExplicitHeight = 210
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 135
    Width = 293
    ExplicitTop = 135
    ExplicitWidth = 293
    inherited btnFechar: TBitBtn
      Left = 160
      ExplicitLeft = 160
    end
    inherited btnCancelar: TBitBtn
      Left = 35
      ExplicitLeft = 35
    end
    inherited btnConfirmar: TBitBtn
      Left = 160
      ExplicitLeft = 160
    end
  end
  inherited pnlDados: TPanel
    Width = 293
    Height = 135
    ExplicitWidth = 293
    ExplicitHeight = 135
    inherited pgcManutencao: TPageControl
      Width = 289
      Height = 131
      ExplicitWidth = 289
      ExplicitHeight = 131
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 281
        ExplicitHeight = 103
        inherited pnlDadosPrincipais: TPanel
          Width = 281
          Height = 103
          ExplicitWidth = 281
          ExplicitHeight = 103
          object lblIntervalo: TLabel
            Left = 187
            Top = 57
            Width = 82
            Height = 13
            Alignment = taCenter
            Caption = 'Intervalo Min'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lblHoraFinal: TLabel
            Left = 99
            Top = 57
            Width = 48
            Height = 13
            Caption = 'Hora Final'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lblHoraIni: TLabel
            Left = 10
            Top = 57
            Width = 53
            Height = 13
            Caption = 'Hora Inicial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl1: TLabel
            Left = 10
            Top = 14
            Width = 74
            Height = 13
            Caption = 'Tipo Calend'#225'rio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl2: TLabel
            Left = 187
            Top = 2
            Width = 82
            Height = 51
            Alignment = taCenter
            AutoSize = False
            Caption = 'A visualiza'#231#227'o ser'#225' melhor com intervalo de 60 minutos.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            WordWrap = True
          end
          object dbedtAGC_HORA_INICIAL: TcxDBTimeEdit
            Left = 10
            Top = 73
            DataBinding.DataField = 'AGC_HORA_INICIAL'
            DataBinding.DataSource = DMAgendamento.dsTB_AGENDAMENTO_CONF
            ParentFont = False
            Properties.TimeFormat = tfHourMin
            Properties.ValidateOnEnter = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
            Width = 83
          end
          object dbedtAGC_HORA_FINAL: TcxDBTimeEdit
            Left = 99
            Top = 73
            DataBinding.DataField = 'AGC_HORA_FINAL'
            DataBinding.DataSource = DMAgendamento.dsTB_AGENDAMENTO_CONF
            ParentFont = False
            Properties.TimeFormat = tfHourMin
            Properties.ValidateOnEnter = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 2
            Width = 82
          end
          object edtAGC_HORA_INTERVALO: TJvDBSpinEdit
            Left = 187
            Top = 73
            Width = 82
            Height = 21
            DisplayFormat = '#0'
            Decimal = 0
            EditorEnabled = False
            Increment = 15.000000000000000000
            MaxValue = 1000.000000000000000000
            MinValue = 15.000000000000000000
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            DataField = 'AGC_HORA_INTERVALO'
            DataSource = DMAgendamento.dsTB_AGENDAMENTO_CONF
          end
          object dbcbbAGC_TIPO: TJvDBComboBox
            Left = 10
            Top = 30
            Width = 114
            Height = 21
            Style = csOwnerDrawVariable
            DataField = 'AGC_TIPO'
            DataSource = DMAgendamento.dsTB_AGENDAMENTO_CONF
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'DIA'
              'SEMANA'
              'M'#202'S'
              'ANO'
              'GRADE')
            ParentFont = False
            TabOrder = 0
            Values.Strings = (
              'DIA'
              'WEEK'
              'MES'
              'ANO'
              'GRADE')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
            OnChange = dbcbbAGC_TIPOChange
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 261
    Top = 347
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 345
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 46
    Top = 342
    PixelsPerInch = 96
  end
end
