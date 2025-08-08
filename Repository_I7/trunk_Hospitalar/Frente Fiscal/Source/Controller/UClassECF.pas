unit UClassECF;

interface

uses UDMCupomFiscal, System.SysUtils, Forms, ACBrECF, ACBrDevice, ACBrPAFClass, DB,
     UClassGlobal, FireDAC.Comp.Client, UDMBase, ACBrBAL, Dialogs, ACBrTEFD,
     ACBrAAC, ACBrPAF, ACBrEAD,  ACBrTEFDCliSiTef, ACBrTEFDClass, ACBrUtil,
     System.Classes, System.StrUtils, ACBrECFClass;

type
  TReducaoZ = Class
  Protected
    FRDZ_ID                    : Integer;
    FRDZ_Movimento             : TDate;
  Published
    property RDZ_ID                    : Integer  read FRDZ_ID               write FRDZ_ID;
    property RDZ_Movimento             : TDate    read FRDZ_Movimento        write FRDZ_Movimento;
  End;

  TECF = Class
  Protected
    FECFId                   : Integer;
    FECFDescricao          : string;

  Published
    property ECFId               : Integer  read FECFId                 write FECFId;
    property ECFDescricao      : string   read FECFDescricao        write FECFDescricao;
  End;

function ConfigurarEcf(): Boolean;
function VerificarEstadoImpressora(): TACBrECFEstado;
procedure AbreCupomFiscal();
procedure ConfigurarBalanca();

procedure EfetuarPagamento(pIndice, pObservacao: string; pValorPagamento: Currency; pTEF: Boolean; pVlrDescAcre: Currency = 0);
procedure SubTotalizaCupomFiscal(pVlrDescAcre: Currency = 0);
procedure AbreGaveta();
procedure FecharCupom(pUF, pMensagem: String; pTotalImposto, pTotalEstadual, pTotalMunicipal: Currency);
procedure CancelarCupomFiscal();

procedure VenderItemCupomFiscal(pCodigo, pProduto, pAliqICMS, pUnidade, pTipoAcresDesc, pAcresDesc: string; pQtde, pPreco, pValorAcresDesc: Currency);
procedure CancelaItemCupomFiscal(pItem: Integer);
procedure AcrescimoDescontoUltimoItem(pAcresDesc, pTipoValor: string; pValor: Currency); // pAcresDes = A - Acrescimo, D - Desconto; pTipoValor = '$' - Valor, '%' - Porcentagem;

procedure EmitirReducaoZ();
procedure EmitirLeituraX();

function VerificaExisteReducaoZ(pECF: integer; pMovimento: TDate): TReducaoZ;
procedure LerDadosReducaoZ();
procedure LerDadosUltimaReducaoZ();
procedure RegistroPAFECF(pDtInicial, pDtFinal: TDate);
procedure EmitirMemoriaFiscal(pTipo, pDestino, pIntervalo: string; pCooInicial, pCooFinal: Integer; pDtInicial, pDtFinal: TDate);

function RetornarDadosECF(pECF: integer): TECF;
function ConfiguraTEF(): Boolean;

function VerificaSeDiaIniciado(pECF: integer; pMovimento: TDate): Boolean;
procedure IncluirInicioDia(pECF: Integer; pDataMovimento: TDate);
procedure FinalizaInicioDia(pECF: integer; pMovimento: TDate);

procedure IncluirRegistroR01();
function VerificarSeExisteAliquota(pAliquota: string): Boolean;

implementation

uses UClassConfiguracao, UClassCupomFiscal, UPrincipal;

