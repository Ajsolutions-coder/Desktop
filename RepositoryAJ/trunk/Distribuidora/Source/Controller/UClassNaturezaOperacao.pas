unit UClassNaturezaOperacao;

interface

uses UClassGlobal, UDMNaturezaOperacao, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassMsgFiscal, UClassProduto, System.Classes, vcl.Controls, UntPesquisar;

Type
  TNaturezaOperacao = Class
  Protected
    FNopId                      : Integer;
    FNopDescricao               : string;
    FNopDescricaoNF             : string;
    FNopTipo                    : string;
    FNopEmitirReceber           : string;
    FNopCfop                    : string;
    FNopCst                     : string;
    FNopDestinatarioRemetente   : string;
    FNopGeraFinanceiro          : string;
    FNopPedirLiberacao          : string;
    FNopMovimentaEstoque        : string;
    FNopStatus                  : string;
    FNopMensagem                : string;
    FNopCalculaICMS             : string;
    FNopCfopGrupo               : Integer;
    FNopAliqCreditoIcms         : Currency;
    FNopCalculoDollarNet        : string;
    FNopContaCreditoAVista      : Integer;
    FNopContaCreditoAPrazo      : Integer;
    FNopContaCreditoCartao      : Integer;
    FNopContaDebitoAVista       : Integer;
    FNopContaDebitoAPrazo       : Integer;
    FNopContaDebitoCartao       : Integer;
    FNopRegraTributaria         : Integer;

  Published
    property NopId                    : Integer read FNopId                     write FNopId                    ;
    property NopDescricao             : string  read FNopDescricao              write FNopDescricao             ;
    property NopDescricaoNF           : string  read FNopDescricaoNF            write FNopDescricaoNF           ;
    property NopTipo                  : string  read FNopTipo                   write FNopTipo                  ;
    property NopEmitirReceber         : string  read FNopEmitirReceber          write FNopEmitirReceber         ;
    property NopCfop                  : string  read FNopCfop                   write FNopCfop                  ;
    property NopCst                   : string  read FNopCst                    write FNopCst                   ;
    property NopDestinatarioRemetente : string  read FNopDestinatarioRemetente  write FNopDestinatarioRemetente ;
    property NopGeraFinanceiro        : string  read FNopGeraFinanceiro         write FNopGeraFinanceiro        ;
    property NopPedirLiberacao        : string  read FNopPedirLiberacao         write FNopPedirLiberacao        ;
    property NopCalculaICMS           : string  read FNopCalculaICMS            write FNopCalculaICMS           ;
    property NopMovimentaEstoque      : string  read FNopMovimentaEstoque       write FNopMovimentaEstoque      ;
    property NopStatus                : string  read FNopStatus                 write FNopStatus                ;
    property NopMensagem              : string  read FNopMensagem               write FNopMensagem              ;
    property NopCfopGrupo             : Integer read FNopCfopGrupo              write FNopCfopGrupo             ;
    property NopAliqCreditoIcms       : Currency read FNopAliqCreditoIcms       write FNopAliqCreditoIcms       ;
    property NopCalculoDollarNet      : string  read FNopCalculoDollarNet       write FNopCalculoDollarNet      ;

    property NopContaCreditoAVista: Integer read  FNopContaCreditoAVista    write  FNopContaCreditoAVista  ;
    property NopContaCreditoAPrazo: Integer read  FNopContaCreditoAPrazo    write  FNopContaCreditoAPrazo  ;
    property NopContaCreditoCartao: Integer read  FNopContaCreditoCartao    write  FNopContaCreditoCartao  ;
    property NopContaDebitoAVista: Integer  read  FNopContaDebitoAVista     write  FNopContaDebitoAVista   ;
    property NopContaDebitoAPrazo: Integer  read  FNopContaDebitoAPrazo     write  FNopContaDebitoAPrazo   ;
    property NopContaDebitoCartao: Integer  read  FNopContaDebitoCartao     write  FNopContaDebitoCartao   ;

    property NopRegraTributaria         : Integer read FNopRegraTributaria    write FNopRegraTributaria;

    class function AbrirTelaPesquisa(Owner: TComponent): Integer;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarDadosNatOp(pNatOp: Integer; pCFOP: string = ''): TNaturezaOperacao;
  function RetornarQueryPesquisa(pEmitirReceber: string): TFDQuery;

  function RetornarNatOpPadrao(pTipo: string): TNaturezaOperacao;
  procedure AlterarNatOpPadrao(pNatOp: Integer; pPadrao: string);

  procedure AbrirQueryPesquisa(pAcao, pEmitirReceber: string; pSaidaEntrada: String = '');
  procedure FecharQueryPesquisa();

  function AbrirManutencaoNatOp(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UManNaturezaOperacao;

procedure AbrirQueryLista;
begin
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.Close;
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.ParamByName('nop_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.Open();
end;

procedure FecharQueryLista;
begin
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.Close;
  if (DMNaturezaOperacao.fdtrnsNaturezaOperacao.Active) then
    DMNaturezaOperacao.fdtrnsNaturezaOperacao.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNaturezaOperacao.fdqryLISTA_NAT_OP);
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Clear;
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Add(SqlPadrao);
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Add(' where (tb_natureza_operacao.nop_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Add(' order by tb_natureza_operacao.nop_id desc');
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMNaturezaOperacao.fdqryTB_NAT_OP.Close;
  DMNaturezaOperacao.fdqryTB_NAT_OP.ParamByName('nop_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNaturezaOperacao.fdqryTB_NAT_OP.ParamByName('nop_id').AsInteger := pAbertura.pInteger01;
  DMNaturezaOperacao.fdqryTB_NAT_OP.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vNatOpID, vNatOpNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNatOpID := DMNaturezaOperacao.fdqryTB_NAT_OPNOP_ID.AsString;
    vNatOpNome := DMNaturezaOperacao.fdqryTB_NAT_OPNOP_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNaturezaOperacao.fdqryTB_NAT_OP.State in [dsEdit, dsInsert]) then
        DMNaturezaOperacao.fdqryTB_NAT_OP.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OP.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMNaturezaOperacao.fdqryTB_NAT_OP;
      UClassAuditoria.AuditarQuery('TB_NATUREZA_OPERACAO', 'NATUREZA DA OPERAÇÃO', vNatOpID, vNatOpNome, Acao, getNow, QryAnterior, QryNovo, DMNaturezaOperacao.fdtrnsNaturezaOperacao, TGlobal.GetInstance.UsuId);
    end;
    if (DMNaturezaOperacao.fdtrnsNaturezaOperacao.Active) then
      DMNaturezaOperacao.fdtrnsNaturezaOperacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNaturezaOperacao.fdqryTB_NAT_OP.State in [dsEdit]) then
      DMNaturezaOperacao.fdqryTB_NAT_OP.Cancel;
    if (DMNaturezaOperacao.fdtrnsNaturezaOperacao.Active) then
      DMNaturezaOperacao.fdtrnsNaturezaOperacao.Rollback;
  end;
  DMNaturezaOperacao.fdqryTB_NAT_OP.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNaturezaOperacao.fdtrnsNaturezaOperacao.StartTransaction;
  DMNaturezaOperacao.fdqryTB_NAT_OP.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNaturezaOperacao.fdqryTB_NAT_OP.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNaturezaOperacao.fdqryTB_NAT_OPNOP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNaturezaOperacao.fdqryTB_NAT_OPNOP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NATUREZA_OPERACAO');

    // 4 - Preecher os campos chave
    DMNaturezaOperacao.fdqryTB_NAT_OPNOP_STATUS.AsString := 'A';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNaturezaOperacao.fdqryTB_NAT_OP.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNaturezaOperacao.fdtrnsNaturezaOperacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNaturezaOperacao.fdqryTB_NAT_OP.SQL.Text;
    QryAnterior.ParamByName('nop_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('nop_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarDadosNatOp(pNatOp: Integer; pCFOP: string = ''): TNaturezaOperacao;
var
  Query: TFDQuery;
  vNatOp: TNaturezaOperacao;
begin
  vNatOp := TNaturezaOperacao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNaturezaOperacao.fdtrnsNaturezaOperacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add('      tb_natureza_operacao.nop_empresa,                   ');
    Query.SQL.Add('      tb_natureza_operacao.nop_id,                        ');
    Query.SQL.Add('      tb_natureza_operacao.nop_descricao,                 ');
    Query.SQL.Add('      tb_natureza_operacao.nop_descricao_nf,              ');
    Query.SQL.Add('      tb_natureza_operacao.nop_tipo,                      ');
    Query.SQL.Add('      tb_natureza_operacao.nop_emitir_receber,            ');
    Query.SQL.Add('      tb_natureza_operacao.nop_cfop,                      ');
    Query.SQL.Add('      tb_natureza_operacao.nop_cst,                       ');
    Query.SQL.Add('      tb_natureza_operacao.nop_destinatario_remetente,    ');
    Query.SQL.Add('      tb_natureza_operacao.nop_gera_financeiro,           ');
    Query.SQL.Add('      tb_natureza_operacao.nop_movimenta_estoque,         ');
    Query.SQL.Add('      tb_natureza_operacao.nop_calcula_icms,              ');
    Query.SQL.Add('      tb_natureza_operacao.nop_mensagem,                  ');
    Query.SQL.Add('      tb_natureza_operacao.nop_status,                    ');
    Query.SQL.Add('      tb_natureza_operacao.nop_pedir_liberacao,           ');
    Query.SQL.Add('      tb_natureza_operacao.nop_cfop_grupo,                ');
    Query.SQL.Add('      tb_natureza_operacao.nop_calculo_dollar_net,        ');
    Query.SQL.Add('      tb_natureza_operacao.nop_regra_tributaria,          ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_aliq_credito_icms, 0) as nop_aliq_credito_icms,       ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_conta_credito_avista, 0) as nop_conta_credito_avista, ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_conta_credito_aprazo, 0) as nop_conta_credito_aprazo, ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_conta_credito_cartao, 0) as nop_conta_credito_cartao, ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_conta_debito_avista, 0) as nop_conta_debito_avista,   ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_conta_debito_aprazo, 0) as nop_conta_debito_aprazo,   ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_conta_debito_cartao, 0) as nop_conta_debito_cartao    ');
    Query.SQL.Add('  from tb_natureza_operacao                               ');
    Query.SQL.Add('  where (tb_natureza_operacao.nop_empresa = :nop_empresa) ');

    if (pCFOP = EmptyStr) then
    begin
      Query.SQL.Add('  and (tb_natureza_operacao.nop_id = :nop_id) ');
      Query.ParamByName('nop_id').AsInteger := pNatOp;
    end
    else
    begin
      Query.SQL.Add('  and (tb_natureza_operacao.nop_cfop = :nop_cfop) ');
      Query.ParamByName('nop_cfop').AsString := pCFOP;
    end;

    Query.ParamByName('nop_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vNatOp.NopId                    :=   Query.FieldByName('nop_id').AsInteger;
      vNatOp.NopDescricao             :=   Query.FieldByName('nop_descricao').AsString;
      vNatOp.NopDescricaoNF           :=   Query.FieldByName('nop_descricao_nf').AsString;
      vNatOp.NopTipo                  :=   Query.FieldByName('nop_tipo').AsString;
      vNatOp.NopEmitirReceber         :=   Query.FieldByName('nop_emitir_receber').AsString;
      vNatOp.NopCfop                  :=   Query.FieldByName('nop_cfop').AsString;
      vNatOp.NopCst                   :=   Query.FieldByName('nop_cst').AsString;
      vNatOp.NopDestinatarioRemetente :=   Query.FieldByName('nop_destinatario_remetente').AsString;
      vNatOp.NopGeraFinanceiro        :=   Query.FieldByName('nop_gera_financeiro').AsString;
      vNatOp.NopPedirLiberacao        :=   Query.FieldByName('nop_pedir_liberacao').AsString;
      vNatOp.NopMovimentaEstoque      :=   Query.FieldByName('nop_movimenta_estoque').AsString;
      vNatOp.NopCalculaICMS           :=   Query.FieldByName('nop_calcula_icms').AsString;
      vNatOp.NopStatus                :=   Query.FieldByName('nop_status').AsString;
      vNatOp.NopMensagem              :=   Query.FieldByName('nop_mensagem').AsString;
      vNatOp.NopCfopGrupo             :=   Query.FieldByName('nop_cfop_grupo').AsInteger;
      vNatOp.NopAliqCreditoIcms       :=   Query.FieldByName('nop_aliq_credito_icms').AsCurrency;
      vNatOp.NopCalculoDollarNet      :=   Query.FieldByName('nop_calculo_dollar_net').AsString;

      vNatOp.NopContaCreditoAVista    :=   Query.FieldByName('nop_conta_credito_avista').AsInteger;
      vNatOp.NopContaCreditoAPrazo    :=   Query.FieldByName('nop_conta_credito_aprazo').AsInteger;
      vNatOp.NopContaCreditoCartao    :=   Query.FieldByName('nop_conta_credito_cartao').AsInteger;
      vNatOp.NopContaDebitoAVista     :=   Query.FieldByName('nop_conta_debito_avista').AsInteger;
      vNatOp.NopContaDebitoAPrazo     :=   Query.FieldByName('nop_conta_debito_aprazo').AsInteger;
      vNatOp.NopContaDebitoCartao     :=   Query.FieldByName('nop_conta_debito_cartao').AsInteger;

      vNatOp.NopRegraTributaria       :=   Query.FieldByName('nop_regra_tributaria').AsInteger;
    end
    else
      vNatOp.NopId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vNatOp;
end;

function RetornarQueryPesquisa(pEmitirReceber: string): TFDQuery;
begin
//  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Close;
  if (pEmitirReceber = 'N') then
    pEmitirReceber := 'E';

  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.ParamByName('nop_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.ParamByName('nop_emitir_receber').AsString := pEmitirReceber;
  Result := DMNaturezaOperacao.fdqryPESQUISA_NAT_OP;
end;

procedure FecharQueryPesquisa();
begin
  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Filtered := False;
  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Close;
  if (DMNaturezaOperacao.fdtrnsNaturezaOperacao.Active) then
    DMNaturezaOperacao.fdtrnsNaturezaOperacao.Commit;
end;

function RetornarNatOpPadrao(pTipo: string): TNaturezaOperacao;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNaturezaOperacao.fdtrnsNaturezaOperacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1                                                ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_id, 0) as nop_id      ');
    Query.SQL.Add('  from tb_natureza_operacao                                   ');
    Query.SQL.Add('  where (tb_natureza_operacao.nop_empresa = :nop_empresa)     ');
    Query.SQL.Add('  and (tb_natureza_operacao.nop_emitir_receber = :nop_tipo)   ');
    Query.SQL.Add('  and (tb_natureza_operacao.nop_padrao = ''S'')               ');

    Query.ParamByName('nop_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nop_tipo').AsString := pTipo;
    Query.Open;
    Result :=  UClassNaturezaOperacao.RetornarDadosNatOp(Query.FieldByName('nop_id').AsInteger);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarNatOpPadrao(pNatOp: Integer; pPadrao: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNaturezaOperacao.fdtrnsNaturezaOperacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_natureza_operacao             ');
    Query.SQL.Add(' set nop_padrao = :nop_padrao            ');
    Query.SQL.Add(' where (nop_empresa = :nop_empresa) and  ');
    Query.SQL.Add('       (nop_id = :nop_id)                ');
    Query.ParamByName('nop_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nop_id').AsInteger      := pNatOp;
    Query.ParamByName('nop_padrao').AsString   := pPadrao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//procedure LancarMovimentoPlanoContasFinanceiro(pAcao, pTipo, pOrigem: string; pNatOp, pIdOrigem: Integer; pData: TDate; pValor: Currency; pTransacao: TFDTransaction);
//var
//  ObjMovConta: TMovimentoConta;
//  ObjNatOp: TNaturezaOperacao;
//  vContaCredito, vContaDebito, vIdMov: Integer;
//begin
//  ObjNatOp    := UClassNaturezaOperacao.RetornarDadosNatOp(pNatOp);
//  try
//    // Se não gera financeiro não Lança Movimentação Plano Contas
//    if (ObjNatOp.NopGeraFinanceiro <> 'S') then
//      Exit;
//
//    if (pTipo = 'V') then
//    begin
//      vContaCredito := ObjNatOp.NopContaCreditoAVista;
//      vContaDebito := ObjNatOp.NopContaDebitoAVista;
//    end
//    else
//    if (pTipo = 'P') then
//    begin
//      vContaCredito := ObjNatOp.NopContaCreditoAPrazo;
//      vContaDebito := ObjNatOp.NopContaDebitoAPrazo;
//    end
//    else
//    if (pTipo = 'C') then
//    begin
//      vContaCredito := ObjNatOp.NopContaCreditoCartao;
//      vContaDebito := ObjNatOp.NopContaDebitoCartao;
//    end;
//    if not(vContaCredito > 0) or not(vContaDebito > 0) then
//      Exit;
//  finally
//    FreeAndNil(ObjNatOp);
//  end;
//  ObjMovConta := TMovimentoConta.Create;
//  try
//    // Alimentar Objeto para passar por parametro
//    ObjMovConta.MovContaDebito   := vContaDebito;
//    ObjMovConta.MovContaCredito  := vContaCredito;
//    ObjMovConta.MovStatus        := 'P';
//    ObjMovConta.MovDtEmissao     := pData;
//    ObjMovConta.MovDtCompensado  := pData;
//    ObjMovConta.MovDtAgendado    := pData;
//    ObjMovConta.MovDtLancamento  := getNow;
//    ObjMovConta.MovValor         := pValor;
//    ObjMovConta.MovCompensado    := 'S';
//    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
//    ObjMovConta.MovHistorico     := 'MOVIMENTO REF ' + pOrigem + ': ' + IntToStr(pIdOrigem);
//    ObjMovConta.MovObservacao    := EmptyStr;
//    ObjMovConta.MovOrigem        := pOrigem;
//    ObjMovConta.MovIdOrigem      := pIdOrigem;
//
//    // Lançar movimentação conta bancária
//    if (pAcao = 'I') then
//      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, pTransacao)
//    else
//    if (pAcao = 'A') then
//    begin
//      vIdMov := UClassMovimentoConta.RetornarIdMovimentoConta(pOrigem, pIdOrigem, pTransacao);
//      if (vIdMov > 0) then
//        UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, pTransacao)
//      else
//        UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, pTransacao);
//    end;
//
//  finally
//    FreeAndnil(ObjMovConta);
//  end;
//end;

procedure AbrirQueryPesquisa(pAcao, pEmitirReceber: string; pSaidaEntrada: String = '');
var
  vFiltro: string;
begin
  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Close;
  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Open;
  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Filtered := False;
  vFiltro := EmptyStr;

  if (pAcao = 'A') or (pAcao = 'I') then
  begin
    vFiltro := 'nop_status = ''A''';

    if (pEmitirReceber <> EmptyStr) then
      vFiltro := vFiltro + ' and nop_emitir_receber = ' + QuotedStr(pEmitirReceber);

    if (pSaidaEntrada <> EmptyStr) then
    begin
      vFiltro := vFiltro + ' and nop_tipo = ' + QuotedStr(pSaidaEntrada);
    end;


    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ((nop_empresa is null) or (nop_empresa = 0 ) or (nop_empresa = ' + IntToStr(tGlobal.GetInstance.EmpId)  + '))'
    else
      vFiltro := ' ((nop_empresa is null) or (nop_empresa = 0 ) or (nop_empresa = ' + IntToStr(tGlobal.GetInstance.EmpId)  + '))' ;
  end;
  if (vFiltro <> EmptyStr) then
  begin
    DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Filter := vFiltro;
    DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Filtered := True;
  end;
end;

function AbrirManutencaoNatOp(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Natureza_Operacao');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(AOwner, pAcao, pAbertura);
    if (FrmManNaturezaOperacao.ShowModal = mrOk) then
      result := FrmManNaturezaOperacao.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManNaturezaOperacao);
  end;
end;


{ TNaturezaOperacao }

class function TNaturezaOperacao.AbrirTelaPesquisa(Owner: TComponent): Integer;
begin
  Result := 0;
  FrmPesquisar := TFrmPesquisar.Create(Owner, DMNaturezaOperacao.fdqryPESQUISA_NAT_OP, 1200, 400);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
  try
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      Result := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
    end;
  finally
    FreeAndNil(FrmPesquisar);
  end;
end;

end.
