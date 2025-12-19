unit UClassTEF;

interface

uses Forms, UDMPedidoVenda, ACBrTEFD, ACBrPosPrinter,
  ACBrTEFDClass, ACBrTEFDCliSiTef, ACBrTEFPayGoComum, ACBrTEFPayGoWebComum,
  ACBrTEFComum, ACBrTEFDPayGoWeb, ImgList, ACBrBase, Classes, SysUtils,
  DateUtils, ACBrUtil, UClassEspecieMoeda, StrUtils, IniFiles, Controls,
  ACBrAbecsPinPad;

procedure AbrirTEFConf;
procedure ConfigurarTEF();
procedure EnviarMsgPinPad(msg: String = '');
procedure FecharTEF();
procedure ConfiguraImpressora(pExtorno: Boolean = False);
procedure AlimentarSitef(Req: TACBrTEFDReq);
procedure AlimentarPayGo(Req: TACBrTEFDReq);
procedure AlimentarTEFDial(Req: TACBrTEFDReq);
procedure AlimentarElgin(Req: TACBrTEFDReq);
procedure AlimentarAuttar(Req: TACBrTEFDReq);
procedure AlimentarParametrosTef(Req: TACBrTEFDReq);
function AdicionarPagamento(pEspecieMoeda: TEspecieMoeda; pPedido, pPagador: integer; AValor: Double): TACBrTEFResp;
procedure AdicionarLinhaImpressao(ALinha: String);
procedure AdicionarLinhaLog(AMensagem: String);
procedure MensagemTEF(const MsgOperador, MsgCliente: String; Fechar: Boolean = True);
function RetornarSituacaoECF(): String;
procedure BloqueiaTela(pBloqueia: Boolean);
procedure AdmTef();
function RetornarSubTotal():Currency;
function RetornarValorRestante():Currency;
procedure ExibirQrCode();
procedure OcultarQrCode();
procedure ImprimirQrCode();
procedure ImprimirComprovanteTEF(pTela: String; pId: Integer);
function RetornarBandeira(dadosTef: TACBrTEFResp): String;
function ValidarTipoDocumentoRetornoTef(pEspecieMoeda: TEspecieMoeda; UltResp: TACBrTEFResp): TEspecieMoeda;
function DetectarPinpad(): String;
function AtivarDesativarPinPad(pPorta: String; pAlinhamento: Integer): Boolean;
function AtivarPinPad(): Boolean;
procedure DesabilitarPinPad();
function CapturarValorPinPad(vTipo, vTimeout: Integer): String;
procedure MostrarMsgDisplay(pMsg: String);


//var
//  FCanceladoPeloOperador: Boolean;
//  FTempoDeEspera: TDateTime;
//  FTestePayGo: Integer;
//  FIndicePagto: String;

implementation

uses UClassPedidoVendaBalcao, UClassGlobal, UDMPedidoVendaFinanceiro,
  UClassCartaoCredito, UManPedidoVendaConfig, UManBalcao,
  UClassPedidoVendaFinanceiro, UDMRecebimento, UClassRecebimento, UDMBase,
  UManBalcaoFinalizar, UManBalcaoTouch, frMsgTEF, UDMTEF, UDMPDVNovo,
  UClassPDVNovoFin, UManFinalizarAuto, UFrmFundo, UGeradorRelatorio,
  UClassPedidoVenda, UClassPDVNovo, UClassMapaMesa, UDMBorderoRecebimento,
  UClassOrdemServico, UDMOrdemServico, UManPedidoVendaFinanceiro;

procedure AbrirTEFConf;
var
  ArquivoINI: TIniFile;
  ArquivoINI_Atualizar: TIniFile;

