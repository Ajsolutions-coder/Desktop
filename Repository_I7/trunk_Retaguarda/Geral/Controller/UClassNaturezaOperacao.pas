unit UClassNaturezaOperacao;

interface

uses UClassGlobal, UDMNaturezaOperacao, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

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
    FNopMovEstGerencial         : string;
    FNopStatus                  : string;
    FNopMensagem                : string;
    FNopCalculaICMS             : string;
    FNopCfopGrupo               : Integer;
    FNopAliqCreditoIcms         : Currency;
    FNopCalculoDollarNet        : string;
    FNopPlanoContas             : Integer;
    FNopModelo                  : string;
    FNopSerie                   : Integer;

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
    property NopMovEstGerencial       : string  read FNopMovEstGerencial        write FNopMovEstGerencial      ;
    property NopStatus                : string  read FNopStatus                 write FNopStatus                ;
    property NopMensagem              : string  read FNopMensagem               write FNopMensagem              ;
    property NopCfopGrupo             : Integer read FNopCfopGrupo              write FNopCfopGrupo             ;
    property NopAliqCreditoIcms       : Currency read FNopAliqCreditoIcms       write FNopAliqCreditoIcms       ;
    property NopCalculoDollarNet      : string  read FNopCalculoDollarNet       write FNopCalculoDollarNet      ;
    property NopPlanoContas           : Integer read FNopPlanoContas            write  FNopPlanoContas  ;
    property NopModelo                : string  read FNopModelo                 write FNopModelo      ;
    property NopSerie                 : Integer read FNopSerie                  write  FNopSerie;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarDadosNatOp(pNatOp: Integer): TNaturezaOperacao;
  function RetornarQueryPesquisa(pEmitirReceber: string): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarNatOpPadrao(): TNaturezaOperacao;
  procedure AlterarNatOpPadrao(pNatOp: Integer; pPadrao: string);
//  procedure LancarMovimentoPlanoContasFinanceiro(pAcao, pTipo, pOrigem: string; pNatOp, pIdOrigem: Integer; pData: TDate; pValor: Currency; pTransacao: TFDTransaction);

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.Close;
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
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Add(' where (tb_natureza_operacao.nop_empresa > 0)');
  if (pValor <> EmptyStr) then
    DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.SQL.Add(' order by tb_natureza_operacao.nop_id desc');
  DMNaturezaOperacao.fdqryLISTA_NAT_OP.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMNaturezaOperacao.fdqryTB_NAT_OP.Close;
  DMNaturezaOperacao.fdqryTB_NAT_OP.ParamByName('nop_id').AsInteger := pAbertura.pInteger01;
  DMNaturezaOperacao.fdqryTB_NAT_OP.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vNatOpID, vNatOpNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMNaturezaOperacao.fdqryTB_NAT_OPNOP_ID.AsInteger;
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
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_NATUREZA_OPERACAO', vId, False);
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
    DMNaturezaOperacao.fdqryTB_NAT_OPNOP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NATUREZA_OPERACAO', false);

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
    QryAnterior.ParamByName('nop_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarDadosNatOp(pNatOp: Integer): TNaturezaOperacao;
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
    Query.SQL.Add('      tb_natureza_operacao.nop_mov_est_gerencial,         ');
    Query.SQL.Add('      tb_natureza_operacao.nop_calcula_icms,              ');
    Query.SQL.Add('      tb_natureza_operacao.nop_mensagem,                  ');
    Query.SQL.Add('      tb_natureza_operacao.nop_status,                    ');
    Query.SQL.Add('      tb_natureza_operacao.nop_pedir_liberacao,           ');
    Query.SQL.Add('      tb_natureza_operacao.nop_cfop_grupo,                ');
    Query.SQL.Add('      tb_natureza_operacao.nop_modelo,                    ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_serie, 0) as nop_serie, ');
    Query.SQL.Add('      tb_natureza_operacao.nop_calculo_dollar_net,        ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_aliq_credito_icms, 0) as nop_aliq_credito_icms, ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_plano_contas, 0) as nop_plano_contas ');
    Query.SQL.Add('  from tb_natureza_operacao                               ');
    Query.SQL.Add('  where ');
    Query.SQL.Add('  (tb_natureza_operacao.nop_id = :nop_id) ');
    Query.ParamByName('nop_id').AsInteger := pNatOp;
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
      vNatOp.NopMovEstGerencial       :=   Query.FieldByName('nop_mov_est_gerencial').AsString;
      vNatOp.NopCalculaICMS           :=   Query.FieldByName('nop_calcula_icms').AsString;
      vNatOp.NopStatus                :=   Query.FieldByName('nop_status').AsString;
      vNatOp.NopMensagem              :=   Query.FieldByName('nop_mensagem').AsString;
      vNatOp.NopCfopGrupo             :=   Query.FieldByName('nop_cfop_grupo').AsInteger;
      vNatOp.NopAliqCreditoIcms       :=   Query.FieldByName('nop_aliq_credito_icms').AsCurrency;
      vNatOp.NopCalculoDollarNet      :=   Query.FieldByName('nop_calculo_dollar_net').AsString;
      vNatOp.NopPlanoContas           :=   Query.FieldByName('nop_plano_contas').AsInteger;
      vNatOp.NopModelo                :=   Query.FieldByName('nop_modelo').AsString;
      vNatOp.NopSerie                 :=   Query.FieldByName('nop_serie').AsInteger;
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
  DMNaturezaOperacao.fdqryPESQUISA_NAT_OP.Close;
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

function RetornarNatOpPadrao(): TNaturezaOperacao;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNaturezaOperacao.fdtrnsNaturezaOperacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('      coalesce(tb_natureza_operacao.nop_id, 0) as nop_id  ');
    Query.SQL.Add('  from tb_natureza_operacao                               ');
    Query.SQL.Add('  where                                                   ');
    Query.SQL.Add('    (tb_natureza_operacao.nop_padrao = ''S'') ');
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
    Query.SQL.Add(' where (nop_id = :nop_id)                ');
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

end.
