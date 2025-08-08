unit UClassReducaoZ;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Dialogs, Vcl.Controls, System.StrUtils, Forms;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);

  procedure CalcularValorReducaoZ(Acao: string);

  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();

  procedure ExcluirReducaoZItem(pReducao: integer);

  //ECF
  procedure AbrirQueryListaECF();
  procedure FecharQueryListaECF();
  procedure FiltrarQueryReducaoZ(pCodigo, pCOO, pCRZ, pCodigoECF: string; pDataInicial, pDataFinal: TDate);

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abril como Edição grava Auditoria dos Itens

implementation

uses UDMReducaoZ, UClassAuditoria;

procedure AbrirQueryLista();
begin
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.Close;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.Open();
end;

procedure FecharQueryLista;
begin
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.Close;
  if (DMReducaoZ.fdtrnsReducaoZ.Active) then
    DMReducaoZ.fdtrnsReducaoZ.Commit;
end;

procedure AbrirQueryListaECF();
begin
  DMReducaoZ.fdqryPESQUISA_ECF.Close;
  DMReducaoZ.fdqryPESQUISA_ECF.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMReducaoZ.fdqryPESQUISA_ECF.Open();
end;

procedure FecharQueryListaECF;
begin
  DMReducaoZ.fdqryPESQUISA_ECF.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMReducaoZ.fdtrnsReducaoZ.StartTransaction;
  DMReducaoZ.fdqryTB_REDUCAO_Z.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassReducaoZ.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMReducaoZ.fdqryTB_REDUCAO_Z.Insert;

    // 3 - Buscar o ultimo sequencial
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z');

    // 4 - Preecher os campos chave
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_DATA_MOVIMENTO.AsDateTime    := getNow;
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_GRANDE_TOTAL.AsCurrency      := 0;
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_VENDA_BRUTA.AsCurrency       := 0;
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ICMS_CANCELAMENTO.AsCurrency := 0;
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ICMS_DESCONTO.AsCurrency     := 0;
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_VENDA_LIQUIDA.AsCurrency     := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMReducaoZ.fdqryTB_REDUCAO_Z.State in [dsEdit, dsInsert]) then
      DMReducaoZ.fdqryTB_REDUCAO_Z.Post;
    if (DMReducaoZ.fdtrnsReducaoZ.Active) then
      DMReducaoZ.fdtrnsReducaoZ.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMReducaoZ.fdqryTB_REDUCAO_Z.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassReducaoZ.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMReducaoZ.fdqryTB_REDUCAO_Z.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMReducaoZ.fdtrnsReducaoZ;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMReducaoZ.fdqryTB_REDUCAO_Z.SQL.Text;
    QryAnterior.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('rdz_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassReducaoZ.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vRedId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vRedId   := DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ID.AsString;
    vDesc    := 'Nº SÉRIE ECF: ' + DMReducaoZ.fdqryLISTA_REDUCAO_ZECF_NUMERO_SERIE.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais
      UClassReducaoZ.CalcularValorReducaoZ(Acao);
      // Gravar Redução Z
      if (DMReducaoZ.fdqryTB_REDUCAO_Z.State in [dsEdit, dsInsert]) then
        DMReducaoZ.fdqryTB_REDUCAO_Z.Post;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir Itens
      UClassReducaoZ.ExcluirReducaoZItem(DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ID.AsInteger);
      // Excluir Redução Z
      DMReducaoZ.fdqryTB_REDUCAO_Z.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMReducaoZ.fdqryTB_REDUCAO_Z;
      UClassAuditoria.AuditarQuery('TB_ECF_REDUCAO_Z', 'REDUÇÃO Z', vRedId, vDesc, Acao, getNow, QryAnterior, QryNovo, DMReducaoZ.fdtrnsReducaoZ, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMReducaoZ.fdtrnsReducaoZ.Active) then
      DMReducaoZ.fdtrnsReducaoZ.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMReducaoZ.fdqryTB_REDUCAO_Z.Active)) then
        Exit;
      // Excluir Itens
      UClassReducaoZ.ExcluirReducaoZItem(DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ID.AsInteger);
      // Excluir Redução Z
      DMReducaoZ.fdqryTB_REDUCAO_Z.Delete;
      if (DMReducaoZ.fdtrnsReducaoZ.Active) then
        DMReducaoZ.fdtrnsReducaoZ.Commit;
    end
    else
    begin
      if (DMReducaoZ.fdqryTB_REDUCAO_Z.State in [dsEdit]) then
        DMReducaoZ.fdqryTB_REDUCAO_Z.Cancel;
      if (DMReducaoZ.fdtrnsReducaoZ.Active) then
        DMReducaoZ.fdtrnsReducaoZ.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassReducaoZ.FecharQueryListaItens;
  // Fechar Query Manutenção
  DMReducaoZ.fdqryTB_REDUCAO_Z.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassReducaoZ.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMReducaoZ.fdqryTB_REDUCAO_Z.Close;
  DMReducaoZ.fdqryTB_REDUCAO_Z.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMReducaoZ.fdqryTB_REDUCAO_Z.ParamByName('rdz_id').AsInteger := pAbertura.pInteger01;
  DMReducaoZ.fdqryTB_REDUCAO_Z.Open;