begin
  DMTEF.fdmtbTEF.Close;
  DMTEF.fdmtbTEF.Open;
  DMTEF.fdmtbTEF.EmptyDataSet;
  DMTEF.fdmtbTEF.Insert;
  ArquivoINI := TIniFile.Create(DMBase.caminhoINI);

  ArquivoINI_Atualizar := TIniFile.Create(DMBase.caminhoINI);

  try
    if  (ArquivoINI.ReadInteger('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'GERENCIADOR', 0) = 0)
     and (ArquivoINI.ReadInteger('TEF', 'GERENCIADOR', 0) <> 0) then
    begin
      try
        ArquivoINI_Atualizar.WriteInteger('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'GERENCIADOR', ArquivoINI.ReadInteger('TEF', 'GERENCIADOR', 0));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'ARQ_LOG', ArquivoINI.ReadString('TEF', 'ARQ_LOG', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'VIA_REDUZIDA', ArquivoINI.ReadString('TEF', 'VIA_REDUZIDA', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'SUPORTA_DESCONTO', ArquivoINI.ReadString('TEF', 'SUPORTA_DESCONTO', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'SUPORTA_SAQUE', ArquivoINI.ReadString('TEF', 'SUPORTA_SAQUE', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'SUPORTA_REAJUSTE', ArquivoINI.ReadString('TEF', 'SUPORTA_REAJUSTE', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'MULTIPLOS_CARTOES', ArquivoINI.ReadString('TEF', 'MULTIPLOS_CARTOES', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'EXIBIR_QRCODE', ArquivoINI.ReadString('TEF', 'EXIBIR_QRCODE', ''));
        ArquivoINI_Atualizar.WriteInteger('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'MAX_CARTOES', ArquivoINI.ReadInteger('TEF', 'MAX_CARTOES', 0));
        ArquivoINI_Atualizar.WriteFloat('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'TROCO_MAX', ArquivoINI.ReadFloat('TEF', 'TROCO_MAX', 0));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'RSOCIAL', ArquivoINI.ReadString('TEF', 'RSOCIAL', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'APLICACAO', ArquivoINI.ReadString('TEF', 'APLICACAO', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'REGISTRO', ArquivoINI.ReadString('TEF', 'REGISTRO', ''));
        ArquivoINI_Atualizar.WriteInteger('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'PORTA', ArquivoINI.Readinteger('TEF', 'PORTA', 0));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'CNPJ_SOFTWARE_HOUSE', ArquivoINI.ReadString('TEF', 'CNPJ_SOFTWARE_HOUSE', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'CNPJ_ESTABELECIMENTO', ArquivoINI.ReadString('TEF', 'CNPJ_ESTABELECIMENTO', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'CODIGO_LOJA', ArquivoINI.ReadString('TEF', 'CODIGO_LOJA', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'IP', ArquivoINI.ReadString('TEF', 'IP', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'CHAVE', ArquivoINI.ReadString('TEF', 'CHAVE', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'NUMERO_TERMINAL', ArquivoINI.ReadString('TEF', 'NUMERO_TERMINAL', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'PASTA_DIAL', ArquivoINI.ReadString('TEF', 'PASTA_DIAL', ''));
        ArquivoINI_Atualizar.WriteString('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'TERMINAL_DIAL', ArquivoINI.ReadString('TEF', 'TERMINAL_DIAL', ''));
        ArquivoINI_Atualizar.WriteInteger('TEF'+ IntToStr(TGlobal.GetInstance.Empid), 'MAQUINA_CARTAO', ArquivoINI.ReadInteger('TEF', 'MAQUINA_CARTAO', 0));

        ArquivoINI_Atualizar.WriteInteger('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'MODELO', ArquivoINI.Readinteger('TEF', 'MODELO', 0));
        ArquivoINI_Atualizar.WriteString('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'PORTA', ArquivoINI.ReadString('TEF', 'PORTA', ''));
        ArquivoINI_Atualizar.WriteInteger('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'PAG_COD', ArquivoINI.Readinteger('TEF', 'PAG_COD', 0));
        ArquivoINI_Atualizar.WriteInteger('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'COLUNAS', ArquivoINI.ReadInteger('TEF', 'COLUNAS', 0));
        ArquivoINI_Atualizar.WriteInteger('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'LINHAS_PULAR', ArquivoINI.Readinteger('TEF', 'LINHAS_PULAR', 0));
        ArquivoINI_Atualizar.WriteInteger('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'ESPACO_LINHAS', ArquivoINI.Readinteger('TEF', 'ESPACO_LINHAS', 0));
        ArquivoINI_Atualizar.WriteString('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'IMPRESSAO', ArquivoINI.ReadString('TEF', 'IMPRESSAO', ''));
        ArquivoINI_Atualizar.WriteString('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'VISUALIZAR', ArquivoINI.ReadString('TEF', 'VISUALIZAR', ''));
        ArquivoINI_Atualizar.WriteString('IMP'+ IntToStr(TGlobal.GetInstance.Empid), 'NAO_IMPRIMIR_VENDA', ArquivoINI.ReadString('TEF', 'NAO_IMPRIMIR_VENDA', 'N'));

        ArquivoINI.EraseSection('TEF');
      finally
        ArquivoINI_Atualizar.Free;
        // reabrindo o arquivo
        ArquivoINI.Free;
        ArquivoINI := TIniFile.Create(DMBase.caminhoINI);
      end;
    end;

    DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger := ArquivoINI.ReadInteger('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'GERENCIADOR', 0);
    DMTEF.fdmtbTEFTEF_ARQ_LOG.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'ARQ_LOG', '');
    DMTEF.fdmtbTEFTEF_VIA_REDUZIDA.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'VIA_REDUZIDA', '');
    DMTEF.fdmtbTEFTEF_SUPORTA_DESCONTO.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'SUPORTA_DESCONTO', '');
    DMTEF.fdmtbTEFTEF_SUPORTA_SAQUE.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'SUPORTA_SAQUE', '');
    DMTEF.fdmtbTEFTEF_SUPORTA_REAJUSTE.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'SUPORTA_REAJUSTE', '');
    DMTEF.fdmtbTEFTEF_MULTIPLOS_CARTOES.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'MULTIPLOS_CARTOES', '');
    DMTEF.fdmtbTEFTEF_EXIBIR_QRCODE.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'EXIBIR_QRCODE', '');
    DMTEF.fdmtbTEFTEF_MAX_CARTOES.AsInteger := ArquivoINI.ReadInteger('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'MAX_CARTOES', 0);
    DMTEF.fdmtbTEFTEF_TROCO_MAX.AsCurrency := ArquivoINI.ReadFloat('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'TROCO_MAX', 0);
    DMTEF.fdmtbTEFTEF_RSOCIAL.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'RSOCIAL', '');
    DMTEF.fdmtbTEFTEF_APLICACAO.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'APLICACAO', '');
    DMTEF.fdmtbTEFTEF_REGISTRO.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'REGISTRO', '');
    DMTEF.fdmtbTEFTEF_PORTA.AsInteger := ArquivoINI.ReadInteger('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PORTA', 0);
    DMTEF.fdmtbTEFTEF_CNPJ_SOFTWARE_HOUSE.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'CNPJ_SOFTWARE_HOUSE', '');
    DMTEF.fdmtbTEFTEF_CNPJ_ESTABELECIMENTO.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'CNPJ_ESTABELECIMENTO', '');
    DMTEF.fdmtbTEFTEF_CODIGO_LOJA.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'CODIGO_LOJA', '');
    DMTEF.fdmtbTEFTEF_IP.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'IP', 'localhost');
    DMTEF.fdmtbTEFTEF_PINPAD_ID.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PINPAD_ID', '');
    DMTEF.fdmtbTEFTEF_CHAVE_ACESSO.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'CHAVE', '');
    DMTEF.fdmtbTEFTEF_NR_TERMINAL.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'NUMERO_TERMINAL', '00000001');
    DMTEF.fdmtbTEFTEF_DIAL_TERMINAL.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'TERMINAL_DIAL', '00000001');
    DMTEF.fdmtbTEFTEF_PASTA_DIAL.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PASTA_DIAL', '');
    DMTEF.fdmtbTEFPP_PORTA.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PINPAD_PORTA', '');
    DMTEF.fdmtbTEFPP_TIMEOUT.AsInteger := ArquivoINI.ReadInteger('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PINPAD_TIMEOUT', 0);
    DMTEF.fdmtbTEFPP_MSG.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PINPAD_MSG', '');
    DMTEF.fdmtbTEFPP_TIPO_CAPTURA.AsInteger := ArquivoINI.ReadInteger('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PINPAD_TIPO_CAPTURA', 0);
    DMTEF.fdmtbTEFPP_ALINHAMENTO_MSG.AsInteger := ArquivoINI.ReadInteger('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PINPAD_ALINHAMENTO_MSG', -1);
    DMTEF.fdmtbTEFPP_CPF_CNPJ_PINPAD.AsString := ArquivoINI.ReadString('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'PP_CPF_CNPJ_PINPAD', '');
    DMTEF.fdmtbTEFTEF_MAQUINA_CARTAO.AsInteger := ArquivoINI.ReadInteger('TEF'+ InTToStr(TGlobal.GetInstance.Empid), 'MAQUINA_CARTAO', 0);

    DMTEF.fdmtbTEFIMP_PORTA.AsString := ArquivoINI.ReadString('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'PORTA', '');
    DMTEF.fdmtbTEFIMP_MODELO.AsInteger := ArquivoINI.ReadInteger('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'MODELO', 0);
    DMTEF.fdmtbTEFIMP_PAG_COD.AsInteger := ArquivoINI.ReadInteger('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'PAG_COD', 0);
    DMTEF.fdmtbTEFIMP_COLUNAS.AsInteger := ArquivoINI.ReadInteger('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'COLUNAS', 0);
    DMTEF.fdmtbTEFIMP_LINHAS_PULAR.AsInteger := ArquivoINI.ReadInteger('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'LINHAS_PULAR', 0);
    DMTEF.fdmtbTEFIMP_ESPACO_LINHAS.AsInteger := ArquivoINI.ReadInteger('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'ESPACO_LINHAS', 0);
    DMTEF.fdmtbTEFIMP_RELATORIO.AsString := ArquivoINI.ReadString('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'IMPRESSAO', '');
    DMTEF.fdmtbTEFIMP_VISUALIZAR.AsString := ArquivoINI.ReadString('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'VISUALIZAR', '');
    DMTEF.fdmtbTEFIMP_NAO_IMPRIMIR_VENDA.AsString := ArquivoINI.ReadString('IMP'+ InTToStr(TGlobal.GetInstance.Empid), 'NAO_IMPRIMIR_VENDA', '');
  finally
    ArquivoINI.Free;
  end;
end;

procedure ConfigurarTEF();
begin
//  vHint := TGlobal.GetInstance.MensagemAviso('Iniciando TEF ', 0);
  try
    if not(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger > 0) then
      exit;
    DMTEF.ACBrTEFD1.ArqLOG := DMTEF.fdmtbTEFTEF_ARQ_LOG.AsString;
    DMTEF.ACBrTEFD1.TrocoMaximo := DMTEF.fdmtbTEFTEF_TROCO_MAX.AsCurrency;
    DMTEF.ACBrTEFD1.ImprimirViaClienteReduzida := (DMTEF.fdmtbTEFTEF_VIA_REDUZIDA.AsString = 'S');
    DMTEF.ACBrTEFD1.MultiplosCartoes    := (DMTEF.fdmtbTEFTEF_MULTIPLOS_CARTOES.AsString = 'S');
    DMTEF.ACBrTEFD1.NumeroMaximoCartoes := DMTEF.fdmtbTEFTEF_MAX_CARTOES.AsInteger;
    DMTEF.ACBrTEFD1.SuportaDesconto     := (DMTEF.fdmtbTEFTEF_SUPORTA_DESCONTO.AsString = 'S');
    DMTEF.ACBrTEFD1.SuportaSaque        := (DMTEF.fdmtbTEFTEF_SUPORTA_SAQUE.AsString = 'S');
    // estou confirmando manualmente antes de imprimir
//    DMTEF.ACBrTEFD1.ConfirmarAntesDosComprovantes := true;

    DMTEF.ACBrTEFD1.Identificacao.SoftwareHouse := DMTEF.fdmtbTEFTEF_RSOCIAL.AsString;
    DMTEF.ACBrTEFD1.Identificacao.RegistroCertificacao := DMTEF.fdmtbTEFTEF_REGISTRO.AsString;
    DMTEF.ACBrTEFD1.Identificacao.NomeAplicacao := DMTEF.fdmtbTEFTEF_APLICACAO.AsString;
    DMTEF.ACBrTEFD1.Identificacao.VersaoAplicacao := DMBase.Versao;

    DMTEF.ACBrTEFD1.TEFPayGo.SuportaReajusteValor := (DMTEF.fdmtbTEFTEF_SUPORTA_REAJUSTE.AsString = 'S');
    DMTEF.ACBrTEFD1.TEFPayGo.SuportaNSUEstendido := True;
    DMTEF.ACBrTEFD1.TEFPayGo.SuportaViasDiferenciadas := True;

    if (DMTEF.fdmtbTEFTEF_EXIBIR_QRCODE.AsString = 'S') then
      DMTEF.ACBrTEFD1.TEFPayGoWeb.ExibicaoQRCode := qreExibirNoCheckOut
    else
      DMTEF.ACBrTEFD1.TEFPayGoWeb.ExibicaoQRCode := qreAuto;

    DMTEF.ACBrTEFD1.TEFPayGoWeb.PortaPinPad := DMTEF.fdmtbTEFTEF_PORTA.AsInteger;

    // Configurações abaixo são obrigatórios, para funcionamento de Não Fiscal //
    DMTEF.ACBrTEFD1.AutoEfetuarPagamento := False;
    DMTEF.ACBrTEFD1.AutoFinalizarCupom := False;

    if (TACBrTEFDTipo(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger) = gpCliSiTef) then
    begin
      DMTEF.ACBrTEFD1.TEFCliSiTef.PortaPinPad := DMTEF.fdmtbTEFTEF_PORTA.AsInteger;
      DMTEF.ACBrTEFD1.TEFCliSiTef.CNPJEstabelecimento := DMTEF.fdmtbTEFTEF_CNPJ_ESTABELECIMENTO.AsString; // '31406434895111';
      DMTEF.ACBrTEFD1.TEFCliSiTef.CNPJSoftwareHouse := DMTEF.fdmtbTEFTEF_CNPJ_SOFTWARE_HOUSE.AsString; //'12523654185985';
      DMTEF.ACBrTEFD1.TEFCliSiTef.EnderecoIP := DMTEF.fdmtbTEFTEF_IP.AsString;
      DMTEF.ACBrTEFD1.TEFCliSiTef.PinPadIdentificador := DMTEF.fdmtbTEFTEF_PINPAD_ID.AsString;
      DMTEF.ACBrTEFD1.TEFCliSiTef.PinPadChaveAcesso := DMTEF.fdmtbTEFTEF_CHAVE_ACESSO.AsString;
      DMTEF.ACBrTEFD1.TEFCliSiTef.NumeroTerminal := DMTEF.fdmtbTEFTEF_NR_TERMINAL.AsString;
      DMTEF.ACBrTEFD1.TEFCliSiTef.CodigoLoja := DMTEF.fdmtbTEFTEF_CODIGO_LOJA.AsString; //'11112222';//'00000000'  '11112222';
    end;

    if (TACBrTEFDTipo(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger) = gpTefDial) then
    begin
      if DMTEF.fdmtbTEFTEF_PASTA_DIAL.asString <> '' then
        begin
          DMTEF.ACBrTEFD1.TEFDial.ArqReq    := DMTEF.fdmtbTEFTEF_PASTA_DIAL.asString + '\req\intpos.001';
          DMTEF.ACBrTEFD1.TEFDial.ArqResp   := DMTEF.fdmtbTEFTEF_PASTA_DIAL.asString + '\resp\intpos.001';
          DMTEF.ACBrTEFD1.TEFDial.ArqSTS    := DMTEF.fdmtbTEFTEF_PASTA_DIAL.asString + '\resp\intpos.sts';
          DMTEF.ACBrTEFD1.TEFDial.ArqTemp   := DMTEF.fdmtbTEFTEF_PASTA_DIAL.asString + '\req\intpos.tmp';
          DMTEF.ACBrTEFD1.TEFDial.GPExeName := DMTEF.fdmtbTEFTEF_PASTA_DIAL.asString + '\tef_dial.exe';
        end
      else
        begin
          DMTEF.ACBrTEFD1.TEFDial.ArqReq    := 'C:\TEF_DIAL\req\intpos.001';
          DMTEF.ACBrTEFD1.TEFDial.ArqResp   := 'C:\TEF_DIAL\resp\intpos.001';
          DMTEF.ACBrTEFD1.TEFDial.ArqSTS    := 'C:\TEF_DIAL\resp\intpos.sts';
          DMTEF.ACBrTEFD1.TEFDial.ArqTemp   := 'C:\TEF_DIAL\req\intpos.tmp';
          DMTEF.ACBrTEFD1.TEFDial.GPExeName := 'C:\TEF_DIAL\tef_dial.exe';
        end;
    end;

    DMTEF.ACBrTEFD1.Inicializar(TACBrTEFDTipo(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger));
  finally
//    FreeAndNil(vHint);
  end;
  vHint := TGlobal.GetInstance.MensagemAviso('Configurando Impressora TEF', 0);
  try
    ConfiguraImpressora;
  finally
    FreeAndNil(vHint);
  end;
end;

procedure EnviarMsgPinPad(msg: String = '');
var
  vMsg: STring;
begin
  if not(DMTEF.ACBrTEFD1.Inicializado(TACBrTEFDTipo(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger))) then
    exit;

  if (msg = EmptyStr) then
    vMsg := Tglobal.GetInstance.EmpFantasia + '|' + FormatDateTimeBr(now,'DD/MM HH:NN:SS')
  else
    vMsg := msg;

  DMTEF.ACBrTEFD1.ExibirMensagemPinPad(vMsg);
end;

procedure FecharTEF();
begin
  DMTEF.ACBrPosPrinter1.Desativar;
  DMTEF.ACBrTEFD1.DesInicializar(TACBrTEFDTipo(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger));
//  TThread.CreateAnonymousThread(
//  procedure
//  begin
//    TThread.Synchronize(TThread.CurrentThread,
//    procedure
//     begin
//        DMTEF.ACBrPosPrinter1.Desativar;
//        DMTEF.ACBrTEFD1.DesInicializar(TACBrTEFDTipo(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger));
//     end);
//  end).Start;
end;

procedure ConfiguraImpressora(pExtorno: Boolean = False);
var
  vImpressao: Integer;
begin
  DMTEF.ACBrPosPrinter1.Desativar;
  vImpressao := StrToIntDef(DMTEF.fdmtbTEFIMP_RELATORIO.AsString, 0);
  if ((vImpressao > 0) and not(pExtorno)) or ( not(pExtorno) and (DMTEF.fdmtbTEFIMP_NAO_IMPRIMIR_VENDA.AsString = 'S')) then
    exit;
  DMTEF.ACBrPosPrinter1.Modelo := TACBrPosPrinterModelo(DMTEF.fdmtbTEFIMP_MODELO.AsInteger);
  DMTEF.ACBrPosPrinter1.PaginaDeCodigo := TACBrPosPaginaCodigo(DMTEF.fdmtbTEFIMP_PAG_COD.AsInteger);
  DMTEF.ACBrPosPrinter1.Porta := DMTEF.fdmtbTEFIMP_PORTA.AsString;
  DMTEF.ACBrPosPrinter1.ColunasFonteNormal := DMTEF.fdmtbTEFIMP_COLUNAS.AsInteger;
  DMTEF.ACBrPosPrinter1.LinhasEntreCupons := DMTEF.fdmtbTEFIMP_LINHAS_PULAR.AsInteger;
  DMTEF.ACBrPosPrinter1.EspacoEntreLinhas := DMTEF.fdmtbTEFIMP_ESPACO_LINHAS.AsInteger;

  if (DMTEF.ACBrPosPrinter1.Porta <> '') then
    DMTEF.ACBrPosPrinter1.Ativar
  else
  begin
    if (DMTEF.fdmtbTEFIMP_RELATORIO.AsString = EmptyStr) then
      raise Exception.Create('Porta Impressora não definida');
  end;
end;

procedure AlimentarSitef(Req: TACBrTEFDReq);
begin

end;

procedure AlimentarPayGo(Req: TACBrTEFDReq);
begin

  if (Req.Header = 'CRT') then
  begin
    // Instruindo CRT a apenas transações de Crédito
    if (DMTEF.FTipoDocumento.EspMovimentar = 'CC') then
    begin
      Req.GravaInformacao(730,000,'1');  // 1: venda (pagamento com cartão)
      Req.GravaInformacao(731,000,'1');  // 1: crédito
      //Req.GravaInformacao(732,000,'1');  // 1: à vista
    end
    // Instruindo CRT a apenas transações de Débito
    else if (DMTEF.FTipoDocumento.EspMovimentar = 'CD') then
    begin
      Req.GravaInformacao(730,000,'1');  // 1: venda (pagamento com cartão)
      Req.GravaInformacao(731,000,'2');  // 2: débito
      //Req.GravaInformacao(732,000,'1');  // 1: à vista
    end;

  end;

  if (DMTEF.FTestePayGo > 0) then
  begin
    if (Req.Header = 'CRT') and (DMTEF.FTestePayGo = 2) then // Passo 02 - Venda à vista aprovada com pré-seleção de parâmetros
    begin
      Req.GravaInformacao(010,000,'CERTIF');
      Req.GravaInformacao(730,000,'1');  // operação “VENDA”
      Req.GravaInformacao(731,000,'1');  // tipo de cartão “CRÉDITO”
      Req.GravaInformacao(732,000,'1');  // tipo de financiamento “À VISTA”
    end

    else if (Req.Header = 'CRT') and (DMTEF.FTestePayGo = 3) then // Passo 03 - Venda parcelada aprovada com pré-seleção de parâmetros
    begin
      Req.GravaInformacao(010,000,'CERTIF');
      Req.GravaInformacao(018,000,'3');  // número de parcelas = 3
      Req.GravaInformacao(730,000,'1');  // operação “VENDA”
      Req.GravaInformacao(731,000,'2');  // tipo de cartão “DÉBITO”
      Req.GravaInformacao(732,000,'3');  // tipo de financiamento “PARCELADO PELO ESTABELECIMENTO”
    end

    else if (Req.Header = 'CRT') and (DMTEF.FTestePayGo = 4) then // Passo 04 - Venda aprovada em moeda estrangeira
    begin
      Req.GravaInformacao(004,000,'1');  // Dólar americano
    end

    else if (Req.Header = 'CRT') and (DMTEF.FTestePayGo = 27) then // Passo 27 - Venda aprovada com pré-seleção de parâmetros de carteira digital
    begin
      Req.GravaInformacao(010,000,'CERTIF');
      Req.GravaInformacao(749,000,'8');  // Tipo de Pagamento como carteira digital
      Req.GravaInformacao(750,000,'1');  // Identificação da Carteira Digital como QR Code
    end

    else if (Req.Header = 'ADM') and (DMTEF.FTestePayGo = 31) then // Passo 31 - Operação bem sucedida com valor pré-definido
    begin
      Req.GravaInformacao(003,000,'1');
    end;

    DMTEF.FTestePayGo := 0;
  end;
end;

procedure AlimentarElgin(Req: TACBrTEFDReq);
var Parcelas: String;
begin
  //011-000 Tipo De Transação
  //Venda ou cancelamento (de acordo com o campo 000‐000):
  //10: Cartão de crédito – à vista
  //11: Cartão de crédito – parcelado pelo Estabelecimento
  //12: Cartão de crédito – parcelado pelo Emissor
  //20: Cartão de débito – à vista
  //22: Cartão de débito – parcelado pelo Estabelecimento
  //21: Cartão de débito – pré‐datado
  //24: Cartão de débito – pré‐datado forçada
  //40: CDC / débito parcelado pelo Emissor
  //60: Voucher / PAT
  //30: Outro tipo de cartão
  //99: Não definido (a operação não foi concluída)
  //Operação administrativa:
  //13: Pré‐autorização com cartão de crédito
  //41: Consulta CDC / débito parcelado pelo Emissor
  //70: Consulta de cheque
  //71: Garantia de cheque
  //01: Fechamento / Finalização
  //00: Outra operação administrativa

  if (Req.Header = 'CRT') then
  begin
    // Instruindo CRT a apenas transações de Crédito
    if (DMTEF.FTipoDocumento.EspMovimentar = 'CC') then
    begin
      if (DMTEF.FTipoDocumento.EspNrParcelas <= 1) and (DMTEF.FTipoDocumento.EspParcelar <> 'S') then
      begin
        // get card (outros)
        Req.GravaInformacao(011,000,'10'); // 10: Cartão de crédito – à vista
      end
      else
      begin
        if (DMTEF.FTipoDocumento.EspParcelar <> 'S') then
        begin
          Req.GravaInformacao(011,000,'11'); // 11: Cartão de crédito – parcelado pelo Estabelecimento
          Req.GravaInformacao(018,000, IntToStr(DMTEF.FTipoDocumento.EspNrParcelas)) // Qtd Parcelas;
        end
        else
        begin
            Parcelas := UClassMapaMesa.RetornarValorTecladoTouch('Informar Número Parcelas', false);
            If (StrToIntDef(Parcelas, 0) <= 0) then Parcelas := '1';

            if (Parcelas <> '') and (Parcelas <> '-1') and (Parcelas <> '0') then
            begin
              try
                 if StrToInt(Parcelas) = 1 then
                 begin
                     Req.GravaInformacao(011,000,'10'); // 10: Cartão de crédito – à vista
                 end
                 else
                 begin
                     Req.GravaInformacao(011,000,'11'); // 11: Cartão de crédito – parcelado pelo Estabelecimento
                     Req.GravaInformacao(018,000, Parcelas) // Qtd Parcelas
                 end;
              except
                 Req.GravaInformacao(011,000,'10'); // 10: Cartão de crédito – à vista
              end;
            end;
        end;
      end;
    end
    else // Instruindo CRT a apenas transações de Débito
    if (DMTEF.FTipoDocumento.EspMovimentar = 'CD') then
    begin
      Req.GravaInformacao(011,000,'20'); // 20 - Cartão de débito – à vista
    end
    else // Instruindo CRT a apenas transações de PIX
    if (DMTEF.FTipoDocumento.EspMovimentar = 'PX') then
    begin
      Req.GravaInformacao(011,000,'20'); // 20 - Cartão de débito – à vista
    end;
  end;
end;

procedure AlimentarAuttar(Req: TACBrTEFDReq);
var Parcelas: String;
begin
  //011-000 Tipo De Transação
  //Venda ou cancelamento (de acordo com o campo 000‐000):
  //10: Cartão de crédito – à vista
  //11: Cartão de crédito – parcelado pelo Estabelecimento
  //12: Cartão de crédito – parcelado pelo Emissor
  //20: Cartão de débito – à vista
  //22: Cartão de débito – parcelado pelo Estabelecimento
  //21: Cartão de débito – pré‐datado
  //24: Cartão de débito – pré‐datado forçada
  //40: CDC / débito parcelado pelo Emissor
  //60: Voucher / PAT
  //30: Outro tipo de cartão
  //99: Não definido (a operação não foi concluída)
  //Operação administrativa:
  //13: Pré‐autorização com cartão de crédito
  //41: Consulta CDC / débito parcelado pelo Emissor
  //70: Consulta de cheque
  //71: Garantia de cheque
  //01: Fechamento / Finalização
  //00: Outra operação administrativa

  if (Req.Header = 'CRT') then
  begin
    // Instruindo CRT a apenas transações de Crédito
    if (DMTEF.FTipoDocumento.EspMovimentar = 'CC') then
    begin
      if (DMTEF.FTipoDocumento.EspNrParcelas <= 1) and (DMTEF.FTipoDocumento.EspParcelar <> 'S') then
      begin
        // get card (outros)
        Req.GravaInformacao(011,000,'10'); // 10: Cartão de crédito – à vista
        // multi plus card
//        Req.GravaInformacao(800,001,'0'); // 10: Cartão de crédito – à vista // multi plus
      end
      else
      begin
        // get net
        if (DMTEF.FTipoDocumento.EspParcelar <> 'S') then
          begin
            Req.GravaInformacao(011,000,'11'); // 11: Cartão de crédito – parcelado pelo Estabelecimento
            Req.GravaInformacao(018,000, IntToStr(DMTEF.FTipoDocumento.EspNrParcelas)) // Qtd Parcelas;
          end
          else
          begin
              Parcelas := UClassMapaMesa.RetornarValorTecladoTouch('Informar Número Parcelas', false);
              If (StrToIntDef(Parcelas, 0) <= 0) then Parcelas := '1';

              if (Parcelas <> '') and (Parcelas <> '-1') and (Parcelas <> '0') then
              begin
                try
                   if StrToInt(Parcelas) = 1 then
                   begin
                       Req.GravaInformacao(011,000,'10'); // 10: Cartão de crédito – à vista
                   end
                   else
                   begin
                       Req.GravaInformacao(011,000,'11'); // 11: Cartão de crédito – parcelado pelo Estabelecimento
                       Req.GravaInformacao(018,000, Parcelas) // Qtd Parcelas
                   end;
                except
                   Req.GravaInformacao(011,000,'10'); // 10: Cartão de crédito – à vista
                end;
              end;
          end;

      end;
    end
    else // Instruindo CRT a apenas transações de Débito
    if (DMTEF.FTipoDocumento.EspMovimentar = 'CD') then
    begin
      Req.GravaInformacao(011,000,'20'); // 20 - Cartão de débito – à vista
    end
    else // Instruindo CRT a apenas transações de PIX
    if (DMTEF.FTipoDocumento.EspMovimentar = 'PX') then
    begin
      Req.GravaInformacao(011,000,'20'); // 20 - Cartão de débito – à vista
    end;
  end;

end;

procedure AlimentarTEFDial(Req: TACBrTEFDReq);
var Parcelas: String;
begin
  //011-000 Tipo De Transação
  //Venda ou cancelamento (de acordo com o campo 000‐000):
  //10: Cartão de crédito – à vista
  //11: Cartão de crédito – parcelado pelo Estabelecimento
  //12: Cartão de crédito – parcelado pelo Emissor
  //20: Cartão de débito – à vista
  //22: Cartão de débito – parcelado pelo Estabelecimento
  //21: Cartão de débito – pré‐datado
  //24: Cartão de débito – pré‐datado forçada
  //40: CDC / débito parcelado pelo Emissor
  //60: Voucher / PAT
  //30: Outro tipo de cartão
  //99: Não definido (a operação não foi concluída)
  //Operação administrativa:
  //13: Pré‐autorização com cartão de crédito
  //41: Consulta CDC / débito parcelado pelo Emissor
  //70: Consulta de cheque
  //71: Garantia de cheque
  //01: Fechamento / Finalização
  //00: Outra operação administrativa

  if (Req.Header = 'CRT') then
  begin
    // Instruindo CRT a apenas transações de Crédito
    if (DMTEF.FTipoDocumento.EspMovimentar = 'CC') then
    begin
      // Não Parcela
      if (DMTEF.FTipoDocumento.EspParcelar <> 'S') then
      begin
        // A Vista
        if (DMTEF.FTipoDocumento.EspNrParcelas <= 1) then
        begin
          Parcelas := '1';
        end
        else // A Prazo
        begin
          Parcelas := IntToStr(DMTEF.FTipoDocumento.EspNrParcelas);
        end;
      end
      else // Parcela
      begin
        Parcelas := UClassMapaMesa.RetornarValorTecladoTouch('Informar Número Parcelas', false);
        If (StrToIntDef(Parcelas, 0) <= 0) then Parcelas := '1';
      end;

      try
        if (StrToIntDef(Parcelas, 1) = 1) then  //A VISTA
        begin
          Req.GravaInformacao(011,000,'10'); // 10: Cartão de crédito – à vista
          // multi plus card
          Req.GravaInformacao(800,001,'0'); // Cartão de crédito multi plus
          Req.GravaInformacao(800,002,'0'); // à vista // multi plus
          Req.GravaInformacao(800,003,'1'); // parcelamento pela loja // multi plus
        end
        else
        begin // A PRAZO
          Req.GravaInformacao(011,000,'11'); // 11: Cartão de crédito – parcelado pelo Estabelecimento
          Req.GravaInformacao(018,000, Parcelas); // Qtd Parcelas;
          // multi plus card
          Req.GravaInformacao(800,001,'0'); // Cartão de crédito multi plus
          Req.GravaInformacao(800,002,'1'); // à vista // multi plus
          Req.GravaInformacao(800,003,'1'); // parcelamento pela loja // multi plus
          Req.GravaInformacao(800,004, Parcelas) // parcelas // multi plus
        end;
      except
        Req.GravaInformacao(011,000,'10'); // 10: Cartão de crédito – à vista
        // multi plus card
        Req.GravaInformacao(800,001,'0'); // Cartão de crédito multi plus
        Req.GravaInformacao(800,002,'0'); // à vista // multi plus
        Req.GravaInformacao(800,003,'1'); // parcelamento pela loja // multi plus
      end;
    end
    else // Instruindo CRT a apenas transações de Débito
    if (DMTEF.FTipoDocumento.EspMovimentar = 'CD') then
    begin
      Req.GravaInformacao(011,000,'20'); // 20 - Cartão de débito – à vista
      Req.GravaInformacao(800,001,'1'); // 10: Cartão de crédito – à vista // multi plus
    end
    else // Instruindo CRT a apenas transações de PIX
    if (DMTEF.FTipoDocumento.EspMovimentar = 'PX') then
    begin
      Req.GravaInformacao(011,000,'20'); // 20 - Cartão de débito – à vista
      Req.GravaInformacao(800,001,'5'); // 10: Cartão de crédito – à vista // multi plus
    end;
  end;
end;

procedure AlimentarParametrosTef(Req: TACBrTEFDReq);
begin
  if (DMTEF.ACBrTEFD1.GPAtual = gpPayGo) then
    AlimentarPayGo(Req)
  else
  if (DMTEF.ACBrTEFD1.GPAtual = gpTefDial) then
    AlimentarTEFDial(Req)
  else
   if (DMTEF.ACBrTEFD1.GPAtual = gpTefAuttar) then
    AlimentarAuttar(Req)
  else
  if (DMTEF.ACBrTEFD1.GPAtual = gpTefElgin) then
    AlimentarElgin(Req)
  else
    AlimentarTEFDial(Req);

end;

function AdicionarPagamento(pEspecieMoeda: TEspecieMoeda; pPedido, pPagador: integer; AValor: Double): TACBrTEFResp;
var
  Ok, TemTEF: Boolean;
  ReajusteValor: Double;
  UltResp: TACBrTEFResp;
  FAcrescimo: Double;
  FConfirmada: Boolean;
  FHora: TDateTime;
  FRedeCNPJ: String;
  FNSU: String;
  FRede: String;
  FSaque: Double;
  FTipoPagamento, vDoc: String;
  FValorPago: Currency;
  vCartaoCredito: TCartaoCredito;

  procedure InformarParametrosCartaoCredito;
  var
     Parcelas: Integer;
  begin
    // Instruindo CRT a apenas transações de Crédito...
    // Isso é Opcional, e está aqui apenas para demonstração
    if (DMTEF.ACBrTEFD1.GPAtual = gpPayGoWeb) then
    begin
      DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_CARDTYPE]:='01'; //01: crédito
      DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_PAYMNTTYPE]:='1'; //01: crédito
      if (pEspecieMoeda.EspParcelar <> 'S') then
      begin
        DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_FINTYPE]:= iif(pEspecieMoeda.EspNrParcelas > 1, '4', '1'); //01: à vista, 2: parcelado
        if (pEspecieMoeda.EspNrParcelas > 1) then
        begin
           DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_INSTALLMENTS]:= IntToStr(pEspecieMoeda.EspNrParcelas);
        end;
      end
      else
      begin
        Parcelas := StrToIntDef(UClassMapaMesa.RetornarValorTecladoTouch('Informar Número Parcelas', false), 1);
        DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_FINTYPE]:= iif(Parcelas > 1, '4', '1'); //01: à vista, 2: parcelado
        if (Parcelas > 1) then
        begin
           DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_INSTALLMENTS]:= IntToStr(Parcelas);
        end;
      end;
    end
    else if (DMTEF.ACBrTEFD1.GPAtual = gpTefAuttar) then
    begin
      DMTEF.ACBrTEFD1.TEFAuttar.Req.GravaInformacao(011,000,'10');
    end
    else if (DMTEF.ACBrTEFD1.GPAtual = gpTefDial) then
    begin

    end
    else
    if (DMTEF.ACBrTEFD1.GPAtual = gpCliSiTef) then
      DMTEF.ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 3;
  end;

  procedure InformarParametrosCartaoDebito;
  var Parcelas: String;
  begin
    // Instruindo CRT a apenas transações de Débito
    if (pEspecieMoeda.EspDebitoPreDatado = 'S') and (pEspecieMoeda.EspParcelar = 'S') then
    begin
      Parcelas := UClassMapaMesa.RetornarValorTecladoTouch('Informar Número Parcelas', false);
      If Parcelas = '' then Parcelas := '1';

      if (Parcelas <> '') and (Parcelas <> '-1') and (Parcelas <> '0') then
         begin
            try
               StrToInt(Parcelas);
            except
               Parcelas := '1';
            end;
         end;
    end;

    if (DMTEF.ACBrTEFD1.GPAtual = gpPayGoWeb) then
    begin
      DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_CARDTYPE]:='02'; //02: débito
      if pEspecieMoeda.EspDebitoPreDatado = 'S' then
      begin
        DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_FINTYPE]:='08'; //08: pre datado

        if (StrToIntDef(Parcelas, 0)  > 1) then
          DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_INSTALLMENTS]:= Parcelas
          else
          DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_INSTALLMENTS]:= '1';

        DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_INSTALLMDATE]:= FormatDateTime('ddmmyy', Date + pEspecieMoeda.EspDias);
      end
      else
        DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_FINTYPE]:='01'; //01: à vista
    end
    else if (DMTEF.ACBrTEFD1.GPAtual = gpTefDial) then
    begin
      if pEspecieMoeda.EspDebitoPreDatado = 'S' then
      begin
       DMTEF.ACBrTEFD1.TEFDial.Req.GravaInformacao(011,000,'21');

       if (StrToIntDef(Parcelas, 0) > 1) then
         DMTEF.ACBrTEFD1.TEFDial.Req.GravaInformacao(018,000,Parcelas)
       else
         DMTEF.ACBrTEFD1.TEFDial.Req.GravaInformacao(018,000,'1');

       DMTEF.ACBrTEFD1.TEFDial.Req.GravaInformacao(024,000,FormatDateTime('ddmmyyyy', Date + pEspecieMoeda.EspDias));
      end
      else
      DMTEF.ACBrTEFD1.TEFDial.Req.GravaInformacao(011,000,'20');

    end
    else if (DMTEF.ACBrTEFD1.GPAtual = gpCliSiTef) then
    begin
      DMTEF.ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 2;
    end;
  end;

  procedure InformarParametrosCarteiraDigital;
  begin
    // Instruindo CRT a apenas transações de Débito
    if (DMTEF.ACBrTEFD1.GPAtual = gpPayGoWeb) then
      DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_PAYMNTTYPE]:='8' // Modalidade de pagamento:   1: cartão   2: dinheiro   4: cheque   8: carteira virtual
    else if (DMTEF.ACBrTEFD1.GPAtual = gpCliSiTef) then
    begin
      if (DMTEF.fdmtbTEFTEF_EXIBIR_QRCODE.AsString = 'S') then
        DMTEF.ACBrTEFD1.TEFCliSiTef.Restricoes  := '{DevolveStringQRCode=1}' {No CheckOut}
      else
        DMTEF.ACBrTEFD1.TEFCliSiTef.Restricoes := '{DevolveStringQRCode=0}'; {No PinPad}

      DMTEF.ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 122;
    end
    else
    if (DMTEF.ACBrTEFD1.GPAtual = gpTEFElgin) then
    begin

    end;
  end;