function ConfigurarEcf(): Boolean;
begin
  Result := False;
  try
    //Se não existir a pasta ECF, cria
    if (not (DirectoryExists(ExtractFilePath(Application.ExeName) + '\ECF'))) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\ECF');
    //CARREGAR PARÂMETROS DO ECF
    TConfiguracaoECF.GetInstance.CarregarConfiguracao(ExtractFilePath(Application.ExeName) + 'ECF\ConfiguraPDV.Ini');
    DMCupomFiscal.ECFImpressora.Modelo                   := TACBrECFModelo(TConfiguracaoECF.FInstance.ECFModelo);
    DMCupomFiscal.ECFImpressora.Porta                    := TConfiguracaoECF.GetInstance.ECFPorta;
    DMCupomFiscal.ECFImpressora.Device.Baud              := TConfiguracaoECF.GetInstance.ECFSerialParams;
    DMCupomFiscal.ECFImpressora.TimeOut                  := TConfiguracaoECF.GetInstance.ECFTimeOut;

    // Ativar o ECF
    if not(DMCupomFiscal.ECFImpressora.Ativo) then
      DMCupomFiscal.ECFImpressora.ECF.Ativar;

    DMCupomFiscal.ECFImpressora.IgnorarErroSemPapel      := True;
    DMCupomFiscal.ECFImpressora.LinhasEntreCupons        := 5;
    DMCupomFiscal.ECFImpressora.Operador                 := tglobal.GetInstance.UsuNome;
    DMCupomFiscal.ECFImpressora.ExibeMensagem            := False;
    DMCupomFiscal.ECFImpressora.ReTentar                 := False;
    DMCupomFiscal.ECFImpressora.Device.ProcessMessages   := False;

    if (TConfiguracaoECF.GetInstance.ECFDescricao2Linhas = 'S') then
      DMCupomFiscal.ECFImpressora.DescricaoGrande := True;

    if (not(FileExists(ExtractFilePath(Application.ExeName) + '\ECF\LogECF.txt'))) then
      FileCreate(ExtractFilePath(Application.ExeName) + '\ECF\LogECF.txt');
    DMCupomFiscal.ECFImpressora.ArqLOG := ExtractFilePath(Application.ExeName) + 'ECF\LogECF.txt';

    DMCupomFiscal.ECFImpressora.MsgPoucoPapel            := -1;
    DMCupomFiscal.ECFImpressora.ArqLOG                   := ExtractFilePath(Application.ExeName) + '\ECF\LogECF.txt';
    DMCupomFiscal.ECFPAF.Path                            := ExtractFilePath(Application.ExeName) + '\ECF\';
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.RazaoSocial    := TConfiguracaoECF.GetInstance.ACBRAACRazao_social;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.CNPJ           := TConfiguracaoECF.GetInstance.ACBRAACCNPJ;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.IE             := TConfiguracaoECF.GetInstance.ACBRAACIE;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.IM             := TConfiguracaoECF.GetInstance.ACBRAACIM;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Endereco       := TConfiguracaoECF.GetInstance.ACBRAACEndereco;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Cidade         := TConfiguracaoECF.GetInstance.ACBRAACCidade;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Cep            := TConfiguracaoECF.GetInstance.ACBRAACCep;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Telefone       := TConfiguracaoECF.GetInstance.ACBRAACTelefone;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Email          := TConfiguracaoECF.GetInstance.ACBRAACEmail;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Uf             := TConfiguracaoECF.GetInstance.ACBRAACUF;
    DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Contato        := TConfiguracaoECF.GetInstance.ACBRAACContato;
    DMCupomFiscal.ECFAAC.IdentPAF.NumeroLaudo            := TConfiguracaoECF.GetInstance.ACBRAACNumeroLaudo;
    DMCupomFiscal.ECFAAC.IdentPAF.VersaoER               := TConfiguracaoECF.GetInstance.ACBRAACVersaoER;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.Nome               := TConfiguracaoECF.GetInstance.ACBRAACNomeAplicacao;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.Versao             := TConfiguracaoECF.GetInstance.ACBRAACVersao;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.PrincipalExe.Nome  := TConfiguracaoECF.GetInstance.ACBRAACNomeEXE;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.PrincipalExe.MD5   := TConfiguracaoECF.GetInstance.ACBRAACMD5EXE;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.Linguagem          := TConfiguracaoECF.GetInstance.ACBRAACLinguagem;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.BancoDados         := TConfiguracaoECF.GetInstance.ACBRAACBanco_Dados;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.SistemaOperacional := TConfiguracaoECF.GetInstance.ACBRAACSistema;

    DMCupomFiscal.ECFAAC.NomeArquivoAux := ExtractFilePath(Application.ExeName) + 'ECF\AAX.TXT';
    DMCupomFiscal.ECFAAC.IdentPAF.ArquivoListaAutenticados.Nome := 'ListaArquivos.TXT'; {nome do arquivo contendo a lista de autenticados}
    DMCupomFiscal.ECFAAC.IdentPAF.ArquivoListaAutenticados.MD5  := DMCupomFiscal.ECFEAD.MD5FromFile(ExtractFilePath(Application.ExeName) + '\ECF\ListaArquivos.TXT'); {md5 do arquivo, mesmo que vai impresso nos cupons}

    {Funcionalidades}
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.TipoFuncionamento   := tpfParametrizavel;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.TipoDesenvolvimento := tpdComercializavel;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.IntegracaoPAFECF    := tpiRetaguarda;

    //parametros de nao concomitancia
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.RealizaPreVenda       := True;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.RealizaDAVECF         := False;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.RealizaDAVNaoFiscal   := True;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.RealizaDAVOS          := False;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.DAVConfAnexoII        := True;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.RealizaLancamentoMesa := False;

    // aplicações especiais
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.IndiceTecnicoProd        := False;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.BarSimilarECFRestaurante := False;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.BarSimilarECFComum       := False;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.BarSimilarBalanca        := False;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.UsaImpressoraNaoFiscal   := False;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.DAVDiscrFormula          := False;

    //criterios por uf
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.RecompoeGT := True;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.CupomMania := False;
    DMCupomFiscal.ECFAAC.IdentPAF.Paf.MinasLegal := True;

    // ECFS Autorizados para uso
    DMCupomFiscal.ECFAAC.IdentPAF.ECFsAutorizados.Clear;

    with DMCupomFiscal.ECFAAC.IdentPAF.ECFsAutorizados.New do
    begin
      NumeroSerie := DMCupomFiscal.ECFImpressora.NumSerie;
      ValorGT     := DMCupomFiscal.ECFImpressora.GrandeTotal;
      CRO         := StrToInt(DMCupomFiscal.ECFImpressora.NumCRO);
      CNI         := 0; {?????? Verificar isso depois}
    end;

    IncluirRegistroR01;
    //Deu tudo certo
    Result := True;
  except
    //Deu algo errado
    Result := False;
  end;
end;

function VerificarEstadoImpressora(): TACBrECFEstado;
begin
//estNaoInicializada, { Porta Serial ainda nao foi aberta }
//estDesconhecido,    { Porta aberta, mas estado ainda nao definido}
//estLivre,           { Impressora Livre, sem nenhum cupom aberto, pronta para nova venda, Reducao Z e Leitura X ok,
//                       pode ou nao já ter ocorrido 1ª venda no dia...}
//estVenda,           { Cupom de Venda Aberto com ou sem venda do 1º Item}
//estPagamento,       { Iniciado Fechamento de Cupom com Formas Pagto pode ou nao ter efetuado o 1º pagto. Nao pode
//                      mais vender itens, ou alterar Subtotal}
//estRelatorio,       { Imprimindo Cupom Fiscal Vinculado ou Relatorio Gerencial }
//estBloqueada,       { Reduçao Z já emitida, bloqueada até as 00:00 }
//estRequerZ,         {Reducao Z dia anterior nao emitida. Emita agora }
//estRequerX,         {Esta impressora requer Leitura X todo inicio de dia. Imprima uma Leitura X para poder vender}
//estNaoFiscal        { Comprovante Nao Fiscal Aberto }
  Result := DMCupomFiscal.ECFImpressora.Estado;
end;

procedure AbreCupomFiscal();
begin
  try
    DMCupomFiscal.ECFImpressora.AbreCupom();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Abrir Cupom: ' + E.Message);
    end;
  end;
end;

