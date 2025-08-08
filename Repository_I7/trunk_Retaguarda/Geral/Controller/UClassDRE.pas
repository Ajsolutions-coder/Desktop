unit UClassDRE;

interface

uses UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB, UClassAuditoria, Forms;

type
  TDREConta = Class
  Protected
    FDrecDRE            : Integer;
    FDrecConta          : Integer;
    FDrecSaldoPeriodo   : Currency;
    FDrecSaldoTotal     : Currency;
    FDrecDtSaldo        : TDate;

  Published
    property DrecDRE           : Integer   read FDrecDRE          write FDrecDRE;
    property DrecConta         : integer   read FDrecConta        write FDrecConta;
    property DrecSaldoPeriodo  : Currency  read FDrecSaldoPeriodo write FDrecSaldoPeriodo;
    property DrecSaldoTotal    : Currency  read FDrecSaldoTotal   write FDrecSaldoTotal;
    property DrecDtSaldo       : TDate     read FDrecDtSaldo   write FDrecDtSaldo;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure CalcularContasDRE(pDtInicial, pDtFinal: TDate);

  procedure FiltrarContasDRE(pReceita, pDespesas, pAtivo, pPassivo, pZerados: boolean; pTexto: String);
  procedure AbrirQueryListaContas(pAbertura: TParametro);
  procedure IncluirContaDRE(pDreConta: TDREConta; pTransacao: TFDTransaction);
  procedure ExcluirContasDRE(pDRE: integer; pTransacao: TFDTransaction);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMDRE, UDMPlanoContas, UManDRE, UClassPlanoContas;