begin
  Ok := False;
  TemTEF := False;
  DMTEF.FTipoBotaoOperacao := bopCancelarVenda;
  DMTEF.FPedido := EmptyStr;
  DMTEF.FNrNotaFiscal := EmptyStr;
  DMTEF.FTipoDocumento := pEspecieMoeda;

  vDoc := iif(pPedido > 0, IntToStr(pPedido), '');

  if (DMTEF.ACBrTEFD1.GPAtual = gpPayGoWeb) then
    DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.Clear
  else if (DMTEF.ACBrTEFD1.GPAtual = gpCliSiTef) then
    DMTEF.ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 0
  else if (DMTEF.ACBrTEFD1.GPAtual = gpTefDial) then
  begin
    if Assigned(FrmFundo) and FrmFundo.Showing then
    begin
      FrmFundo.lblMensagem.Caption := 'APROXIME, INSIRA OU PASSE O CARTÃO';
    end;
  end;

  // Confirma transação pendente para garantir que
  if (DMTEF.ACBrTEFD1.RespostasPendentes.Count > 0) then
  begin
    DMTEF.ACBrTEFD1.ConfirmarTransacoesPendentes(false);
  end;

  // ** NOTA **
  // Usa '01' como Indice de Forma de Pagamento de ECF, para todas as operações TEF,
  // para evitar que o ACBrTEFD tente separar os Comprovantes por Forma de Pagamento

