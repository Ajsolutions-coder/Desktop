unit UClassOrcamentoConfig;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes,
     UClassAuditoria, UClassEmpresa, UDMEmpresa, UDMOrcamentoConfig, Vcl.Forms;

type
  TUnidadeFracionada = Class
  Protected
    FUnfUnidade          : String;
  Published
    property UnfUnidade  : string   read FUnfUnidade  write FUnfUnidade;
  End;

Type
  TECF = Class
  Protected
    FECFId                   : Integer;
    FECFDescricao            : string;
    FECFNumeroSerie          : string;
    FECFStatus               : string;
    FECFModelo               : Integer;

  Published
    property ECFId               : Integer  read FECFId                 write FECFId;
    property ECFDescricao        : string   read FECFDescricao          write FECFDescricao;
    property ECFNumeroSerie      : string   read FECFNumeroSerie        write FECFNumeroSerie;
    property ECFStatus           : string   read FECFStatus             write FECFStatus;
    property ECFModelo           : integer  read FECFModelo             write FECFModelo;

  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure ExcluirUnidadesFracionadaECF(pECF: integer);

  //Unidades Fracionadas
  procedure AbrirQueryPesquisaUnidadeMedida();
  procedure AbrirQueryListaUnidadeFracionada(pECF: Integer);
  procedure IncluirUnidadeFracionada(pECF: Integer; pUnidade: string);
  procedure ExcluirUnidadeFracionada(pECF: integer; pUnidade: string);
  function VerificaUnidadeFracionada(pECF: integer; pUnidade: string): string;
  procedure DeletaRegistrosAuxiliares(pECF: Integer);

  function RetornarDadosECF(pECF: integer): TECF;
  function RetornaQueryPesquisa(pFiltrar: Boolean = False): TFDQuery;

  function SequencialNFCeSerie(): Integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

procedure AbrirQueryLista;
begin
  DMOrcamentoConfig.fdqryLISTA_ECF.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamentoConfig.fdqryLISTA_ECF.Open();
end;