procedure EfetuarPagamento(pIndice, pObservacao: string; pValorPagamento: Currency; pTEF: Boolean; pVlrDescAcre: Currency = 0);
begin
  // Se ECF não estiver efetuando pagamento SubTotalizar Cupom
  if DMCupomFiscal.ECFImpressora.Estado <> estPagamento then
    UClassECF.SubTotalizaCupomFiscal(pVlrDescAcre);

  try
    DMCupomFiscal.ECFImpressora.EfetuaPagamento(pIndice, pValorPagamento, pObservacao, pTEF);
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Efetuar Pagamento: ' + E.Message);
    end;
  end;
end;

procedure SubTotalizaCupomFiscal(pVlrDescAcre: Currency = 0);
begin
  try
    DMCupomFiscal.ECFImpressora.SubtotalizaCupom(pVlrDescAcre, ' --- Fechamento de cupom --- ');
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Sub Totalizar Cupom: ' + E.Message);
    end;
  end;
end;

procedure FecharCupom(pUF, pMensagem: String; pTotalImposto, pTotalEstadual, pTotalMunicipal: Currency);
var
  vMsgImposto, vMsgResturante: string;
begin
  vMsgImposto := EmptyStr;
  vMsgResturante := EmptyStr;
  UClassECF.AbreGaveta();
  try
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.Clear;

    //Em MG não é mais obrigatório informar o MD-5
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.MD5 := TGlobal.GetInstance.PreencherEspacoDireita(
                                                       DMCupomFiscal.ECFEAD.MD5FromFile(
                                                       ExtractFilePath(Application.ExeName) +
                                                       TConfiguracaoECF.GetInstance.ECFNomeAplicacao), ' ', 48);

    //TConfiguracaoECF.GetInstance.ECFNomeAplicacao é configurado ao entrar no formulario principal

    //Imprime o número da Série D
    if (FrmPrincipal.vNotaSerieD > 0) then
      DMCupomFiscal.ECFImpressora.InfoRodapeCupom.NF  := FormatFloat('000000', FrmPrincipal.vNotaSerieD);

    {É obrigatório a impressão}
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.MinasLegal := True;

    //Informo os dados do impostos aproximados
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.Imposto.ValorAproximadoFederal   := pTotalImposto;
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.Imposto.ValorAproximadoEstadual  := pTotalEstadual;
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.Imposto.ValorAproximadoMunicipal := pTotalMunicipal;
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.Imposto.Fonte                    := 'IBPT ' + TGlobal.GetInstance.EmpVersaoIBPT;
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.Imposto.ModoCompacto             := True;

    if (pTotalImposto > 0) then
      vMsgImposto := 'Trib.aprox: R$' + FormatFloat(',#0.00', pTotalImposto) + ' Fed';
    if (pTotalEstadual > 0) then
      vMsgImposto := vMsgImposto + '; R$' + FormatFloat(',#0.00', pTotalEstadual) + ' Est';
    if (pTotalMunicipal > 0) then
      vMsgImposto := vMsgImposto + '; R$' + FormatFloat(',#0.00', pTotalMunicipal) + ' Mun';

    //Mensagem da fonte
    vMsgImposto := vMsgImposto + ' IBPT ' + TGlobal.GetInstance.EmpVersaoIBPT;

    //Passo mensagem para o componente
    DMCupomFiscal.ECFImpressora.InfoRodapeCupom.Imposto.Texto := vMsgImposto;

    //Restaurante
    if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
    begin
      UClassCupomFiscal.AbrirQueryOrcamentoGerencial;
      //alimenta as variavens acbr
      if (DMCupomFiscal.fdqryINFO_ORCAMENTO_GERORC_REL_GERENCIAL.AsString = 'S') then
      begin
        vMsgResturante := 'ECF:' + FormatFloat('000', StrToInt(DMCupomFiscal.ECFImpressora.NumECF)) + ' - ' +
                          'CONF. DE MESA' + ' - ' +
                          'CER:' + FormatFloat('0000', DMCupomFiscal.fdqryINFO_ORCAMENTO_GERORC_REL_GERENCIAL_CER.AsInteger) + ' - ' +
                          'COO:' + FormatFloat('000000', DMCupomFiscal.fdqryINFO_ORCAMENTO_GERORC_REL_GERENCIAL_COO.AsInteger) + sLineBreak;
      end
      else
      begin
        vMsgResturante := 'MESA:' + FormatFloat('0000', DMCupomFiscal.fdqryINFO_ORCAMENTO_GERORC_COMANDA.AsInteger) + ' - ' +
                          'SEM EMISSAO DE CONFERENCIA DE MESA' + sLineBreak;
      end;
    end;

    DMCupomFiscal.ECFImpressora.FechaCupom(vMsgResturante + pMensagem);
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Fechar Cupom Fiscal: ' + E.Message);
    end;
  end;
end;

procedure CancelarCupomFiscal();
begin
  try
    DMCupomFiscal.ECFImpressora.CancelaCupom;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Cancelar Cupom Fiscal: ' + E.Message);
    end;
  end;
end;

procedure VenderItemCupomFiscal(pCodigo, pProduto, pAliqICMS, pUnidade, pTipoAcresDesc, pAcresDesc: string; pQtde, pPreco, pValorAcresDesc: Currency);
begin
  DMCupomFiscal.ECFImpressora.VendeItem(pCodigo,
                                        pProduto,
                                        pAliqICMS,
                                        pQtde,
                                        pPreco,
                                        pValorAcresDesc,
                                        pUnidade,
                                        pTipoAcresDesc,
                                        pAcresDesc
                                       );
end;

procedure CancelaItemCupomFiscal(pItem: Integer);
begin
  try
    DMCupomFiscal.ECFImpressora.CancelaItemVendido(pItem);
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Cancelar Item do Cupom: ' + E.Message);
    end;
  end;
end;

procedure AcrescimoDescontoCupom(pAcresDesc, pTipoValor: string; pValor: Currency);
// pAcresDes  = 'A' / Acrescimo = D - Desconto
// pTipoValor = '$' / Valor     = % - Porcentagem / Total     = T - Valor;
begin
  try
    DMCupomFiscal.ECFImpressora.DescontoAcrescimoItemAnterior(pValor, pAcresDesc, pTipoValor);
  except
    on E : Exception do
    begin
      if (pAcresDesc = 'A') then
        raise Exception.Create('Erro ao aplicar acréscimo no Item do Cupom: ' + E.Message)
      else
        raise Exception.Create('Erro ao aplicar desconto no Item do Cupom: ' + E.Message)
    end;
  end;