//  if (pEspecieMoeda.EspMovimentar = 'CH') then          // 02-CHEQUE
//  begin
//    Ok := DMTEF.ACBrTEFD1.CHQ(AValor, '01', vDoc);
//    TemTEF := True;
//  end
//  else
  if (pEspecieMoeda.EspMovimentar = 'CC') then     // 03-CREDITO
  begin
    InformarParametrosCartaoCredito;
    Ok := DMTEF.ACBrTEFD1.CRT(AValor, '01', vDoc);
    TemTEF := True;
  end
  else
  if (pEspecieMoeda.EspMovimentar = 'CD') then     // 04-DEBITO
  begin
    InformarParametrosCartaoDebito;
    Ok := DMTEF.ACBrTEFD1.CRT(AValor, '01', vDoc);
    TemTEF := True;
  end
  else
  if (MatchStr(pEspecieMoeda.EspMovimentar, ['CB', 'PX'])) then    // 05-CARTEIRA DIGITAL
  begin
    if (DMTEF.ACBrTEFD1.GPAtual = gpTEFElgin) then
    begin
      Ok := DMTEF.ACBrTEFD1.TefElgin.PIX(AValor, '01', vDoc);
    end
    else
    begin
      DMTEF.FTestePayGo := 27;
      InformarParametrosCarteiraDigital;
      Ok := DMTEF.ACBrTEFD1.CRT(AValor, '01', vDoc);
    end;
    TemTEF := True;
  end
  else
  begin
    raise Exception.Create('Pagamento não compatível com TEF');