procedure AbrirQueryLista;
begin
  DMDRE.fdqryLISTA_DRE.Close;
  DMDRE.fdqryLISTA_DRE.ParamByName('dre_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDRE.fdqryLISTA_DRE.Open();
end;

procedure FecharQueryLista;
begin
  DMDRE.fdqryLISTA_DRE.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
//var
//  SqlPadrao: String;
begin
//  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Close;
//  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA);
//  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Clear;
//  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(SqlPadrao);
//  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' where ( tb_movimento_conta.mov_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
//
//  if (pValor <> EmptyStr) then
//    DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
//
//  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' order by tb_movimento_conta.mov_id desc');
//  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;
//
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMDRE.fdtrnsDRE.StartTransaction;
  DMDRE.fdqryTB_DRE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMDRE.fdqryTB_DRE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMDRE.fdqryTB_DREDRE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMDRE.fdqryTB_DREDRE_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_DRE');
    pAbertura.pInteger01 := DMDRE.fdqryTB_DREDRE_ID.AsInteger;
    DMDRE.fdqryTB_DREDRE_DT_EMISSAO.AsDateTime := getDate;
    DMDRE.fdqryTB_DREDRE_STATUS.AsString := 'A';
    DMDRE.fdqryTB_DREDRE_DT_LANCAMENTO.AsDateTime := getNow;
    DMDRE.fdqryTB_DREDRE_VALOR_RECEITA.AsCurrency := 0;
    DMDRE.fdqryTB_DREDRE_VALOR_DESPESA.AsCurrency := 0;
    DMDRE.fdqryTB_DREDRE_RESULTADO.AsCurrency := 0;
    DMDRE.fdqryTB_DREDRE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMDRE.fdqryTB_DRE.Post;
    DMDRE.fdqryTB_DRE.Edit;
    UClassDRE.AbrirQuery(pAbertura);
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDRE.fdtrnsDRE;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDRE.fdqryTB_DRE.SQL.Text;
    QryAnterior.ParamByName('dre_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('dre_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMDRE.fdqryTB_DRE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassDRE.AbrirQueryListaContas(pAbertura);
  DMDRE.fdqryTB_DRE.Close;
  DMDRE.fdqryTB_DRE.ParamByName('dre_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDRE.fdqryTB_DRE.ParamByName('dre_id').AsInteger := pAbertura.pInteger01;
  DMDRE.fdqryTB_DRE.Open;
end;
//
procedure FinalizarCadastro(Botao, Acao: string);
var
  vAuditoriaID, vAuditoriaDesricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAuditoriaID := DMDRE.fdqryTB_DREDRE_ID.AsString;
    vAuditoriaDesricao := DMDRE.fdqryTB_DREDRE_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMDRE.fdqryTB_DRE.State in [dsEdit, dsInsert]) then
        DMDRE.fdqryTB_DRE.Post;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir
      DMDRE.fdqryTB_DRE.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      // Coloca Query em Edição e muda Status para CANCELADO
      DMDRE.fdqryTB_DRE.Edit;
      DMDRE.fdqryTB_DREDRE_STATUS.AsString := 'C';
      if (DMDRE.fdqryTB_DRE.State in [dsEdit, dsInsert]) then
        DMDRE.fdqryTB_DRE.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDRE.fdqryTB_DRE;
      UClassAuditoria.AuditarQuery('TB_DRE', 'DRE', vAuditoriaID, vAuditoriaDesricao, Acao, getNow, QryAnterior, QryNovo, DMDRE.fdtrnsDRE, TGlobal.GetInstance.UsuId);
    end;
    if (DMDRE.fdtrnsDRE.Active) then
      DMDRE.fdtrnsDRE.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDRE.fdqryTB_DRE.State in [dsEdit]) then
      DMDRE.fdqryTB_DRE.Cancel;
    if (DMDRE.fdtrnsDRE.Active) then
      DMDRE.fdtrnsDRE.Rollback;
  end;
  DMDRE.fdqryTB_DRE.Close;
end;

procedure CalcularContasDRE(pDtInicial, pDtFinal: TDate);
var
  vContaDRE: TDREConta;
begin
  Application.ProcessMessages;
  UClassDRE.ExcluirContasDRE(DMDRE.fdqryTB_DREDRE_ID.AsInteger, DMDRE.fdtrnsDRE);
  UClassPlanoContas.AbrirQuerySaldoPlanoContas(pDtInicial, pDtFinal);
  try
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.First;
    while not(DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Eof) do
    begin
      vContaDRE := TDREConta.Create;
      try
        vContaDRE.DrecDRE          := DMDRE.fdqryTB_DREDRE_ID.AsInteger;
        vContaDRE.DrecConta        := DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_ID.AsInteger;
        vContaDRE.DrecDtSaldo      := pDtFinal;
        if (DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_TIPO.AsString = 'A') or (DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_TIPO.AsString = 'D') then
          vContaDRE.DrecSaldoPeriodo := DmPlanoContas.fdqrySALDO_PLANO_CONTASDEBITO.AsCurrency - DmPlanoContas.fdqrySALDO_PLANO_CONTASCREDITO.AsCurrency
        else
        if (DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_TIPO.AsString = 'P') or (DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_TIPO.AsString = 'R') then
          vContaDRE.DrecSaldoPeriodo := DmPlanoContas.fdqrySALDO_PLANO_CONTASCREDITO.AsCurrency - DmPlanoContas.fdqrySALDO_PLANO_CONTASDEBITO.AsCurrency;

        vContaDRE.DrecSaldoTotal   := DmPlanoContas.fdqrySALDO_PLANO_CONTASSALDO_PERIODO.AsCurrency;

        UClassDRE.IncluirContaDRE(vContaDRE, DMDRE.fdtrnsDRE);

        if (DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_PAI.AsString = '0') then
        begin
          if (DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_TIPO.AsString = 'R')  then
            DMDRE.fdqryTB_DREDRE_VALOR_RECEITA.AsCurrency := DMDRE.fdqryTB_DREDRE_VALOR_RECEITA.AsCurrency + vContaDRE.DrecSaldoPeriodo
          else
          if (DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_TIPO.AsString = 'D')  then
            DMDRE.fdqryTB_DREDRE_VALOR_DESPESA.AsCurrency := DMDRE.fdqryTB_DREDRE_VALOR_DESPESA.AsCurrency + vContaDRE.DrecSaldoPeriodo;
        end;
      finally
        FreeAndNil(vContaDRE);
      end;
      if (DmPlanoContas.fdqrySALDO_PLANO_CONTAS.RecNo > 50) and (DmPlanoContas.fdqrySALDO_PLANO_CONTAS.RecNo mod 50 = 0) then
        Application.ProcessMessages;

      DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Next;
    end;
  finally
    DMDRE.fdqryTB_DREDRE_Resultado.AsCurrency := DMDRE.fdqryTB_DREDRE_VALOR_RECEITA.AsCurrency - DMDRE.fdqryTB_DREDRE_VALOR_DESPESA.AsCurrency;
    UClassPlanoContas.FecharQuerySaldoPlanoContas;
  end;
end;

procedure FiltrarContasDRE(pReceita, pDespesas, pAtivo, pPassivo, pZerados: boolean; pTexto: String);
var
  vFiltro: string;
begin
  if not(DMDRE.fdqryLISTA_DRE_CONTAS.Active) then
    exit;

  DMDRE.fdqryLISTA_DRE_CONTAS.Filtered := False;
  vFiltro := EmptyStr;
  if not(pReceita) then
    vFiltro := ' plc_tipo_conta <> ''R''';

  if not(pDespesas) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + ' plc_tipo_conta <> ''D''';
  end;

  if not(pAtivo) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and';
    vFiltro := vFiltro + ' plc_tipo_conta <> ''A''';
  end;

  if not(pPassivo) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + ' plc_tipo_conta <> ''P''';
  end;

  if not(pZerados) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + ' drec_saldo_periodo <> 0';
  end;

  if (pTexto <> EmptyStr) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + 'plc_descricao like ' + QuotedStr('%' + pTexto + '%');
  end;

  if (vFiltro <> EmptyStr) then
  begin
    DMDRE.fdqryLISTA_DRE_CONTAS.Filter := vFiltro;
    DMDRE.fdqryLISTA_DRE_CONTAS.Filtered := True;
  end;
end;

procedure AbrirQueryListaContas(pAbertura: TParametro);
begin
  DMDRE.fdqryLISTA_DRE_CONTAS.Close;
  DMDRE.fdqryLISTA_DRE_CONTAS.ParamByName('drec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDRE.fdqryLISTA_DRE_CONTAS.ParamByName('drec_dre').AsInteger := pAbertura.pInteger01;
  DMDRE.fdqryLISTA_DRE_CONTAS.Open;
end;

procedure IncluirContaDRE(pDreConta: TDREConta; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_DRE_CONTAS (DREC_EMPRESA,        ');
    Query.SQL.Add('                            DREC_DRE,            ');
    Query.SQL.Add('                            DREC_CONTA,          ');
    Query.SQL.Add('                            DREC_SALDO_PERIODO,  ');
    Query.SQL.Add('                            DREC_SALDO_TOTAL,    ');
    Query.SQL.Add('                            DREC_DT_SALDO)       ');
    Query.SQL.Add('                   values (:DREC_EMPRESA,        ');
    Query.SQL.Add('                           :DREC_DRE,            ');
    Query.SQL.Add('                           :DREC_CONTA,          ');
    Query.SQL.Add('                           :DREC_SALDO_PERIODO,  ');
    Query.SQL.Add('                           :DREC_SALDO_TOTAL,    ');
    Query.SQL.Add('                           :DREC_DT_SALDO)       ');
    // Prencher Parametros
    Query.ParamByName('DREC_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('DREC_DRE').AsInteger           := pDreConta.DrecDRE;
    Query.ParamByName('DREC_CONTA').AsInteger         := pDreConta.DrecConta;
    Query.ParamByName('DREC_SALDO_PERIODO').AsCurrency := pDreConta.DrecSaldoPeriodo;
    Query.ParamByName('DREC_SALDO_TOTAL').AsCurrency   := pDreConta.DrecSaldoTotal;
    Query.ParamByName('DREC_DT_SALDO').AsDate         := pDreConta.DrecDtSaldo;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirContasDRE(pDRE: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_DRE_CONTAS                 ');
    Query.SQL.Add(' where (DREC_EMPRESA = :DREC_EMPRESA) and  ');
    Query.SQL.Add('       (DREC_DRE = :DREC_DRE)              ');
    Query.ParamByName('DREC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('DREC_DRE').AsInteger := pDRE;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

end;

end.