end;

procedure AcrescimoDescontoUltimoItem(pAcresDesc, pTipoValor: string; pValor: Currency);
// pAcresDes  = 'A' / Acrescimo = D - Desconto
// pTipoValor = '$' / Valor     = % - Porcentagem / Total     = T - Valor;
begin
  try
    DMCupomFiscal.ECFImpressora.DescontoAcrescimoItemAnterior(pValor, pAcresDesc, pTipoValor);
  except
    on E : Exception do
    begin
      if (pAcresDesc = 'A') then
        raise Exception.Create('Erro ao aplicar acréscimo no Item do Cupom: ' + E.Message)
      else
        raise Exception.Create('Erro ao aplicar desconto no Item do Cupom: ' + E.Message)
    end;
  end;
end;

procedure AbreGaveta();
begin
  try
    DMCupomFiscal.ECFImpressora.AbreGaveta;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Abrir Gaveta: ' + E.Message);
    end;
  end;
end;

procedure EmitirReducaoZ();
var
  vOldTimeOut: Integer;
  vDataMovimento: TDate;
begin
  try
    vDataMovimento := DMCupomFiscal.ECFImpressora.DataMovimento;
    DMCupomFiscal.ECFImpressora.ReducaoZ;
    FinalizaInicioDia(TConfiguracaoECF.GetInstance.ECF_ID, vDataMovimento);
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Emitir Redução Z: ' + E.Message);
    end;
  end;
end;

procedure EmitirLeituraX();
var
  vOldTimeOut: Integer;
begin
  try
    // aumentar o timeout para evitar erros durante a impressão da redução Z
    // geralmente causados na impressão da fita de codigos 3D no final
    vOldTimeOut := DMCupomFiscal.ECFImpressora.TimeOut;
    try
      DMCupomFiscal.ECFImpressora.TimeOut := 600; // 10 minutos
      DMCupomFiscal.ECFImpressora.LeituraX;
    finally
      DMCupomFiscal.ECFImpressora.TimeOut := vOldTimeOut;
    end;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Emitir Leitura X: ' + E.Message);
    end;
  end;
end;

procedure LerDadosReducaoZ();
var
  SRZ: AnsiString;
  vReducaoZ: TReducaoZ;
  vOldTimeOut: Integer;
begin
  try
    //Aqui pego os dados da redução atual
    SRZ := DMCupomFiscal.ECFImpressora.DadosReducaoZ;
    //Incluo a redução z no bd
    UClassCupomFiscal.IncluirDadosReducaoZ(DMCupomFiscal.ECFImpressora.DataMovimento);
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Emitir Redução Z: ' + E.Message);
    end;
  end;
end;

procedure LerDadosUltimaReducaoZ();
var
  SRZ: AnsiString;
  vReducaoZ: TReducaoZ;
  vOldTimeOut: Integer;
begin
  try
    //Aqui pego os dados da redução atual
    SRZ := DMCupomFiscal.ECFImpressora.DadosUltimaReducaoZ;
    //Incluo a redução z no bd
    UClassCupomFiscal.IncluirDadosReducaoZ(DMCupomFiscal.fdqryVerificaUltimoZCFI_DT_EMISSAO.AsDateTime);
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Emitir Redução Z: ' + E.Message);
    end;
  end;
end;

function VerificaExisteReducaoZ(pECF: integer; pMovimento: TDate): TReducaoZ;
var
  Query: TFDQuery;
  vReducaoZ: TReducaoZ;
begin
  vReducaoZ := TReducaoZ.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                       ');
    Query.SQL.Add('    tb_ecf_reducao_z.rdz_id,                                 ');
    Query.SQL.Add('    tb_ecf_reducao_z.rdz_data_movimento                      ');
    Query.SQL.Add('from tb_ecf_reducao_z                                        ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)          ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_ecf = :rdz_ecf)                  ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_data_movimento = :rdz_movimento) ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rdz_ecf').AsInteger     := pECF;
    Query.ParamByName('rdz_movimento').AsDate  := pMovimento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vReducaoZ.RDZ_ID        := Query.FieldByName('rdz_id').AsInteger;
      vReducaoZ.RDZ_Movimento := Query.FieldByName('rdz_data_movimento').AsDateTime;
    end
    else
      vReducaoZ.RDZ_ID := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vReducaoZ;
end;

procedure ConfigurarBalanca();
begin
  {Se houver conexão aberta, Fecha a conexão}
  if DMCupomFiscal.ECFBuscaPeso.Ativo then DMCupomFiscal.ECFBuscaPeso.Desativar;
  {Configura porta de comunicação}
   DMCupomFiscal.ECFBuscaPeso.Modelo           := TACBrBALModelo(TConfiguracaoECF.GetInstance.BALModelo);
//   DMCupomFiscal.ECFBuscaPeso.Device.HandShake := TACBrHandShake(TConfiguracaoECF.GetInstance.BALHandshake);
//   DMCupomFiscal.ECFBuscaPeso.Device.Parity    := TACBrSerialParity(TConfiguracaoECF.GetInstance.BALParity);
//   DMCupomFiscal.ECFBuscaPeso.Device.Stop      := TACBrSerialStop(TConfiguracaoECF.GetInstance.BALStop);
   DMCupomFiscal.ECFBuscaPeso.Device.Data      := TConfiguracaoECF.GetInstance.BALData;
   DMCupomFiscal.ECFBuscaPeso.Device.Baud      := TConfiguracaoECF.GetInstance.BALVelocidade;
   DMCupomFiscal.ECFBuscaPeso.Device.Porta     := TConfiguracaoECF.GetInstance.BALPorta;
   DMCupomFiscal.ECFBuscaPeso.MonitorarBalanca := (TConfiguracaoECF.GetInstance.BALMonitorar = 'S');
end;

procedure RegistroPAFECF(pDtInicial, pDtFinal: TDate);
var
  PathArquivo, vDTEmissao: string;
  ArqTxt: TextFile;
