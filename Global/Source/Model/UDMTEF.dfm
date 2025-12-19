object DMTEF: TDMTEF
  Height = 681
  Width = 1016
  PixelsPerInch = 120
  object ACBrTEFD1: TACBrTEFD
    AutoFinalizarCupom = False
    EsperaSTS = 7
    CHQEmGerencial = True
    TEFPayGo.LogDebug = True
    TEFPayGo.ArqTemp = 'C:\PAYGO\REQ\intpos.tmp'
    TEFPayGo.ArqReq = 'C:\PAYGO\REQ\intpos.001'
    TEFPayGo.ArqSTS = 'C:\PAYGO\RESP\intpos.sts'
    TEFPayGo.ArqResp = 'C:\PAYGO\RESP\intpos.001'
    TEFPayGoWeb.SuportaViasDiferenciadas = True
    TEFPayGoWeb.UtilizaSaldoTotalVoucher = False
    TEFPayGoWeb.ConfirmarTransacoesPendentes = True
    TEFPayGoWeb.PerguntarCartaoDigitadoAposCancelarLeitura = False
    TEFPayGoWeb.OnExibeMenu = ACBrTEFD1PayGoWebExibeMenu
    TEFPayGoWeb.OnObtemCampo = ACBrTEFD1PayGoWebObtemCampo
    TEFPayGoWeb.OnExibeMensagem = ACBrTEFD1PayGoWebExibeMensagem
    TEFPayGoWeb.OnAguardaPinPad = ACBrTEFD1PayGoWebAguardaPinPad
    TEFPayGoWeb.OnAvaliarTransacaoPendente = ACBrTEFD1PayGoWebAvaliarTransacaoPendente
    TEFDial.ArqTemp = 'C:\TEF_DIAL\req\intpos.tmp'
    TEFDial.ArqReq = 'C:\TEF_DIAL\req\intpos.001'
    TEFDial.ArqSTS = 'C:\TEF_DIAL\resp\intpos.sts'
    TEFDial.ArqResp = 'C:\TEF_DIAL\resp\intpos.001'
    TEFDial.GPExeName = 'C:\TEF_DIAL\tef_dial.exe'
    TEFDisc.ArqTemp = 'C:\TEF_Disc\req\intpos.tmp'
    TEFDisc.ArqReq = 'C:\TEF_Disc\req\intpos.001'
    TEFDisc.ArqSTS = 'C:\TEF_Disc\resp\intpos.sts'
    TEFDisc.ArqResp = 'C:\TEF_Disc\resp\intpos.001'
    TEFDisc.GPExeName = 'C:\TEF_Disc\tef_Disc.exe'
    TEFHiper.ArqTemp = 'c:\HiperTEF\req\IntPos.tmp'
    TEFHiper.ArqReq = 'C:\HiperTEF\req\IntPos.001'
    TEFHiper.ArqSTS = 'C:\HiperTEF\resp\IntPos.sts'
    TEFHiper.ArqResp = 'C:\HiperTEF\resp\IntPos.001'
    TEFHiper.GPExeName = 'C:\HiperTEF\HiperTEF.exe'
    TEFCliSiTef.ArqLOG = 'CliSiTef.log'
    TEFCliSiTef.EnderecoIP = 'localhost'
    TEFCliSiTef.CodigoLoja = '00000000'
    TEFCliSiTef.NumeroTerminal = 'SE000001'
    TEFCliSiTef.OnExibeMenu = ACBrTEFD1CliSiTefExibeMenu
    TEFCliSiTef.OnObtemCampo = ACBrTEFD1CliSiTefObtemCampo
    TEFVeSPague.EnderecoIP = 'localhost'
    TEFVeSPague.Porta = '60906'
    TEFVeSPague.TemPendencias = False
    TEFVeSPague.TransacaoCRT = 'Cartao Vender'
    TEFVeSPague.TransacaoCHQ = 'Cheque Consultar'
    TEFVeSPague.TransacaoCNC = 'Administracao Cancelar'
    TEFVeSPague.TransacaoReImpressao = 'Administracao Reimprimir'
    TEFVeSPague.TransacaoPendente = 'Administracao Pendente'
    TEFGPU.ArqTemp = 'C:\TEF_GPU\req\intpos.tmp'
    TEFGPU.ArqReq = 'C:\TEF_GPU\req\intpos.001'
    TEFGPU.ArqSTS = 'C:\TEF_GPU\resp\intpos.sts'
    TEFGPU.ArqResp = 'C:\TEF_GPU\resp\intpos.001'
    TEFGPU.GPExeName = 'C:\TEF_GPU\GPU.exe'
    TEFBanese.ArqTemp = 'C:\bcard\req\pergunta.tmp'
    TEFBanese.ArqReq = 'C:\bcard\req\pergunta.txt'
    TEFBanese.ArqSTS = 'C:\bcard\resp\status.txt'
    TEFBanese.ArqResp = 'C:\bcard\resp\resposta.txt'
    TEFBanese.ArqRespBkp = 'C:\bcard\resposta.txt'
    TEFBanese.ArqRespMovBkp = 'C:\bcard\copiamovimento.txt'
    TEFAuttar.ArqTemp = 'C:\Auttar_TefIP\req\intpos.tmp'
    TEFAuttar.ArqReq = 'C:\Auttar_TefIP\req\intpos.001'
    TEFAuttar.ArqSTS = 'C:\Auttar_TefIP\resp\intpos.sts'
    TEFAuttar.ArqResp = 'C:\Auttar_TefIP\resp\intpos.001'
    TEFAuttar.GPExeName = 'C:\Program Files (x86)\Auttar\IntegradorTEF-IP.exe'
    TEFGood.ArqTemp = 'C:\good\gettemp.dat'
    TEFGood.ArqReq = 'C:\good\getreq.dat'
    TEFGood.ArqSTS = 'C:\good\getstat.dat'
    TEFGood.ArqResp = 'C:\good\getresp.dat'
    TEFGood.GPExeName = 'C:\good\GETGoodMed.exe'
    TEFFoxWin.ArqTemp = 'C:\FwTEF\req\intpos.tmp'
    TEFFoxWin.ArqReq = 'C:\FwTEF\req\intpos.001'
    TEFFoxWin.ArqSTS = 'C:\FwTEF\rsp\intpos.sts'
    TEFFoxWin.ArqResp = 'C:\FwTEF\rsp\intpos.001'
    TEFFoxWin.GPExeName = 'C:\FwTEF\bin\FwTEF.exe'
    TEFCliDTEF.ArqResp = ''
    TEFPetrocard.ArqTemp = 'C:\CardTech\req\intpos.tmp'
    TEFPetrocard.ArqReq = 'C:\CardTech\req\intpos.001'
    TEFPetrocard.ArqSTS = 'C:\CardTech\resp\intpos.sts'
    TEFPetrocard.ArqResp = 'C:\CardTech\resp\intpos.001'
    TEFPetrocard.GPExeName = 'C:\CardTech\sac.exe'
    TEFCrediShop.ArqTemp = 'C:\tef_cshp\req\intpos.tmp'
    TEFCrediShop.ArqReq = 'C:\tef_cshp\req\intpos.001'
    TEFCrediShop.ArqSTS = 'C:\tef_cshp\resp\intpos.sts'
    TEFCrediShop.ArqResp = 'C:\tef_cshp\resp\intpos.001'
    TEFCrediShop.GPExeName = 'C:\tef_cshp\vpos_tef.exe'
    TEFTicketCar.ArqTemp = 'C:\TCS\TX\INTTCS.tmp'
    TEFTicketCar.ArqReq = 'C:\TCS\TX\INTTCS.001'
    TEFTicketCar.ArqSTS = 'C:\TCS\RX\INTTCS.RET'
    TEFTicketCar.ArqResp = 'C:\TCS\RX\INTTCS.001'
    TEFTicketCar.GPExeName = 'C:\TCS\tcs.exe'
    TEFTicketCar.NumLoja = 0
    TEFTicketCar.NumCaixa = 0
    TEFTicketCar.AtualizaPrecos = False
    TEFConvCard.ArqTemp = 'C:\ger_convenio\tx\crtsol.tmp'
    TEFConvCard.ArqReq = 'C:\ger_convenio\tx\crtsol.001'
    TEFConvCard.ArqSTS = 'C:\ger_convenio\rx\crtsol.ok'
    TEFConvCard.ArqResp = 'C:\ger_convenio\rx\crtsol.001'
    TEFConvCard.GPExeName = 'C:\ger_convcard\convcard.exe'
    TEFCliSiTefModular.ArqTemp = 'C:\Client\req\intpos.tmp'
    TEFCliSiTefModular.ArqReq = 'C:\Client\req\intpos.001'
    TEFCliSiTefModular.ArqSTS = 'C:\Client\resp\intpos.sts'
    TEFCliSiTefModular.ArqResp = 'C:\Client\resp\intpos.001'
    TEFCliSiTefModular.GPExeName = 'C:\Client\ClientSiTef.exe'
    TEFDirecao.ArqTemp = 'C:\TEF_DIAL\req\intpos.tmp'
    TEFDirecao.ArqReq = 'C:\TEF_DIAL\req\intpos.001'
    TEFDirecao.ArqSTS = 'C:\TEF_DIAL\resp\intpos.sts'
    TEFDirecao.ArqResp = 'C:\TEF_DIAL\resp\intpos.001'
    TEFDirecao.GPExeName = 'C:\DPOS8\Bin\GPDirecao.exe'
    TEFElgin.ArqTemp = 'C:\Cliente\req\intpos.tmp'
    TEFElgin.ArqReq = 'C:\Cliente\req\intpos.001'
    TEFElgin.ArqSTS = 'C:\Cliente\resp\intpos.sts'
    TEFElgin.ArqResp = 'C:\Cliente\resp\intpos.001'
    TEFElgin.GPExeName = 'C:\ELGIN\TEFPassivo\E1_TEFPay_Passivo.exe'
    OnAguardaResp = ACBrTEFD1AguardaResp
    OnExibeMsg = ACBrTEFD1ExibeMsg
    OnExibeQRCode = ACBrTEFD1ExibeQRCode
    OnBloqueiaMouseTeclado = ACBrTEFD1BloqueiaMouseTeclado
    OnComandaECF = ACBrTEFD1ComandaECF
    OnComandaECFSubtotaliza = ACBrTEFD1ComandaECFSubtotaliza
    OnComandaECFPagamento = ACBrTEFD1ComandaECFPagamento
    OnComandaECFAbreVinculado = ACBrTEFD1ComandaECFAbreVinculado
    OnComandaECFImprimeVia = ACBrTEFD1ComandaECFImprimeVia
    OnInfoECF = ACBrTEFD1InfoECF
    OnAntesFinalizarRequisicao = ACBrTEFD1AntesFinalizarRequisicao
    OnDepoisConfirmarTransacoes = ACBrTEFD1DepoisConfirmarTransacoes
    OnAntesCancelarTransacao = ACBrTEFD1AntesCancelarTransacao
    OnDepoisCancelarTransacoes = ACBrTEFD1DepoisCancelarTransacoes
    OnMudaEstadoReq = ACBrTEFD1MudaEstadoReq
    OnGravarLog = ACBrTEFD1GravarLog
    Left = 110
    Top = 30
  end
  object ACBrPosPrinter1: TACBrPosPrinter
    ConfigBarras.MostrarCodigo = False
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    ConfigQRCode.Tipo = 2
    ConfigQRCode.LarguraModulo = 4
    ConfigQRCode.ErrorLevel = 0
    LinhasEntreCupons = 0
    Left = 240
    Top = 20
  end
  object fdmtbTEF: TFDMemTable
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 110
    Top = 131
    object fdmtbTEFTEF_GERENCIADOR: TIntegerField
      FieldName = 'TEF_GERENCIADOR'
    end
    object fdmtbTEFTEF_ARQ_LOG: TStringField
      FieldName = 'TEF_ARQ_LOG'
      Size = 300
    end
    object fdmtbTEFTEF_VIA_REDUZIDA: TStringField
      FieldName = 'TEF_VIA_REDUZIDA'
      Size = 1
    end
    object fdmtbTEFTEF_SUPORTA_DESCONTO: TStringField
      FieldName = 'TEF_SUPORTA_DESCONTO'
      Size = 1
    end
    object fdmtbTEFTEF_SUPORTA_SAQUE: TStringField
      FieldName = 'TEF_SUPORTA_SAQUE'
      Size = 1
    end
    object fdmtbTEFTEF_SUPORTA_REAJUSTE: TStringField
      FieldName = 'TEF_SUPORTA_REAJUSTE'
      Size = 1
    end
    object fdmtbTEFTEF_MULTIPLOS_CARTOES: TStringField
      FieldName = 'TEF_MULTIPLOS_CARTOES'
      Size = 1
    end
    object fdmtbTEFTEF_EXIBIR_QRCODE: TStringField
      FieldName = 'TEF_EXIBIR_QRCODE'
      Size = 1
    end
    object fdmtbTEFTEF_MAX_CARTOES: TIntegerField
      FieldName = 'TEF_MAX_CARTOES'
    end
    object fdmtbTEFTEF_TROCO_MAX: TCurrencyField
      FieldName = 'TEF_TROCO_MAX'
    end
    object fdmtbTEFTEF_RSOCIAL: TStringField
      FieldName = 'TEF_RSOCIAL'
      Size = 100
    end
    object fdmtbTEFTEF_APLICACAO: TStringField
      FieldName = 'TEF_APLICACAO'
      Size = 100
    end
    object fdmtbTEFTEF_REGISTRO: TStringField
      FieldName = 'TEF_REGISTRO'
      Size = 50
    end
    object fdmtbTEFTEF_VERSAO: TStringField
      FieldName = 'TEF_VERSAO'
      Size = 30
    end
    object fdmtbTEFTEF_PORTA: TIntegerField
      FieldName = 'TEF_PORTA'
    end
    object fdmtbTEFIMP_MODELO: TIntegerField
      FieldName = 'IMP_MODELO'
    end
    object fdmtbTEFIMP_PORTA: TStringField
      FieldName = 'IMP_PORTA'
      Size = 50
    end
    object fdmtbTEFIMP_PAG_COD: TIntegerField
      FieldName = 'IMP_PAG_COD'
    end
    object fdmtbTEFIMP_COLUNAS: TIntegerField
      FieldName = 'IMP_COLUNAS'
    end
    object fdmtbTEFIMP_ESPACO_LINHAS: TIntegerField
      FieldName = 'IMP_ESPACO_LINHAS'
    end
    object fdmtbTEFIMP_LINHAS_PULAR: TIntegerField
      FieldName = 'IMP_LINHAS_PULAR'
    end
    object fdmtbTEFTEF_CNPJ_SOFTWARE_HOUSE: TStringField
      FieldName = 'TEF_CNPJ_SOFTWARE_HOUSE'
      Size = 14
    end
    object fdmtbTEFTEF_CNPJ_ESTABELECIMENTO: TStringField
      FieldName = 'TEF_CNPJ_ESTABELECIMENTO'
      Size = 14
    end
    object fdmtbTEFTEF_CODIGO_LOJA: TStringField
      FieldName = 'TEF_CODIGO_LOJA'
    end
    object fdmtbTEFTEF_IP: TStringField
      FieldName = 'TEF_IP'
      Size = 50
    end
    object fdmtbTEFTEF_NR_TERMINAL: TStringField
      FieldName = 'TEF_NR_TERMINAL'
    end
    object fdmtbTEFIMP_RELATORIO: TStringField
      FieldName = 'IMP_RELATORIO'
    end
    object fdmtbTEFIMP_VISUALIZAR: TStringField
      FieldName = 'IMP_VISUALIZAR'
      Size = 1
    end
    object fdmtbTEFTEF_PASTA_DIAL: TStringField
      FieldName = 'TEF_PASTA_DIAL'
      Size = 300
    end
    object fdmtbTEFTEF_DIAL_TERMINAL: TStringField
      FieldName = 'TEF_DIAL_TERMINAL'
      Size = 30
    end
    object fdmtbTEFTEF_MAQUINA_CARTAO: TIntegerField
      FieldName = 'TEF_MAQUINA_CARTAO'
    end
    object fdmtbTEFIMP_NAO_IMPRIMIR_VENDA: TStringField
      FieldName = 'IMP_NAO_IMPRIMIR_VENDA'
      Size = 1
    end
    object fdmtbTEFPP_PORTA: TStringField
      FieldName = 'PP_PORTA'
      Size = 50
    end
    object fdmtbTEFPP_TIMEOUT: TIntegerField
      FieldName = 'PP_TIMEOUT'
    end
    object fdmtbTEFPP_MSG: TWideMemoField
      FieldName = 'PP_MSG'
      BlobType = ftWideMemo
      Size = 99999
    end
    object fdmtbTEFPP_TIPO_CAPTURA: TIntegerField
      FieldName = 'PP_TIPO_CAPTURA'
    end
    object fdmtbTEFPP_ALINHAMENTO_MSG: TIntegerField
      FieldName = 'PP_ALINHAMENTO_MSG'
    end
    object fdmtbTEFTEF_CHAVE_ACESSO: TStringField
      FieldName = 'TEF_CHAVE_ACESSO'
      Size = 200
    end
    object fdmtbTEFPP_CPF_CNPJ_PINPAD: TStringField
      FieldName = 'PP_CPF_CNPJ_PINPAD'
    end
    object fdmtbTEFTEF_PINPAD_ID: TStringField
      FieldName = 'TEF_PINPAD_ID'
      Size = 50
    end
  end
  object dsTEF: TDataSource
    DataSet = fdmtbTEF
    Left = 200
    Top = 131
  end
  object ACBrAbecsPinPad1: TACBrAbecsPinPad
    Left = 98
    Top = 280
  end
end
