unit UClassFechamentoCaixa;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes, Vcl.Forms, System.StrUtils;

Type
  TIniciarDiaCx = Class
  Protected
    FCxId: Integer;
    FCxDiaFechado: string;
    FCxDtCaixa: TDate;
    FCxValorSup: Currency;
  Published
    property CxId : Integer read FCxId write FCxId;
    property CxDiaFechado : string read FCxDiaFechado write FCxDiaFechado;
    property CxDtCaixa : TDate read FCxDtCaixa write FCxDtCaixa;
    property CxValorSup : Currency read FCxValorSup write FCxValorSup;
  End;

  TGravarIniciarDia = Class
  Protected
    FCxId :Integer;
    FCxCaixa :Integer;
    FCxDtMov :TDate;
    FCxFechado :String;
    FCxLocal :String;
    FCxValor :Currency;
  Published
    property CxId : Integer read FCxId write FCxId;
    property CxCaixa : Integer read FCxCaixa write FCxCaixa;
    property CxDtCaixa : TDate read FCxDtMov write FCxDtMov;
    property CxFechado : string read FCxFechado write FCxFechado;
    property CxLocal : string read FCxLocal write FCxLocal;
    property CxValor : Currency read FCxValor write FCxValor;
  End;

procedure AbrirQueryLista();
procedure FecharQueryLista();
procedure FiltrarQuery(pCodigo, pStatus, pSistema, pECF, pUsuario: string; pDataInicial, pDataFinal: TDate);
procedure AbrirQuery(pAbertura: TParametro);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
procedure IncluirOrcamentosFechamento(pECF, pFechamento, pCaixa: integer; pTipo: string = ''; pDtFat: TDate = 0);
procedure CancelarOrcamentosFechamento(pECF, pFechamento: integer);
procedure IncluirSupSangriaFechamento(pECF, pFechamento: integer);
procedure IncluirCupomFiscalSupSangriaFechamento(pECF, pFechamento: integer);
procedure CancelarSupSangriaFechamento(pECF, pFechamento: integer);
procedure CalcularFechamentoCaixa();
procedure IncluirMovCaixaDestino();
procedure CancelarMovimentosGerados(pECF: Integer);
procedure CancelarMovChequesRecebidos(pECF: Integer);

function ExisteMovimentacaoChequeRecebidoSelecionado(var msg: string): Boolean;
function ExisteFechamentoMovimentosGerados(var msg: string): Boolean;
function PodeCancelarFechamento(var msg: string): Boolean;

// Itens
procedure IncluirItemFechamento(pFechamento: Integer;
                                pEspecieMoeda: string; pValorMoeda, pSangria, pSuprimento: Currency;
                                pValorRec: Currency = 0;
                                pValorPago: Currency = 0;
                                pPlanoContas: Integer = 0);

procedure AbrirQueryListaItens(pFechamento: Integer);
procedure ExcluirFechamentoItens(pFechamento: Integer);
procedure CalcularFechamentoItem();

// Orcamentos
procedure AbrirQueryListaOrcamentos(pFechamento: Integer);
procedure CalcularValoresFechamento(pFechamento: Integer);
procedure AbrirQueryListaParcelas(pFechamento: Integer);
procedure AbrirQueryChequesRecebidos(pFechamento: Integer);

procedure AbrirQueryListaBorderoRec(pFechamento: Integer);
procedure AbrirQueryListaBorderoPag(pFechamento: Integer);

// Suprimento / Sangrias
procedure AbrirQueryListaSupSan(pFechamento: Integer);
procedure AbrirQueryListaSupSanCupomFiscal(pFechamento: Integer);
procedure AbrirQueryListaSupSanNFCe(pFechamento: Integer);
procedure ImprimeResumoSuprimento(pFechamento: Integer);
procedure ImprimeResumoSangria(pFechamento: Integer);

// Cupom Fiscal
procedure AbrirQueryListaCupomFiscal(pFechamento: Integer);
procedure AbrirQueryListaParcelasCupomFiscal(pFechamento: Integer);
procedure AbrirQueryChequesRecebidosCupomFiscal(pFechamento: Integer);
procedure IncluirCupomFiscalFechamento(pECF, pFechamento: integer);
procedure CalcularCupomFiscalValoresFechamento(pFechamento: Integer);

//NFC-e
procedure AbrirQueryListaNFCe(pFechamento: Integer);
procedure AbrirQueryListaParcelasNFCe(pFechamento: Integer);
procedure AbrirQueryChequesRecebidosNFCe(pFechamento: Integer);
procedure IncluirNFCeFechamento(pECF, pFechamento: integer);
procedure IncluirNFCeSupSangriaFechamento(pECF, pFechamento: integer);
procedure CalcularNFCeValoresFechamento(pFechamento: Integer);

// Imprimir
procedure AbrirQueryImpressao(pFechamento: Integer; pDataFx: TDate);
procedure AbrirQueryImpressaoItens(pFechamento: Integer; pDataFx: TDate);
procedure ImprimirFechamentoCaixa(pFechamento: integer; pDataFx: TDate; pECF: string = '');

// Relatorio de Fechamento de Caixa
procedure AbrirQueryRelatorioFechamento(pSistema, pStatus, pFechamento, pCaixa, pUsuario: string; pDatainicial, pDataFinal: TDate);
procedure FecharQueryRelatorioFechamento();
procedure AbrirQueryRelatorioFechamentoItem(pFechamento: Integer);
procedure FecharQueryRelatorioFechamentoItem();

//Configuraçãoes padrão do Fechamentod de Caixa
procedure AbrirQueryConf();
procedure FecharQueryConf();
procedure IniciarCadastroConf();
procedure FinalizarCadastroConf(Botao: string);

// Itens
procedure AbrirQueryItem(pAbertura: TParametro);
procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastroItem(Botao, Acao: string);

//Suprimento Sangria
Procedure AbrirQueryRelatorioSuprimentoSangria(pTipo: string; pDataInicial, pDataFinal: TDate);

//Iniciar caixa
function VerificaSeDiaIniciadoCx(pCaixa: integer): TIniciarDiaCx;
procedure IncluirInicioDiaCx(objGravarCx: TGravarIniciarDia; pOperacao: string);
procedure DeletarInicioDiaCx(pCaixa: Integer; pDataMovimento: TDate);

//OS
procedure AbrirQueryListaOS(pFechamento: Integer);
procedure IncluirOSFechamento(pFechamento, pCaixa: integer; pTipo: string = ''; pDtFat: TDate = 0);
procedure CancelarOSFechamento(pFechamento: integer);
procedure CalcularValoresFechamentoOS(pFechamento: Integer);

procedure AbrirQueryListaGeladeira;

var
    QryAnterior, QryNovo: TFDQuery;
    QryAnteriorConf, QryNovoConf: TFDQuery;
    vLinha: Integer;
    mensagem, vAcaoConf: string;


implementation

uses UDMFechamentoCaixa, UClassAuditoria, UClassECF, UClassMovimentoCaixa,
  UClassChequeRecebido, UDMOrcamento;