begin
  // Se não existir o diretorio, cria
  if (not (DirectoryExists(ExtractFilePath(Application.ExeName) + '\REL'))) then
    CreateDir(ExtractFilePath(Application.ExeName) + '\REL');

  PathArquivo := (ExtractFilePath(Application.ExeName) + 'REL\REGISTRO_DO_PAF_ECF.txt');

  if (FileExists(PathArquivo)) then
    DeleteFile(PathArquivo);

  AssignFile(ArqTxt, PathArquivo);

  Rewrite(ArqTxt); //abre o arquivo para escrita

  Write(ArqTxt, 'U1'); //escreve no arquivo sem descer a linha
  Write(ArqTxt, TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.CNPJ), 1,14), ' ', 14)); //escreve no arquivo sem descer a linha
  Write(ArqTxt, TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.IE), 1,14), ' ', 14)); //escreve no arquivo sem descer a linha
  Write(ArqTxt, TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.IM), 1,14), ' ', 14)); //escreve no arquivo sem descer a linha
  Writeln(ArqTxt, TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.RazaoSocial), 1,50), ' ', 50)); //escreve no arquivo sem descer a linha

  //Imprimo as mesas em aberto
  try
    UClassCupomFiscal.AbrirQueryMenuFiscalMesasAbertas();
    DMCupomFiscal.fdqryMENU_FISCAL_S2.First;
    if (DMCupomFiscal.fdqryMENU_FISCAL_S2.RecordCount > 0) then
    begin
      while not(DMCupomFiscal.fdqryMENU_FISCAL_S2.Eof) do
      begin

        vDTEmissao := Copy(DMCupomFiscal.fdqryMENU_FISCAL_S2ORC_DT_EMISSAO.AsString, 7, 4) +
                      Copy(DMCupomFiscal.fdqryMENU_FISCAL_S2ORC_DT_EMISSAO.AsString, 4, 2) +
                      Copy(DMCupomFiscal.fdqryMENU_FISCAL_S2ORC_DT_EMISSAO.AsString, 1, 2);

        Writeln(ArqTxt, 'S2' +
                        TGlobal.GetInstance.EmpCnpj +
                        vDTEmissao +
                        FormatDateTime('hhmmss', DMCupomFiscal.fdqryMENU_FISCAL_S2ORC_DT_LANCAMENTO.AsDateTime) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_S2ORC_COMANDA.AsString, ' ', 13) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(TGlobal.GetInstance.RemovePalavra(FormatFloat('###.0000', DMCupomFiscal.fdqryMENU_FISCAL_S2ORC_VALOR_TOTAL.AsFloat), ','), '0', 13) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_S2ORC_REL_GERENCIAL_COO.AsString, ' ', 9) +
                        ifthen (DMCupomFiscal.fdqryMENU_FISCAL_S2ORC_REL_GERENCIAL_COO.AsInteger > 0,
                                TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.ECFImpressora.NumSerie, ' ', 20),
                                TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 20)));

        DMCupomFiscal.fdqryMENU_FISCAL_S2.Next;
      end;

      DMCupomFiscal.fdqryMENU_FISCAL_S3.First;
      if (DMCupomFiscal.fdqryMENU_FISCAL_S3.RecordCount > 0) then
      begin
        while not(DMCupomFiscal.fdqryMENU_FISCAL_S3.Eof) do
        begin

          Writeln(ArqTxt, 'S3' +
                          TGlobal.GetInstance.EmpCnpj +
                          vDTEmissao +
                          FormatDateTime('hhmmss', DMCupomFiscal.fdqryMENU_FISCAL_S3ORC_DT_LANCAMENTO.AsDateTime) +
                          TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_S3ORC_COMANDA.AsString, ' ', 13) +
                          TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_S3ORCI_PRODUTO.AsString, ' ', 14) +
                          TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMCupomFiscal.fdqryMENU_FISCAL_S3PRD_DESCRICAO.AsString, 1, 100), ' ', 100) +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(TGlobal.GetInstance.RemovePalavra(FormatFloat('###.000', DMCupomFiscal.fdqryMENU_FISCAL_S3ORCI_QUANTIDADE.AsFloat), ','), '0', 7) +
                          TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_S3ORCI_UNIDADE.AsString, ' ', 3) +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(TGlobal.GetInstance.RemovePalavra(FormatFloat('###.0000', DMCupomFiscal.fdqryMENU_FISCAL_S3ORCI_VALOR_UNITARIO.AsFloat), ','), '0', 8) +
                          '3' +
                          '4');

          DMCupomFiscal.fdqryMENU_FISCAL_S3.Next;
        end;
      end;
    end;
  finally
    DMCupomFiscal.fdqryMENU_FISCAL_S2.Close;
    DMCupomFiscal.fdqryMENU_FISCAL_S3.Close;
  end;

  //Imprimo registro R01
  try
    UClassCupomFiscal.AbrirQueryMenuFiscalR01();
    DMCupomFiscal.fdqryMENU_FISCAL_R01.First;
    if (DMCupomFiscal.fdqryMENU_FISCAL_R01.RecordCount > 0) then
    begin
      while not(DMCupomFiscal.fdqryMENU_FISCAL_R01.Eof) do
      begin
        Writeln(ArqTxt, 'R01' +
                        TGlobal.GetInstance.PreencherEspacoDireita( DMCupomFiscal.fdqryMENU_FISCAL_R01R01_NUM_FAB.AsString, ' ', 20) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_MF_ADICIONAL.AsString, ' ', 1) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_TIPO_ECF.AsString, ' ', 7) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_MARCA_ECF.AsString, ' ', 20) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_MODELO_ECF.AsString, ' ', 20) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_VERSAO_SB.AsString, ' ', 10) +
                        '        ' +
                        '      ' +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_NUM_SEQ_ECF.AsString, '0', 3) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_CNPJ.AsString, ' ', 14) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_IE.AsString, ' ', 14) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_CNPJ_SH.AsString, ' ', 14) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_IE_SH.AsString, ' ', 14) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_IM_SH.AsString, ' ', 14) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_NOME_SH.AsString, ' ', 40) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_NOME_PAF.AsString, ' ', 40) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_VERSAO_PAF.AsString, ' ', 10) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_COD_MD5.AsString, ' ', 32) +
                        TGlobal.GetInstance.PreencherEspacoDireita(FormatDateTime('YYYYMMDD', pDtInicial), ' ', 8) +
                        TGlobal.GetInstance.PreencherEspacoDireita(FormatDateTime('YYYYMMDD', pDtFinal), ' ', 8) +
                        TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryMENU_FISCAL_R01R01_ER_PAF_ECF.AsString, ' ', 4));

        DMCupomFiscal.fdqryMENU_FISCAL_R01.Next;
      end;
    end;
  finally
    DMCupomFiscal.fdqryMENU_FISCAL_R01.Close;
  end;

  Closefile(ArqTxt); //fecha o handle de arquivo

  DMCupomFiscal.ECFEAD.AssinarArquivoComEAD(PathArquivo, True);

  MessageDlg('REGISTRO DO PAF-ECF emitido com sucesso.' + sLineBreak + PathArquivo, mtInformation, [mbOK], 0)