//    Ok := True;                  // Pagamentos não especificado
//    if (DMTEF.ACBrTEFD1.GPAtual = gpPayGoWeb) then
//      DMTEF.ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_PAYMNTTYPE]:='0'
//    else
//    if (DMTEF.ACBrTEFD1.GPAtual = gpCliSiTef) then
//    begin
//      DMTEF.ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 0;
//      Ok := DMTEF.ACBrTEFD1.CRT(AValor, '01', vDoc);
//      TemTEF := True;
//    end;
  end;

  if Ok then
  begin
    UltResp := DMTEF.ACBrTEFD1.RespostasPendentes[DMTEF.ACBrTEFD1.RespostasPendentes.Count-1];
  end
  else
  begin
    UltResp := nil;
  end;

  Result := UltResp;
end;

procedure AdicionarLinhaImpressao(ALinha: String);
begin
  if Assigned(FrmManBalcao) and (FrmManBalcao.Showing) then
    FrmManBalcao.mImpressao.Lines.Add(ALinha);

  if Assigned(FrmManPedidoVendaConfig) and (FrmManPedidoVendaConfig.Showing) then
    FrmManPedidoVendaConfig.mImpressao.Lines.Add(ALinha);

  if DMTEF.ACBrPosPrinter1.Ativo then
    DMTEF.ACBrPosPrinter1.Imprimir(ALinha);