procedure FecharQueryLista;
begin
  DMOrcamentoConfig.fdqryLISTA_ECF.Close;
  if (DMOrcamentoConfig.fdtrnsEcf.Active) then
    DMOrcamentoConfig.fdtrnsEcf.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMOrcamentoConfig.fdqryLISTA_ECF.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamentoConfig.fdqryLISTA_ECF);
  DMOrcamentoConfig.fdqryLISTA_ECF.SQL.Clear;
  DMOrcamentoConfig.fdqryLISTA_ECF.SQL.Add(SqlPadrao);
  DMOrcamentoConfig.fdqryLISTA_ECF.SQL.Add(' where ( tb_ecf.ecf_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMOrcamentoConfig.fdqryLISTA_ECF.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMOrcamentoConfig.fdqryLISTA_ECF.SQL.Add(' order by tb_ecf.ecf_descricao ');
  DMOrcamentoConfig.fdqryLISTA_ECF.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMOrcamentoConfig.fdtrnsEcf.StartTransaction;
  DMOrcamentoConfig.fdqryTB_ECF.Close;
  DMOrcamentoConfig.fdqryTB_ECF_TEF.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOrcamentoConfig.fdqryTB_ECF.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMOrcamentoConfig.fdqryTB_ECFECF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ECF');

    // 4 - Preecher os campos chave
    DMOrcamentoConfig.fdqryTB_ECFECF_DATA_CADASTRO.AsDateTime := Date;
    DMOrcamentoConfig.fdqryTB_ECFECF_STATUS.AsString := 'A';
    DMOrcamentoConfig.fdqryTB_ECFECF_CONTROLA_COMANDA.AsString := 'N';
    DMOrcamentoConfig.fdqryTB_ECFECF_MODELO.AsInteger := 1;
    DMOrcamentoConfig.fdqryTB_ECFECF_VELOCIDADE.AsString := '115200';
    DMOrcamentoConfig.fdqryTB_ECFECF_TIME_OUT.AsInteger := 3;
    DMOrcamentoConfig.fdqryTB_ECFECF_INTERVALO.AsInteger := 100;

    DMOrcamentoConfig.fdqryTB_ECFECF_QTDE_MAX_INTEIRO.AsInteger := 1000;
    DMOrcamentoConfig.fdqryTB_ECFECF_QTDE_MAX_FRACIONADO.AsInteger := 1000;
    DMOrcamentoConfig.fdqryTB_ECFECF_MENSAGEM_CUPOM.AsString := 'OBRIGADO. VOLTE SEMPRE!!!';
    DMOrcamentoConfig.fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO.AsString := 'N';
    DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString := 'N';
    DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString := 'N';
    DMOrcamentoConfig.fdqryTB_ECFECF_LANCAR_CHEQUE.AsString := 'N';
    DMOrcamentoConfig.fdqryTB_ECFECF_LIBERAR_PARCELA.AsString := 'N';
    DMOrcamentoConfig.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString := 'P';

    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_MONITORAR.AsString := 'N';
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_MODELO.AsInteger := 0;
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_VELOCIDADE.AsString := '2400';
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_DATA.AsString := '8';
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_PARITY.AsInteger := 0;
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_STOP.AsInteger := 0;
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_HANDSHAKE.AsInteger := 0;
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TIME_OUT.AsInteger := 2000;
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_CODIGO.AsInteger := 2;
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_INICIO.AsInteger := 2;
    DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger := 5;
    DMOrcamentoConfig.fdqryTB_ECFECF_PORTA.AsString := 'USB';

    DMOrcamentoConfig.fdqryTB_ECFECF_QTDE_VIAS_PRAZO.AsInteger := 1;

    // Gravo no banco de dados
    DMOrcamentoConfig.fdqryTB_ECF.Post;
    if (DMOrcamentoConfig.fdtrnsEcf.Active) then
       DMOrcamentoConfig.fdtrnsEcf.CommitRetaining;

    // 2 - Colocar o dataset em modo de edição
    DMOrcamentoConfig.fdqryTB_ECF.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrcamentoConfig.fdtrnsEcf;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrcamentoConfig.fdqryTB_ECF.SQL.Text;
    QryAnterior.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ecf_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMOrcamentoConfig.fdqryTB_ECF.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vECFID, vECFSERIE: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vECFID := DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsString;
    vECFSERIE := DMOrcamentoConfig.fdqryTB_ECFECF_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMOrcamentoConfig.fdqryTB_ECF.State in [dsEdit, dsInsert]) then
        DMOrcamentoConfig.fdqryTB_ECF.Post;
    end
    else
    if (Acao = 'E') then
    begin
      UClassOrcamentoConfig.DeletaRegistrosAuxiliares(DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsInteger);
      DMOrcamentoConfig.fdqryTB_ECF.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMOrcamentoConfig.fdqryTB_ECF;
      UClassAuditoria.AuditarQuery('TB_ECF',
                                   'CONFIGURACAO PRE-VENDA',
                                   vECFID,
                                   vECFSERIE,
                                   Acao,
                                   Now,
                                   QryAnterior,
                                   QryNovo,
                                   DMOrcamentoConfig.fdtrnsEcf,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMOrcamentoConfig.fdtrnsEcf.Active) then
      DMOrcamentoConfig.fdtrnsEcf.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      UClassOrcamentoConfig.ExcluirUnidadesFracionadaECF(DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsInteger);
      DMOrcamentoConfig.fdqryTB_ECF.Delete;
      if (DMOrcamentoConfig.fdtrnsEcf.Active) then
        DMOrcamentoConfig.fdtrnsEcf.Commit;
    end
    else
    begin
      if (DMOrcamentoConfig.fdqryTB_ECF.State in [dsEdit]) then
        DMOrcamentoConfig.fdqryTB_ECF.Cancel;
    end;
  end;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  try
    DMOrcamentoConfig.fdqryTB_ECF.Close;

    DMOrcamentoConfig.fdqryTB_ECF.ParamByName('ecf_empresa').AsInteger :=
      TGlobal.GetInstance.EmpId;

    DMOrcamentoConfig.fdqryTB_ECF.ParamByName('ecf_id').AsInteger :=
      pAbertura.pInteger01;

    DMOrcamentoConfig.fdqryTB_ECF.Open;

    if DMOrcamentoConfig.fdqryTB_ECF.IsEmpty then
      raise Exception.Create(
        'Configuração ECF não encontrada.' + sLineBreak +
        'Empresa: ' + IntToStr(TGlobal.GetInstance.EmpId) + sLineBreak +
        'ECF ID: ' + IntToStr(pAbertura.pInteger01)
      );

  except
    on E: Exception do
      raise Exception.Create(
        'Erro ao abrir TB_ECF.' + sLineBreak +
        'Empresa: ' + IntToStr(TGlobal.GetInstance.EmpId) + sLineBreak +
        'ECF ID: ' + IntToStr(pAbertura.pInteger01) + sLineBreak +
        'Erro: ' + E.Message
      );
  end;