procedure AbrirQueryConf();
begin
  DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Close;
  DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.ParamByName('fcg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Open;
end;

procedure FecharQueryConf();
begin
  DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Close;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassFechamentoCaixa.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Insert;
    DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('fcg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG;
    UClassAuditoria.AuditarQuery('TB_FECHAMENTO_CAIXA_CONFIG', 'FECHAMENTO CAIXA CONFIG',
                                  DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_EMPRESA.AsString,
                                  'CONFIGURACAO PEDIDO COMPRA', vAcaoConf, getNow, QryAnteriorConf,
                                  QryNovoConf, DMFechamentoCaixa.fdtrnsFechamentoCaixa, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.State in [dsEdit, dsInsert]) then
    DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
      DMFechamentoCaixa.fdtrnsFechamentoCaixa.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.State in [dsEdit]) then
      DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Cancel;
    if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
      DMFechamentoCaixa.fdtrnsFechamentoCaixa.Rollback;
  end;
  DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryLista();
begin
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.Close;
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.ParamByName('fhc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  //DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.ParamByName('fhc_dt_fechamento').AsDateTime := getDate;
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.Open();
end;

procedure FecharQueryLista();
begin
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.Close;
end;

procedure FiltrarQuery(pCodigo, pStatus, pSistema, pECF, pUsuario: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA);
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Clear;
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(SqlPadrao);
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(' where (tb_fechamento_caixa.fhc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  // Status venda
  if (pStatus <> EmptyStr) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(' and (tb_fechamento_caixa.fhc_status = ' + QuotedStr(pStatus) + ')' );

  // Sistema
  if (pSistema <> EmptyStr) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(' and (tb_fechamento_caixa.fhc_sistema = ' + QuotedStr(pSistema) + ')' );

  // Caixa
  if (pECF <> EmptyStr) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(' and (tb_fechamento_caixa.fhc_ecf = ' + pECF + ')' );

  // Usuário
  if (pUsuario <> EmptyStr) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(' and (tb_fechamento_caixa.fhc_Usuario = ' + pUsuario + ')' );

  //Status venda
  if (pStatus <> EmptyStr) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(' and (tb_fechamento_caixa.fhc_status = ' + QuotedStr(pStatus) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial))  then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(' and (tb_fechamento_caixa.fhc_dt_fechamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Add(' order by tb_fechamento_caixa.fhc_id desc');
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Itens
  UClassFechamentoCaixa.AbrirQueryListaItens(pAbertura.pInteger01);

  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Close;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.ParamByName('fhc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.ParamByName('fhc_id').AsInteger := pAbertura.pInteger01;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Open();

  // Abrir Query Itens
  UClassFechamentoCaixa.AbrirQueryListaItens(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'R') then
    UClassFechamentoCaixa.AbrirQueryListaGeladeira();

  if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N') then
  begin
    // Abrir Query Orcamentos
    UClassFechamentoCaixa.AbrirQueryListaOrcamentos(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
    // Abrir Query Suprimentos Sangria
    UClassFechamentoCaixa.AbrirQueryListaSupSan(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
    // Abrir Query Cheques Recebidos
    UClassFechamentoCaixa.AbrirQueryChequesRecebidos(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

    UClassFechamentoCaixa.AbrirQueryListaBorderoRec(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

    UClassFechamentoCaixa.AbrirQueryListaBorderoPag(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

    // Abrir Query ordem serviço
    UClassFechamentoCaixa.AbrirQueryListaOS(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

  end
  else
  if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'S') then
  begin
    // Abrir Query Cupom Fiscal
    UClassFechamentoCaixa.AbrirQueryListaCupomFiscal(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
    // Abrir Query Suprimentos Sangria
    UClassFechamentoCaixa.AbrirQueryListaSupSanCupomFiscal(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
    // Abrir Query Cheques Recebidos
    UClassFechamentoCaixa.AbrirQueryChequesRecebidosCupomFiscal(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
  end
  else
  if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'F') then
  begin
    // Abrir Query Cupom Fiscal
    UClassFechamentoCaixa.AbrirQueryListaNFCe(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
    // Abrir Query Suprimentos Sangria
    UClassFechamentoCaixa.AbrirQueryListaSupSanNFCe(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
  end;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFechamentoCaixa.fdtrnsFechamentoCaixa.StartTransaction;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassFechamentoCaixa.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_FECHAMENTO_CAIXA');

    // 4 - Preecher os campos chave
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_DT_LANCAMENTO.AsDateTime := getNow;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO.AsDateTime := getDate;

    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_STATUS.AsString  := 'A';
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString := pAbertura.pString01;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger    := pAbertura.pInteger02;

    if (pAbertura.pInteger03 > 0) then
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_CAIXA.AsInteger  := pAbertura.pInteger03;

    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_QTDE_VENDA.AsInteger := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_VENDA.AsCurrency := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_TOTAL.AsCurrency := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_GAVETA.AsCurrency := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_DIFERENCA.AsCurrency := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_SUP.AsCurrency := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_SAN.AsCurrency := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_LOCAL.AsCurrency := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.State in [dsEdit, dsInsert]) then
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Post;

    if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
      DMFechamentoCaixa.fdtrnsFechamentoCaixa.CommitRetaining;

    // Não Fiscal
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N') then
    begin
      if (ifthen(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_SOMAR_PRE_VENDA.AsString = 'N', 'N', 'S') = 'S') then
      begin
        // Colocar todas Vendas desse caixa que ainda não pertencem a nenhum fechamento no Fechamento de Caixa Atual
        UClassFechamentoCaixa.IncluirOrcamentosFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                          DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger,
                                                          pAbertura.pInteger03,
                                                          ifthen(DMOrcamento.fdqryTB_ECFECF_FC_CX_IMPORTADO.AsString = 'N', 'N', 'S'),
                                                          pAbertura.pData01);

        // Colocar todas Sup/Sangria desse caixa que ainda não pertencem a nenhum fechamento no Fechamento de Caixa Atual
        UClassFechamentoCaixa.IncluirSupSangriaFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                          DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
      end;

      if (ifthen(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_SOMAR_OS.AsString = 'N', 'N', 'S') = 'S') then
      begin
        // Colocar todas Vendas desse caixa que ainda não pertencem a nenhum fechamento no Fechamento de Caixa Atual
        UClassFechamentoCaixa.IncluirOSFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger,
                                                  pAbertura.pInteger03,
                                                  ifthen(DMOrcamento.fdqryTB_ECFECF_FC_CX_IMPORTADO.AsString = 'N', 'N', 'S'),
                                                  pAbertura.pData01);
      end;

      pAbertura.pInteger01 :=  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;

      UClassFechamentoCaixa.AbrirQuery(pAbertura);

      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Edit;

      if (ifthen(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_SOMAR_PRE_VENDA.AsString = 'N', 'N', 'S') = 'S') then
        UClassFechamentoCaixa.CalcularValoresFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      if (ifthen(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_SOMAR_OS.AsString = 'N', 'N', 'S') = 'S') then
        UClassFechamentoCaixa.CalcularValoresFechamentoOS(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Refresh;
    end
    else  // Fiscal
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'S') then
    begin
      // Colocar todas Vendas desse caixa que ainda não pertencem a nenhum fechamento no Fechamento de Caixa Atual
      UClassFechamentoCaixa.IncluirCupomFiscalFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                        DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      // Colocar todas Sup/Sangria desse caixa que ainda não pertencem a nenhum fechamento no Fechamento de Caixa Atual
      UClassFechamentoCaixa.IncluirCupomFiscalSupSangriaFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                                   DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      pAbertura.pInteger01 :=  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
      UClassFechamentoCaixa.AbrirQuery(pAbertura);
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Edit;

      UClassFechamentoCaixa.CalcularCupomFiscalValoresFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
      DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Refresh;
    end
    else  // NFC-e
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'F') then
    begin
      // Colocar todas Vendas desse caixa que ainda não pertencem a nenhum fechamento no Fechamento de Caixa Atual
      UClassFechamentoCaixa.IncluirNFCeFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      // Colocar todas Sup/Sangria desse caixa que ainda não pertencem a nenhum fechamento no Fechamento de Caixa Atual
      UClassFechamentoCaixa.IncluirNFCeSupSangriaFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                            DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      pAbertura.pInteger01 :=  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
      UClassFechamentoCaixa.AbrirQuery(pAbertura);
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Edit;

      UClassFechamentoCaixa.CalcularNFCeValoresFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
      DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Refresh;
    end;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.SQL.Text;
    QryAnterior.ParamByName('fhc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('fhc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Edit;

  end;
  if (Acao = 'C') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vFechamentoID, vFechamentoNome: string; // Variavel para armazenar ID e Nome para Auditoria
  objGravarDia: TGravarIniciarDia;
  vDiaIniciadoCx: TIniciarDiaCx;
begin
  if (Botao = 'CON') then
  begin
    vFechamentoID := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsString;
    vFechamentoNome := Copy('CAIXA: ' + DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsString + ' - ' + UClassECF.RetornarDadosECF(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger).ECFDescricao, 01, 100);
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.State in [dsEdit, dsInsert]) then
        DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Post;

      //se for salvar o saldo inicial
      if (Acao = 'I') then
      begin
        if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL.AsString = 'S') then
        begin
          DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Locate('FHCI_ESPECIE_MOEDA', 'DN');

          vDiaIniciadoCx := UClassFechamentoCaixa.VerificaSeDiaIniciadoCx(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);

          objGravarDia := TGravarIniciarDia.Create;

          //Pego qual caixa estou fechando
          objGravarDia.CxCaixa := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
          //Pego o id do caixa
          objGravarDia.FCxId := vDiaIniciadoCx.FCxId;
          //Pego a data do caixa
          objGravarDia.FCxDtMov := vDiaIniciadoCx.FCxDtCaixa;
          //Pego o valor do dinheiro
          if (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency > 0) then
            objGravarDia.CxValor := DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency
          else
            objGravarDia.CxValor := 0;

          UClassFechamentoCaixa.IncluirInicioDiaCx(objGravarDia, 'FECHANDO');
        end;
      end;

      // Movimentar Caixa Destino
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_MOVIMENTAR_CAIXA.AsString = 'S') then
          UClassFechamentoCaixa.IncluirMovCaixaDestino();
      end;
    end
    else
    if (Acao = 'C') then
    begin
      if not(PodeCancelarFechamento(mensagem)) then
        raise Exception.Create(mensagem);

      UClassFechamentoCaixa.CancelarMovimentosGerados(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      UClassFechamentoCaixa.CancelarMovChequesRecebidos(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      // Limpar Fechamento de Caixa de todas as vendas que estavam nesse caixa
      if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_SOMAR_PRE_VENDA.AsString <> 'N') then
      begin
        UClassFechamentoCaixa.CancelarOrcamentosFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                           DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

        // Limpar Fechamento de Caixa de todas os Suprimentos e Sangrias que estavam nesse caixa
        UClassFechamentoCaixa.CancelarSupSangriaFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                           DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
      end;

      if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_SOMAR_PRE_VENDA.AsString <> 'N') then
        UClassFechamentoCaixa.CancelarOSFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Edit;
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_STATUS.AsString := 'C';
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Post;
      if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
        DMFechamentoCaixa.fdtrnsFechamentoCaixa.Commit;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA;
      UClassAuditoria.AuditarQuery('TB_FECHAMENTO_CAIXA', 'FECHAMENTO CAIXA', vFechamentoID, vFechamentoNome, Acao, getNow, QryAnterior, QryNovo, DMFechamentoCaixa.fdtrnsFechamentoCaixa, TGlobal.GetInstance.UsuId);
    end;

    // Comitar
    if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
      DMFechamentoCaixa.fdtrnsFechamentoCaixa.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Limpar Fechamento de Caixa de todas as vendas que estavam nesse caixa
      if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_SOMAR_PRE_VENDA.AsString <> 'N') then
      begin
        UClassFechamentoCaixa.CancelarOrcamentosFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                           DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
        // Limpar Fechamento de Caixa de todas os Suprimentos e Sangrias que estavam nesse caixa
        UClassFechamentoCaixa.CancelarSupSangriaFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsInteger,
                                                           DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      end;

      if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_SOMAR_PRE_VENDA.AsString <> 'N') then
        UClassFechamentoCaixa.CancelarOSFechamento(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      UClassFechamentoCaixa.ExcluirFechamentoItens(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Delete;
      if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
        DMFechamentoCaixa.fdtrnsFechamentoCaixa.Commit;
    end
    else
    begin
      if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.State in [dsEdit]) then
        DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Cancel;
      if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
        DMFechamentoCaixa.fdtrnsFechamentoCaixa.Rollback;
    end;
  end;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.Close;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_SAN_SUP.Close;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO.Close;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_PARCELA.Close;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.Close;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Close;
  DMFechamentoCaixa.fdqryLISTA_BORDERO_PAG.Close;
  DMFechamentoCaixa.fdqryLISTA_BORDERO_REC.Close;
  DMFechamentoCaixa.fdqryLISTA_MOV_GELADEIRA.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IncluirOrcamentosFechamento(pECF, pFechamento, pCaixa: integer; pTipo: string = ''; pDtFat: TDate = 0);
var
  Query: TFDQuery;
  vDtPadrao: TDate;
begin
  Query := TFDQuery.Create(nil);
  vDtPadrao := 0;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO  set                                                   ');
    Query.SQL.Add('      ORC_FECHAMENTO_CAIXA = :ORC_FECHAMENTO_CAIXA                          ');
    Query.SQL.Add('  where (ORC_EMPRESA = :ORC_EMPRESA) and                                    ');
    Query.SQL.Add('        (ORC_ECF = :ORC_ECF) and                                            ');

    if (pTipo = 'S') then
      Query.SQL.Add('        ((ORC_STATUS = ''F'') or (ORC_STATUS = ''I'')) and                ')
    else
      Query.SQL.Add('        (ORC_STATUS = ''F'') and                                          ');

    Query.SQL.Add('        ((ORC_TIPO_MOVIMENTO <> ''N'') or NOT(ORC_FECHAMENTO_CAIXA is NULL)) and ');

    if (DateToStr(pDtFat) <> '30/12/1899') then
    begin
      Query.SQL.Add('        (ORC_DT_FATURAMENTO = :ORC_FAT) ');
      Query.ParamByName('ORC_FAT').AsDate := pDtFat;
    end
    else
      Query.SQL.Add('        (ORC_FECHAMENTO_CAIXA is NULL)                                      ');

    Query.ParamByName('ORC_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORC_ECF').AsInteger              := pECF;
    Query.ParamByName('ORC_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  if ((DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'T') or
     (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'C') or
     (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'R'))
  then
  begin
    // Borderos Recebimentos
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add(' update TB_BORDERO_RECEBIMENTO             ');
      Query.SQL.Add(' set BDR_ECF_FECHAMENTO = :BDR_FECHAMENTO  ');
      Query.SQL.Add(' where (BDR_EMPRESA = :BDR_EMPRESA) and    ');
      Query.SQL.Add('       (BDR_ECF = :BDR_ECF) and            ');
//      Query.SQL.Add('       (BDR_CAIXA = :BDR_CAIXA) and        ');
      Query.SQL.Add('       (BDR_STATUS = ''A'') and            ');
      Query.SQL.Add('       ((BDR_FECHAMENTO IS NULL) and       ');
      Query.SQL.Add('       (BDR_ECF_FECHAMENTO IS NULL))       ');

      Query.ParamByName('BDR_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
      Query.ParamByName('BDR_FECHAMENTO').AsInteger := pFechamento;
      Query.ParamByName('BDR_ECF').AsInteger        := pECF;
//      Query.ParamByName('BDR_CAIXA').AsInteger      := pCaixa;
      Query.ExecSQL;

      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;

  if ((DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'T') or
     (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'C'))
  then
  begin
    // Borderos Pagamentos
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add(' update TB_BORDERO_PAGAMENTO               ');
      Query.SQL.Add(' set BDP_ECF_FECHAMENTO = :BDP_FECHAMENTO  ');
      Query.SQL.Add(' where (BDP_EMPRESA = :BDP_EMPRESA) and    ');
      Query.SQL.Add('      (BDP_ECF = :BDP_ECF) and             ');
//      Query.SQL.Add('      (BDP_CAIXA = :BDP_CAIXA) and         ');
      Query.SQL.Add('      (BDP_STATUS = ''A'') and             ');
      Query.SQL.Add('      (BDP_ECF_FECHAMENTO IS NULL)         ');

      Query.ParamByName('BDP_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
      Query.ParamByName('BDP_FECHAMENTO').AsInteger := pFechamento;
      Query.ParamByName('BDP_ECF').AsInteger        := pECF;
//      Query.ParamByName('BDP_CAIXA').AsInteger      := pCaixa;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure CancelarOrcamentosFechamento(pECF, pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'S') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_CUPOM_FISCAL  set                           ');
      Query.SQL.Add('      CFI_FECHAMENTO_CAIXA = NULL                      ');
      Query.SQL.Add('  where (CFI_EMPRESA = :CFI_EMPRESA) and               ');
      Query.SQL.Add('        (CFI_ECF = :CFI_ECF) and                       ');
      Query.SQL.Add('        (CFI_FECHAMENTO_CAIXA = :CFI_FECHAMENTO_CAIXA) ');
      Query.ParamByName('CFI_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('CFI_ECF').AsInteger              := pECF;
      Query.ParamByName('CFI_FECHAMENTO_CAIXA').AsInteger := pFechamento;
      Query.ExecSQL;
    end
    else
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_ORCAMENTO  set                              ');
      Query.SQL.Add('      ORC_FECHAMENTO_CAIXA = NULL                      ');
      Query.SQL.Add('  where (ORC_EMPRESA = :ORC_EMPRESA) and               ');
      Query.SQL.Add('        (ORC_ECF = :ORC_ECF) and                       ');
      Query.SQL.Add('        (ORC_FECHAMENTO_CAIXA = :ORC_FECHAMENTO_CAIXA) ');
      Query.ParamByName('ORC_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('ORC_ECF').AsInteger              := pECF;
      Query.ParamByName('ORC_FECHAMENTO_CAIXA').AsInteger := pFechamento;
      Query.ExecSQL;

      if ((DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'T') or
         (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'C') or
         (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'R'))
      then
      begin
        // Tirar Fechamento dos Borderos de Recebimento
        Query := TFDQuery.Create(nil);
        try
          Query.Connection := DMBase.fdconBase;
          Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
          Query.Close;
          Query.SQL.Clear;

          Query.SQL.Add(' update TB_BORDERO_RECEBIMENTO              ');
          Query.SQL.Add(' set                                        ');
          Query.SQL.Add('     BDR_ECF_FECHAMENTO = NULL              ');
          Query.SQL.Add(' where (BDR_EMPRESA = :BDR_EMPRESA) and     ');
          Query.SQL.Add('       (BDR_ECF = :BDR_ECF) and             ');
          Query.SQL.Add('       (BDR_ECF_FECHAMENTO = :BDR_FECHAMENTO)   ');

          Query.ParamByName('BDR_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
          Query.ParamByName('BDR_FECHAMENTO').AsInteger := pFechamento;
          Query.ParamByName('BDR_ECF').AsInteger        := pECF;
          Query.ExecSQL;

          Query.Close;
        finally
          FreeAndNil(Query);
        end;
      end;

      if ((DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'T') or
         (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'C'))
      then
      begin
        // Tirar Fechamento dos Borderos de Pagamento
        Query := TFDQuery.Create(nil);
        try
          Query.Connection := DMBase.fdconBase;
          Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
          Query.Close;
          Query.SQL.Clear;

          Query.SQL.Add(' update TB_BORDERO_PAGAMENTO                ');
          Query.SQL.Add(' set                                        ');
          Query.SQL.Add('     BDP_ECF_FECHAMENTO = NULL              ');
          Query.SQL.Add(' where (BDP_EMPRESA = :BDP_EMPRESA) and     ');
          Query.SQL.Add('       (BDP_ECF = :BDP_ECF) and             ');
          Query.SQL.Add('       (BDP_ECF_FECHAMENTO = :BDP_FECHAMENTO)   ');

          Query.ParamByName('BDP_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
          Query.ParamByName('BDP_FECHAMENTO').AsInteger := pFechamento;
          Query.ParamByName('BDP_ECF').AsInteger        := pECF;
          Query.ExecSQL;

          Query.Close;
        finally
          FreeAndNil(Query);
        end;
      end;
    end
    else
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'F') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_NOTA_FISCAL set                           ');
      Query.SQL.Add('      NF_FECHAMENTO_CAIXA = NULL                     ');
      Query.SQL.Add('  where (NF_EMPRESA = :NF_EMPRESA) and               ');
      Query.SQL.Add('        (NF_ECF = :NF_ECF) and                       ');
      Query.SQL.Add('        (NF_FECHAMENTO_CAIXA = :NF_FECHAMENTO_CAIXA) ');
      Query.ParamByName('NF_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('NF_ECF').AsInteger              := pECF;
      Query.ParamByName('NF_FECHAMENTO_CAIXA').AsInteger := pFechamento;
      Query.ExecSQL;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirSupSangriaFechamento(pECF, pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_SAN_SUP  set                          ');
    Query.SQL.Add('      ORCS_FECHAMENTO_CAIXA = :ORCS_FECHAMENTO_CAIXA ');
    Query.SQL.Add('  where (ORCS_EMPRESA = :ORCS_EMPRESA) and           ');
    Query.SQL.Add('        (ORCS_ECF = :ORCS_ECF) and                   ');
    Query.SQL.Add('        (ORCS_FECHAMENTO_CAIXA is NULL)              ');

    Query.ParamByName('ORCS_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCS_ECF').AsInteger              := pECF;
    Query.ParamByName('ORCS_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarSupSangriaFechamento(pECF, pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'S') then
    begin
      Query.SQL.Add(' update TB_CUPOM_FISCAL_SAN_SUP  set                     ');
      Query.SQL.Add('      CFSS_FECHAMENTO_CAIXA = NULL                       ');
      Query.SQL.Add('  where (CFSS_EMPRESA = :CFSS_EMPRESA) and               ');
      Query.SQL.Add('        (CFSS_ECF = :CFSS_ECF) and                       ');
      Query.SQL.Add('        (CFSS_FECHAMENTO_CAIXA = :CFSS_FECHAMENTO_CAIXA) ');
      Query.ParamByName('CFSS_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('CFSS_ECF').AsInteger              := pECF;
      Query.ParamByName('CFSS_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    end
    else
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N') then
    begin
      Query.SQL.Add(' update TB_ORCAMENTO_SAN_SUP  set                       ');
      Query.SQL.Add('      ORCS_FECHAMENTO_CAIXA = NULL                       ');
      Query.SQL.Add('  where (ORCS_EMPRESA = :ORCS_EMPRESA) and               ');
      Query.SQL.Add('        (ORCS_ECF = :ORCS_ECF) and                       ');
      Query.SQL.Add('        (ORCS_FECHAMENTO_CAIXA = :ORCS_FECHAMENTO_CAIXA) ');
      Query.ParamByName('ORCS_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('ORCS_ECF').AsInteger              := pECF;
      Query.ParamByName('ORCS_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    end
    else
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'F') then
    begin
      Query.SQL.Add(' update TB_NFCE_SAN_SUP  set                               ');
      Query.SQL.Add('      NFCES_FECHAMENTO_CAIXA = NULL                        ');
      Query.SQL.Add('  where (NFCES_EMPRESA = :NFCES_EMPRESA) and               ');
      Query.SQL.Add('        (NFCES_ECF = :NFCES_ECF) and                       ');
      Query.SQL.Add('        (NFCES_FECHAMENTO_CAIXA = :NFCES_FECHAMENTO_CAIXA) ');
      Query.ParamByName('NFCES_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('NFCES_ECF').AsInteger              := pECF;
      Query.ParamByName('NFCES_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    end;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularFechamentoCaixa();
//  // Calcular Valor total do pedido.
//  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA.OnCalcFields(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXA);

var
  registro: TBookmark;
begin
  UClassFechamentoCaixa.AbrirQueryListaItens(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_VENDA.AsCurrency := 0;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_TOTAL.AsCurrency := 0;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_GAVETA.AsCurrency := 0;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_DIFERENCA.AsCurrency := 0;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SUP.AsCurrency := 0;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SAG.AsCurrency := 0;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_PAGO.AsCurrency := 0;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_REC.AsCurrency := 0;

  registro := DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.GetBookmark;

  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.DisableControls;
  try
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.First;
    while not(DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Eof) do
    begin

       if (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA.AsString <> 'TR') then
       begin
         DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_TOTAL.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_TOTAL.AsCurrency
                                                     + DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA.AsCurrency;
       end;

       if (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA.AsString <> 'TR') then
       begin
         DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_GAVETA.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_GAVETA.AsCurrency
                                                     + DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency;
       end;

       DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_DIFERENCA.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_DIFERENCA.AsCurrency
                                                   + DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_DIFERENCA.AsCurrency;

       DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SUP.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SUP.AsCurrency
                                                   + DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO.AsCurrency;

       DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SAG.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SAG.AsCurrency
                                                   + DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA.AsCurrency;

       DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_PAGO.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_PAGO.AsCurrency
                                                   + DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_PAGO.AsCurrency;

       DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_REC.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_REC.AsCurrency
                                                   + DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_REC.AsCurrency;

      DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.RecordCount > 0) then
    begin
      DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.GotoBookmark(Registro);
      DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.FreeBookmark(Registro);
    end;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.EnableControls;
  end;

  // Total
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_TOTAL.AsCurrency     := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_TOTAL.AsCurrency;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_GAVETA.AsCurrency    := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_GAVETA.AsCurrency;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_DIFERENCA.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_DIFERENCA.AsCurrency;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_SUP.AsCurrency       := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SUP.AsCurrency;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_SAN.AsCurrency       := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SAG.AsCurrency;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_PAGO.AsCurrency      := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_PAGO.AsCurrency;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_REC.AsCurrency      := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFC_VALOR_REC.AsCurrency;
end;

// Caixa Destino
procedure IncluirMovCaixaDestino();
var
  registro: TBookmark;
  Query: TFDQuery;
  objChequeRecebidoItem: TChequeRecebidoItem;
  procedure MovimentarCaixa(pMoeda, pOrigem: string; pValor: Currency; pIdOrigem: Integer);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'PX') then
      vDescMoeda := 'PIX'
    else
    if (pMoeda = 'CH') then
      vDescMoeda := 'CHEQUE';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_CAIXA.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' FEC: ' + DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsString + ' PDV: ' + DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := pOrigem;
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := pIdOrigem;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMFechamentoCaixa.fdtrnsFechamentoCaixa);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Dinheiro
// Mediante pedido do Jorginho no dia 17/03/2021, o valor da forma de pagamento
// será valor da gaveta + valor do suprimento + valor da sangria
//  if ((DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Locate('fhci_especie_moeda', 'DN'))) then
//    MovimentarCaixa('DN',
//                    'FEC.PDV',
//                    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency,
//                    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
//
//
//  if ((DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Locate('fhci_especie_moeda', 'CH'))) then
//    MovimentarCaixa('CH',
//                    'FEC.PDV',
//                    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency,
//                    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

  if ((DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Locate('fhci_especie_moeda', 'DN'))) then
    MovimentarCaixa('DN',
                    'FEC.PDV',
                    (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency +
                     DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA.AsCurrency),
                    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

  if ((DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Locate('fhci_especie_moeda', 'PX'))) then
    MovimentarCaixa('PX',
                    'FEC.PDV',
                    (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency +
                     DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA.AsCurrency),
                    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

  if ((DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Locate('fhci_especie_moeda', 'CH'))) then
    MovimentarCaixa('CH',
                    'FEC.PDV',
                    (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency +
                     DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA.AsCurrency),
                    DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);

    Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_CHEQUE_RECEBIDO                     ');
    Query.SQL.Add(' set                                           ');
    Query.SQL.Add('     CHR_FECHAMENTO = NULL,                    ');
    Query.SQL.Add('     CHR_CAIXA = :CHR_CAIXA                    ');
    Query.SQL.Add(' where (CHR_EMPRESA    = :CHR_EMPRESA) and     ');
    Query.SQL.Add('       (CHR_ID = :CHR_ID)      ');

      // Se for Fechamento sistema = N
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N') then
    begin
      DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.First;
      while not(DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.Eof) do
      begin
        // Transferir Cheque Recebido Caixa
        Query.ParamByName('CHR_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('CHR_ID').AsInteger      := DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_ID.AsInteger;
        Query.ParamByName('CHR_CAIXA').AsInteger   := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_CAIXA.AsInteger;
        Query.ExecSQL;
        Query.Close;

        // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
        objChequeRecebidoItem := TChequeRecebidoItem.Create;
        try
          objChequeRecebidoItem.ChriChequeRecebido  := DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_ID.AsInteger;
          objChequeRecebidoItem.ChriAcao            := 'FC';
          objChequeRecebidoItem.ChriDtAcao          := getDate;
          objChequeRecebidoItem.ChriHistorico       := 'FEC.PDV: ' + DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsString + ' CX. DESTINO: ' + DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_CAIXA.AsString;
          objChequeRecebidoItem.ChriDtLancamento    := getNow();
          objChequeRecebidoItem.ChriOrigemMovimento := 'FEC.PDV';
          objChequeRecebidoItem.ChriOrigemNumero    := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
          objChequeRecebidoItem.ChriUsuario         := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMFechamentoCaixa.fdtrnsFechamentoCaixa);
        finally
          FreeAndNil(objChequeRecebidoItem);
        end;
        DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.Next;
      end;
    end
    else
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'S') then
    begin
      DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.First;
      while not(DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Eof) do
      begin
        // Transferir Cheque Recebido Caixa
        Query.ParamByName('CHR_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('CHR_ID').AsInteger      := DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_ID.AsInteger;
        Query.ParamByName('CHR_CAIXA').AsInteger   := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_CAIXA.AsInteger;
        Query.ExecSQL;
        Query.Close;

        // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
        objChequeRecebidoItem := TChequeRecebidoItem.Create;
        try
          objChequeRecebidoItem.ChriChequeRecebido  := DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_ID.AsInteger;
          objChequeRecebidoItem.ChriAcao            := 'FC';
          objChequeRecebidoItem.ChriDtAcao          := getDate;
          objChequeRecebidoItem.ChriHistorico       := 'FEC.PDV: ' + DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ECF.AsString + ' CX. DESTINO: ' + DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_CAIXA.AsString;
          objChequeRecebidoItem.ChriDtLancamento    := getNow();
          objChequeRecebidoItem.ChriOrigemMovimento := 'FEC.PDV';
          objChequeRecebidoItem.ChriOrigemNumero    := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
          objChequeRecebidoItem.ChriUsuario         := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMFechamentoCaixa.fdtrnsFechamentoCaixa);
        finally
          FreeAndNil(objChequeRecebidoItem);
        end;
        DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
  end;

end;

procedure CancelarMovimentosGerados(pECF: Integer);
var
  Query: TFDQuery;
begin
  // Cancelar Fechamento dos Movimentos de Caixa
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_MOVIMENTO_CAIXA                    ');
    Query.SQL.Add(' set                                          ');
    Query.SQL.Add('      MOV_STATUS        = ''C''                ');
    Query.SQL.Add(' where (MOV_EMPRESA    = :MOV_EMPRESA)  and   ');
    Query.SQL.Add('       (MOV_ORIGEM     = ''FEC.PDV'') and   ');
    Query.SQL.Add('       (MOV_ID_ORIGEM  = :MOV_ID_ORIGEM)     ');

    Query.ParamByName('MOV_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_ID_ORIGEM').AsInteger := pECF;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarMovChequesRecebidos(pECF: Integer);
var
  Query: TFDQuery;
  objChequeRecebidoItem: TChequeRecebidoItem;
begin
  // Tirar Fechamento dos Cheques Recebidos
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_CHEQUE_RECEBIDO                     ');
    Query.SQL.Add(' set                                           ');
    Query.SQL.Add('     CHR_CAIXA = NULL                          ');
    Query.SQL.Add(' where (CHR_EMPRESA    = :CHR_EMPRESA) and     ');
    Query.SQL.Add('       (CHR_ID = :CHR_ID)                      ');

    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N') then
    begin
      DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.First;
      while not(DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.Eof) do
      begin
        Query.ParamByName('CHR_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
        Query.ParamByName('CHR_ID').AsInteger         := DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_ID.AsInteger;
        Query.ExecSQL;
        DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.Next;
      end;
    end
    else
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'S') then
    begin
      DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.First;
      while not(DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Eof) do
      begin
        Query.ParamByName('CHR_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
        Query.ParamByName('CHR_ID').AsInteger         := DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_ID.AsInteger;
        Query.ExecSQL;
        DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Next;
      end;
    end;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_CHEQUE_RECEBIDO_ITEM              ');
    Query.SQL.Add(' where (CHRI_EMPRESA    = :CHRI_EMPRESA) and      ');
    Query.SQL.Add('       (CHRI_ORIGEM_MOVIMENTO = ''FEC.PDV'')       and      ');
    Query.SQL.Add('       (CHRI_ORIGEM_NUMERO = :CHRI_ORIGEM_NUMERO) ');

    Query.ParamByName('CHRI_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CHRI_ORIGEM_NUMERO').AsInteger := pECF;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function ExisteMovimentacaoChequeRecebidoSelecionado(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Query: TFDQuery;
begin
  // - Verificar se existe alguma movimentação após o processamento do borderô
  // para os Cheques Recebidos selecionados.
  ExisteMovimentacao := False;
  if (DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.RecordCount > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                         ');
      Query.SQL.Add('  tb_cheque_recebido_item.chri_cheque_recebido,                ');
      Query.SQL.Add('  tb_cheque_recebido_item.chri_sequencial,                     ');
      Query.SQL.Add('  (select max(tb_chr.chri_sequencial)                          ');
      Query.SQL.Add('   from tb_cheque_recebido_item tb_chr                         ');
      Query.SQL.Add('   where                                                       ');
      Query.SQL.Add('     (tb_chr.chri_empresa = tb_cheque_recebido_item.chri_empresa) and             ');
      Query.SQL.Add('     (tb_chr.chri_cheque_recebido = tb_cheque_recebido_item.chri_cheque_recebido) ');
      Query.SQL.Add('   ) ultimo_sequencial                                                            ');
      Query.SQL.Add('from tb_cheque_recebido_item                                                      ');
      Query.SQL.Add('where                                                                             ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_empresa = :empresa) and                           ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_origem_movimento = ''FEC.PDV'') and             ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_origem_numero = :origem_numero)                   ');
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('origem_numero').AsInteger := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not(Query.Eof) do
        begin
          if (Query.FieldByName('ultimo_sequencial').AsInteger > Query.FieldByName('chri_sequencial').AsInteger) then
          begin
            msg := 'Não podemos cancelar o Fechamento, existe outra movimentação para o Cheque Recebido: ' + Query.FieldByName('chri_cheque_recebido').AsString;
            ExisteMovimentacao := True;
            Result := ExisteMovimentacao;
            Exit;
          end;
          Query.Next;
        end;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
  Result := ExisteMovimentacao;
end;

function ExisteFechamentoMovimentosGerados(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Query: TFDQuery;
begin
  // Verificar se existe alguma movimentação após o processamento do borderô
  // para os Cheques Recebidos selecionados.
  ExisteMovimentacao := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                               ');
    Query.SQL.Add('     tb_movimento_caixa.mov_id,                                       ');
    Query.SQL.Add('     coalesce(tb_movimento_caixa.mov_fechamento, 0) as mov_fechamento ');
    Query.SQL.Add(' from tb_movimento_caixa                                              ');
    Query.SQL.Add(' where                                                                ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_empresa = :mov_empresa)                ');
    Query.SQL.Add('    and                                                               ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_origem = ''FEC.PDV'')                ');
    Query.SQL.Add('    and                                                               ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_id_origem = :origem_numero)            ');

    Query.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('origem_numero').AsInteger := DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        if (Query.FieldByName('mov_fechamento').AsInteger > 0) then
        begin
          msg := 'Não podemos cancelar o Fechamento, movimento: ' + Query.FieldByName('mov_id').AsString + ' possui Fechamento em outro caixa.';
          ExisteMovimentacao := True;
          Result := ExisteMovimentacao;
          Exit;
        end;
        Query.Next;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := ExisteMovimentacao;
end;

// Cancelar Bordero Deposito
function PodeCancelarFechamento(var msg: string): Boolean;
var
  PodeCancelar: Boolean;
begin
  PodeCancelar := True;
  {
  ( 1°) - Verificar se o Fechamento pode ser cancelado
    (x) - O Fechamento tem cheques recebidos, os cheques recebidos tiveram movimentação posterior ao Fechamento
    (x) - O Movimento gerado no caixa destino já possui fechamento
  }
  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoChequeRecebidoSelecionado(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  if (PodeCancelar) then
  begin
    if (ExisteFechamentoMovimentosGerados(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  Result := PodeCancelar;
end;

// Itens
procedure IncluirItemFechamento(pFechamento: Integer;
                                pEspecieMoeda: string;
                                pValorMoeda,
                                pSangria,
                                pSuprimento: Currency;
                                pValorRec: Currency = 0;
                                pValorPago: Currency = 0;
                                pPlanoContas: Integer = 0);
begin
  if (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Locate('FHCI_ESPECIE_MOEDA', pEspecieMoeda)) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Edit
  else
  begin
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Insert;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_EMPRESA.AsInteger           := TGlobal.GetInstance.EmpId;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_FECHAMENTO.AsInteger        := pFechamento;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA.AsString      := pEspecieMoeda;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_MOEDA.AsCurrency      := 0;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA.AsCurrency    := 0;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO.AsCurrency := 0;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_PAGO.AsCurrency       := 0;
  end;

  if (pPlanoContas > 0) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_PLANO_CONTAS.AsInteger := pPlanoContas;

  if (pValorMoeda <> 0) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_MOEDA.AsCurrency := DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_MOEDA.AsCurrency + pValorMoeda;
  if (pSangria <> 0) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA.AsCurrency    := pSangria;
  if (pSuprimento <> 0) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO.AsCurrency := pSuprimento;
  if (pValorRec <> 0) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_REC.AsCurrency := pValorRec;
  if (pValorPago <> 0) then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_PAGO.AsCurrency := pValorPago;

  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA.AsCurrency      := ((DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_MOEDA.AsCurrency +
                                                                                  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_rec.AsCurrency +
                                                                                  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO.AsCurrency) -
                                                                                  (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA.AsCurrency +
                                                                                  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_PAGO.AsCurrency));

  if (pEspecieMoeda = 'DN') then
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency     := DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA.AsCurrency
  else
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency     := 0;

  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_DIFERENCA.AsCurrency        := 0;

  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Post;
end;

procedure AbrirQueryListaItens(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Close;
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.ParamByName('fhci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.ParamByName('fhci_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Open;
end;

procedure ExcluirFechamentoItens(pFechamento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_FECHAMENTO_CAIXA_ITEM       ');
    Query.SQL.Add(' where (FHCI_EMPRESA = :FHCI_EMPRESA) and   ');
    Query.SQL.Add('       (FHCI_FECHAMENTO = :FHCI_FECHAMENTO) ');
    Query.ParamByName('FHCI_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FHCI_FECHAMENTO').AsInteger        := pFechamento;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularFechamentoItem();
begin
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Post;
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Edit;
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_DIFERENCA.AsCurrency := (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency -
                                                                            DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA.AsCurrency );
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_ITEM.Post;
  // Calcular Total
  UClassFechamentoCaixa.CalcularFechamentoCaixa;
end;

// Orcamentos
procedure AbrirQueryListaOrcamentos(pFechamento: Integer);
begin
  UClassFechamentoCaixa.AbrirQueryListaParcelas(pFechamento);
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO.Close;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO.ParamByName('orc_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO.Open;
end;

procedure CalcularValoresFechamento(pFechamento: Integer);
var
  Query: TFDQuery;
  vValorTroco, vValorDinheiro: Currency;
begin
  vValorTroco := 0;
  vValorDinheiro := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                          ');
    Query.SQL.Add('    count(tb_orcamento.orc_id) as Qtde_Vendas,                                  ');
    Query.SQL.Add('    Sum(coalesce(tb_orcamento.orc_valor_troco, 0)) as Valor_Troco,              ');
    Query.SQL.Add('    sum(coalesce(tb_orcamento.orc_valor_total, 0)) as Valor_Total,              ');
    Query.SQL.Add('    sum(coalesce(tb_orcamento.orc_vlr_taxa_entrga, 0)) as Valor_taxa_entrega    ');
    Query.SQL.Add('from tb_orcamento                                                               ');
    Query.SQL.Add('where                                                                           ');
    Query.SQL.Add('      (tb_orcamento.orc_empresa = :orc_empresa)                                 ');
    Query.SQL.Add('   and                                                                          ');
    Query.SQL.Add('      (tb_orcamento.orc_fechamento_caixa = :orc_fechamento_caixa)               ');
    Query.SQL.Add('   and                                                                          ');
    Query.SQL.Add('   ((tb_orcamento.orc_status = ''F'') or (tb_orcamento.orc_status = ''I'')) ');
    Query.ParamByName('orc_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_fechamento_caixa').AsInteger := pFechamento;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_QTDE_VENDA.AsInteger := Query.FieldByName('Qtde_Vendas').AsInteger;
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_VENDA.AsCurrency := Query.FieldByName('Valor_Total').AsCurrency;
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_TAXA.AsCurrency := Query.FieldByName('Valor_taxa_entrega').AsCurrency;
      vValorTroco := Query.FieldByName('Valor_Troco').AsCurrency;
    end;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                               ');
    Query.SQL.Add('     tb_orcamento_parcela.orcp_especie_moeda,                         ');
    Query.SQL.Add('     tb_orcamento_parcela.orcp_plano_contas,                          ');
    Query.SQL.Add('     sum (tb_orcamento_parcela.orcp_valor) as Valor                   ');
    Query.SQL.Add(' from tb_orcamento_parcela                                            ');
    Query.SQL.Add('    left outer join tb_orcamento on (tb_orcamento_parcela.orcp_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_parcela.orcp_orcamento = tb_orcamento.orc_id) ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('       (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)             ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_orcamento.orc_fechamento_caixa = :orc_fechamento_caixa)     ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_orcamento.orc_status <> ''C'')                              ');
    Query.SQL.Add('    )                                                                  ');
    Query.SQL.Add('    group by tb_orcamento_parcela.orcp_especie_moeda,                  ');
    Query.SQL.Add('             tb_orcamento_parcela.orcp_plano_contas                    ');
    Query.SQL.Add('    order by Valor desc                                                ');
    Query.ParamByName('orcp_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_fechamento_caixa').AsInteger := pFechamento;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        // Se for dinheiro armazena o valor para desncontar o troco
        if (Query.FieldByName('orcp_especie_moeda').AsString = 'DN') then
          vValorDinheiro := Query.FieldByName('Valor').AsCurrency
        else
        begin
          UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                      Query.FieldByName('orcp_especie_moeda').AsString,
                                                      Query.FieldByName('Valor').AsCurrency,
                                                      0,
                                                      0,
                                                      0,
                                                      0,
                                                      Query.FieldByName('orcp_plano_contas').AsInteger);
        end;
        Query.Next;
      end;

      // Se houve valor em dinheiro ou trovo lança a Especie de Moeda em Dinhiro
      if (vValorDinheiro > 0) or (vValorTroco > 0)then
      begin
        if (TGlobal.GetInstance.EmpTipoEmpresa = 'H') then
        begin
          UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                      'DN',
                                                      (vValorDinheiro),
                                                      0,
                                                      0,
                                                      0,
                                                      0,
                                                      Query.FieldByName('orcp_plano_contas').AsInteger);
        end
        else
        begin
          UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                      'DN',
                                                      (vValorDinheiro - vValorTroco),
                                                      0,
                                                      0,
                                                      0,
                                                      0,
                                                      Query.FieldByName('orcp_plano_contas').AsInteger);
        end;
      end;
    end;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                 ');
    Query.SQL.Add('     tb_orcamento_san_sup.orcs_tipo,                                    ');
    Query.SQL.Add('     tb_orcamento_san_sup.orcs_especie_moeda,                           ');
    Query.SQL.Add('     sum(coalesce(tb_orcamento_san_sup.orcs_valor, 0)) as valor         ');
    Query.SQL.Add(' from tb_orcamento_san_sup                                              ');
    Query.SQL.Add(' where                                                                  ');
    Query.SQL.Add('    (                                                                   ');
    Query.SQL.Add('       (tb_orcamento_san_sup.orcs_empresa = :orcs_empresa)              ');
    Query.SQL.Add('    and                                                                 ');
    Query.SQL.Add('       (tb_orcamento_san_sup.orcs_fechamento_caixa = :orcs_fechamento_caixa)       ');
    Query.SQL.Add('    )                                                                   ');
    Query.SQL.Add(' group by tb_orcamento_san_sup.orcs_tipo, tb_orcamento_san_sup.orcs_especie_moeda ');
    Query.ParamByName('orcs_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orcs_fechamento_caixa').AsInteger := pFechamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                    Query.FieldByName('orcs_especie_moeda').AsString,
                                                    0,
                                                    TGlobal.GetInstance.iif((Query.FieldByName('orcs_tipo').AsString = 'R'), Query.FieldByName('valor').AsCurrency, 0),
                                                    TGlobal.GetInstance.iif((Query.FieldByName('orcs_tipo').AsString = 'S'), Query.FieldByName('valor').AsCurrency, 0));
        Query.Next;
      end;
    end;

    // T = Todas as movimentaçoes sem movimentar o conta caixa
    // C = Todas as movimentaçoes movimentando o conta caixa
    if ((DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'T') or
       (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'C'))
    then
    begin
      //Calcular valores do recebimento
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select                                                                                        ');
      Query.SQL.Add('     sum(tb_bordero_pagamento.bdp_valor_cheque_emitido) as bdp_valor_cheque_emitido,           ');
      Query.SQL.Add('     sum(tb_bordero_pagamento.bdp_valor_pagamento) as bdp_valor_pagamento,                     ');
      Query.SQL.Add('     sum(tb_bordero_pagamento.bdp_valor_credito) as bdp_valor_credito,                         ');
      Query.SQL.Add('     sum(tb_bordero_pagamento.bdp_valor_juros) as bdp_valor_juros,                             ');
      Query.SQL.Add('     sum(tb_bordero_pagamento.bdp_valor_mov_bancaria) as bdp_valor_mov_bancaria,               ');
      Query.SQL.Add('     sum(tb_bordero_pagamento.bdp_valor_pago_dinheiro) as bdp_valor_pago_dinheiro,             ');
      Query.SQL.Add('     sum(tb_bordero_pagamento.bdp_valor_pago_cartao) as bdp_valor_pago_cartao                  ');
      Query.SQL.Add(' from tb_bordero_pagamento                                                                     ');
      Query.SQL.Add(' where                                                                                         ');
      Query.SQL.Add('    (                                                                                          ');
      Query.SQL.Add('       (tb_bordero_pagamento.bdp_empresa = :bdp_empresa)                                       ');
      Query.SQL.Add('    and                                                                                        ');
      Query.SQL.Add('       (tb_bordero_pagamento.bdp_ecf_fechamento = :bdp_fechamento)                             ');
      Query.SQL.Add('    )                                                                                          ');

      Query.ParamByName('bdp_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
      Query.ParamByName('bdp_fechamento').AsInteger := pFechamento;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not(Query.Eof) do
        begin
          if (Query.FieldByName('bdp_valor_cheque_emitido').AsCurrency > 0) then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'CH',
                                                        0,
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdp_valor_cheque_emitido').AsCurrency);

          if (Query.FieldByName('bdp_valor_pago_dinheiro').AsCurrency > 0)
          then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'DN',
                                                        0,
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdp_valor_pago_dinheiro').AsCurrency);

          if (Query.FieldByName('bdp_valor_mov_bancaria').AsCurrency > 0) then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'PX',
                                                        0,
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdp_valor_mov_bancaria').AsCurrency);

          if (Query.FieldByName('bdp_valor_pago_cartao').AsCurrency > 0) then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'CC',
                                                        0,
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdp_valor_pago_cartao').AsCurrency);

          Query.Next;
        end;
      end;
    end;

    // T = Todas as movimentaçoes sem movimentar o conta caixa
    // C = Todas as movimentaçoes movimentando o conta caixa
    // R = Todas as movimentaçoes sem movimentar o conta caixa só com recebimento
    if ((DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'T') or
       (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'C') or
       (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString = 'R'))
    then
    begin
      //Calcular valores do recebimento
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select                                                                                        ');
      Query.SQL.Add('     sum(tb_bordero_recebimento.bdr_valor_cheque) as bdr_valor_cheque,                         ');
      Query.SQL.Add('     sum(tb_bordero_recebimento.bdr_valor_recebimento) as bdr_valor_recebimento,               ');
      Query.SQL.Add('     sum(tb_bordero_recebimento.bdr_valor_credito) as bdr_valor_credito,                       ');
      Query.SQL.Add('     sum(tb_bordero_recebimento.bdr_valor_juros) as bdr_valor_juros,                           ');
      Query.SQL.Add('     sum(tb_bordero_recebimento.bdr_valor_mov_bancaria) as bdr_valor_mov_bancaria,             ');
      Query.SQL.Add('     sum(tb_bordero_recebimento.bdr_valor_recebido_dinheiro) as bdr_valor_recebido_dinheiro,   ');
      Query.SQL.Add('     sum(tb_bordero_recebimento.bdr_valor_recebido_pix) as bdr_valor_recebido_pix,             ');
      Query.SQL.Add('     sum(tb_bordero_recebimento.bdr_valor_recebido_cartao) as bdr_valor_recebido_cartao        ');
      Query.SQL.Add(' from tb_bordero_recebimento                                                                   ');
      Query.SQL.Add(' where                                                                                         ');
      Query.SQL.Add('    (                                                                                          ');
      Query.SQL.Add('       (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)                                     ');
      Query.SQL.Add('    and                                                                                        ');
      Query.SQL.Add('       (tb_bordero_recebimento.bdr_ecf_fechamento = :bdr_fechamento)                           ');
      Query.SQL.Add('    and                                                                                        ');
      Query.SQL.Add('       (tb_bordero_recebimento.bdr_status = ''A'')                                             ');
      Query.SQL.Add('    )                                                                                          ');

      Query.ParamByName('bdr_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
      Query.ParamByName('bdr_fechamento').AsInteger := pFechamento;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not(Query.Eof) do
        begin
          if (Query.FieldByName('bdr_valor_cheque').AsCurrency > 0) then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'CH',
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdr_valor_cheque').AsCurrency);

          if (Query.FieldByName('bdr_valor_recebido_dinheiro').AsCurrency > 0) then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'DN',
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdr_valor_recebido_dinheiro').AsCurrency);

          if (Query.FieldByName('bdr_valor_recebido_pix').AsCurrency > 0) then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'PX',
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdr_valor_recebido_pix').AsCurrency);

          if (Query.FieldByName('bdr_valor_mov_bancaria').AsCurrency > 0)then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'PX',
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdr_valor_mov_bancaria').AsCurrency);

          if (Query.FieldByName('bdr_valor_recebido_cartao').AsCurrency > 0) then
            UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                        'CC',
                                                        0,
                                                        0,
                                                        0,
                                                        Query.FieldByName('bdr_valor_recebido_cartao').AsCurrency);

          Query.Next;
        end;
      end;
    end;

    // Calcular Total
    UClassFechamentoCaixa.CalcularFechamentoCaixa;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaParcelas(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_PARCELA.Close;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_PARCELA.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_PARCELA.ParamByName('orc_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_PARCELA.Open;
end;

procedure AbrirQueryChequesRecebidos(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.Close;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.ParamByName('fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_ORC.Open;
end;

// Borderos
procedure AbrirQueryListaBorderoRec(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_BORDERO_REC.Close;
  DMFechamentoCaixa.fdqryLISTA_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_BORDERO_REC.ParamByName('bdr_fechamento').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_BORDERO_REC.Open;
end;

procedure AbrirQueryListaBorderoPag(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_BORDERO_PAG.Close;
  DMFechamentoCaixa.fdqryLISTA_BORDERO_PAG.ParamByName('bdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_BORDERO_PAG.ParamByName('bdp_fechamento').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_BORDERO_PAG.Open;
end;

// Suprimento / Sangrias - Orcamento
procedure AbrirQueryListaSupSan(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_SAN_SUP.Close;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_SAN_SUP.ParamByName('orcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_SAN_SUP.ParamByName('orcs_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_ORCAMENTO_SAN_SUP.Open;
end;

// Suprimento / Sangrias - Cupom Fiscal
procedure AbrirQueryListaSupSanCupomFiscal(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL_SAN_SUP.Close;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL_SAN_SUP.ParamByName('cfss_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL_SAN_SUP.ParamByName('cfss_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL_SAN_SUP.Open;
end;

// Suprimento / Sangrias - NFCe
procedure AbrirQueryListaSupSanNFCe(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_NFCE_SAN_SUP.Close;
  DMFechamentoCaixa.fdqryLISTA_NFCE_SAN_SUP.ParamByName('nfces_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_NFCE_SAN_SUP.ParamByName('nfces_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_NFCE_SAN_SUP.Open;
end;

//Cupom Fiscal
procedure AbrirQueryListaCupomFiscal(pFechamento: Integer);
begin
  UClassFechamentoCaixa.AbrirQueryListaParcelasCupomFiscal(pFechamento);
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL.Close;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL.ParamByName('cfi_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL.Open;
end;

procedure AbrirQueryListaParcelasCupomFiscal(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL_PARCELA.Close;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL_PARCELA.ParamByName('cfip_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL_PARCELA.ParamByName('cfi_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_CUPOM_FISCAL_PARCELA.Open;
end;

procedure AbrirQueryChequesRecebidosCupomFiscal(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Close;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.ParamByName('fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Open;
end;

procedure IncluirCupomFiscalFechamento(pECF, pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_CUPOM_FISCAL set                         ');
    Query.SQL.Add('      CFI_FECHAMENTO_CAIXA = :CFI_FECHAMENTO_CAIXA  ');
    Query.SQL.Add('  where (CFI_EMPRESA = :CFI_EMPRESA) and            ');
    Query.SQL.Add('        (CFI_ECF = :CFI_ECF) and                    ');
    Query.SQL.Add('        (CFI_FECHAMENTO_CAIXA is NULL)              ');
    Query.ParamByName('CFI_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CFI_ECF').AsInteger              := pECF;
    Query.ParamByName('CFI_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirCupomFiscalSupSangriaFechamento(pECF, pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_CUPOM_FISCAL_SAN_SUP  set                 ');
    Query.SQL.Add('      CFSS_FECHAMENTO_CAIXA = :CFSS_FECHAMENTO_CAIXA ');
    Query.SQL.Add('  where (CFSS_EMPRESA = :CFSS_EMPRESA) and           ');
    Query.SQL.Add('        (CFSS_ECF = :CFSS_ECF) and                   ');
    Query.SQL.Add('        (CFSS_FECHAMENTO_CAIXA is NULL)              ');
    Query.ParamByName('CFSS_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CFSS_ECF').AsInteger              := pECF;
    Query.ParamByName('CFSS_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularCupomFiscalValoresFechamento(pFechamento: Integer);
var
  Query: TFDQuery;
  vValorTroco, vValorDinheiro: Currency;
begin
  vValorTroco := 0;
  vValorDinheiro := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                ');
    Query.SQL.Add('    count(tb_cupom_fiscal.cfi_id) as Qtde_Vendas,                     ');
    Query.SQL.Add('    Sum(coalesce(tb_cupom_fiscal.cfi_valor_troco, 0)) as Valor_Troco, ');
    Query.SQL.Add('    sum(coalesce(tb_cupom_fiscal.cfi_valor_total, 0)) as Valor_Total  ');
    Query.SQL.Add('from tb_cupom_fiscal                                                  ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                    ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      (tb_cupom_fiscal.cfi_fechamento_caixa = :cfi_fechamento_caixa)  ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      (tb_cupom_fiscal.cfi_situacao <> ''F'')                          ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      ((tb_cupom_fiscal.cfi_nr_orcamento is null)                     ');
    Query.SQL.Add('   or                                                                 ');
    Query.SQL.Add('      (tb_cupom_fiscal.cfi_nr_orcamento = 0))                         ');
    Query.ParamByName('cfi_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfi_fechamento_caixa').AsInteger := pFechamento;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_QTDE_VENDA.AsInteger := Query.FieldByName('Qtde_Vendas').AsInteger;
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_VENDA.AsCurrency := Query.FieldByName('Valor_Total').AsCurrency;
      vValorTroco := Query.FieldByName('Valor_Troco').AsCurrency;
    end;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                ');
    Query.SQL.Add('     tb_cupom_fiscal_parcela.cfip_especie_moeda,                       ');
    Query.SQL.Add('     sum (tb_cupom_fiscal_parcela.cfip_valor) as Valor                 ');
    Query.SQL.Add(' from tb_cupom_fiscal_parcela                                          ');
    Query.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_parcela.cfip_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_parcela.cfip_cupom_fiscal = tb_cupom_fiscal.cfi_id) ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('       (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)          ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_fechamento_caixa = :cfi_fechamento_caixa)  ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_situacao <> ''C'')                         ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('      ((tb_cupom_fiscal.cfi_nr_orcamento is null)                     ');
    Query.SQL.Add('    or                                                                 ');
    Query.SQL.Add('      (tb_cupom_fiscal.cfi_nr_orcamento = 0))                         ');
    Query.SQL.Add('    )                                                                  ');
    Query.SQL.Add('    group by tb_cupom_fiscal_parcela.cfip_especie_moeda                ');
    Query.ParamByName('cfip_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfi_fechamento_caixa').AsInteger  := pFechamento;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        // Se for dinheiro armazena o valor para desncontar o troco
        if (Query.FieldByName('cfip_especie_moeda').AsString = 'DN') then
          vValorDinheiro := Query.FieldByName('Valor').AsCurrency
        else
        begin
          UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                      Query.FieldByName('cfip_especie_moeda').AsString,
                                                      Query.FieldByName('Valor').AsCurrency,
                                                      0,
                                                      0);
        end;
        Query.Next;
      end;
      // Se houve valor em dinheiro ou trovo lança a Especie de Moeda em Dinhiro
      if (vValorDinheiro > 0) or (vValorTroco > 0)then
        UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                    'DN',
                                                    (vValorDinheiro - vValorTroco),
                                                    0,
                                                    0);
    end;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                 ');
    Query.SQL.Add('     tb_cupom_fiscal_san_sup.cfss_tipo,                                                 ');
    Query.SQL.Add('     tb_cupom_fiscal_san_sup.cfss_especie_moeda,                                        ');
    Query.SQL.Add('     sum(coalesce(tb_cupom_fiscal_san_sup.cfss_valor, 0)) as valor                      ');
    Query.SQL.Add(' from tb_cupom_fiscal_san_sup                                                           ');
    Query.SQL.Add(' where                                                                                  ');
    Query.SQL.Add('    (                                                                                   ');
    Query.SQL.Add('       (tb_cupom_fiscal_san_sup.cfss_empresa = :cfss_empresa)                           ');
    Query.SQL.Add('    and                                                                                 ');
    Query.SQL.Add('       (tb_cupom_fiscal_san_sup.cfss_fechamento_caixa = :cfss_fechamento_caixa)         ');
    Query.SQL.Add('    )                                                                                   ');
    Query.SQL.Add(' group by tb_cupom_fiscal_san_sup.cfss_tipo, tb_cupom_fiscal_san_sup.cfss_especie_moeda ');
    Query.ParamByName('cfss_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfss_fechamento_caixa').AsInteger := pFechamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                    Query.FieldByName('cfss_especie_moeda').AsString,
                                                    0,
                                                    TGlobal.GetInstance.iif((Query.FieldByName('cfss_tipo').AsString = 'R'), Query.FieldByName('valor').AsCurrency, 0),
                                                    TGlobal.GetInstance.iif((Query.FieldByName('cfss_tipo').AsString = 'S'), Query.FieldByName('valor').AsCurrency, 0));
        Query.Next;
      end;
    end;
    // Calcular Total
    UClassFechamentoCaixa.CalcularFechamentoCaixa;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ImprimirFechamentoCaixa(pFechamento: integer; pDataFx: TDate; pECF: string = '');
begin
  //Abro a configuração
  UClassFechamentoCaixa.AbrirQueryConf;
//
//  if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_IMPRESSAO.AsString = 'F') then
//  begin
    try
      if FileExists(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_ARQUIVO_IMPRESSAO.AsString) then
      begin
        UClassFechamentoCaixa.AbrirQueryImpressao(pFechamento, pDataFx);
        if (DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.RecordCount > 0) then
        begin

          DMFechamentoCaixa.frxIMPRIME_FX_CAIXA.Clear;
          DMFechamentoCaixa.frxIMPRIME_FX_CAIXA.LoadFromFile(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_ARQUIVO_IMPRESSAO.AsString);

          DMFechamentoCaixa.frxIMPRIME_FX_CAIXA.variables['vNumId'] := QuotedStr(IntToStr(pFechamento));

          // Mostrar opção para escolher a impressora
          if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_MOSTRAR_IMP.AsString = 'N') then
            DMFechamentoCaixa.frxIMPRIME_FX_CAIXA.PrintOptions.ShowDialog := False
          else
            DMFechamentoCaixa.frxIMPRIME_FX_CAIXA.PrintOptions.ShowDialog := True;

          // Mostrar Preview
          if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_MOSTRAR_PREVIEW.AsString = 'N') then
          begin
            DMFechamentoCaixa.frxIMPRIME_FX_CAIXA.PrepareReport();
            DMFechamentoCaixa.frxIMPRIME_FX_CAIXA.Print;
          end
          else
            DMFechamentoCaixa.frxIMPRIME_FX_CAIXA.ShowReport();
        end;
      end;
    finally
      DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.Close;
      DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Close;
      DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SUP.Close;
      DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SAN.Close;
    end;
//  end
//  else
//  begin
//    DMFechamentoCaixa.rdprtCAIXA.OpcoesPreview.Preview := (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_MOSTRAR_PREVIEW.AsString = 'S');
//    UClassFechamentoCaixa.AbrirQueryImpressao(pFechamento, pDataFx);
//    DMFechamentoCaixa.rdprtCAIXA.Abrir;
//    try
//      vLinha := 1;
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 20, 'FECHAMENTO CAIXA');
//      Inc(vLinha);
//      if (DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_STATUS.AsString = 'C') then
//      begin
//        DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 22, '(CANCELADO)');
//        Inc(vLinha);
//      end;
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
////      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'COD: ' + FormatFloat('0000000', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_ID.AsInteger));
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 16, 'SISTEMA: ' + DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_SISTEMA.AsString);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 28, 'DATA: ' + FormatDateTime('DD/MM/YYYY', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO.AsDateTime));
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 45, 'HORA: ' + FormatDateTime('HH:MM', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO.AsDateTime));
//      Inc(vLinha);
////      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, copy('CAIXA:   ' + FormatFloat('000', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_ECF.AsInteger) + ' - ' + DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAECF_DESCRICAO.AsString , 1, 48));
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, copy('USUARIO: ' + FormatFloat('000', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_USUARIO.AsInteger) + ' - ' + DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAUSU_NOME.AsString , 1, 48));
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'TP.MOEDA    TOTAL CAIXA    TOTAL GAVETA      DIFERENCA');
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.First;
//      while not(DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Eof) do
//      begin
//        DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA.AsString);
//        DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 14, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA.AsCurrency, []);
//        DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 30, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency, []);
//        DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_DIFERENCA.AsCurrency, []);
//        DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Next;
//        Inc(vLinha);
//      end;
//      //Resumo Suprimento e Sangria
//      ImprimeResumoSuprimento(pFechamento);
//      ImprimeResumoSangria(pFechamento);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'QTDE VENDAS: ..............................: ');
//      DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '##########', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_QTDE_VENDA.AsInteger, []);
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'TOTAL VENDA (R$)...........................: ');
//      DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_VENDA.AsCurrency, []);
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'TOTAL SANGRIA (R$).........................: ');
//      DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_SAN.AsCurrency, []);
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'TOTAL SUPRIMENTO(R$).......................: ');
//      DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_SUP.AsCurrency, []);
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'TOTAL CAIXA (R$)...........................: ');
//      DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_TOTAL.AsCurrency, []);
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'TOTAL GAVETA (R$)..........................: ');
//      DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_GAVETA.AsCurrency, []);
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, 'DIFERENCA (R$).............................: ');
//      DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_DIFERENCA.AsCurrency, []);
//      Inc(vLinha);
//  //    DMFechamentoCaixa.rdprtCAIXA.LinhaH(vLinha, 01, 56, 0, False);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      Inc(vLinha);
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 02, 'ASS: ___________________________________________________');
//      Inc(vLinha);
//      Inc(vLinha);
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.TamanhoQteLinhas := vLinha;
//    finally
//      DMFechamentoCaixa.rdprtCAIXA.Fechar;
//      DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.Close;
//      DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Close;
//    end;
//  end;
end;

procedure AbrirQueryImpressao(pFechamento: Integer; pDataFx: TDate);
begin
  //Itens Fechamento
  UClassFEchamentoCaixa.AbrirQueryImpressaoItens(pFechamento, pDataFx);
  //Capa Fechamento
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.Close;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.ParamByName('fhc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.ParamByName('fhc_id').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.ParamByName('fhc_dt_fechamento').AsDate := pDataFx;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.Open();

  //Se for no fast
  if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_IMPRESSAO.AsString = 'F') then
  begin
    //Suprimento Fechamento
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SUP.Close;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SUP.ParamByName('orcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SUP.ParamByName('orcs_fechamento').AsInteger := pFechamento;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SUP.ParamByName('orcs_dt_emissao').AsDate := pDataFx;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SUP.Open();
    //Sangira Fechamento
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SAN.Close;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SAN.ParamByName('orcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SAN.ParamByName('orcs_fechamento').AsInteger := pFechamento;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SAN.ParamByName('orcs_dt_emissao').AsDate := pDataFx;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_SAN.Open();
  end;

  //Capa Fechamento
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_OS.Close;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_OS.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_OS.ParamByName('os_fechamento').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_OS.Open();

  //Geladeira
  if (ifthen(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_POR_DATA.AsString = 'S', 'S', 'N') = 'S') then
  begin
    DMFechamentoCaixa.fdqryLISTA_MOV_GELADEIRA.Close;
    DMFechamentoCaixa.fdqryLISTA_MOV_GELADEIRA.ParamByName('vit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMFechamentoCaixa.fdqryLISTA_MOV_GELADEIRA.Open();
  end;
end;

procedure AbrirQueryImpressaoItens(pFechamento: Integer; pDataFx: TDate);
begin
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Close;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.ParamByName('fhci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.ParamByName('fhci_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.ParamByName('fhc_dt_fechamento').AsDate := pDataFx;
  DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Open();
end;

// Relatorio de Fechamento de Caixa
procedure AbrirQueryRelatorioFechamento(pSistema, pStatus, pFechamento, pCaixa, pUsuario: string; pDatainicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFechamentoCaixa.fdqryRel_Fechamento_Caixa);
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Clear;
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(SqlPadrao);
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(' where (tb_fechamento_caixa.fhc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
   //Sistema venda
  if (pSistema <> EmptyStr) then
    DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(' and (tb_fechamento_caixa.fhc_sistema = ' + QuotedStr(pSistema) + ')' );

  //Status venda
  if (pStatus <> EmptyStr) then
    DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(' and (tb_fechamento_caixa.fhc_status = ' + QuotedStr(pStatus) + ')' );
  //Fechamento venda
  if (pFechamento <> EmptyStr) then
    DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(' and (tb_fechamento_caixa.fhc_id = ' + pFechamento + ')' );
  //Código pedido do Caixa
  if (pCaixa <> EmptyStr) then
    DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(' and (tb_fechamento_caixa.fhc_ecf = ' + pCaixa + ')' );
  //Código pedido do usuário
  if (pUsuario <> EmptyStr) then
    DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(' and (tb_fechamento_caixa.fhc_usuario = ' + pUsuario + ')' );
  //Data Entrega
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(' and (tb_fechamento_caixa.fhc_dt_fechamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.SQL.Add(' order by tb_fechamento_caixa.fhc_ecf, tb_fechamento_caixa.fhc_dt_fechamento');


  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.Open();

end;

procedure FecharQueryRelatorioFechamento();
begin
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.Close;
end;

procedure AbrirQueryRelatorioFechamentoItem(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_Item.Close;
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_Item.ParamByName('fhci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_Item.ParamByName('fhci_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_Item.Open;
end;

procedure FecharQueryRelatorioFechamentoItem();
begin
  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_Item.Close;
end;

procedure ImprimeResumoSuprimento(pFechamento: Integer);
var
  Query: TFDQuery;
begin
//  try
//    Query             := TFDQuery.Create(nil);
//    Query.Connection  := DMBase.fdconBase;
//    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
//    //Filtrar cupons do periodo
//    Query.SQL.Clear;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' select                                                                                 ');
//    Query.SQL.Add('     tb_orcamento_san_sup.orcs_obs,                                                     ');
//    Query.SQL.Add('     tb_orcamento_san_sup.orcs_valor                                                    ');
//    Query.SQL.Add(' from tb_orcamento_san_sup                                                              ');
//    Query.SQL.Add(' where                                                                                  ');
//    Query.SQL.Add('    (                                                                                   ');
//    Query.SQL.Add('       (tb_orcamento_san_sup.orcs_empresa = :orcs_empresa)                              ');
//    Query.SQL.Add('    and                                                                                 ');
//    Query.SQL.Add('       (tb_orcamento_san_sup.orcs_fechamento_caixa = :orcs_fechamento_caixa)            ');
//    Query.SQL.Add('    and                                                                                 ');
//    Query.SQL.Add('       (tb_orcamento_san_sup.orcs_tipo = ''S'')                                         ');
//    Query.SQL.Add('    )                                                                                   ');
//    Query.SQL.Add(' order by tb_orcamento_san_sup.orcs_id                                                  ');
//    Query.ParamByName('orcs_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
//    Query.ParamByName('orcs_fechamento_caixa').AsInteger := pFechamento;
//    Query.Open;
//    if (Query.RecordCount > 0) then
//    begin
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '********************** SUPRIMENTO **********************');
//      Inc(vLinha);
//      Query.First;
//      while not(Query.Eof) do
//      begin
//        DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, Copy(Query.FieldByName('orcs_obs').AsString, 1, 45));
//        DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', Query.FieldByName('orcs_valor').AsCurrency, []);
//        Inc(vLinha);
//        Query.Next;
//      end;
//    end;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
end;

procedure ImprimeResumoSangria(pFechamento: Integer);
var
  Query: TFDQuery;
begin
//  try
//    Query             := TFDQuery.Create(nil);
//    Query.Connection  := DMBase.fdconBase;
//    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
//    //Filtrar cupons do periodo
//    Query.SQL.Clear;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' select                                                                                 ');
//    Query.SQL.Add('     tb_orcamento_san_sup.orcs_obs,                                                     ');
//    Query.SQL.Add('     tb_orcamento_san_sup.orcs_valor                                                    ');
//    Query.SQL.Add(' from tb_orcamento_san_sup                                                              ');
//    Query.SQL.Add(' where                                                                                  ');
//    Query.SQL.Add('    (                                                                                   ');
//    Query.SQL.Add('       (tb_orcamento_san_sup.orcs_empresa = :orcs_empresa)                              ');
//    Query.SQL.Add('    and                                                                                 ');
//    Query.SQL.Add('       (tb_orcamento_san_sup.orcs_fechamento_caixa = :orcs_fechamento_caixa)            ');
//    Query.SQL.Add('    and                                                                                 ');
//    Query.SQL.Add('       (tb_orcamento_san_sup.orcs_tipo = ''R'')                                         ');
//    Query.SQL.Add('    )                                                                                   ');
//    Query.SQL.Add(' order by tb_orcamento_san_sup.orcs_id                                                  ');
//    Query.ParamByName('orcs_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
//    Query.ParamByName('orcs_fechamento_caixa').AsInteger := pFechamento;
//    Query.Open;
//    if (Query.RecordCount > 0) then
//    begin
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, '*********************** SANGRIA ************************');
//      Inc(vLinha);
//      Query.First;
//      while not(Query.Eof) do
//      begin
//        DMFechamentoCaixa.rdprtCAIXA.Imp(vLinha, 1, Copy(Query.FieldByName('orcs_obs').AsString, 1, 45));
//        DMFechamentoCaixa.rdprtCAIXA.ImpVal(vLinha, 46, '###,##0.00', Query.FieldByName('orcs_valor').AsCurrency, []);
//        Inc(vLinha);
//        Query.Next;
//      end;
//    end;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
end;

//Incluir Itens
procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Close;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.ParamByName('fhci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.ParamByName('fhci_fechamento_caixa').AsInteger := pAbertura.pInteger01;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.ParamByName('fhci_especie_moeda').AsString := pAbertura.pString01;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Open;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_FECHAMENTO.AsInteger := pAbertura.pInteger01;

    // 4 - Preecher os campos chave
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_MOEDA.AsInteger    := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsInteger   := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_DIFERENCA.AsFloat        := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA.AsFloat    := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA.AsFloat      := 0;
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO.AsFloat := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  vTipoID, vTipoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vTipoID := DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_FECHAMENTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_MOEDA.AsCurrency;
        DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency := DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_MOEDA.AsCurrency;
      end;

      if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.State in [dsEdit, dsInsert]) then
        DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Post;

      if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
        DMFechamentoCaixa.fdtrnsFechamentoCaixa.CommitRetaining;

      CalcularFechamentoCaixa;
    end
    else
    if (Acao = 'E') then
    begin
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Delete;
      CalcularFechamentoCaixa;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM;
      UClassAuditoria.AuditarQuery('TB_FECHAMENTO_CX_FIN_ITEM', 'FECHAMENTO CAIXA ITEM', vTipoID, vTipoDesc, Acao, getNow, QryAnterior, QryNovo, DMFechamentoCaixa.fdtrnsFechamentoCaixa, TGlobal.GetInstance.UsuId);
    end;
    if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
      DMFechamentoCaixa.fdtrnsFechamentoCaixa.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.State in [dsEdit]) then
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Cancel;
    if (DMFechamentoCaixa.fdtrnsFechamentoCaixa.Active) then
      DMFechamentoCaixa.fdtrnsFechamentoCaixa.Rollback;
  end;
  DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM.Close;
end;

//Suprimento Sangria
Procedure AbrirQueryRelatorioSuprimentoSangria(pTipo: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMFechamentoCaixa.fdqryREL_SUP_SAN.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFechamentoCaixa.fdqryREL_SUP_SAN);
  DMFechamentoCaixa.fdqryREL_SUP_SAN.SQL.Clear;
  DMFechamentoCaixa.fdqryREL_SUP_SAN.SQL.Add(SqlPadrao);
  DMFechamentoCaixa.fdqryREL_SUP_SAN.SQL.Add(' where (tb_orcamento_san_sup.orcs_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMFechamentoCaixa.fdqryREL_SUP_SAN.SQL.Add(' and (tb_orcamento_san_sup.orcs_status <> ''C'') ');

  //Status venda
  if (pTipo <> EmptyStr) then
    DMFechamentoCaixa.fdqryREL_SUP_SAN.SQL.Add(' and (tb_orcamento_san_sup.orcs_tipo = ' + QuotedStr(pTipo) + ')' );

  //Data Entrega
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMFechamentoCaixa.fdqryREL_SUP_SAN.SQL.Add(' and (tb_orcamento_san_sup.orcs_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMFechamentoCaixa.fdqryREL_SUP_SAN.SQL.Add(' order by tb_orcamento_san_sup.orcs_tipo, tb_orcamento_san_sup.orcs_dt_emissao ');
  DMFechamentoCaixa.fdqryREL_SUP_SAN.Open();
end;

//NFC-e
procedure IncluirNFCeFechamento(pECF, pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_FISCAL set                                ');
    Query.SQL.Add('      NF_FECHAMENTO_CAIXA = :NF_FECHAMENTO_CAIXA          ');
    Query.SQL.Add('  where (NF_EMPRESA = :NF_EMPRESA) and                    ');
    Query.SQL.Add('        (NF_ECF = :NF_ECF) and                            ');
//    Query.SQL.Add('        ((NF_STATUS = ''T'') OR (NF_STATUS = ''I'')) and  ');
    Query.SQL.Add('        (NF_STATUS <> ''C'') and                          ');
    Query.SQL.Add('        (NF_FECHAMENTO_CAIXA is NULL)                     ');
    Query.ParamByName('NF_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NF_ECF').AsInteger              := pECF;
    Query.ParamByName('NF_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirNFCeSupSangriaFechamento(pECF, pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update TB_NFCE_SAN_SUP  set                           ');
    Query.SQL.Add('      NFCES_FECHAMENTO_CAIXA = :NFCES_FECHAMENTO_CAIXA  ');
    Query.SQL.Add('  where (NFCES_EMPRESA = :NFCES_EMPRESA) and            ');
    Query.SQL.Add('        (NFCES_ECF = :NFCES_ECF) and                    ');
    Query.SQL.Add('        (NFCES_FECHAMENTO_CAIXA is NULL)                ');
    Query.ParamByName('NFCES_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFCES_ECF').AsInteger              := pECF;
    Query.ParamByName('NFCES_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularNFCeValoresFechamento(pFechamento: Integer);
var
  Query: TFDQuery;
  vValorTroco, vValorDinheiro: Currency;
begin
  vValorTroco := 0;
  vValorDinheiro := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                              ');
    Query.SQL.Add('    count(tb_nota_fiscal.nf_id) as Qtde_Vendas,                     ');
    Query.SQL.Add('    Sum(coalesce(tb_nota_fiscal.nf_valor_troco, 0)) as Valor_Troco, ');
    Query.SQL.Add('    sum(coalesce(tb_nota_fiscal.nf_valor_total, 0)) as Valor_Total  ');
    Query.SQL.Add('from tb_nota_fiscal                                                 ');
    Query.SQL.Add('where                                                               ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)                     ');
    Query.SQL.Add('   and                                                              ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_fechamento_caixa = :nf_fechamento_caixa)   ');
    Query.SQL.Add('   and                                                              ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status <> ''C'')                           ');

//    Query.SQL.Add('      ((tb_nota_fiscal.nf_status = ''T'')                           ');
//    Query.SQL.Add('   or                                                               ');
//    Query.SQL.Add('      (tb_nota_fiscal.nf_status = ''I''))                           ');
    Query.ParamByName('nf_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_fechamento_caixa').AsInteger := pFechamento;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_QTDE_VENDA.AsInteger := Query.FieldByName('Qtde_Vendas').AsInteger;
      DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_VENDA.AsCurrency := Query.FieldByName('Valor_Total').AsCurrency;
      vValorTroco := Query.FieldByName('Valor_Troco').AsCurrency;
    end;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                              ');
    Query.SQL.Add('    tb_nota_fiscal_pgto.nfpg_especie_moeda,                          ');
    Query.SQL.Add('    sum (tb_nota_fiscal_pgto.nfpg_valor_pgto) as Valor               ');
    Query.SQL.Add(' from tb_nota_fiscal_pgto                                            ');
    Query.SQL.Add('   left outer join tb_nota_fiscal on (tb_nota_fiscal_pgto.nfpg_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_pgto.nfpg_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add(' where                                                               ');
    Query.SQL.Add('   (                                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal_pgto.nfpg_empresa = :nf_empresa)               ');
    Query.SQL.Add('   and                                                               ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_fechamento_caixa = :nf_fechamento_caixa)    ');
    Query.SQL.Add('   and                                                               ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status <> ''C'')                           ');
//    Query.SQL.Add('     ((tb_nota_fiscal.nf_status = ''T'')                             ');
//    Query.SQL.Add('   or                                                                ');
//    Query.SQL.Add('     (tb_nota_fiscal.nf_status = ''I''))                             ');
    Query.SQL.Add('   )                                                                 ');
    Query.SQL.Add('   group by tb_nota_fiscal_pgto.nfpg_especie_moeda                   ');
    Query.ParamByName('nf_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_fechamento_caixa').AsInteger  := pFechamento;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        // Se for dinheiro armazena o valor para desncontar o troco
        if (Query.FieldByName('nfpg_especie_moeda').AsString = 'DN') then
          vValorDinheiro := Query.FieldByName('Valor').AsCurrency
        else
        begin
          UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                      Query.FieldByName('nfpg_especie_moeda').AsString,
                                                      Query.FieldByName('Valor').AsCurrency,
                                                      0,
                                                      0);
        end;
        Query.Next;
      end;
      // Se houve valor em dinheiro ou trovo lança a Especie de Moeda em Dinhiro
      if (vValorDinheiro > 0) or (vValorTroco > 0)then
        UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                    'DN',
                                                    (vValorDinheiro - vValorTroco),
                                                    0,
                                                    0);
    end;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select                                                                   ');
    Query.SQL.Add('      tb_nfce_san_sup.nfces_tipo,                                          ');
    Query.SQL.Add('      tb_nfce_san_sup.nfces_especie_moeda,                                 ');
    Query.SQL.Add('      sum(coalesce(tb_nfce_san_sup.nfces_valor, 0)) as valor               ');
    Query.SQL.Add('  from tb_nfce_san_sup                                                     ');
    Query.SQL.Add('  where                                                                    ');
    Query.SQL.Add('     (                                                                     ');
    Query.SQL.Add('        (tb_nfce_san_sup.nfces_empresa = :nfces_empresa)                   ');
    Query.SQL.Add('     and                                                                   ');
    Query.SQL.Add('        (tb_nfce_san_sup.nfces_fechamento_caixa = :nfces_fechamento_caixa) ');
    Query.SQL.Add('     )                                                                     ');
    Query.SQL.Add(' group by tb_nfce_san_sup.nfces_tipo, tb_nfce_san_sup.nfces_especie_moeda  ');
    Query.ParamByName('nfces_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfces_fechamento_caixa').AsInteger := pFechamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                    Query.FieldByName('nfces_especie_moeda').AsString,
                                                    0,
                                                    TGlobal.GetInstance.iif((Query.FieldByName('nfces_tipo').AsString = 'R'), Query.FieldByName('valor').AsCurrency, 0),
                                                    TGlobal.GetInstance.iif((Query.FieldByName('nfces_tipo').AsString = 'S'), Query.FieldByName('valor').AsCurrency, 0));
        Query.Next;
      end;
    end;
    // Calcular Total
    UClassFechamentoCaixa.CalcularFechamentoCaixa;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaNFCe(pFechamento: Integer);
begin
  UClassFechamentoCaixa.AbrirQueryListaParcelasNFCe(pFechamento);
  DMFechamentoCaixa.fdqryLISTA_NFCE.Close;
  DMFechamentoCaixa.fdqryLISTA_NFCE.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_NFCE.ParamByName('nf_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_NFCE.Open;
end;

procedure AbrirQueryListaParcelasNFCe(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_NFCE_PGTO.Close;
  DMFechamentoCaixa.fdqryLISTA_NFCE_PGTO.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_NFCE_PGTO.ParamByName('nf_fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_NFCE_PGTO.Open;
end;

procedure AbrirQueryChequesRecebidosNFCe(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Close;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.ParamByName('fechamento_caixa').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_CHEQUE_RECEBIDO_CUP.Open;
end;

//Iniciando Caixa
function VerificaSeDiaIniciadoCx(pCaixa: integer): TIniciarDiaCx;
var
  Query: TFDQuery;
  vDiaAbertoCx: TIniciarDiaCx;

begin
  vDiaAbertoCx := TIniciarDiaCx.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select first 1                                                                      ');
    Query.SQL.Add('   tb_fechamento_caixa_iniciar.fcxi_id,                                   ');
    Query.SQL.Add('   tb_fechamento_caixa_iniciar.fcxi_dt_movimento,                                   ');
    Query.SQL.Add('   coalesce(tb_fechamento_caixa_iniciar.fcxi_valor, 0) as fcxi_valor,               ');
    Query.SQL.Add('   coalesce(tb_fechamento_caixa_iniciar.fcxi_finalizado, ''N'') as fcxi_finalizado  ');
    Query.SQL.Add('from tb_fechamento_caixa_iniciar                                                    ');
    Query.SQL.Add('where                                                                               ');
    Query.SQL.Add('    (tb_fechamento_caixa_iniciar.fcxi_empresa = :fcxi_empresa)                      ');
    Query.SQL.Add('  and                                                                               ');
    Query.SQL.Add('    (tb_fechamento_caixa_iniciar.fcxi_caixa = :fcxi_caixa)                          ');
    Query.SQL.Add(' order by tb_fechamento_caixa_iniciar.fcxi_id desc                                  ');

    Query.ParamByName('fcxi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fcxi_caixa').AsInteger := pCaixa;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vDiaAbertoCx.CxId := Query.FieldByName('fcxi_id').AsInteger;
      vDiaAbertoCx.CxDtCaixa := Query.FieldByName('fcxi_dt_movimento').AsDateTime;
      vDiaAbertoCx.CxDiaFechado := Query.FieldByName('fcxi_finalizado').AsString;
      vDiaAbertoCx.CxValorSup := Query.FieldByName('fcxi_valor').AsCurrency;
    end
    else
    begin
      vDiaAbertoCx.CxId := 0;
      vDiaAbertoCx.CxDtCaixa := 0;
      vDiaAbertoCx.CxDiaFechado := EmptyStr;
      vDiaAbertoCx.CxValorSup := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vDiaAbertoCx;
end;

procedure IncluirInicioDiaCx(objGravarCx: TGravarIniciarDia; pOperacao: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;

    if (pOperacao = 'ABRINDO') then
    begin
      Query.SQL.Add(' insert into TB_FECHAMENTO_CAIXA_INICIAR (FCXI_EMPRESA,            ');
      Query.SQL.Add('                                          FCXI_CAIXA,              ');
      Query.SQL.Add('                                          FCXI_DT_MOVIMENTO,       ');
      Query.SQL.Add('                                          FCXI_FINALIZADO,         ');
      Query.SQL.Add('                                          FCXI_LOCAL,              ');
      Query.SQL.Add('                                          FCXI_VALOR,              ');
      Query.SQL.Add('                                          FCXI_ID)                 ');
      Query.SQL.Add('                                  values (:FCXI_EMPRESA,           ');
      Query.SQL.Add('                                          :FCXI_CAIXA,             ');
      Query.SQL.Add('                                          :FCXI_DT_MOVIMENTO,      ');
      Query.SQL.Add('                                          :FCXI_FINALIZADO,        ');
      Query.SQL.Add('                                          :FCXI_LOCAL,             ');
      Query.SQL.Add('                                          :FCXI_VALOR,             ');
      Query.SQL.Add('                                          :FCXI_ID)                ');
      Query.ParamByName('FCXI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
      Query.ParamByName('FCXI_ID').AsInteger   := TGlobal.GetInstance.proximoID('TB_FECHAMENTO_CAIXA_INICIAR');
      Query.ParamByName('FCXI_CAIXA').AsInteger   := objGravarCx.CxCaixa;
      Query.ParamByName('FCXI_DT_MOVIMENTO').AsDate   := objGravarCx.CxDtCaixa;
      Query.ParamByName('FCXI_FINALIZADO').AsString   := 'N';
      Query.ParamByName('FCXI_LOCAL').AsString   := objGravarCx.CxLocal;
      Query.ExecSQL;
    end;

    if (pOperacao = 'FECHANDO') then
    begin
      Query.SQL.Add(' update TB_FECHAMENTO_CAIXA_INICIAR                           ');
      Query.SQL.Add(' set FCXI_FINALIZADO = :FCXI_FINALIZADO,                      ');
      Query.SQL.Add('          FCXI_VALOR = :FCXI_VALOR                            ');
      Query.SQL.Add(' where (FCXI_EMPRESA = :FCXI_EMPRESA) and                     ');
      Query.SQL.Add('       (FCXI_CAIXA = :FCXI_CAIXA) and                         ');
      Query.SQL.Add('       (FCXI_DT_MOVIMENTO = :FCXI_DT_MOVIMENTO) and           ');
      Query.SQL.Add('       (FCXI_ID = :FCXI_ID)                                   ');
      Query.ParamByName('FCXI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
      Query.ParamByName('FCXI_ID').AsInteger   := objGravarCx.CxId;
      Query.ParamByName('FCXI_CAIXA').AsInteger   := objGravarCx.CxCaixa;
      Query.ParamByName('FCXI_FINALIZADO').AsString   := 'S';
      Query.ParamByName('FCXI_VALOR').AsCurrency  := objGravarCx.CxValor;
      Query.ParamByName('FCXI_DT_MOVIMENTO').AsDate   := objGravarCx.CxDtCaixa;
      Query.ExecSQL;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure DeletarInicioDiaCx(pCaixa: Integer; pDataMovimento: TDate);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_FECHAMENTO_CAIXA_INICIAR        ');
    Query.SQL.Add(' where (FCXI_EMPRESA = :FCXI_EMPRESA) and       ');
    Query.SQL.Add('       (FCXI_CAIXA = :FCXI_CAIXA) and           ');
    Query.SQL.Add('       (FCXI_DT_MOVIMENTO = :FCXI_DT_MOVIMENTO) ');
    // Prencher Parametros
    Query.ParamByName('FCXI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCXI_CAIXA').AsInteger     := pCaixa;
    Query.ParamByName('FCXI_DT_MOVIMENTO').AsDate := pDataMovimento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//OS
procedure AbrirQueryListaOS(pFechamento: Integer);
begin
  DMFechamentoCaixa.fdqryLISTA_OS.Close;
  DMFechamentoCaixa.fdqryLISTA_OS.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_OS.ParamByName('os_fechamento').AsInteger := pFechamento;
  DMFechamentoCaixa.fdqryLISTA_OS.Open;
end;

procedure IncluirOSFechamento(pFechamento, pCaixa: integer; pTipo: string = ''; pDtFat: TDate = 0);
var
  Query: TFDQuery;
  vDtPadrao: TDate;
begin
  Query := TFDQuery.Create(nil);
  vDtPadrao := 0;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORDEM_SERVICO set                                                   ');
    Query.SQL.Add('      OS_FECHAMENTO = :OS_FECHAMENTO_CAIXA                                     ');
    Query.SQL.Add('  where (OS_EMPRESA = :OS_EMPRESA) and                                         ');

    if (pTipo = 'S') then
      Query.SQL.Add('        ((OS_STATUS = ''F'') or (OS_STATUS = ''E'')) and                     ')
    else
      Query.SQL.Add('        (OS_STATUS = ''F'') and                                              ');

   //uery.SQL.Add('        (NOT(OS_FECHAMENTO is NULL)  and ');

    if (DateToStr(pDtFat) <> '30/12/1899') then
    begin
      Query.SQL.Add('        (OS_DT_FATURAMENTO = :OS_FAT) ');
      Query.ParamByName('OS_FAT').AsDate := pDtFat;
    end
    else
      Query.SQL.Add('        (OS_FECHAMENTO is NULL)                                              ');

    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlOScx.txt');

    Query.ParamByName('OS_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('OS_FECHAMENTO_CAIXA').AsInteger := pFechamento;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarOSFechamento(pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;
    if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_ORDEM_SERVICO set                    ');
      Query.SQL.Add('      OS_FECHAMENTO = NULL                      ');
      Query.SQL.Add('  where (OS_EMPRESA = :OS_EMPRESA) and          ');
      Query.SQL.Add('        (OS_FECHAMENTO = :OS_FECHAMENTO)        ');
      Query.ParamByName('OS_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('OS_FECHAMENTO').AsInteger := pFechamento;
      Query.ExecSQL;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValoresFechamentoOS(pFechamento: Integer);
var
  Query: TFDQuery;
  vValorTroco, vValorDinheiro: Currency;
begin
  vValorTroco := 0;
  vValorDinheiro := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCaixa.fdtrnsFechamentoCaixa;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                ');
    Query.SQL.Add('     tb_forma_pagto.fpg_especie_moeda as orcp_especie_moeda,                                                                 ');
    Query.SQL.Add('     sum(tb_ordem_servico.os_valor_total) as valor                                            ');
    Query.SQL.Add(' from tb_ordem_servico                                                                                 ');
    Query.SQL.Add('   left outer join tb_forma_pagto on (tb_forma_pagto.fpg_empresa = tb_ordem_servico.os_empresa) and    ');
    Query.SQL.Add('                                     (tb_forma_pagto.fpg_id = tb_ordem_servico.os_forma_pagto)         ');
    Query.SQL.Add(' where                                                                                                 ');
    Query.SQL.Add('    (                                                                                                  ');
    Query.SQL.Add('       (tb_ordem_servico.os_empresa = :os_empresa)                                                     ');
    Query.SQL.Add('    and                                                                                                ');
    Query.SQL.Add('       (tb_ordem_servico.os_fechamento = :os_fechamento)                                               ');
    Query.SQL.Add('    and                                                                                                ');
    Query.SQL.Add('       ((tb_ordem_servico.os_status = ''F'') or (tb_ordem_servico.os_status = ''E''))                  ');
    Query.SQL.Add('    )                                                                                                  ');
    Query.SQL.Add(' group by tb_forma_pagto.fpg_especie_moeda                                                             ');
    Query.ParamByName('os_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('os_fechamento').AsInteger := pFechamento;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        // Se for dinheiro armazena o valor para desncontar o troco
        if (Query.FieldByName('orcp_especie_moeda').AsString = 'DN') then
          vValorDinheiro := Query.FieldByName('Valor').AsCurrency
        else
        begin
          UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                      Query.FieldByName('orcp_especie_moeda').AsString,
                                                      Query.FieldByName('Valor').AsCurrency,
                                                      0,
                                                      0,
                                                      0,
                                                      0,
                                                      0);
        end;
        Query.Next;
      end;

      // Se houve valor em dinheiro ou trovo lança a Especie de Moeda em Dinhiro
      if (vValorDinheiro > 0) or (vValorTroco > 0)then
      begin
        if (TGlobal.GetInstance.EmpTipoEmpresa = 'H') then
        begin
          UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                      'DN',
                                                      (vValorDinheiro),
                                                      0,
                                                      0,
                                                      0,
                                                      0,
                                                      0);
        end
        else
        begin
          UClassFechamentoCaixa.IncluirItemFechamento(pFechamento,
                                                      'DN',
                                                      (vValorDinheiro - vValorTroco),
                                                      0,
                                                      0,
                                                      0,
                                                      0,
                                                      0);
        end;
      end;
    end;

    // Calcular Total
    UClassFechamentoCaixa.CalcularFechamentoCaixa;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaGeladeira;
begin
  DMFechamentoCaixa.fdqryLISTA_MOV_GELADEIRA.Close;
  DMFechamentoCaixa.fdqryLISTA_MOV_GELADEIRA.ParamByName('vit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCaixa.fdqryLISTA_MOV_GELADEIRA.Open();
end;

end.