end;

// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.ParamByName('rdzi_red').AsInteger := pAberturaItem.pInteger01;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.Open();
end;

procedure CalcularValorReducaoZ(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor do icms
    DMReducaoZ.fdqryTB_REDUCAO_Z.OnCalcFields(DMReducaoZ.fdqryLISTA_REDUCAO_Z);
    DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ICMS_TOTAL.AsCurrency    := DMReducaoZ.fdqryTB_REDUCAO_ZFC_ICMS_TOTAL.AsCurrency;
  end;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Redução Z
  DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Close;
  DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.ParamByName('rdzi_red').AsInteger := pAbertura.pInteger01;
  DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.ParamByName('rdzi_id').AsInteger := pAbertura.pInteger02;
  DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Open;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_RED.AsInteger     := pAbertura.pInteger01;
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger      := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z_ITEM');

    // 4 - Preecher os campos chave
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO.AsString := 'ALIQUOTA';
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsFloat   := 0;
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL.AsFloat      := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMReducaoZ.fdtrnsReducaoZ;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('rdzi_red').AsInteger     := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('rdzi_id').AsInteger      := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vRedID, vDescRed: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vRedID   := DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ID.AsString;
    vDescRed := 'Item: ' + DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString + ' - ' + DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsString;
    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      if (DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.State in [dsEdit, dsInsert]) then
        DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM;
      UClassAuditoria.AuditarQuery('TB_ECF_REDUCAO_Z_ITEM', 'REDUÇÃO Z ITEM', vRedID, vDescRed, Acao, getNow, QryItemAnterior, QryItemNovo, DMReducaoZ.fdtrnsReducaoZ, TGlobal.GetInstance.UsuId);
    end;
    if (DMReducaoZ.fdtrnsReducaoZ.Active) then
      DMReducaoZ.fdtrnsReducaoZ.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.State in [dsEdit, dsInsert]) then
      DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Cancel;
    if (DMReducaoZ.fdtrnsReducaoZ.Active) then
      DMReducaoZ.fdtrnsReducaoZ.Rollback;
  end;
  DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM.Close;
end;

procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
begin
  DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.ParamByName('rdzi_red').AsInteger := pAberturaItem.pInteger01;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.Refresh();
end;

procedure FecharQueryListaItens();
begin
   DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.Close;
  if (DMReducaoZ.fdtrnsReducaoZ.Active) then
    DMReducaoZ.fdtrnsReducaoZ.CommitRetaining;
end;

procedure ExcluirReducaoZItem(pReducao: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMReducaoZ.fdtrnsReducaoZ;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Delete from tb_ecf_reducao_z_item                       ');
    Query.SQL.Add(' Where                                                   ');
    Query.SQL.Add('   (tb_ecf_reducao_z_item.rdzi_empresa = :rdzi_empresa)  ');
    Query.SQL.Add('   and                                                   ');
    Query.SQL.Add('   (tb_ecf_reducao_z_item.rdzi_red = :rdzi_reducao)      ');
    Query.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rdzi_reducao').AsInteger := pReducao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQueryReducaoZ(pCodigo, pCOO, pCRZ, pCodigoECF: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMReducaoZ.fdqryLISTA_REDUCAO_Z);
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Clear;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Add(SqlPadrao);
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Add(' where (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)');

  if (pCodigo <> EmptyStr)then
    DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Add(' and (tb_ecf_reducao_z.rdz_id = ' + QuotedStr(pCodigo) + ')');

  if (pCOO <> EmptyStr)then
    DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Add(' and (tb_ecf_reducao_z.rdz_COO = ' + QuotedStr(pCOO) + ')');

  if (pCRZ <> EmptyStr)then
    DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Add(' and (tb_ecf_reducao_z.rdz_CRZ = ' + QuotedStr(pCRZ) + ') ');

  if (pCodigoECF <> EmptyStr)then
    DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Add(' and (tb_ecf_reducao_z.rdz_ecf = ' + QuotedStr(pCodigoECF) + ') ');

  if (pDataFinal >= pDataInicial) and (pDataFinal > 0) then
    DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Add(' and (tb_ecf_reducao_z.rdz_data_movimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Add(' order by tb_ecf_reducao_z.rdz_data_movimento desc, tb_ecf.ecf_descricao, tb_ecf.ecf_numero_serie');

  DMReducaoZ.fdqryLISTA_REDUCAO_Z.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMReducaoZ.fdqryLISTA_REDUCAO_Z.Open();
end;

end.