end;

procedure AdicionarLinhaLog(AMensagem: String);
begin
  if Assigned(FrmManPedidoVendaConfig) and (FrmManPedidoVendaConfig.Showing) then
    FrmManPedidoVendaConfig.mmoLog.Lines.Add(AMensagem);

  if Assigned(FrmManBalcao) and (FrmManBalcao.Showing) then
  begin
    FrmManBalcao.mmoLog.Lines.Add(AMensagem);
    FrmManBalcao.mmoLogTef2.Lines.Add(AMensagem);
  end;
end;

procedure MensagemTEF(const MsgOperador, MsgCliente: String; Fechar: Boolean = True);
var
  vMsgCliente: String;
begin
  vMsgCliente := Trim(MsgCliente);
//  if (DMTEF.FTipoBotaoOperacao = bopLiberarCaixa) and (Trim(vMsgCliente) = 'PROCESSANDO...') and (Trim(MsgOperador) = '') then
//    vMsgCliente := EmptyStr;

  if (Trim(MsgOperador) <> '') or (Trim(vMsgCliente) <> '') then
  begin
    if not(Assigned(FrmMsgTEF)) then
    begin
      Application.CreateForm(TFrmMsgTEF, FrmMsgTEF);
      FrmMsgTEF.lMensagemOperador.Caption := '';
      FrmMsgTEF.lMensagemOperador.Caption := '';
      FrmMsgTEF.btnFechar.Visible := Fechar;
      FrmMsgTEF.Show;
    end;
  end;

  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.btnFechar.Visible := Fechar;
    FrmMsgTEF.lMensagemOperador.Caption := Trim(MsgOperador);
    FrmMsgTEF.lMensagemCliente.Caption := Trim(vMsgCliente);

    if (Assigned(FrmManFinalizarAuto) and (FrmManFinalizarAuto.Showing)) then
    begin
      if (Tglobal.GetInstance.SubstituirCaracterEspecial(UpperCase(FrmMsgTEF.lMensagemOperador.Caption), true) = 'AGUARDE O CARTAO') then
      begin
        FrmMsgTEF.lMensagemOperador.Caption := 'APROXIME, INSIRA OU PASSE O CARTÃO';
      end;
      if (Tglobal.GetInstance.SubstituirCaracterEspecial(UpperCase(FrmMsgTEF.lMensagemCliente.Caption), true) = 'AGUARDE O CARTAO') then
      begin
        FrmMsgTEF.lMensagemCliente.Caption := 'APROXIME, INSIRA OU PASSE O CARTÃO';
      end;
    end;
    FrmMsgTEF.pMensagemOperador.Visible := (Trim(FrmMsgTEF.lMensagemOperador.Caption) <> '');
    FrmMsgTEF.pMensagemCliente.Visible := (Trim(FrmMsgTEF.lMensagemCliente.Caption) <> '');

    if not(FrmMsgTEF.pMensagemOperador.Visible) then
      FrmMsgTEF.pMensagemCliente.Align := alClient
    else
      FrmMsgTEF.pMensagemCliente.Align := alBottom;

    if Assigned(FrmFundo) and FrmFundo.Showing then
    begin
      FrmFundo.lblMensagem.Caption := iif(FrmMsgTEF.lMensagemCliente.Caption <> '',
                                          Trim(FrmMsgTEF.lMensagemCliente.Caption),
                                          Trim(FrmMsgTEF.lMensagemOperador.Caption));

    end;

    if (Trim(MsgOperador) = '') and (vMsgCliente = '') then
    begin
      FrmMsgTEF.Close;
      FreeAndNil(FrmMsgTEF);
    end
    else
      FrmMsgTEF.BringToFront;
  end;



  if Assigned(FrmManBalcao) then
  begin
    if (FrmManBalcao.pgcManutencao.ActivePage = FrmManBalcao.tsDadosPrincipais) then
    begin
      FrmManBalcao.lblMsgOperadorTEF.Caption := Trim(MsgOperador);
      FrmManBalcao.lblMsgClienteTef.Caption := Trim(vMsgCliente);

      FrmManBalcao.lblMsgOperadorTEF.Visible := (Trim(FrmManBalcao.lMensagemOperador.Caption) <> '');
      FrmManBalcao.lblMsgClienteTef.Visible := (Trim(FrmManBalcao.lMensagemCliente.Caption) <> '');
      FrmManBalcao.pnlMsgTef2.Visible := FrmManBalcao.lblMsgOperadorTEF.Visible or FrmManBalcao.lblMsgClienteTef.Visible;
    end
    else
    begin
      FrmManBalcao.lMensagemOperador.Caption := Trim(MsgOperador);
      FrmManBalcao.lMensagemCliente.Caption := vMsgCliente;

      FrmManBalcao.pMensagemOperador.Visible := (Trim(FrmManBalcao.lMensagemOperador.Caption) <> '');
      FrmManBalcao.pMensagemCliente.Visible := (Trim(FrmManBalcao.lMensagemCliente.Caption) <> '');
      FrmManBalcao.pnlMensagemTEF.Visible := FrmManBalcao.pMensagemOperador.Visible or FrmManBalcao.pMensagemCliente.Visible;
    end;
  end
  else
  if Assigned(FrmManBalcaoFinalizar) then
  begin
      FrmManBalcaoFinalizar.lMensagemOperador.Caption := MsgOperador;
      FrmManBalcaoFinalizar.lMensagemCliente.Caption := vMsgCliente;

      FrmManBalcaoFinalizar.pMensagemOperador.Visible := (Trim(FrmManBalcaoFinalizar.lMensagemOperador.Caption) <> '');
      FrmManBalcaoFinalizar.pMensagemCliente.Visible := (Trim(FrmManBalcaoFinalizar.lMensagemCliente.Caption) <> '');
      FrmManBalcaoFinalizar.pnlMensagemTEF.Visible := FrmManBalcaoFinalizar.pMensagemOperador.Visible or FrmManBalcaoFinalizar.pMensagemCliente.Visible;
  end;


  Application.ProcessMessages;