end;

procedure EmitirMemoriaFiscal(pTipo, pDestino, pIntervalo: string; pCooInicial, pCooFinal: Integer; pDtInicial, pDtFinal: TDate);
var
  PathArquivo: string;
begin
  // Se não existir o diretorio, cria
  if (not (DirectoryExists(ExtractFilePath(Application.ExeName) + '\REL'))) then
    CreateDir(ExtractFilePath(Application.ExeName) + '\REL');

  if (pTipo = 'S') then
  begin
    if (pDestino = 'I') then  // Impresso
    begin
      if (pIntervalo = 'C') then // Coo
        DMCupomFiscal.ECFImpressora.PafMF_LMFS_Impressao(pCooInicial, pCooFinal)
      else                       // Data
        DMCupomFiscal.ECFImpressora.PafMF_LMFS_Impressao(pDtInicial, pDtFinal);
    end
    else  // Arquivo
    begin
      if (pIntervalo = 'C') then // Coo
      begin
        PathArquivo := (ExtractFilePath(Application.ExeName) + 'REL\LMF_SIMPLIFICADA_COO.txt');
        DMCupomFiscal.ECFImpressora.PafMF_LMFS_Espelho(pCooInicial, pCooFinal, PathArquivo);
        MessageDlg('LMF por COO SIMPLIFICADA emitida com sucesso.' + sLineBreak + PathArquivo, mtInformation, [mbOK], 0)
      end
      else
      begin
        PathArquivo := (ExtractFilePath(Application.ExeName) + 'REL\LMF_SIMPLIFICADA_DATA.txt');
        DMCupomFiscal.ECFImpressora.PafMF_LMFS_Espelho(pDtInicial, pDtFinal, PathArquivo);
        MessageDlg('LMF por DATA SIMPLIFICADA emitida com sucesso.' + sLineBreak + PathArquivo, mtInformation, [mbOK], 0)
      end;
    end;
  end
  else
  begin
    if (pDestino = 'I') then  // Impresso
    begin
      if (pIntervalo = 'C') then // Coo
        DMCupomFiscal.ECFImpressora.PafMF_LMFC_Impressao(pCooInicial, pCooFinal)
      else                       // Data
        DMCupomFiscal.ECFImpressora.PafMF_LMFC_Impressao(pDtInicial, pDtFinal);
    end
    else  // Arquivo
    begin
      if (pIntervalo = 'C') then // Coo
      begin
        PathArquivo := (ExtractFilePath(Application.ExeName) + 'REL\LMF_COMPLETA_COO.txt');
        DMCupomFiscal.ECFImpressora.PafMF_LMFC_Cotepe1704(pCooInicial, pCooFinal, PathArquivo);
        MessageDlg('LMF COMPLETA por COO emitida com sucesso.' + sLineBreak + PathArquivo, mtInformation, [mbOK], 0)
      end
      else
      begin
        PathArquivo := (ExtractFilePath(Application.ExeName) + 'REL\LMF_COMPLETA_DATA.txt');
        DMCupomFiscal.ECFImpressora.PafMF_LMFC_Cotepe1704(pDtInicial, pDtFinal, PathArquivo);
        MessageDlg('LMF COMPLETA por DATA emitida com sucesso.' + sLineBreak + PathArquivo, mtInformation, [mbOK], 0)
      end;
    end;
  end;
end;

function RetornarDadosECF(pECF: integer): TECF;
var
  Query: TFDQuery;
  vECF: TECF;