end;

//Unidades Fracionadas
procedure AbrirQueryPesquisaUnidadeMedida();
begin
  DMOrcamentoConfig.fdqryPESQUISA_UNIDADE_MEDIDA.Close;
  DMOrcamentoConfig.fdqryPESQUISA_UNIDADE_MEDIDA.Open();
end;

procedure AbrirQueryListaUnidadeFracionada(pECF: Integer);
begin
  DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADA.Close;
  DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADA.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADA.ParamByName('unf_ecf').AsInteger := pECF;
  DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADA.Open();
end;

procedure IncluirUnidadeFracionada(pECF: Integer; pUnidade: string);
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add('insert into tb_ecf_un_fracionado (unf_empresa, unf_ecf, unf_unidade) ');
    fdQuery.SQL.Add('values (:unf_empresa, :unf_ecf, :unf_unidade) ');
    fdQuery.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdQuery.ParamByName('unf_ecf').AsInteger := pECF;
    fdQuery.ParamByName('unf_unidade').AsString := pUnidade;
    fdQuery.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

procedure ExcluirUnidadeFracionada(pECF: integer; pUnidade: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamentoConfig.fdtrnsEcf;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_ECF_UN_FRACIONADO        ');
    Query.SQL.Add(' where (unf_empresa = :unf_empresa) and  ');
    Query.SQL.Add('       (unf_ecf = :unf_ecf)         and  ');
    Query.SQL.Add('       (unf_unidade = :unf_unidade)      ');

    Query.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('unf_ecf').AsInteger := pECF;
    Query.ParamByName('unf_unidade').AsString := pUnidade;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaUnidadeFracionada(pECF: integer; pUnidade: string): string;
var
  Query: TFDQuery;
  vUnidade: TUnidadeFracionada;
begin
  vUnidade := TUnidadeFracionada.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamentoConfig.fdtrnsEcf;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                      ');
    Query.SQL.Add('     tb_ecf_un_fracionado.unf_unidade                        ');
    Query.SQL.Add(' from tb_ecf_un_fracionado                                   ');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('    (                                                        ');
    Query.SQL.Add('       (tb_ecf_un_fracionado.unf_empresa = :unf_empresa)     ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_ecf_un_fracionado.unf_ecf = :unf_ecf)             ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_ecf_un_fracionado.unf_unidade = :unf_unidade)     ');
    Query.SQL.Add('    )                                                        ');
    Query.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('unf_ecf').AsInteger := pECF;
    Query.ParamByName('unf_unidade').AsString := pUnidade;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result   := Query.ParamByName('unf_unidade').AsString
    else
      Result   := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirUnidadesFracionadaECF(pECF: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamentoConfig.fdtrnsEcf;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ecf_un_fracionado               ');
    Query.SQL.Add(' where                                          ');
    Query.SQL.Add('    (unf_empresa = :unf_empresa)                ');
    Query.SQL.Add('    and                                         ');
    Query.SQL.Add('    (unf_ecf = :unf_ecf)                        ');
    Query.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('unf_ecf').AsInteger := pECF;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure DeletaRegistrosAuxiliares(pECF: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamentoConfig.fdtrnsEcf;
    // Exclui todos as formas de pagamento
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ecf_forma_pgto                  ');
    Query.SQL.Add(' where                                          ');
    Query.SQL.Add('    (ecff_empresa = :ecff_empresa)              ');
    Query.SQL.Add('    and                                         ');
    Query.SQL.Add('    (ecff_ecf = :ecff_ecf)                      ');
    Query.ParamByName('ecff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ecff_ecf').AsInteger := pECF;
    Query.ExecSQL;
    Query.Close;
    // Exclui todos as unidades
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ecf_un_fracionado               ');
    Query.SQL.Add(' where                                          ');
    Query.SQL.Add('    (unf_empresa = :unf_empresa)                ');
    Query.SQL.Add('    and                                         ');
    Query.SQL.Add('    (unf_ecf = :unf_ecf)                        ');
    Query.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('unf_ecf').AsInteger := pECF;
    Query.ExecSQL;
    Query.Close;
    // Exclui configuração TEF
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ecf_tef                         ');
    Query.SQL.Add(' where                                          ');
    Query.SQL.Add('    (tef_empresa = :tef_empresa)                ');
    Query.ParamByName('tef_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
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
    Query.Transaction := DMOrcamentoConfig.fdtrnsEcf;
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
      vECF.ECFId          := Query.FieldByName('ecf_id').AsInteger;
      vECF.ECFDescricao   := Trim(Query.FieldByName('ecf_descricao').AsString);
      vECF.ECFNumeroSerie := Trim(Query.FieldByName('ecf_numero_serie').AsString);
      vECF.ECFStatus      := Trim(Query.FieldByName('ecf_status').AsString);
      vECF.ECFModelo      := Query.FieldByName('ecf_modelo').AsInteger;
    end
    else
      vECF.ECFId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vECF;
end;

function RetornaQueryPesquisa(pFiltrar: Boolean = False): TFDQuery;
var
  SqlPadrao: String;
begin
  if (pFiltrar = True) then
  begin
    DMOrcamentoConfig.fdqryPESQUISA_NFCE.Close;
    SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamentoConfig.fdqryPESQUISA_NFCE);
    DMOrcamentoConfig.fdqryPESQUISA_NFCE.SQL.Clear;
    DMOrcamentoConfig.fdqryPESQUISA_NFCE.SQL.Add(SqlPadrao);
    DMOrcamentoConfig.fdqryPESQUISA_NFCE.SQL.Add(' where ( tb_ecf.ecf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId)+' )');
    DMOrcamentoConfig.fdqryPESQUISA_NFCE.SQL.Add(' and (tb_ecf.ecf_nfce_serie > 0)');
    DMOrcamentoConfig.fdqryPESQUISA_NFCE.SQL.Add(' order by tb_ecf.ecf_nfce_serie ');

    Result := DMOrcamentoConfig.fdqryPESQUISA_NFCE;
  end
  else
  begin
    DMOrcamentoConfig.fdqryPESQUISA_ECF.Close;
    DMOrcamentoConfig.fdqryPESQUISA_ECF.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Result := DMOrcamentoConfig.fdqryPESQUISA_ECF;
  end;
end;

function SequencialNFCeSerie(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamentoConfig.fdtrnsEcf;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select (cast(coalesce(max(tb_ecf.ecf_nfce_serie), 0) as integer) + 1) as sequencial        ');
    Query.SQL.Add(' from tb_ecf                                                                                ');
    Query.SQL.Add(' where                                                                                      ');
    Query.SQL.Add('  (tb_ecf.ecf_empresa = :ecf_empresa)                                                       ');
    Query.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;

    if (Query.FieldByName('sequencial').AsInteger < 100) then
      sequencial := (Query.FieldByName('sequencial').AsInteger + 100)
    else
      sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

end.