end;

function RetornarSituacaoECF(): String;
var
  RetornoECF: String;
begin
  RetornoECF := 'O';
  //"L" - Livre
  //"V" - Venda de Itens
  //"P" - Pagamento (ou SubTotal efetuado)
  //"C" ou "R" - CDC ou Cupom Vinculado
  //"G" ou "R" - Relatório Gerencial
  //"N" - Recebimento Não Fiscal
  //"O" - Outro
  if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.Active) then
  begin
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString = 'R') or
       (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString = 'D') then
    begin
      RetornoECF := 'P';
    end
    else
      RetornoECF := 'L';
  end
  else
  if (TPedidoVenda.VendaIniciada) then
  begin
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or
       (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'D') then
    begin
      RetornoECF := 'P';
    end
    else
      RetornoECF := 'L';
  end
  else
  if (TPDV.VendaIniciada) then
  begin
    if (DMPDVNovo.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or
       (DMPDVNovo.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'D') then
    begin
      RetornoECF := 'P';
    end
    else
      RetornoECF := 'L';
  end
  else
  if (TOrdemServico.VendaIniciada) then
  begin
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'A') or
       (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'D') then
    begin
      RetornoECF := 'P';
    end
    else
      RetornoECF := 'L';
  end
  else
  begin
    RetornoECF := 'L';
  end;

  Result := RetornoECF;
end;

procedure BloqueiaTela(pBloqueia: Boolean);
begin
  if Assigned(FrmManBalcao) then
    FrmManBalcao.Enabled := not pBloqueia
  else
  if Assigned(FrmManBalcaoTouch) then
    FrmManBalcaoTouch.Enabled := not pBloqueia
  else
  if Assigned(FrmManBalcaoFinalizar) then
    FrmManBalcaoFinalizar.Enabled := not pBloqueia;

  AdicionarLinhaLog('BloqueiaMouseTeclado = '+IfThen(pBloqueia,'SIM', 'NAO'));
end;

procedure AdmTef();
begin
  DMTEF.FTipoBotaoOperacao := bopLiberarCaixa;
  try
    ConfiguraImpressora(True);
    DMTEF.ACBrTEFD1.ADM;
  finally
    ConfiguraImpressora(False);
    DMTEF.FTipoBotaoOperacao := bopLiberarCaixa;
  end;
end;

function RetornarSubTotal():Currency;
begin
  if (TPedidoVenda.VendaIniciada) then
    Result := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency
  else
  if (TPDV.VendaIniciada) then
    Result := DMPDVNovo.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency
  else
  if (TOrdemServico.VendaIniciada) then
    Result := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency
  else
  if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.Active) then
  begin
    Result :=  DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBER.AsCurrency;
  end;
end;

function RetornarValorRestante():Currency;
begin
  if (TPedidoVenda.VendaIniciada) then
    Result := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DIFERENCA.AsCurrency
  else
  if (TPDV.VendaIniciada) then
    Result := DMPDVNovo.fdqryTB_PEDIDO_VENDAPEV_VALOR_DIFERENCA.AsCurrency
  else
  if (TOrdemServico.VendaIniciada) then
    Result := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency
  else
  if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.Active) then
  begin
    Result :=  DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency;
  end;
end;

procedure ExibirQrCode();
begin
  if not(Assigned(FrmMsgTEF)) then
  begin
    Application.CreateForm(TFrmMsgTEF, FrmMsgTEF);
    FrmMsgTEF.btnFechar.Visible := True;
    FrmMsgTEF.Show;
  end;
  FrmMsgTEF.lblGerandoQrCode.Visible := True;
  FrmMsgTEF.imgQRCode.Visible := False;
  FrmMsgTEF.pgcTEF.ActivePage := FrmMsgTEF.tsQrCode;
end;

procedure OcultarQrCode();
begin
  if not(Assigned(FrmMsgTEF)) then
    exit;
  FrmMsgTEF.pgcTEF.ActivePage := FrmMsgTEF.tsMsg;
end;

procedure ImprimirQrCode();
begin
  if (DMTEF.FDadosQRCode = EmptyStr) then
    Exit;
  AdicionarLinhaImpressao( '</zera></ce>'+
                               '<qrcode_largura>8</qrcode_largura>'+
                               '<qrcode>'+DMTEF.FDadosQRCode+'</qrcode>'+
                               '</lf></lf></corte_total>');
end;

procedure ImprimirComprovanteTEF(pTela: String; pId: Integer);
var
  vImpressao, I: Integer;
  vImp1, vImp2: String;
begin
  DMTEF.ACBrTEFD1.ConfirmarTransacoesPendentes(false); //Não apaga agora, pois será usado na impressão

  if not(DMTEF.ACBrTEFD1.RespostasPendentes.Count > 0) then
    exit;

  vImpressao := StrToIntDef(DMTEF.fdmtbTEFIMP_RELATORIO.AsString, 0);
  if (vImpressao > 0) then
  begin
    for I := 0 to Pred(DMTEF.ACBrTEFD1.RespostasPendentes.Count) do
    begin
      vImp1 := DMTEF.ACBrTEFD1.RespostasPendentes[I].ImagemComprovante1aVia.Text + 'NSU: ' + DMTEF.ACBrTEFD1.RespostasPendentes[I].NSU + sLineBreak;
      vImp2 := DMTEF.ACBrTEFD1.RespostasPendentes[I].ImagemComprovante2aVia.Text + 'NSU: ' + DMTEF.ACBrTEFD1.RespostasPendentes[I].NSU + sLineBreak;
      if (DMTEF.FPedido <> EmptyStr) and (DMTEF.FNrNotaFiscal <> EmptyStr) then
      begin
        vImp1 := vImp1 + 'Pedido: ' + DMTEF.FPedido + '   Nota Fiscal: ' + DMTEF.FNrNotaFiscal + sLineBreak;
        vImp2 := vImp2 + 'Pedido: ' + DMTEF.FPedido + '   Nota Fiscal: ' + DMTEF.FNrNotaFiscal + sLineBreak;
      end
      else
      if (DMTEF.FPedido <> EmptyStr) then
      begin
        vImp1 := vImp1 + SlineBreak + 'Pedido: ' + DMTEF.FPedido + sLineBreak;
        vImp2 := vImp2 + SlineBreak + 'Pedido: ' + DMTEF.FPedido + sLineBreak;
      end;

      if (DMTEF.FPedido <> EmptyStr) then
        TPedidoVendaFinanceiro.AtualizarComprovantesTef(pId, DMTEF.ACBrTEFD1.RespostasPendentes[I].NSU, vImp1,vImp2);

      if (DMTEF.fdmtbTEFIMP_NAO_IMPRIMIR_VENDA.AsString <> 'S') then
        UGeradorRelatorio.PrepararRelatorio(vImpressao, pId, 0, '', False,
              (DMTEF.fdmtbTEFIMP_VISUALIZAR.AsString = 'S'),
              (DMTEF.fdmtbTEFIMP_VISUALIZAR.AsString = 'S'), True, '', 1, pTela,
              vImp1,
              vImp2);
    end;

    DMTEF.ACBrTEFD1.ApagarRespostasPendentes;
  end
  else
  begin
    for I := 0 to Pred(DMTEF.ACBrTEFD1.RespostasPendentes.Count) do
    begin
      vImp1 := DMTEF.ACBrTEFD1.RespostasPendentes[I].ImagemComprovante1aVia.Text + 'NSU: ' + DMTEF.ACBrTEFD1.RespostasPendentes[I].NSU + sLineBreak;
      vImp2 := DMTEF.ACBrTEFD1.RespostasPendentes[I].ImagemComprovante2aVia.Text + 'NSU: ' + DMTEF.ACBrTEFD1.RespostasPendentes[I].NSU + sLineBreak;
      if (DMTEF.FPedido <> EmptyStr) and (DMTEF.FNrNotaFiscal <> EmptyStr) then
      begin
        vImp1 := vImp1 + 'Pedido: ' + DMTEF.FPedido + '   Nota Fiscal: ' + DMTEF.FNrNotaFiscal + sLineBreak;
        vImp2 := vImp2 + 'Pedido: ' + DMTEF.FPedido + '   Nota Fiscal: ' + DMTEF.FNrNotaFiscal + sLineBreak;
      end
      else
      if (DMTEF.FPedido <> EmptyStr) then
      begin
        vImp1 := vImp1 + SlineBreak + 'Pedido: ' + DMTEF.FPedido + sLineBreak;
        vImp2 := vImp2 + SlineBreak + 'Pedido: ' + DMTEF.FPedido + sLineBreak;
      end;

      if (DMTEF.FPedido <> EmptyStr) then
        TPedidoVendaFinanceiro.AtualizarComprovantesTef(pId, DMTEF.ACBrTEFD1.RespostasPendentes[I].NSU, vImp1,vImp2);
    end;

    DMTEF.ACBrTEFD1.ImprimirTransacoesPendentes();
    DMTEF.ACBrTEFD1.ApagarRespostasPendentes;
  end;

  DMTef.FPedido := '';