begin
  vECF := TECF.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     tb_ecf.ecf_empresa,                                   ');
    Query.SQL.Add('     tb_ecf.ecf_id,                                        ');
    Query.SQL.Add('     tb_ecf.ecf_soft_house,                                ');
    Query.SQL.Add('     tb_ecf.ecf_descricao,                                 ');
    Query.SQL.Add('     tb_ecf.ecf_numero_serie,                              ');
    Query.SQL.Add('     tb_ecf.ecf_modelo,                                    ');
    Query.SQL.Add('     tb_ecf.ecf_porta,                                     ');
    Query.SQL.Add('     tb_ecf.ecf_velocidade,                                ');
    Query.SQL.Add('     tb_ecf.ecf_time_out,                                  ');
    Query.SQL.Add('     tb_ecf.ecf_md5,                                       ');
    Query.SQL.Add('     tb_ecf.ecf_modelo_comercial,                          ');
    Query.SQL.Add('     tb_ecf.ecf_marca,                                     ');
    Query.SQL.Add('     tb_ecf.ecf_numero_cx,                                 ');
    Query.SQL.Add('     tb_ecf.ecf_status,                                    ');
    Query.SQL.Add('     tb_ecf.ecf_data_cadastro,                             ');
    Query.SQL.Add('     tb_ecf.ecf_intervalo,                                 ');
    Query.SQL.Add('     tb_ecf.ecf_mensagem_cupom,                            ');
    Query.SQL.Add('     tb_ecf.ecf_codigo_consumidor,                         ');
    Query.SQL.Add('     tb_ecf.ecf_qtde_max_inteiro,                          ');
    Query.SQL.Add('     tb_ecf.ecf_qtde_max_fracionado,                       ');
    Query.SQL.Add('     tb_ecf.ecf_imprimir_vendedor,                         ');
    Query.SQL.Add('     tb_ecf.ecf_vender_estoque_negativo,                   ');
    Query.SQL.Add('     tb_ecf.ecf_imprimir_debito,                           ');
    Query.SQL.Add('     tb_ecf.ecf_pedir_liberacao,                           ');
    Query.SQL.Add('     tb_ecf.ecf_bal_monitorar,                             ');
    Query.SQL.Add('     tb_ecf.ecf_bal_modelo,                                ');
    Query.SQL.Add('     tb_ecf.ecf_bal_porta,                                 ');
    Query.SQL.Add('     tb_ecf.ecf_bal_velocidade,                            ');
    Query.SQL.Add('     tb_ecf.ecf_bal_parity,                                ');
    Query.SQL.Add('     tb_ecf.ecf_bal_stop,                                  ');
    Query.SQL.Add('     tb_ecf.ecf_bal_handshake,                             ');
    Query.SQL.Add('     tb_ecf.ecf_bal_time_out,                              ');
    Query.SQL.Add('     tb_ecf.ecf_bal_codigo,                                ');
    Query.SQL.Add('     tb_ecf.ecf_bal_inicio,                                ');
    Query.SQL.Add('     tb_ecf.ecf_bal_tamanho,                               ');
    Query.SQL.Add('     tb_ecf.ecf_bal_data                                   ');
    Query.SQL.Add(' from tb_ecf                                               ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('  (tb_ecf.ecf_empresa = :ecf_empresa)                      ');
    Query.SQL.Add(' and                                                       ');
    Query.SQL.Add('   (tb_ecf.ecf_id = :ecf_id)                               ');

    Query.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ecf_id').AsInteger := pECF;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vECF.ECFId       :=   Query.FieldByName('ecf_id').AsInteger;
      vECF.ECFDescricao :=   Trim(Query.FieldByName('ecf_descricao').AsString);
    end
    else
      vECF.ECFId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vECF;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMCupomFiscal.fdqryPESQUISA_ECF.Close;
  DMCupomFiscal.fdqryPESQUISA_ECF.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMCupomFiscal.fdqryPESQUISA_ECF;
end;

function ConfiguraTEF(): Boolean;
begin
  Result := False;
  try
    with DMCupomFiscal.ECFTransacaoTEF do
    begin
      TEFCliSiTef.CodigoLoja     := TConfiguracaoECF.GetInstance.ECFTEF_Codigo_Loja;
      TEFCliSiTef.EnderecoIP     := TConfiguracaoECF.GetInstance.ECFTEF_Endereco_IP;
      TEFCliSiTef.NumeroTerminal := TConfiguracaoECF.GetInstance.ECFTEF_Numero_Terminal;
      TEFCliSiTef.EnderecoIP     := TConfiguracaoECF.GetInstance.ECFTEF_Endereco_IP;
      if TConfiguracaoECF.GetInstance.ECFTEF_Maximo_Cartoes > 1 then
      begin
        NumeroMaximoCartoes := TConfiguracaoECF.GetInstance.ECFTEF_Maximo_Cartoes;
        MultiplosCartoes := True;
      end
      else
      begin
        NumeroMaximoCartoes := 1;
        MultiplosCartoes := False;
      end;

      //ExibirMsgAutenticacao      := False;
      TEFCliSiTef.PortaPinPad    := TConfiguracaoECF.GetInstance.ECFTEF_Porta_PinPad;
      Inicializar(TACBrTEFDTipo(4));
      Result := Inicializado(TACBrTEFDTipo(4));
    end;
  except
    Result := False;
  end;
end;

function VerificaSeDiaIniciado(pECF: integer; pMovimento: TDate): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1                                                  ');
    Query.SQL.Add('   tb_ecf_dia_iniciado.edi_finalizado                           ');
    Query.SQL.Add('from tb_ecf_dia_iniciado                                        ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('   (                                                            ');
    Query.SQL.Add('      (tb_ecf_dia_iniciado.edi_empresa = :edi_empresa)          ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_ecf_dia_iniciado.edi_ecf_id = :edi_ecf)               ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_ecf_dia_iniciado.edi_data_movimento = :edi_movimento) ');
    Query.SQL.Add('   )                                                            ');
    Query.SQL.Add('   order by tb_ecf_dia_iniciado.edi_data_movimento desc         ');
    Query.ParamByName('edi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('edi_ecf').AsInteger     := pECF;
    Query.ParamByName('edi_movimento').AsDate  := pMovimento;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirInicioDia(pECF: Integer; pDataMovimento: TDate);
var
  Query: TFDQuery;
  vDiaId: Integer;
begin
  Query := TFDQuery.Create(nil);
  vDiaId := TGlobal.GetInstance.proximoID('TB_ECF_DIA_INICIADO');
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' INSERT INTO TB_ECF_DIA_INICIADO (EDI_EMPRESA,             ');
    Query.SQL.Add('                                  EDI_ID,                  ');
    Query.SQL.Add('                                  EDI_ECF_ID,              ');
    Query.SQL.Add('                                  EDI_DATA_MOVIMENTO,      ');
    Query.SQL.Add('                                  EDI_FINALIZADO)          ');
    Query.SQL.Add('                        values  (:EDI_EMPRESA,             ');
    Query.SQL.Add('                                 :EDI_ID,                  ');
    Query.SQL.Add('                                 :EDI_ECF_ID,              ');
    Query.SQL.Add('                                 :EDI_DATA_MOVIMENTO,      ');
    Query.SQL.Add('                                 :EDI_FINALIZADO)          ');
    // Prencher Parametros
    Query.ParamByName('EDI_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('EDI_ID').AsInteger          := vDiaId;
    Query.ParamByName('EDI_ECF_ID').AsInteger      := pECF;
    Query.ParamByName('EDI_DATA_MOVIMENTO').AsDate := getNow;
    Query.ParamByName('EDI_FINALIZADO').AsString   := 'N';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FinalizaInicioDia(pECF: integer; pMovimento: TDate);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_ecf_dia_iniciado                                      ');
    Query.SQL.Add('   set edi_finalizado = :edi_status                             ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('   (                                                            ');
    Query.SQL.Add('      (tb_ecf_dia_iniciado.edi_empresa = :edi_empresa)          ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_ecf_dia_iniciado.edi_ecf_id = :edi_ecf)               ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_ecf_dia_iniciado.edi_data_movimento = :edi_movimento) ');
    Query.SQL.Add('   )                                                            ');
    Query.ParamByName('edi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('edi_ecf').AsInteger     := pECF;
    Query.ParamByName('edi_movimento').AsDate  := pMovimento;
    Query.ParamByName('edi_status').AsString   := 'S';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirRegistroR01;
var
  Query: TFDQuery;
begin
  try
    Query       := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into tb_ecf_r01 (tb_ecf_r01.r01_empresa,       ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_num_fab,       ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_mf_adicional,  ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_tipo_ecf,      ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_marca_ecf,     ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_modelo_ecf,    ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_versao_sb,     ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_dt_inst,       ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_hr_inst_sb,    ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_num_seq_ecf,   ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_cnpj,          ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_ie,            ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_cnpj_sh,       ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_ie_sh,         ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_im_sh,         ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_nome_sh,       ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_nome_paf,      ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_versao_paf,    ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_cod_md5,       ');
    Query.SQL.Add('                                   tb_ecf_r01.r01_er_paf_ecf)    ');
    Query.SQL.Add('                           values (:r01_empresa,                 ');
    Query.SQL.Add('                                   :r01_num_fab,                 ');
    Query.SQL.Add('                                   :r01_mf_adicionaL,            ');
    Query.SQL.Add('                                   :r01_tipo_ecf,                ');
    Query.SQL.Add('                                   :r01_marca_ecf,               ');
    Query.SQL.Add('                                   :r01_modelo_ecf,              ');
    Query.SQL.Add('                                   :r01_versao_sb,               ');
    Query.SQL.Add('                                   :r01_dt_inst,                 ');
    Query.SQL.Add('                                   :r01_hr_inst_sb,              ');
    Query.SQL.Add('                                   :r01_num_seq_ecf,             ');
    Query.SQL.Add('                                   :r01_cnpj,                    ');
    Query.SQL.Add('                                   :r01_ie,                      ');
    Query.SQL.Add('                                   :r01_cnpj_sh,                 ');
    Query.SQL.Add('                                   :r01_ie_sh,                   ');
    Query.SQL.Add('                                   :r01_im_sh,                   ');
    Query.SQL.Add('                                   :r01_nome_sh,                 ');
    Query.SQL.Add('                                   :r01_nome_paf,                ');
    Query.SQL.Add('                                   :r01_versao_paf,              ');
    Query.SQL.Add('                                   :r01_cod_md5,                 ');
    Query.SQL.Add('                                   :r01_er_paf_ecf)              ');
    Query.SQL.Add(' matching (tb_ecf_r01.r01_empresa, tb_ecf_r01.r01_num_fab)       ');
    Query.ParamByName('r01_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('r01_num_fab').AsString        := DMCupomFiscal.ECFImpressora.NumSerie;
    Query.ParamByName('r01_mf_adicionaL').AsString   := DMCupomFiscal.ECFImpressora.MFAdicional;
    Query.ParamByName('r01_tipo_ecf').AsString       := 'ECF-IF';
    Query.ParamByName('r01_marca_ecf').AsString      := DMCupomFiscal.ECFImpressora.ModeloStr;
    Query.ParamByName('r01_modelo_ecf').AsString     := DMCupomFiscal.ECFImpressora.SubModeloECF;
    Query.ParamByName('r01_versao_sb').AsString      := DMCupomFiscal.ECFImpressora.NumVersao;
    Query.ParamByName('r01_dt_inst').AsString        := '';
    Query.ParamByName('r01_hr_inst_sb').AsString     := '';
    Query.ParamByName('r01_num_seq_ecf').AsString    := FormatFloat('000', StrToFloatDef(DMCupomFiscal.ECFImpressora.NumECF, 0));
    Query.ParamByName('r01_cnpj').AsString           := TGlobal.GetInstance.RemoveMascara(DMCupomFiscal.ECFImpressora.CNPJ);
    Query.ParamByName('r01_ie').AsString             := TGlobal.GetInstance.RemoveMascara(DMCupomFiscal.ECFImpressora.IE);
    Query.ParamByName('r01_cnpj_sh').AsString        := TGlobal.GetInstance.RemoveMascara(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.CNPJ);
    Query.ParamByName('r01_ie_sh').AsString          := TGlobal.GetInstance.RemoveMascara(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.IE);
    Query.ParamByName('r01_im_sh').AsString          := TGlobal.GetInstance.RemoveMascara(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.IM);
    Query.ParamByName('r01_nome_sh').AsString        := Copy(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.RazaoSocial, 1, 40);
    Query.ParamByName('r01_nome_paf').AsString       := DMCupomFiscal.ECFAAC.IdentPAF.Paf.Nome;
    Query.ParamByName('r01_versao_paf').AsString     := DMCupomFiscal.ECFAAC.IdentPAF.Paf.Versao;
    Query.ParamByName('r01_cod_md5').AsString        := DMCupomFiscal.ECFAAC.IdentPAF.Paf.PrincipalExe.MD5;
    Query.ParamByName('r01_er_paf_ecf').AsString     := DMCupomFiscal.ECFAAC.IdentPAF.VersaoER;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarSeExisteAliquota(pAliquota: string): Boolean;
var
  Aliquota: TACBrECFAliquota;
  ValorStr: String;
  Valor: Double;
begin
  DMCupomFiscal.ECFImpressora.LerTotaisAliquota;

  Valor := StrToFloatDef(pAliquota, 0);
  Aliquota := DMCupomFiscal.ECFImpressora.AchaICMSAliquota(Valor);

  if Aliquota <> Nil then
    Result := True
  else
    Result := False;
end;

end.