end;

function RetornarBandeira(dadosTef: TACBrTEFResp): String;
var
  vBandeira: STring;
begin
  vBandeira := '';
  // no SITEF o Código da bandeira vem em dadosTef.NFCeSAT.Bandeira
  if (StrToIntDef(dadosTef.NFCeSAT.Bandeira, 0) > 0) and
     (StrToIntDef(dadosTef.NFCeSAT.Bandeira, 0) < 99) then
    vBandeira := dadosTef.NFCeSAT.Bandeira
  else if (StrToIntDef(dadosTef.CodigoBandeiraPadrao, 0) > 0) and
    (StrToIntDef(dadosTef.CodigoBandeiraPadrao, 0) < 99)  then
    vBandeira := dadosTef.CodigoBandeiraPadrao
  else
  begin
    vBandeira := UClassCartaoCredito.RetornarCodigoBandeira(dadosTef.NFCeSAT.Bandeira);

    if (vBandeira = '99') then
    begin
      vBandeira := UClassCartaoCredito.RetornarCodigoBandeira(dadosTef.NomeAdministradora);
    end;
  end;

  if (Length(vBandeira) > 2) then
  begin
    if (StrToIntDef(vBandeira, 0) > 0) then
    begin
      vBandeira := FormatFloat('00', StrToIntDef(vBandeira, 0));
    end;
  end;

  Result := vBandeira;

end;

function ValidarTipoDocumentoRetornoTef(pEspecieMoeda: TEspecieMoeda; UltResp: TACBrTEFResp): TEspecieMoeda;
var
  vEspecieMoedaTemp: TEspecieMoeda;
begin
  if (UltResp.Credito) then
  begin
    if(pEspecieMoeda.EspMovimentar <> 'CC' ) then
    begin
      vEspecieMoedaTemp := UClassEspecieMoeda.RetornarEspecieMoedaTipo('CC', True, 0);
      if (vEspecieMoedaTemp.EspId > 0) then
      begin
        Result := vEspecieMoedaTemp;
        exit;
      end;
    end;
  end
  else
  if (UltResp.Debito) then
  begin
    if (pEspecieMoeda.EspMovimentar <> 'CD' ) then
    begin
      vEspecieMoedaTemp := UClassEspecieMoeda.RetornarEspecieMoedaTipo('CD', True, 0);
      if (vEspecieMoedaTemp.EspId > 0) then
      begin
        Result := vEspecieMoedaTemp;
        exit;
      end;
    end
  end
  else
  if (UltResp.Voucher) then
  begin
    if (pEspecieMoeda.EspMovimentar <> 'CC' ) then
    begin
      vEspecieMoedaTemp := UClassEspecieMoeda.RetornarEspecieMoedaTipo('CC', True, 10);
      if (vEspecieMoedaTemp.EspId > 0) then
      begin
        Result := vEspecieMoedaTemp;
        exit;
      end;
    end
  end
  else
  begin
    // PIX
    if (UltResp.TipoTransacao = 99) then
    begin
      vEspecieMoedaTemp := UClassEspecieMoeda.RetornarEspecieMoedaTipo('PX', True, 0);
      if (vEspecieMoedaTemp.EspId > 0) then
      begin
        Result := vEspecieMoedaTemp;
        exit;
      end;
    end;
  end;

  Result := pEspecieMoeda;
end;

function DetectarPinpad(): String;
var
  sl: TStringList;
  PortFound: String;
  i: Integer;
begin
  sl := TStringList.Create;
  try
    DMTEF.ACBrAbecsPinPad1.Device.AcharPortasSeriais( sl );
    i := 0;
    PortFound := '';
    while (i < sl.Count) and (PortFound = '') do
    begin
      try
        DMTEF.ACBrAbecsPinPad1.Disable;
        DMTEF.ACBrAbecsPinPad1.Port := sl[i];
        DMTEF.ACBrAbecsPinPad1.Enable;
        try
          DMTEF.ACBrAbecsPinPad1.OPN;
          DMTEF.ACBrAbecsPinPad1.CLO;
          PortFound := DMTEF.ACBrAbecsPinPad1.Port;
        finally
          DMTEF.ACBrAbecsPinPad1.Disable;
        end;
      except
      end;
      Inc(i);
    end;
    if (PortFound <> '') then
      DMTEF.fdmtbTEFPP_PORTA.AsString := PortFound;

    Result := PortFound;

//    if (PortFound <> '') then
//    begin
//      ShowMessage('PinPad encontrado '+PortFound);
//      cbxPort.Items.Assign(sl);
//      cbxPort.Text := PortFound;
//    end
//    else
//      ShowMessage('PinPad não encontrado');
  finally
    sl.Free;
  end;
end;

function AtivarDesativarPinPad(pPorta: String; pAlinhamento: Integer): Boolean;
begin
  if (DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger > 0) then
  begin
    DMTEF.ACBrTEFD1.DesInicializar(TACBrTEFDTipo(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger));
  end;
  DMTEF.ACBrAbecsPinPad1.Port := pPorta;
  DMTEF.ACBrAbecsPinPad1.MsgAlign := TACBrAbecsMsgAlign(pAlinhamento);
  DMTEF.ACBrAbecsPinPad1.MsgWordWrap := True;
  DMTEF.ACBrAbecsPinPad1.IsEnabled := NOT(DMTEF.ACBrAbecsPinPad1.IsEnabled);
  Result := DMTEF.ACBrAbecsPinPad1.IsEnabled;
end;

function AtivarPinPad(): Boolean;
begin
  if (DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger > 0) then
  begin
    DMTEF.ACBrTEFD1.DesInicializar(TACBrTEFDTipo(DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger));
  end;
  DMTEF.ACBrAbecsPinPad1.Port := DMTEF.fdmtbTEFPP_PORTA.AsString;
  DMTEF.ACBrAbecsPinPad1.MsgAlign := TACBrAbecsMsgAlign(DMTEF.fdmtbTEFPP_ALINHAMENTO_MSG.AsInteger);
  DMTEF.ACBrAbecsPinPad1.MsgWordWrap := True;
  DMTEF.ACBrAbecsPinPad1.Enable;
end;

procedure DesabilitarPinPad();
begin
  // Fecha comunicação com o PinPad, para liberar a Porta
  if DMTEF.ACBrAbecsPinPad1.IsEnabled then
    DMTEF.ACBrAbecsPinPad1.CLO;

  DMTEF.ACBrAbecsPinPad1.Disable;
end;


function CapturarValorPinPad(vTipo, vTimeout: Integer): String;
var
  vSaida: string;
begin
  try

    Application.CreateForm(TFrmMsgTEF, FrmMsgTEF);
    try
      FrmMsgTEF.lMensagemCliente.Caption := 'Aguardando digitação' + SlineBreak + 'do CPF/CNPJ';
      FrmMsgTEF.lMensagemOperador.Caption := 'Aguardando digitação do CPF/CNPJ';
      FrmMsgTEF.pMensagemOperador.Visible := true;
      FrmMsgTEF.btnFechar.Visible := false;
      FrmMsgTEF.FormStyle := fsStayOnTop;
      FrmMsgTEF.Show;
      Application.ProcessMessages;

      if (DMTEF.fdmtbTEFTEF_GERENCIADOR.AsInteger > 0) then
      begin
        DMTEF.ACBrTEFD1.CDP('F', vSaida);  // F=CPF
        Result := vSaida;
      end
      else
      begin
        DMTEF.ACBrAbecsPinPad1.OPN;
        Result := DMTEF.ACBrAbecsPinPad1.GCD(TACBrAbecsMSGIDX(vTipo), vTimeout);
      end;

    finally
      FreeAndNil(FrmMsgTEF);
    end;
  except
    On E: EACBrAbecsPinPadTimeout do
      raise Exception.Create('USER TIMEOUT');
    else
      raise;
  end;
end;

procedure MostrarMsgDisplay(pMsg: String);
begin
  DMTEF.ACBrAbecsPinPad1.DEX(pMsg);
end;

end.
