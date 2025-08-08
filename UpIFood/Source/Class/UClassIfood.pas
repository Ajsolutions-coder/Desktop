unit UClassIfood;

interface

uses SysUtils, Classes, db, UDMIFOOD, UDmBase, Dialogs, UClassGlobal, iFoodManager, iFood.Polling, iFood.Types, FireDAC.Comp.Client,
  REST.Response.Adapter, System.JSON, Forms, Winapi.MMSystem, DateUtils, StrUtils, IFood.Utils, CxGridDBTableView, Variants;

Type
  TRestauranteStatus = class
    FStatus: String;
    FTitulo: String;
    FDescricao: String;
    FSubTitulo: String;
    FInterrupcaoID: String;
    FReabrir: Boolean;
    FDescricaoHorario: String;
    FDescricaoHrFuncionamento: String;
    FDescricaoHrInterrupcao: STring;
  end;
procedure AbrirIFoodConf;
procedure IniciarCadastroIfoodConf();
procedure FinalizarCadastroIfoodConf(Botao: String);
function DadosRestaurante(): Boolean;

function IniciarIFOOD(pValidarToken: Boolean = True): Boolean;
function VerificarToken(): Boolean;
function ObterToken(pAtualizar: Boolean): Boolean;
function ObterCodigoAutorizacao(): Boolean;
procedure AbrirListaEventos();
procedure FiltrarTodosEventos(pDtinicial, pDtFinal: TDateTime);
procedure ResponderEvento(pID, pResposta, pCodCancel, pMotivoCancel: String; pPedido: Integer);
procedure IncluirEvento(pID, pCode, pFullCode, pOrderID, pStatus, pResposta, pDados: String; pCreatedAt: TDateTime);
function BuscarPedidos(): Boolean;
function EnviarConfirmacaoEventos(): Boolean;
function AlteraStatus(aStatus: TiFoodStatusPedido; pPedido, pCodCancel, pMotivo: string): Boolean;
function DetalharPedido(pId: String): Boolean;


// Restauante
function BuscarStatusRestaurante(): TRestauranteStatus;
function ExcluirInterrupcao(pID: String): Boolean;
function ExcluirInterrupcoesSelecionadas(pRegistros: TCxGridDBTableView): Boolean;
procedure ListarInterrupcoes();
function IncluirInterrupcao(pMotivo: String; pDataInicial, pDataFinal: TDateTime): Boolean;


// Categorias
procedure ListarCatalogo();
procedure ListarCategoria();
procedure AlterarIDGrupo(pGrupo: Integer; pId: String);
function AdicionarCategorias(): Boolean;
function ExcluirCategoria(): Boolean;
function ExcluirTodasCategorias(): Boolean;

// Produtos
procedure AlterarIDProduto(pProduto: Integer; pId: String);
function AdicionarProdutos(): Boolean;
function AtualizarProdutos(): Boolean;
function AttProduto(pProductID: String): Boolean;
procedure JsonToDataset(aDataset : TDataSet; aJSON : string);
procedure addField(tabela: TFDMemTable; pNome, pTipo: String);
procedure ExcluirTodosProdutos();

// Complementos
procedure CarregarGruposOpcionais();
procedure ExcluirGruposAdicionais();

procedure AlterarIDGrupoComplemento(pGrupo, pProduto: Integer; pId: String);
procedure AlterarIDComplemento(pComplemento: Integer; pId: String);
procedure AlterarIDModoPreparo(pModoPreparo: Integer; pId: String);
function AdicionarComplementosProduto(): Boolean;
function AdicionarGrupoComplementos(): Boolean;
function AdicionarComplementos(): Boolean;

// Entrega
function ConsultarEntregar(pId, pDisplay: String): Boolean;


var
  vClienteID, vClienteSecret: String;



implementation

uses iFood.Pedidos, UFrmPrincipal, UFrmTipoCanc, USplash, UClassPedidoVenda,
  UDetalharPedido, iFood.Entrega;

var
  fdmtbGruposAdicionais: TFDMemTable;

procedure AbrirIFoodConf;
begin
  DMIFood.fdqryTB_IFOOD_CONF.Close;
  DMIFood.fdqryTB_IFOOD_CONF.ParamByName('ifood_empresa').AsInteger := TGlobal.getinstance.EmpId;
  DMIFood.fdqryTB_IFOOD_CONF.Open;
end;

procedure IniciarCadastroIfoodConf();
var
  vAcaoConf : String;
begin
  if (DMIFOOD.fdtrnsIFOOD.Active = true) then
    DMIFOOD.fdtrnsIFOOD.Commit;
  DMIFOOD.fdtrnsIFOOD.StartTransaction;
  // Abrir Query Configuração
  UClassIFood.AbrirIFoodConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMIFood.fdqryTB_IFOOD_CONF.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMIFood.fdqryTB_IFOOD_CONF.Insert;
    DMIFood.fdqryTB_IFOOD_CONFIFOOD_EMPRESA.AsInteger :=
      TGlobal.GetInstance.EmpId;
    DMIFood.fdqryTB_IFOOD_CONFIFOOD_AMBIENTE.AsString := 'P';
    DMIFood.fdqryTB_IFOOD_CONFIFOOD_MONITORAR.AsInteger := 30;
  end
  else // Se encontrar coloca em edição
  begin
    DMIFood.fdqryTB_IFOOD_CONF.Edit;
    vAcaoConf := 'A';
  end;
end;

procedure FinalizarCadastroIfoodConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
//    QryNovoConf := DMIFood.fdqryTB_IFOOD_CONF;
//    UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA_CONFIG',
//      'PEDIDO VENDA CONFIG', DMIFood.fdqryTB_IFOOD_CONFPVC_EMPRESA.
//      AsString, 'CONFIGURACAO PEDIDO VENDA', vAcaoConf, getNow, QryAnteriorConf,
//      QryNovoConf, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);

    // Gravar configuração
    if (DMIFood.fdqryTB_IFOOD_CONF.State in [dsEdit, dsInsert]) then
      begin
         DMIFood.fdqryTB_IFOOD_CONF.Post;
      end;

    // Comitar e fechar Transação
    if (DMIFOOD.fdtrnsIFOOD.Active) then
      DMIFOOD.fdtrnsIFOOD.Commit;
  end
  else if (Botao = 'CAN') then
  begin
    if (DMIFood.fdqryTB_IFOOD_CONF.State in [dsEdit]) then
      DMIFood.fdqryTB_IFOOD_CONF.Cancel;
    if (DMIFOOD.fdtrnsIFOOD.Active) then
      DMIFOOD.fdtrnsIFOOD.Rollback;
  end;
  DMIFood.fdqryTB_IFOOD_CONF.Close;
end;

function DadosRestaurante(): Boolean;
var
  fdmtbRestaurante: TFDMemTable;
  vJsonRestaurante: String;
begin
  Result := False;

  if (DMIFOOD.MyiFood.ListarRestaurantes()) then
  begin
    vJsonRestaurante := DMIFOOD.MyiFood.GetRetorno;
    fdmtbRestaurante:= TFDMemTable.Create(nil);
    try
      JsonToDataset(fdmtbRestaurante, vJsonRestaurante);
      if (fdmtbRestaurante.FieldByName('id').AsString <> EmptyStr) then
      begin
        DMIFood.fdqryTB_IFOOD_CONF.Edit;
        DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.asString := fdmtbRestaurante.FieldByName('id').AsString;
        DMIFood.fdqryTB_IFOOD_CONF.Post;
      end;
    finally
      FreeAndNil(fdmtbRestaurante);
    end;


    Result := True;
  end;
end;

procedure AlimentarClientID();
begin
  if (DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_AMBIENTE.AsString = 'H') then
  begin
    vClienteID := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_CLIENTEID.AsString;
    vClienteSecret := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_CLIENTSECRET.AsString;

//    vClienteID := '567cace5-d6f8-481b-8193-43ec35f8fb6e';
//    vClienteSecret := '6t2d03fra0u73lz4fyy0oth5stkqkfsvdd4wrg5mh3mopcvhc8y8tp53nlq6swbzwjwl96f4nsng9br8z8m8xgdnotyadm71spf';
  end
  else
  begin
    vClienteID := '93d188a3-b6d2-4b30-9f16-c741c064910f';
    vClienteSecret := 'ztg7u5jyfhucx2kiri70yvv3jh4jequumz3k3wgg4vz34v459ekph0rs2lwl77sl8eb1duy3btf8ood6tsqrrfpki0ouumm5b3f';
  end;
end;

function IniciarIFOOD(pValidarToken: Boolean = True): Boolean;
var Fuso: String;
begin
  Result := False;

  if (pValidarToken) then
  begin
    if (Length(Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TOKEN.AsString)) = 0) then
      raise Exception.Create('Token não informado');
    if (Length(Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString)) = 0) then
      raise Exception.Create('ID do Restaurante');
  end;


  AlimentarClientID;

  if (Length(Trim(vClienteID)) = 0) then
    raise Exception.Create('ClientID não informado');
  if (Length(Trim(vClienteSecret)) = 0) then
    raise Exception.Create('ClientSecret não informado');

  // Destroi o objeto para criar um novo
  if DMIFOOD.MyiFood <> nil then
    FreeAndNil(DMIFOOD.MyiFood);
  Fuso := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_FUSO_HORARIO.asString;
  if Fuso = '' then Fuso := 'DF';
  
  if DMIFOOD.MyiFood = nil then
  begin
    DMIFOOD.MyiFood := TiFoodManager.Create(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TOKEN.asString,
                                            DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_REFRESH_TOKEN.asString,
                                            vClienteID,
                                            vClienteSecret,
                                            DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_AUTHORIZATION_CODE.asString,
                                            DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_AUTHORIZAION_VERIFIER.asString,
                                            DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.asString,
                                            Fuso,
                                            DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsDateTime);
    Result := True;
  end;
end;


function VerificarToken(): Boolean;
var
  vDataHr: TDateTime;
begin
  Result := False;

  if (Length(Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TOKEN.AsString)) = 0) then
    raise Exception.Create('Token não informado');

  // Atualizar Token
  vDataHr := IncMinute(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsDateTime, -30);
  if (vDataHr < getNow()) then
  begin
    try
      Result := ObterToken(true);
    except
      On E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  end
  else
    Result := True;
end;

function ObterToken(pAtualizar: Boolean): Boolean;
var
  fdmtbRestaurante: TFDMemTable;
  vJsonRestaurante: String;
begin
  Result := False;

  if not(IniciarIFOOD(False)) then
    exit;


  if DMIFOOD.MyiFood.ObterToken(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_AUTHORIZATION_CODE.AsString,
                                DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_AUTHORIZAION_VERIFIER.AsString,
                                pAtualizar) then
  begin
    if not(DMIFood.fdqryTB_IFOOD_CONF.State in [dsEdit, dsInsert]) then
      DMIFood.fdqryTB_IFOOD_CONF.Edit;

    DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TOKEN.asString := DMIFOOD.MyiFood.Configuracoes.Credenciais.Token.value;
    DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_REFRESH_TOKEN.asString := DMIFOOD.MyiFood.Configuracoes.Credenciais.Token.RefreshToken;
    DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsDateTime := DMIFOOD.MyiFood.Configuracoes.Credenciais.Token.ExpiresDate;


    if (DMIFood.fdqryTB_IFOOD_CONF.State in [dsEdit, dsInsert]) then
      DMIFood.fdqryTB_IFOOD_CONF.Post;


    if not(pAtualizar) then
    begin
      if (DMIFOOD.MyiFood.ListarRestaurantes()) then
      begin
        vJsonRestaurante := DMIFOOD.MyiFood.GetRetorno;
        fdmtbRestaurante:= TFDMemTable.Create(nil);
        try
          JsonToDataset(fdmtbRestaurante, vJsonRestaurante);
          if (fdmtbRestaurante.FieldByName('id').AsString <> EmptyStr) then
          begin
            DMIFood.fdqryTB_IFOOD_CONF.Edit;
            DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.asString := fdmtbRestaurante.FieldByName('id').AsString;
            DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_NOME_RESTAURANTE.asString := fdmtbRestaurante.FieldByName('name').AsString;
            DMIFood.fdqryTB_IFOOD_CONF.Post;
          end;
        finally
          FreeAndNil(fdmtbRestaurante);
        end;

      end;
    end;

    Result := True;
  end;
end;

function ObterCodigoAutorizacao(): Boolean;
begin
  Result := False;
//  if (Length(Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_CLIENTEID.AsString)) = 0) then
//    raise Exception.Create('Client ID não informado');
//  if (Length(Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_CLIENTSECRET.AsString)) = 0) then
//    raise Exception.Create('Client Secret não informado');


  if not(IniciarIFOOD(False)) then
    exit;

  if DMIFOOD.MyiFood.ObterCodigoAutorizacao() then
  begin
    if not(DMIFood.fdqryTB_IFOOD_CONF.State in [dsEdit, dsInsert]) then
      DMIFood.fdqryTB_IFOOD_CONF.Edit;

    DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_USER_CODE.asString := DMIFOOD.MyiFood.Configuracoes.Credenciais.UserCode;
    DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_AUTHORIZAION_VERIFIER.asString := DMIFOOD.MyiFood.Configuracoes.Credenciais.AuthorizationCodeVerifier;
    DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_URL_COMPLETA.asString := DMIFOOD.MyiFood.Configuracoes.Credenciais.VerificationUrlComplete;
    DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_URL_CODE.asString := DMIFOOD.MyiFood.Configuracoes.Credenciais.VerificationUrl;

    if (DMIFood.fdqryTB_IFOOD_CONF.State in [dsEdit, dsInsert]) then
      DMIFood.fdqryTB_IFOOD_CONF.Post;

    Result := True;
  end;
end;

procedure AbrirListaEventos();
begin
  DMIFOOD.fdqryIFOOD_EVENTOS.Close;
  DMIFOOD.fdqryIFOOD_EVENTOS.ParamByName('empresa').AsInteger := TGlobal.FInstance.EmpId;
  DMIFOOD.fdqryIFOOD_EVENTOS.Open;
end;

procedure FiltrarTodosEventos(pDtinicial, pDtFinal: TDateTime);
begin
  DMIFOOD.fdqryLISTA_EVENTOS.Close;
  DMIFOOD.fdqryLISTA_EVENTOS.ParamByName('empresa').AsInteger := TGlobal.FInstance.EmpId;
  DMIFOOD.fdqryLISTA_EVENTOS.ParamByName('dtinicio').AsDate := pDtinicial;
  DMIFOOD.fdqryLISTA_EVENTOS.ParamByName('dtfinal').AsDate := pDtFinal;
  DMIFOOD.fdqryLISTA_EVENTOS.Open;
end;

procedure ResponderEvento(pID, pResposta, pCodCancel, pMotivoCancel: String; pPedido: Integer);
var
  fdQuery: TFDQuery;
  vPedido: Integer;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add('  update or insert into TB_IFOOD_EVENTOS (IFE_ID,           ');
    fdQuery.SQL.Add('                                        IFE_PEDIDO,         ');
    fdQuery.SQL.Add('                                        IFE_USUARIO,        ');
    fdQuery.SQL.Add('                                        IFE_COD_CANCEL,     ');
    fdQuery.SQL.Add('                                        IFE_MOTIVO_CANCEL,  ');
    fdQuery.SQL.Add('                                        IFE_DT_HR_RESPOSTA, ');
    fdQuery.SQL.Add('                                        IFE_RESPOSTA)       ');
    fdQuery.SQL.Add('                               values (:IFE_ID,             ');
    fdQuery.SQL.Add('                                       :IFE_PEDIDO,         ');
    fdQuery.SQL.Add('                                       :IFE_USUARIO,        ');
    fdQuery.SQL.Add('                                       :IFE_COD_CANCEL,     ');
    fdQuery.SQL.Add('                                       :IFE_MOTIVO_CANCEL,  ');
    fdQuery.SQL.Add('                                       :IFE_DT_HR_RESPOSTA, ');
    fdQuery.SQL.Add('                                       :IFE_RESPOSTA)       ');
    fdQuery.SQL.Add('  matching (IFE_ID)                                         ');

    fdQuery.ParamByName('IFE_ID').AsString := pID;
    if (pPedido > 0) then
      fdQuery.ParamByName('IFE_PEDIDO').AsInteger := pPedido;
    fdQuery.ParamByName('IFE_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;
    fdQuery.ParamByName('IFE_COD_CANCEL').AsString := pCodCancel;
    fdQuery.ParamByName('IFE_MOTIVO_CANCEL').AsString := pMotivoCancel;
    fdQuery.ParamByName('IFE_DT_HR_RESPOSTA').AsDateTime := getNow;
    fdQuery.ParamByName('IFE_RESPOSTA').AsString := pResposta;
    fdQuery.ExecSQL;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

procedure IncluirEvento(pID, pCode, pFullCode, pOrderID, pStatus, pResposta, pDados: String; pCreatedAt: TDateTime);
var
  fdQuery: TFDQuery;
  vPedido: Integer;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add('  update or insert into TB_IFOOD_EVENTOS (IFE_ID,       ');
    fdQuery.SQL.Add('                                        IFE_EMPRESA,    ');
    fdQuery.SQL.Add('                                        IFE_CODE,       ');
    fdQuery.SQL.Add('                                        IFE_FULLCODE,   ');
    fdQuery.SQL.Add('                                        IFE_ORDERID,    ');
    fdQuery.SQL.Add('                                        IFE_METADATA,   ');
    fdQuery.SQL.Add('                                        IFE_CREATEDAT,  ');
    fdQuery.SQL.Add('                                        IFE_PEDIDO,     ');
    fdQuery.SQL.Add('                                        IFE_STATUS,     ');
    fdQuery.SQL.Add('                                        IFE_RESPOSTA)   ');
    fdQuery.SQL.Add('                               values (:IFE_ID,         ');
    fdQuery.SQL.Add('                                       :IFE_EMPRESA,    ');
    fdQuery.SQL.Add('                                       :IFE_CODE,       ');
    fdQuery.SQL.Add('                                       :IFE_FULLCODE,   ');
    fdQuery.SQL.Add('                                       :IFE_ORDERID,    ');
    fdQuery.SQL.Add('                                       :IFE_METADATA,   ');
    fdQuery.SQL.Add('                                       :IFE_CREATEDAT,  ');
    fdQuery.SQL.Add('                                       :IFE_PEDIDO,     ');
    fdQuery.SQL.Add('                                       :IFE_STATUS,     ');
    fdQuery.SQL.Add('                                       :IFE_RESPOSTA)   ');
    fdQuery.SQL.Add('  matching (IFE_ID)                                     ');

    fdQuery.ParamByName('IFE_ID').AsString := pID;
    fdQuery.ParamByName('IFE_EMPRESA').AsInteger := TGlobal.FInstance.EmpId;
    fdQuery.ParamByName('IFE_CODE').AsString := pCode;
    fdQuery.ParamByName('IFE_FULLCODE').AsString := pFullCode;
    fdQuery.ParamByName('IFE_ORDERID').AsString := pOrderID;
    fdQuery.ParamByName('IFE_METADATA').AsString := pDados;
    fdQuery.ParamByName('IFE_CREATEDAT').AsDateTime := pCreatedAt;
    fdQuery.ParamByName('IFE_STATUS').AsString := pStatus;
    fdQuery.ParamByName('IFE_RESPOSTA').AsString := pResposta;
    vPedido := UclassPedidoVenda.RetornarPedidoIfood(pOrderID);
    if (vPedido > 0) then
      fdQuery.ParamByName('IFE_PEDIDO').Asinteger := vPedido;

    fdQuery.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;


function BuscarPedidos(): Boolean;
var
  aPolling: TPollings;
  x, vPedido: Integer;
  vRetorno: String;
  Pedido: TiFoodPedido;
begin
  Result := False;
  {$REGION 'Exemplo Polling via dataset - Disponvível apenas a partir do Delphi XE7'}
    { Exemplo Polling via dataset - Disponvível apenas a partir do Delphi XE7
      if MyiFood.PedidoEventoPolling(cdsPolling) then
      begin
      grdEvento.Columns.ClearAndResetID;
      grdEvento.Columns.RebuildColumns;
      end; }
{$ENDREGION}
    { Polling via objeto TPolling - Disponível em qualquer versão do Delphi }
    aPolling := DMIFOOD.MyiFood.PedidoEventoPolling;
    try
      { Alimenta um dataset com os registros retornados no objeto aPolling.
        Não é necessário transportar os dados do objeto para um dataset. Aqui é
        feito dessa forma apenas para manter compatibilidade com a função citada no exemplo acima. }
      DMIFOOD.cdsPolling.Close;
      DMIFOOD.cdsPolling.CreateDataSet;

      for x := 0 to aPolling.Count - 1 do
      begin
        Result := True;
        DMIFOOD.cdsPolling.Insert;
        DMIFOOD.cdsPollingid.AsString := aPolling.Items[x].Id;
        DMIFOOD.cdsPollingcode.AsString := aPolling.Items[x].code;
        DMIFOOD.cdsPollingfullCode.AsString := aPolling.Items[x].fullCode;
        DMIFOOD.cdsPollingstatus.AsString := StatusPedidoToStrDesc(aPolling.Items[x].status);
        DMIFOOD.cdsPollingorderId.AsString := aPolling.Items[x].orderId;
        DMIFOOD.cdsPollingcreatedAt.AsDateTime := aPolling.Items[x].createdAt;

        // Como estou colocando em um dataset, não é possível transportar "detail" por tanto gera um Json do detail
        DMIFOOD.cdsPollingmetaData.AsString := aPolling.Items[x].metaData.ToJsonString;
        DMIFOOD.cdsPolling.Post;

        if (aPolling.Items[x].status in [spPendente, spClienteCancelamentoSolicitou]) then
          vRetorno := 'P'
        else
          vRetorno := 'A';



        IncluirEvento(DMIFOOD.cdsPollingid.AsString,
                      DMIFOOD.cdsPollingcode.AsString,
                      DMIFOOD.cdsPollingfullCode.AsString,
                      DMIFOOD.cdsPollingorderId.AsString,
                      DMIFOOD.cdsPollingstatus.AsString,
                      vRetorno,
                      DMIFOOD.cdsPollingmetaData.AsString,
                      DMIFOOD.cdsPollingcreatedAt.AsDateTime);


        if (DMIFOOD.cdsPollingfullCode.AsString = 'CONFIRMED') then
        begin
          vPedido := UclassPedidoVenda.RetornarPedidoIfood(DMIFOOD.cdsPollingorderId.AsString);
          if not(vPedido > 0) then
          begin
            Pedido := DMIFOOD.MyiFood.PedidoDetalhar(DMIFOOD.cdsPollingorderId.AsString);
            if assigned(Pedido) then
            begin
              // se encontrou pedido ainda não aceito
              if (DMIFOOD.fdqryIFOOD_EVENTOS.Locate('IFE_ORDERID', DMIFOOD.cdsPollingorderId.AsString)) then
              begin
                vPedido := UclassPedidoVenda.SalvarPedidoiFood(Pedido);
                UClassIfood.ResponderEvento(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ID.AsString, 'S', '', '', vPedido);
              end;
            end
          end;
        end
        // Se for Concluído
        else
        if (DMIFOOD.cdsPollingfullCode.AsString = 'CONCLUDED') then
        begin
          vPedido := UclassPedidoVenda.RetornarPedidoIfood(DMIFOOD.cdsPollingorderId.AsString);
          if (vPedido > 0) then
            UClassPedidoVenda.AlterarSituacaoPedido(vPedido, 'T', DMIFOOD.cdsPollingcreatedAt.AsDateTime, False)
        end
        else
        if (DMIFOOD.cdsPollingfullCode.AsString = 'CANCELLED') then
        begin
          vPedido := UclassPedidoVenda.RetornarPedidoIfood(DMIFOOD.cdsPollingorderId.AsString);

          // se encontrou pedido ainda não aceito
          if (DMIFOOD.fdqryIFOOD_EVENTOS.Locate('IFE_ORDERID', DMIFOOD.cdsPollingorderId.AsString)) then
          begin
            DMIFOOD.fdqryIFOOD_EVENTOS.edit;
            DMIFOOD.fdqryIFOOD_EVENTOSIFE_RESPOSTA.AsString := 'A';
            DMIFOOD.fdqryIFOOD_EVENTOS.post;
          end;

          // se encontrou pedido aceito
          if (vPedido > 0) then
          begin
            UClassPedidoVenda.AtualizarPedidoIfood(vPedido, aPolling.Items[x]);
            UClassPedidoVenda.AlterarSituacaoPedido(vPedido, 'C', DMIFOOD.cdsPollingcreatedAt.AsDateTime, False);
          end;
        end;
      end;

      DMIFOOD.fdqryIFOOD_EVENTOS.Refresh;
      DMIFOOD.fdqryIFOOD_EVENTOS.First;

      sndplaysound(nil, SND_PURGE);
      if (DMIFOOD.fdqryIFOOD_EVENTOS.Locate('IFE_FULLCODE' , VarArrayOf(['PLACED', 'CONSUMER_CANCELLATION_REQUESTED']), [])) then
      begin
        if FileExists(ExtractFilePath(Application.ExeName)+'\alerta.wav') then
        begin
          SndPlaySound(pWideChar(ExtractFilePath(Application.ExeName)+'\alerta.wav'),SND_ASYNC);
        end;
      end;
    finally
      if aPolling <> nil then
        aPolling.Free;
    end;
end;

function EnviarConfirmacaoEventos(): Boolean;
var
  aStringList: TStringlist;
begin
  aStringList := TStringlist.Create;
  try
    // Transforma uma coluna do dataset em um stringlist
    DataSetToStringList(DMIFOOD.cdsPolling, 'id', aStringList);

    // Envia o evento de ACK passando todos os Id's que estão no dataset atual
    if DMIFOOD.MyiFood.PedidoEventoAcknowledgment(aStringList) then
      Result := True
    else
    begin
      Result := False;
    end;

  finally
    aStringList.Free;
  end;
end;

function AlteraStatus(aStatus: TiFoodStatusPedido; pPedido, pCodCancel, pMotivo: string): Boolean;
var
  Pedido: TiFoodPedido;
begin
//  Pedido := DMIFOOD.MyiFood.PedidoDetalhar(pPedido);

//  if (Pedido = nil) then
//    raise Exception.Create('Pedido não encontrado');



  // Um pedido PLACED deve receber esse status antes de qualquer outro
  // aStatus := spIntegrado;

  // Em preparo
  // aStatus := spConfirmado;

  // Pronto para retirar/entregar
  // Para retirar - Avisa o cliente que já pode ir retirar
  // Entrega pelo iFood - Avisa o entregador que o pedido já está pronto
  // Esse status gera um evento novo no polling. (a partir da v2)
  // aStatus := spPronto;

  // Saiu para entrega
  // aStatus := spEntregando;

  // No gestor de pedidos a descrição desse status aparece como: "Entregador no Cliente"
  // aStatus := spEntregue;

  // Não cancela o pedido.
  // Apenas informa a central do iFood que o pedido não foi integrado ao PDV

  if aStatus = spRejeitado then
  begin
    if (pMotivo = EmptyStr) then
      raise Exception.Create('Motivo para rejeição não informado.');
  end;

  { Solicita o cancelamento pro iFood.
    Esse endpoint gera um evento CANCELLATION_REQUESTED.
    No polling, um evento será retornado em cima do mesmo reference com um
    evento de CANCELLED em caso de sucesso ou
    CANCELLATION_REQUEST_FAILED em caso de falha no cancelamento.

    spCancelar        = CANCELLATION_REQUESTED
    spCancelado       = CANCELLED
    spFalhaAoCancelar = CANCELLATION_REQUEST_FAILED

    Outro ponto importante, se ao solicitar o cancelamento, o mesmo for aceito
    O método PedidoAlterarStatus retornará True, caso contrário, retornará False.
    Ou seja, o próprio método fica aguardando o retorno do iFood. }

  if aStatus = spSolicitarCancelamento then
  begin


  {   TiFoodCancelCode = (
  crWrongAdress                  = 401,
  crWrongOrder                   = 402,
  crOrderTakingTooLong           = 403,
  crForgotVoucher                = 404,
  crWrongPayment                 = 405,
  crDidNotMeanToOrder            = 406,
  crWillNotBeInPlace             = 407,
  crChangedMind                  = 408,
  crOther                        = 409,
  crOrderWasNotDelivered         = 410,
  crRestauranteInternalIssue     = 501,
  crDuplicatedOrder              = 502,
  crItemNotAvailable             = 503,
  crRestaurantWithoutDeliveryMan = 504,
  crMenuOutOfDate                = 505,
  crOutOfDeliveryRange           = 506,
  crFake                         = 507,
  crOutOfDeliveryTime            = 508,
  crRestauranteInternalIssue2    = 509,
  crRiskArea                     = 511,
  crRestauranteOpenLater         = 512,
  crNotConfirmed                 = 902);}

   if (pMotivo = EmptyStr) then
     raise Exception.Create('Motivo para cancelamento não informado.');
  end;

  { O cliente pode solicitar o cancelamento do pedido. Com isso cabe o restaurante aceitar esse cancelamento ou não.
    Quando o cliente solicita o cancelamento, virá um novo registro no polling com um dos status abaixo:

    spCancelar                     = CANCELLATION_REQUESTED ou
    spClienteCancelamentoSolicitou = CONSUMER_CANCELLATION_REQUESTED

    Um detalhe importante: Esse status só será retornado na versão 3.0 do polling. E por padrão nossa classe usa a versão 2.0
    O motivo disso é que a versão 3.0 mantem o histórico no polling. Exemplo: Quando você altera o status do pedido de X para Y.
    O Polling mantem os dois registros, no caso o X e o Y. (na versão 2.0 o polling X é apagado automaticamente, ficando apenas o Y).


    Caso queira utilizar a versão 3.0 do polling. Altere a função GetVersao dentro de iFoodManager.
    Como pode ser visto nessa print https://prnt.sc/q6vxp0.

    Além disso cada vez que processar um evento novo no polling deverá chamar o ACK já que o mesmo não é automático }

  // aStatus := spClienteCancelamentoAceito;

  // aStatus := spClienteCancelamentoNegado;

  // exit;
  // A confirmação do pedido é feita automaticamente pelo iFood.
  // 2 horas após o pedido receber o status Confirmado (pode levar mais tempo)

  try
    if (aStatus = spSolicitarEntregador) then
      Result := (DMIFOOD.MyiFood.EntregaSolicitarMotorista(pPedido, ''))
    else
      Result := (DMIFOOD.MyiFood.PedidoAlterarStatus(pPedido, aStatus, pCodCancel, pMotivo));
  except
    On E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;

end;

function DetalharPedido(pId: String): Boolean;
var
  Pedido: TiFoodPedido;
begin
  if (Trim(pId) = EmptyStr) then
    raise Exception.Create('ID para consultar pedido não informado.');

  Pedido := DMIFOOD.MyiFood.PedidoDetalhar(pId);
  if Pedido = nil then
  begin
    raise Exception.Create('Erro ao detalhar Pedido' + sLineBreak + inttoStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    Result := False;
  end
  else
  begin
    Application.CreateForm(TFrmDetalharPedido, FrmDetalharPedido);
    try
      FrmDetalharPedido.Pedido := Pedido;
      FrmDetalharPedido.ShowModal;
    finally
      FreeAndNil(FrmDetalharPedido);
      Result := TRue;
    end;
  end;
end;

{$REGION 'Restaurante'}
// Restauante
function BuscarStatusRestaurante(): TRestauranteStatus;
var
  vRestauranteStatus: TRestauranteStatus;
  vTableRaiz, vTableMessage, vTableReopenable, vTableValidations: TFDMemTable;
  vTemp: String;
begin
  if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
    raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

  if DMIFOOD.MyiFood.RestauranteStatus() then
  begin
    vTemp := DMIFOOD.MyiFood.GetRetorno;
    vTableRaiz := TFDMemTable.Create(nil);
    try
      vTableRaiz.FieldOptions.AutoCreateMode := acCombineAlways;
      addField(vTableRaiz, 'message', 'WIDEMEMO');
      addField(vTableRaiz, 'reopenable', 'WIDEMEMO');
      addField(vTableRaiz, 'validations', 'WIDEMEMO');
      addField(vTableRaiz, 'state', 'WIDEMEMO');
      vTableRaiz.FieldDefs.Update;
      JsonToDataset(vTableRaiz, vTemp);
      vRestauranteStatus := TRestauranteStatus.Create();
      vRestauranteStatus.FStatus := vTableRaiz.FieldByName('state').AsString;

      vTableMessage := TFDMemTable.Create(nil);
      try
        JsonToDataset(vTableMessage, '[' + vTableRaiz.FieldByName('message').AsString + ']');
        vRestauranteStatus.FTitulo := vTableMessage.FieldByName('title').AsString;
        vRestauranteStatus.FSubTitulo := vTableMessage.FieldByName('subtitle').AsString;
      finally
        FreeAndNil(vTableMessage);
      end;

      vTableReopenable := TFDMemTable.Create(nil);
      try
        JsonToDataset(vTableReopenable, '[' + vTableRaiz.FieldByName('reopenable').AsString + ']');
        vRestauranteStatus.FInterrupcaoID := vTableReopenable.FieldByName('identifier').AsString;
        vRestauranteStatus.FReabrir := vTableReopenable.FieldByName('reopenable').AsBoolean;
      finally
        FreeAndNil(vTableReopenable);
      end;

      vTableValidations := TFDMemTable.Create(nil);
      addField(vTableValidations, 'message', 'BLOB');
      addField(vTableValidations, 'id', 'String');
      vTableValidations.FieldDefs.Update;
      try
        JsonToDataset(vTableValidations, vTableRaiz.FieldByName('validations').AsString);
        vTemp := vTableValidations.FieldByName('id').AsString;
        if (vTableValidations.Locate('id', 'opening-hours')) then
        begin
          vTableMessage := TFDMemTable.Create(nil);
          try
            JsonToDataset(vTableMessage, '[' + vTableValidations.FieldByName('message').AsString + ']');
            vRestauranteStatus.FDescricao := vTableMessage.FieldByName('title').AsString;
            vRestauranteStatus.FDescricaoHorario := vTableMessage.FieldByName('subtitle').AsString;
          finally
            FreeAndNil(vTableMessage);
          end;
        end;
        if (vTableValidations.Locate('id', 'unavailabilities')) then
        begin
          vTableMessage := TFDMemTable.Create(nil);
          try
            JsonToDataset(vTableMessage, '[' + vTableValidations.FieldByName('message').AsString + ']');
            vRestauranteStatus.FDescricao := vTableMessage.FieldByName('description').AsString;
            vRestauranteStatus.FDescricaoHorario := vTableMessage.FieldByName('subtitle').AsString;
          finally
            FreeAndNil(vTableMessage);
          end;
        end;
      finally
        FreeAndNil(vTableValidations);
      end;
    finally
      FreeAndNil(vTableRaiz);
    end;

    Result := vRestauranteStatus;
  end
  else
    raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);
end;

function ExcluirInterrupcao(pID: String): Boolean;
begin
  Result := False;
  if (Length(Trim(pID)) = 0) then
    raise Exception.Create('ID de Interrupção não encontrado');
  if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
    raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

  Result := DMIFOOD.MyiFood.ExcluirInterrupcao(pID);

end;

function ExcluirInterrupcoesSelecionadas(pRegistros: TCxGridDBTableView): Boolean;
var
  vValue: Variant;
  I: Integer;
begin
  Result := False;
  if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
    raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

  FrmSplash := TFrmSplash.Create(nil, 'Excluíndo interrupções', 'E', true);
  try
    FrmSplash.pbProgresso.Position := 0;
    FrmSplash.pbProgresso.Properties.Max := pRegistros.Controller.SelectedRecordCount;
    FrmSplash.pbProgresso.Properties.Min := 1;

    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      vValue    := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('id').Index];
      Result := DMIFOOD.MyiFood.ExcluirInterrupcao(String(vValue));

      FrmSplash.pbProgresso.Position := i + 1;
      FrmSplash.pbProgresso.Refresh;

      if not(Result ) then
        Exit;
    end;
  finally
    FreeAndNil(FrmSplash);
  end;
end;

procedure ListarInterrupcoes();
var
  vTemp: String;
begin
  if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
    raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

  if DMIFOOD.MyiFood.ListarInterrupcoes() then
  begin
    vTemp := DMIFOOD.MyiFood.GetRetorno;
    FrmPrincipal.mCardapio.Lines.Add(vTemp);
  end
  else
    raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);

  JsonToDataset(DMIFOOD.fdmtbInterrupcoes, vTemp);
  DMIFOOD.fdmtbInterrupcoes.First;
end;

function IncluirInterrupcao(pMotivo: String; pDataInicial, pDataFinal: TDateTime): Boolean;
var
  aStringList: TStringlist;
begin
  aStringList := TStringlist.Create;
  try
    // Envia o evento de ACK passando todos os Id's que estão no dataset atual
    if DMIFOOD.MyiFood.InterrupcaoAdicionar(pMotivo, pDataInicial, pDataFinal) then
      Result := True
    else
    begin
      Result := False;
    end;
  finally
    aStringList.Free;
  end;
end;

{$ENDREGION 'Restaurante'}

{$REGION 'Categorias'}
procedure ListarCatalogo();
var
  vTemp: String;
begin
  if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
    raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

  if DMIFOOD.MyiFood.CardapioCatalogoListar() then
  begin
    vTemp := DMIFOOD.MyiFood.GetRetorno;
    FrmPrincipal.mCardapio.Lines.Add(vTemp);
  end
  else
    raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);

  JsonToDataset(DMIFOOD.fdmtbCatalogo, vTemp);
  DMIFOOD.fdmtbCatalogo.First;
end;

procedure ListarCategoria();
var
  vTemp: String;
begin
  if Trim(DMIFOOD.fdmtbCatalogocatalogId.AsString) = '' then
    raise Exception.Create('Falta selecionar o catálogo');

  if DMIFOOD.MyiFood.CardapioCategoriaListar(DMIFOOD.fdmtbCatalogocatalogId.AsString, '') then
  begin
    vTemp := DMIFOOD.MyiFood.GetRetorno;
    FrmPrincipal.mCardapio.Lines.Add(vTemp);
  end
  else
    raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);

   JsonToDataset(DMIFOOD.fdmtbCategorias, vTemp);
end;

procedure AlterarIDGrupo(pGrupo: Integer; pId: String);
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add(' update tb_prod_grupo set PGRU_ID_IFOOD = :PGRU_ID_IFOOD ');
    fdQuery.SQL.Add(' where PGRU_ID = :PGRU_ID ');

    fdQuery.ParamByName('PGRU_ID').AsInteger := pGrupo;
    fdQuery.ParamByName('PGRU_ID_IFOOD').AsString := pId;
    fdQuery.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

function AdicionarCategorias(): Boolean;
var
  Name, ExternalCode, Order, status: string;
  ok, vRetorno: Boolean;
  vRetornoJson: String;
  sfStatus: TiFoodStatus;
  Query: TFDQuery;
  fdmtbRetorno: TFDMemTable;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIFOOD.fdtrnsIFOOD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                            ');
    Query.SQL.Add('      TB_PROD_GRUPO.*      ');
    Query.SQL.Add('  from TB_PROD_GRUPO       ');
    Query.SQL.Add('  where                           ');
    Query.SQL.Add('   (TB_PROD_GRUPO.PGRU_IFOOD = ''S'') ');
    Query.Open;

    Query.First;
    while not(Query.Eof) do
    begin
      Name := Query.FieldByName('pgru_descricao').AsString;
      ExternalCode := Query.FieldByName('pgru_id').AsString;
      Order := Query.FieldByName('pgru_ordem_touch').AsString;
      if Query.FieldByName('pgru_exibir_touch').AsString = 'S' then
        status := 'AVAILABLE'
      else
        status := 'UNAVAILABLE';
      sfStatus := StrToStatusNome(ok, status);

      DMIFOOD.fdmtbCategorias.Locate('ExternalCode', ExternalCode);
      vRetorno := False;

      if (DMIFOOD.fdmtbCategoriasid.AsString <> EmptyStr) then
      begin
        DMIFOOD.MyiFood.CardapioCategoriaAlterar(DMIFOOD.fdmtbCatalogocatalogId.AsString, DMIFOOD.fdmtbCategoriasid.AsString,
                                                  Name, ExternalCode, StrToIntDef(Order, 0), sfStatus, ctPadrao);
      end
      else
        vRetorno := DMIFOOD.MyiFood.CardapioCategoriaAdicionar(DMIFOOD.fdmtbCatalogocatalogId.AsString,
                                                    Name, ExternalCode, StrToIntDef(Order, 0), sfStatus, ctPadrao);

      if vRetorno then
        FrmPrincipal.mCardapio.Lines.Add('Categoria ' + ExternalCode + '-' + Name + ' adicionada com sucesso')
      else
      begin
        // se deu erro de duplicidade
        if (DMIFOOD.MyiFood.RetornoUltReq.Codigo = 409) then
        begin
          DMIFOOD.fdmtbCategorias.Locate('ExternalCode', ExternalCode);
          if (DMIFOOD.fdmtbCategoriasid.AsString <> EmptyStr) then
            DMIFOOD.MyiFood.CardapioCategoriaAlterar(DMIFOOD.fdmtbCatalogocatalogId.AsString, DMIFOOD.fdmtbCategoriasid.AsString,
                                                      Name, ExternalCode, StrToIntDef(Order, 0), sfStatus, ctPadrao);
        end
        else
          FrmPrincipal.mCardapio.Lines.Add('Categoria ' + ExternalCode + '-' + Name + ' Erro:' + DMIFOOD.MyiFood.GetRetorno);
      end;

      if (vRetorno) then
      begin
        fdmtbRetorno:= TFDMemTable.Create(nil);
        try
          vRetornoJson := DMIFOOD.MyiFood.GetRetorno;
          JsonToDataset(fdmtbRetorno, '[' + vRetornoJson + ']');
          UClassIfood.AlterarIDGrupo(query.FieldByName('pgru_id').AsInteger, fdmtbRetorno.FieldByName('id').AsString);
        finally
          FreeAndNil(fdmtbRetorno);
        end;
      end;

      Query.next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function ExcluirCategoria(): Boolean;
begin
  DMIFOOD.fdmtbCategorias.DisableControls;
  try
    if DMIFOOD.MyiFood.CardapioCategoriaExcluir(DMIFOOD.fdmtbCatalogocatalogId.AsString,
                                                DMIFOOD.fdmtbCategoriasid.AsString) then
      FrmPrincipal.mCardapio.Lines.Add('Categoria ' + DMIFOOD.fdmtbCategoriasname.AsString + ' excluída com sucesso')
    else
      raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);
  finally
    DMIFOOD.fdmtbCategorias.EnableControls;
  end;
end;

function ExcluirTodasCategorias(): Boolean;
begin
  FrmSplash := TFrmSplash.Create(nil, 'Excluindo categorias', 'V');
  DMIFOOD.fdmtbCategorias.DisableControls;
  try
    DMIFOOD.fdmtbCategorias.First;
    while not(DMIFOOD.fdmtbCategorias.Eof) do
    begin
      if DMIFOOD.MyiFood.CardapioCategoriaExcluir(DMIFOOD.fdmtbCatalogocatalogId.AsString,
                                                DMIFOOD.fdmtbCategoriasid.AsString) then
        FrmPrincipal.mCardapio.Lines.Add('Categoria ' + DMIFOOD.fdmtbCategoriasname.AsString + ' excluída com sucesso')
      else
        raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);
      DMIFOOD.fdmtbCategorias.Next;
    end;
  finally
    FreeAndNil(FrmSplash);
    DMIFOOD.fdmtbCategorias.EnableControls;
  end;
end;

{$ENDREGION}

{$REGION 'Produtos'}
procedure AlterarIDProduto(pProduto: Integer; pId: String);
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add(' update tb_produto set PRD_ID_IFOOD = :PRD_ID_IFOOD ');
    fdQuery.SQL.Add(' where PRD_ID = :PRD_ID ');

    fdQuery.ParamByName('PRD_ID').AsInteger := pProduto;
    fdQuery.ParamByName('PRD_ID_IFOOD').AsString := pId;
    fdQuery.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

function AdicionarProdutos(): Boolean;
var
  Name, Description, ExternalCode, PathImage, ExternalCodeCategory,
  status, Unid, IdGrupoIfood: string;
  PriceOriginal, Price: Currency;
  ok, vVinculado, vAlterar: Boolean;
  sfStatus: TiFoodStatus;
  Query: TFDQuery;
  fdmtbRetornoProduto: TFDMemTable;
  vIdProduto: String;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIFOOD.fdtrnsIFOOD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                            ');
    Query.SQL.Add('      TB_PRODUTO.PRD_EMPRESA,     ');
    Query.SQL.Add('      TB_PRODUTO.PRD_STATUS,      ');
    Query.SQL.Add('      TB_PRODUTO.PRD_ID,          ');
    Query.SQL.Add('      TB_PRODUTO.PRD_IMAGEM,      ');
    Query.SQL.Add('      TB_PRODUTO.PRD_DESCRICAO,   ');
    Query.SQL.Add('      TB_PRODUTO.PRD_GRUPO,       ');
    Query.SQL.Add('      TB_PRODUTO.PRD_SUBGRUPO,    ');
    Query.SQL.Add('      TB_PRODUTO.PRD_UN_VENDA,    ');
    Query.SQL.Add('      TB_PRODUTO.PRD_PRECO_VENDA as preco_atual,                           ');
    Query.SQL.Add('      TB_PROD_GRUPO.PGRU_ID_IFOOD,                                         ');
    Query.SQL.Add('      round((case when :tabela > 0 then                                    ');
    Query.SQL.Add('               case when coalesce(tb_tabela_preco_item.tbp_preco_venda, 0) > 0 then           ');
    Query.SQL.Add('                    tb_tabela_preco_item.tbp_preco_venda                                      ');
    Query.SQL.Add('                    when coalesce(tb_tabela_preco.tbp_desconto_acrescimo, 0) > 0 then         ');
    Query.SQL.Add('                    iif(tb_tabela_preco.tbp_tipo = ''D'', (TB_PRODUTO.PRD_PRECO_VENDA - TB_PRODUTO.PRD_PRECO_VENDA * tb_tabela_preco.tbp_desconto_acrescimo / 100), ');
    Query.SQL.Add('                                                        (TB_PRODUTO.PRD_PRECO_VENDA + TB_PRODUTO.PRD_PRECO_VENDA * tb_tabela_preco.tbp_desconto_acrescimo / 100)  ');
    Query.SQL.Add('                    )                                                                                                                                             ');
    Query.SQL.Add('                    else TB_PRODUTO.PRD_PRECO_VENDA                                                                                                               ');
    Query.SQL.Add('                end                                                                                                                                               ');
    Query.SQL.Add('               else TB_PRODUTO.PRD_PRECO_VENDA                                                                                                                    ');
    Query.SQL.Add('      end), 2) as PRD_PRECO_VENDA,                                                                                                                                ');
    Query.SQL.Add('      tb_tabela_preco_item.tbp_preco_venda,                                                                                                                       ');
    Query.SQL.Add('      tb_tabela_preco.tbp_descricao,                                                                                                                              ');
    Query.SQL.Add('      tb_tabela_preco.tbp_tipo,                                                                                                                                   ');
    Query.SQL.Add('      tb_tabela_preco.tbp_desconto_acrescimo,                                                                                                                     ');
    Query.SQL.Add('      REPLACE( TB_PRODUTO.PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO                                                                 ');
    Query.SQL.Add('  from TB_PRODUTO                                                                                                                                                 ');
    Query.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                                                                               ');
    Query.SQL.Add('    left outer join tb_tabela_preco_item on (tb_tabela_preco_item.tbp_tabela_preco = :tabela) and (tb_produto.prd_id = tb_tabela_preco_item.tbp_produto)          ');
    Query.SQL.Add('    left outer join tb_tabela_preco on (tb_tabela_preco.tbp_id = :tabela)                                                                                         ');
    Query.SQL.Add('  where                                                                                                                                                           ');
    Query.SQL.Add('   (TB_PRODUTO.PRD_IFOOD = ''S'')        ');
    Query.SQL.Add('  and (tb_prod_grupo.PGRU_IFOOD = ''S'') ');
    Query.SQL.Add('  and (TB_PRODUTO.PRD_STATUS <> ''I'')        ');
    Query.ParamByName('tabela').AsInteger := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.Asinteger;
    Query.Open;

    Query.First;
    while not query.Eof do
    begin
      Name := query.FieldByName('PRD_DESCRICAO').AsString;
      Description := query.FieldByName('PRD_OBSERVACAO').AsString;
      ExternalCode := query.FieldByName('PRD_ID').AsString;
      IdGrupoIfood := query.FieldByName('PGRU_ID_IFOOD').AsString;
      if (query.FieldByName('PRD_IMAGEM').AsString <> EmptyStr) then
      begin
        PathImage := ExtractFilePath(Application.ExeName) + query.FieldByName('PRD_ID').AsString + '.jpg';
        TBlobField(query.FieldByName('PRD_IMAGEM')).SaveToFile(PathImage);
      end
      else
        PathImage := '';
      PriceOriginal := query.FieldByName('PRD_PRECO_VENDA').AsCurrency ; //StringReplace(query.FieldByName('PRD_PRECO_VENDA').AsString, ',', '.', []);
      Price := query.FieldByName('PRD_PRECO_VENDA').AsCurrency ; //StringReplace(query.FieldByName('PRD_PRECO_VENDA').AsString, ',', '.', []);
      status := 'AVAILABLE'; // UNAVAILABLE
      sfStatus := StrToStatusNome(ok, status);
      Unid := query.FieldByName('PRD_UN_VENDA').AsString;
      ExternalCodeCategory := query.FieldByName('PRD_GRUPO').AsString;

      if DMIFOOD.MyiFood.CardapioItemAdicionar(Name, Description, ExternalCode, PathImage, sfStatus) then
      begin

        FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name + ' alterado com sucesso');

        fdmtbRetornoProduto:= TFDMemTable.Create(nil);
        try
          JsonToDataset(fdmtbRetornoProduto, '[' + DMIFOOD.MyiFood.GetRetorno + ']');
          vIdProduto := fdmtbRetornoProduto.FieldByName('id').AsString;
          UClassIfood.AlterarIDProduto(query.FieldByName('PRD_ID').AsInteger, fdmtbRetornoProduto.FieldByName('id').AsString);
          if (fdmtbRetornoProduto.FieldByName('id').AsString <> EmptyStr) then
          begin
            if (IdGrupoIfood <> EmptyStr) then
            begin

              vVinculado := DMIFOOD.MyiFood.CardapioCategoriaLinkarItem(IdGrupoIfood,
                                                                        fdmtbRetornoProduto.FieldByName('id').AsString,
                                                                        Query.recno,
                                                                        Price,
                                                                        sfStatus);
            end;
          end;
        finally
          FreeAndNil(fdmtbRetornoProduto);
        end;

        if vVinculado then
          FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + ' vinculado a categoria ' + ExternalCodeCategory + 'com sucesso')
        else
        if (DMIFOOD.MyiFood.RetornoUltReq.Codigo = 409) then
        begin
          if (IdGrupoIfood <> EmptyStr) and (vIdProduto <> EmptyStr) then
          begin
            DMIFOOD.MyiFood.CardapioItemAlterar(vIdProduto, Name, Description, ExternalCode, PathImage, sfStatus);
            if (IdGrupoIfood <> EmptyStr) then
            begin
              vAlterar := DMIFOOD.MyiFood.CardapioCategoriaLinkarItemAlterar(IdGrupoIfood,
                                                                        vIdProduto,
                                                                        Query.recno,
                                                                        Price,
                                                                        sfStatus);
              if not(vAlterar) then
                FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name + ' Erro ao vincular: ' + DMIFOOD.MyiFood.GetRetorno);
            end;
          end;
        end
        else
          FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name + ' Erro ao vincular: ' + DMIFOOD.MyiFood.GetRetorno);
      end
      else
      begin
        FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name + ' Erro ao adicionar: ' + DMIFOOD.MyiFood.GetRetorno);
      end;



      query.next;
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function AtualizarProdutos(): Boolean;
var
  Name, Description, ExternalCode, PathImage, ExternalCodeCategory:String;
  PriceOriginal, Price: Double;
    status: string;
  ok: Boolean;
  sfStatus: TiFoodStatus;
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIFOOD.fdtrnsIFOOD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                            ');
    Query.SQL.Add('      TB_PRODUTO.PRD_EMPRESA,     ');
    Query.SQL.Add('      TB_PRODUTO.PRD_STATUS,      ');
    Query.SQL.Add('      TB_PRODUTO.PRD_ID,          ');
    Query.SQL.Add('      TB_PRODUTO.PRD_IMAGEM,      ');
    Query.SQL.Add('      TB_PRODUTO.PRD_DESCRICAO,   ');
    Query.SQL.Add('      TB_PRODUTO.PRD_GRUPO,       ');
    Query.SQL.Add('      TB_PRODUTO.PRD_SUBGRUPO,    ');
    Query.SQL.Add('      TB_PRODUTO.PRD_UN_VENDA,    ');
    Query.SQL.Add('      TB_PRODUTO.PRD_PRECO_VENDA as preco_atual,                                              ');
    Query.SQL.Add('      round((case when :tabela > 0 then                                    ');
    Query.SQL.Add('               case when coalesce(tb_tabela_preco_item.tbp_preco_venda, 0) > 0 then           ');
    Query.SQL.Add('                    tb_tabela_preco_item.tbp_preco_venda                                      ');
    Query.SQL.Add('                    when coalesce(tb_tabela_preco.tbp_desconto_acrescimo, 0) > 0 then         ');
    Query.SQL.Add('                    iif(tb_tabela_preco.tbp_tipo = ''D'', (TB_PRODUTO.PRD_PRECO_VENDA - TB_PRODUTO.PRD_PRECO_VENDA * tb_tabela_preco.tbp_desconto_acrescimo / 100), ');
    Query.SQL.Add('                                                        (TB_PRODUTO.PRD_PRECO_VENDA + TB_PRODUTO.PRD_PRECO_VENDA * tb_tabela_preco.tbp_desconto_acrescimo / 100)  ');
    Query.SQL.Add('                    )                                                                                                                                             ');
    Query.SQL.Add('                    else TB_PRODUTO.PRD_PRECO_VENDA                                                                                                               ');
    Query.SQL.Add('                end                                                                                                                                               ');
    Query.SQL.Add('               else TB_PRODUTO.PRD_PRECO_VENDA                                                                                                                    ');
    Query.SQL.Add('      end), 2) as PRD_PRECO_VENDA,                                                                                                                                ');
    Query.SQL.Add('      tb_tabela_preco_item.tbp_preco_venda,                                                                                                                       ');
    Query.SQL.Add('      tb_tabela_preco.tbp_descricao,                                                                                                                              ');
    Query.SQL.Add('      tb_tabela_preco.tbp_tipo,                                                                                                                                   ');
    Query.SQL.Add('      tb_tabela_preco.tbp_desconto_acrescimo,                                                                                                                     ');
    Query.SQL.Add('      REPLACE( TB_PRODUTO.PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO                                                                 ');
    Query.SQL.Add('  from TB_PRODUTO                                                                                                                                                 ');
    Query.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                                                                               ');
    Query.SQL.Add('    left outer join tb_tabela_preco_item on (tb_tabela_preco_item.tbp_tabela_preco = :tabela) and (tb_produto.prd_id = tb_tabela_preco_item.tbp_produto)          ');
    Query.SQL.Add('    left outer join tb_tabela_preco on (tb_tabela_preco.tbp_id = :tabela)                                                                                         ');
    Query.SQL.Add('  where                                                                                                                                                           ');
    Query.SQL.Add('   (TB_PRODUTO.PRD_IFOOD = ''S'')        ');
    Query.SQL.Add('  and (tb_prod_grupo.PGRU_IFOOD = ''S'') ');
    Query.ParamByName('tabela').AsInteger := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.Asinteger;


    Query.Open;
    Query.First;
    while not query.Eof do
    begin
      Name := query.FieldByName('PRD_DESCRICAO').AsString;
      Description := query.FieldByName('PRD_OBSERVACAO').AsString;
      ExternalCode := query.FieldByName('PRD_ID').AsString;
      if (query.FieldByName('PRD_IMAGEM').AsString <> EmptyStr) then
      begin
        PathImage := ExtractFilePath(Application.ExeName) + '\' + query.FieldByName('PRD_ID').AsString + '.jpg';
        TBlobField(query.FieldByName('PRD_IMAGEM')).SaveToFile(PathImage);
      end
      else
        PathImage := '';
      PriceOriginal := query.FieldByName('PRD_PRECO_VENDA').AsFloat;//StringReplace(query.FieldByName('PRD_PRECO_VENDA').AsString, ',', '.', []);
      Price := query.FieldByName('PRD_PRECO_VENDA').AsFloat;//query.FieldByName('PRD_PRECO_VENDA').AsString, ',', '.', []);
      status := iif((query.FieldByName('PRD_STATUS').AsString = 'I'), 'UNAVAILABLE', 'AVAILABLE'); // UNAVAILABLE
      sfStatus := StrToStatusNome(ok, status);
      ExternalCodeCategory := query.FieldByName('PRD_GRUPO').AsString;

//      if DMIFOOD.MyiFood.CardapioItemAlterar(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString, Name, Description,
//                                             ExternalCode, PathImage, PriceOriginal,
//                                            Price, sfStatus, sfStatus) then
//       FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name + ' alterado com sucesso')
//      else
//      begin
//        FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name + ' Erro:' + DMIFOOD.MyiFood.GetRetorno);
//      end;
//
//      if DMIFOOD.MyiFood.CardapioCategoriaLinkarItem(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString, ExternalCodeCategory, ExternalCode, Query.recno) then
//        FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + ' vinculado a categoria ' + ExternalCodeCategory + 'com sucesso')
//      else
//        FrmPrincipal.mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name + ' Erro:' + DMIFOOD.MyiFood.GetRetorno);

      query.next;
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function AttProduto(pProductID: String): Boolean;
var
  Name, Description, ExternalCode, PathImage, PriceOriginal, ExternalCodeCategory,
    status, IdGrupoIfood: string;
  Price: Currency;
  ok: Boolean;
  sfStatus: TiFoodStatus;
  Query: TFDQuery;
  vAlterar: Boolean;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIFOOD.fdtrnsIFOOD;
    Query.Close;
    Query.SQL.Clear;
       Query.SQL.Add('select                            ');
    Query.SQL.Add('      TB_PRODUTO.PRD_EMPRESA,     ');
    Query.SQL.Add('      TB_PRODUTO.PRD_STATUS,      ');
    Query.SQL.Add('      TB_PRODUTO.PRD_ID,          ');
    Query.SQL.Add('      TB_PRODUTO.PRD_IMAGEM,      ');
    Query.SQL.Add('      TB_PRODUTO.PRD_DESCRICAO,   ');
    Query.SQL.Add('      TB_PRODUTO.PRD_GRUPO,       ');
    Query.SQL.Add('      TB_PRODUTO.PRD_SUBGRUPO,    ');
    Query.SQL.Add('      TB_PRODUTO.PRD_UN_VENDA,    ');
    Query.SQL.Add('      TB_PRODUTO.PRD_PRECO_VENDA as preco_atual,                                              ');
    Query.SQL.Add('      TB_PROD_GRUPO.PGRU_ID_IFOOD,                                         ');
    Query.SQL.Add('      round((case when :tabela > 0 then                                    ');
    Query.SQL.Add('               case when coalesce(tb_tabela_preco_item.tbp_preco_venda, 0) > 0 then           ');
    Query.SQL.Add('                    tb_tabela_preco_item.tbp_preco_venda                                      ');
    Query.SQL.Add('                    when coalesce(tb_tabela_preco.tbp_desconto_acrescimo, 0) > 0 then         ');
    Query.SQL.Add('                    iif(tb_tabela_preco.tbp_tipo = ''D'', (TB_PRODUTO.PRD_PRECO_VENDA - TB_PRODUTO.PRD_PRECO_VENDA * tb_tabela_preco.tbp_desconto_acrescimo / 100), ');
    Query.SQL.Add('                                                        (TB_PRODUTO.PRD_PRECO_VENDA + TB_PRODUTO.PRD_PRECO_VENDA * tb_tabela_preco.tbp_desconto_acrescimo / 100)  ');
    Query.SQL.Add('                    )                                                                                                                                             ');
    Query.SQL.Add('                    else TB_PRODUTO.PRD_PRECO_VENDA                                                                                                               ');
    Query.SQL.Add('                end                                                                                                                                               ');
    Query.SQL.Add('               else TB_PRODUTO.PRD_PRECO_VENDA                                                                                                                    ');
    Query.SQL.Add('      end), 2) as PRD_PRECO_VENDA,                                                                                                                                ');
    Query.SQL.Add('      tb_tabela_preco_item.tbp_preco_venda,                                                                                                                       ');
    Query.SQL.Add('      tb_tabela_preco.tbp_descricao,                                                                                                                              ');
    Query.SQL.Add('      tb_tabela_preco.tbp_tipo,                                                                                                                                   ');
    Query.SQL.Add('      tb_tabela_preco.tbp_desconto_acrescimo,                                                                                                                     ');
    Query.SQL.Add('      REPLACE( TB_PRODUTO.PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO                                                                 ');
    Query.SQL.Add('  from TB_PRODUTO                                                                                                                                                 ');
    Query.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                                                                               ');
    Query.SQL.Add('    left outer join tb_tabela_preco_item on (tb_tabela_preco_item.tbp_tabela_preco = :tabela) and (tb_produto.prd_id = tb_tabela_preco_item.tbp_produto)          ');
    Query.SQL.Add('    left outer join tb_tabela_preco on (tb_tabela_preco.tbp_id = :tabela)                                                                                         ');
    Query.SQL.Add('  where                                                                                                                                                           ');
    Query.SQL.Add('   (TB_PRODUTO.PRD_ID_IFOOD = :id)        ');

    Query.ParamByName('id').AsString := pProductID;
    Query.ParamByName('tabela').Asinteger := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.Asinteger;
    Query.Open;
    Query.First;
    if (query.RecordCount > 0) then
    begin
      Name := query.FieldByName('PRD_DESCRICAO').AsString;
      Description := query.FieldByName('PRD_OBSERVACAO').AsString;
      ExternalCode := query.FieldByName('PRD_ID').AsString;
      IdGrupoIfood := query.FieldByName('PGRU_ID_IFOOD').AsString;
      if (query.FieldByName('PRD_IMAGEM').AsString <> EmptyStr) then
      begin
        PathImage := ExtractFilePath(Application.ExeName) + '\' + query.FieldByName('PRD_ID').AsString + '.jpg';
        TBlobField(query.FieldByName('PRD_IMAGEM')).SaveToFile(PathImage);
      end
      else
        PathImage := '';
      Price := query.FieldByName('PRD_PRECO_VENDA').AsCurrency;//StringReplace(query.FieldByName('PRD_PRECO_VENDA').AsString, ',', '.', []);
      status := iif((query.FieldByName('PRD_STATUS').AsString = 'I'), 'UNAVAILABLE', 'AVAILABLE'); // UNAVAILABLE
      sfStatus := StrToStatusNome(ok, status);
      ExternalCodeCategory := query.FieldByName('PRD_GRUPO').AsString;

      if (IdGrupoIfood <> EmptyStr) and (pProductID <> EmptyStr) then
      begin
        DMIFOOD.MyiFood.CardapioItemAlterar(pProductID, Name, Description, ExternalCode, PathImage, sfStatus);
        if (IdGrupoIfood <> EmptyStr) then
        begin
          vAlterar := DMIFOOD.MyiFood.CardapioCategoriaLinkarItemAlterar(IdGrupoIfood,
                                                                    pProductID,
                                                                    Query.recno,
                                                                    Price,
                                                                    sfStatus);
          if not(vAlterar) then
            raise Exception.Create('Item ' + ExternalCode + '-' + name + ' Erro ao vincular: ' + DMIFOOD.MyiFood.GetRetorno);
        end;
      end;

    end;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

{$ENDREGION}

{$REGION 'Complementos'}
procedure CarregarGruposOpcionais();
begin
  if DMIFOOD.MyiFood.CardapioGrupoOpcoesLista() then
  begin
    fdmtbGruposAdicionais := TFDMemTable.Create(nil);
    try
      JsonToDataset(fdmtbGruposAdicionais, '[' + DMIFOOD.MyiFood.GetRetorno + ']');
    finally
      FreeAndNil(fdmtbGruposAdicionais);
    end;
  end
  else
    FrmPrincipal.mCardapio.Lines.Add('Erro ao carregar grupos de opcionais: ' + DMIFOOD.MyiFood.GetRetorno);
end;

procedure ExcluirGruposAdicionais();
var
  vJson: String;
begin
  FrmSplash := TFrmSplash.Create(nil, 'Excluindo grupos adicionais', 'V');
  try
    if DMIFOOD.MyiFood.CardapioGrupoOpcoesLista() then
    begin
      fdmtbGruposAdicionais := TFDMemTable.Create(nil);
      try
        vJson := DMIFOOD.MyiFood.GetRetorno;
        JsonToDataset(fdmtbGruposAdicionais, vJson);
        if not(fdmtbGruposAdicionais.Active) then
          exit;

        fdmtbGruposAdicionais.First;
        while not(fdmtbGruposAdicionais.Eof) do
        begin
          if (fdmtbGruposAdicionais.FieldByName('id').AsString <> EmptyStr) then
            DMIFOOD.MyiFood.CardapioGrupoOpcoesExcluir(fdmtbGruposAdicionais.FieldByName('id').AsString);
          fdmtbGruposAdicionais.Next;
        end;
      finally
        FreeAndNil(fdmtbGruposAdicionais);
      end;
    end
    else
    begin
      FrmPrincipal.mCardapio.Lines.Add('Erro ao listar grupos de opcionais. Erro: ' + DMIFOOD.MyiFood.GetRetorno);
      raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);
    end;
  finally
    FreeAndNil(FrmSplash);
  end;
end;

procedure AlterarIDGrupoComplemento(pGrupo, pProduto: Integer; pId: String);
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add(' update tb_prod_grupo_compl set PGC_ID_IFOOD = :PGC_ID_IFOOD ');
    fdQuery.SQL.Add(' where PGC_GRUPO = :PGC_GRUPO   ');
    fdQuery.SQL.Add(' and PGC_PRODUTO = :PGC_PRODUTO ');

    fdQuery.ParamByName('PGC_GRUPO').AsInteger := pGrupo;
    fdQuery.ParamByName('PGC_PRODUTO').AsInteger := pProduto;
    fdQuery.ParamByName('PGC_ID_IFOOD').AsString := pId;
    fdQuery.ExecSQL;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

procedure AlterarIDComplemento(pComplemento: Integer; pId: String);
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add(' update tb_complemento set COM_ID_IFOOD = :COM_ID_IFOOD ');
    fdQuery.SQL.Add(' where COM_ID = :COM_ID ');

    fdQuery.ParamByName('COM_ID').AsInteger := pComplemento;
    fdQuery.ParamByName('COM_ID_IFOOD').AsString := pId;
    fdQuery.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

procedure AlterarIDModoPreparo(pModoPreparo: Integer; pId: String);
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add(' update tb_modo_preparado set MDP_ID_IFOOD = :MDP_ID_IFOOD ');
    fdQuery.SQL.Add(' where MDP_ID = :MDP_ID ');

    fdQuery.ParamByName('MDP_ID').AsInteger := pModoPreparo;
    fdQuery.ParamByName('MDP_ID_IFOOD').AsString := pId;
    fdQuery.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

function AdicionarComplementosProduto(): Boolean;
var
  Name, QuantMin, QuantMax, Sequence, CodeComplemento, status, PathImage: string;
  ok: Boolean;
  sfStatus: TiFoodStatus;
  Query: TFDQuery;
  fdmtbRetornoProduto: TFDMemTable;
begin
  FrmSplash := TFrmSplash.Create(nil, 'Adicionando complementos produto', 'V');
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIFOOD.fdtrnsIFOOD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('   select distinct * from                                                                                 ');
    Query.SQL.Add('   ( select tb_prod_complemento.pco_produto,                                                              ');
    Query.SQL.Add('            tb_prod_complemento.pco_complemento as complemento,                                           ');
    Query.SQL.Add('            tb_complemento.com_tipo as tipo,                                                              ');
    Query.SQL.Add('            tb_complemento.com_status as status,                                                          ');
    Query.SQL.Add('            tb_complemento.com_descricao as descricao,                                                    ');
    Query.SQL.Add('            tb_complemento.com_imagem as imagem                                                           ');
    Query.SQL.Add('     from TB_PROD_COMPLEMENTO                                                                             ');
    Query.SQL.Add('       inner join tb_complemento on tb_complemento.com_id = tb_prod_complemento.pco_complemento           ');
    Query.SQL.Add('       inner join tb_produto on tb_prod_complemento.pco_produto = tb_produto.prd_id                       ');
    Query.SQL.Add('       inner join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                         ');
    Query.SQL.Add('     where                                                                                                ');
    Query.SQL.Add('       tb_produto.prd_ifood = ''S''                                                                       ');
    Query.SQL.Add('    and (tb_prod_grupo.pgru_ifood = ''S'')                                                                ');
    Query.SQL.Add('       union all                                                                                          ');
    Query.SQL.Add('     select                                                                                               ');
    Query.SQL.Add('            tb_prod_modo_preparo.prmp_produto,                                                            ');
    Query.SQL.Add('            tb_prod_modo_preparo.prmp_modo_preparo as complemento,                                        ');
    Query.SQL.Add('            ''M'' as tipo,                                                                                ');
    Query.SQL.Add('            ''A'' as status,                                                                              ');
    Query.SQL.Add('            tb_modo_preparado.mdp_descricao as descricao,                                                 ');
    Query.SQL.Add('            '''' as imagem                                                                                ');
    Query.SQL.Add('     from tb_prod_modo_preparo                                                                            ');
    Query.SQL.Add('       inner join tb_modo_preparado on tb_modo_preparado.mdp_id = tb_prod_modo_preparo.prmp_modo_preparo  ');
    Query.SQL.Add('       inner join tb_produto on tb_prod_modo_preparo.prmp_produto = tb_produto.prd_id                     ');
    Query.SQL.Add('       inner join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                         ');
    Query.SQL.Add('     where                                                                                                ');
    Query.SQL.Add('       tb_produto.prd_ifood = ''S''                                                                       ');
    Query.SQL.Add('    and (tb_prod_grupo.pgru_ifood = ''S'')                                                                ');
    Query.SQL.Add('   )                                                                                                      ');
    Query.SQL.Add('   order by  iif(tipo = ''M'', 0, 1), descricao                                                           ');

    Query.Open;
    Query.First;
    while not query.Eof do
    begin
      Name := query.FieldByName('descricao').AsString;
      status := 'AVAILABLE'; // UNAVAILABLE
      sfStatus := StrToStatusNome(ok, status);
      if query.FieldByName('tipo').AsString = 'A' then
        CodeComplemento := 'A' + query.FieldByName('complemento').AsString;

      if query.FieldByName('tipo').AsString = 'R' then
        CodeComplemento := 'R' + query.FieldByName('complemento').AsString;

      if query.FieldByName('tipo').AsString = 'M' then
        CodeComplemento := 'M' + query.FieldByName('complemento').AsString;

      if (query.FieldByName('imagem').AsString <> EmptyStr) then
      begin
        PathImage := ExtractFilePath(Application.ExeName) + '\' + CodeComplemento + '.jpg';
        TBlobField(query.FieldByName('imagem')).SaveToFile(PathImage);
      end
      else
        PathImage := '';

      if DMIFOOD.MyiFood.CardapioItemAdicionar(Name, '', CodeComplemento, PathImage, sfStatus) then
      begin
        FrmPrincipal.mCardapio.Lines.Add('Item ' + CodeComplemento + '-' + name + ' alterado com sucesso');

        fdmtbRetornoProduto:= TFDMemTable.Create(nil);
        try
          JsonToDataset(fdmtbRetornoProduto, '[' + DMIFOOD.MyiFood.GetRetorno + ']');
          if query.FieldByName('tipo').AsString = 'M' then
            UClassIfood.AlterarIDModoPreparo(query.FieldByName('complemento').AsInteger, fdmtbRetornoProduto.FieldByName('id').AsString)
          else
            UClassIfood.AlterarIDComplemento(query.FieldByName('complemento').AsInteger, fdmtbRetornoProduto.FieldByName('id').AsString);
        finally
          FreeAndNil(fdmtbRetornoProduto);
        end;

      end
      else
      begin
        FrmPrincipal.mCardapio.Lines.Add('Item ' + CodeComplemento + '-' + name + ' Erro ao adicionar: ' + DMIFOOD.MyiFood.GetRetorno);
      end;
      query.next;
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
    FreeAndNil(FrmSplash);
  end;
end;

function AdicionarGrupoComplementos(): Boolean;
var
  vNome: String;
  vOrdem: Integer;
  Query: TFDQuery;
  fdmtbRetorno: TFDMemTable;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIFOOD.fdtrnsIFOOD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('    select distinct                                                                                  ');
    Query.SQL.Add('          tb_prod_grupo_compl.pgc_produto as produto,                                                ');
    Query.SQL.Add('          tb_prod_grupo_compl.pgc_grupo as grupo,                                                    ');
    Query.SQL.Add('          tb_grupo_complemento.grc_descricao as descricao,                                           ');
    Query.SQL.Add('          coalesce(tb_grupo_complemento.GRC_ORDEM, 0) as ordem                                       ');
    Query.SQL.Add('   from tb_prod_grupo_compl                                                                          ');
    Query.SQL.Add('     inner join tb_grupo_complemento on tb_grupo_complemento.grc_id = tb_prod_grupo_compl.pgc_grupo  ');
    Query.SQL.Add('     inner join tb_produto on tb_prod_grupo_compl.pgc_produto = tb_produto.prd_id                    ');
    Query.SQL.Add('     inner join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                      ');
    Query.SQL.Add('   where                                                                                             ');
    Query.SQL.Add('     tb_produto.prd_ifood = ''S''                                                                    ');
    Query.SQL.Add('  and (tb_prod_grupo.pgru_ifood = ''S'')                                                             ');
    Query.SQL.Add('  and tb_prod_grupo_compl.pgc_produto > 0                                                            ');
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      vNome  := Query.FieldByName('descricao').AsString;
      vOrdem := Query.FieldByName('ordem').AsInteger;
      if DMIFOOD.MyiFood.CardapioGrupoOpcoesAdicionar(vNome) then
      begin
        FrmPrincipal.mCardapio.Lines.Add('Grupo de Opcionais ' +  vNome + ' adicionado com sucesso!');
        fdmtbRetorno:= TFDMemTable.Create(nil);
        try
          JsonToDataset(fdmtbRetorno, '[' + DMIFOOD.MyiFood.GetRetorno + ']');
          UClassIfood.AlterarIDGrupoComplemento(query.FieldByName('grupo').AsInteger,
                                                query.FieldByName('produto').AsInteger,
                                                fdmtbRetorno.FieldByName('id').AsString);
        finally
          FreeAndNil(fdmtbRetorno);
        end;
      end
      else
        FrmPrincipal.mCardapio.Lines.Add('Grupo de Opcionais ' + vNome + ' Erro: ' + DMIFOOD.MyiFood.GetRetorno);

      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;

end;

function AdicionarComplementos(): Boolean;
var
  vNomeGrupo, vDescricao, vGrupoId, vPreco, vStatus, vGrupoControle: string;
  vMin, vMax, vOrderGroup, vOrdemComp, vProdutoControle: Integer;
  ok, vVinculado: Boolean;
  sfStatus: TiFoodStatus;
  Query: TFDQuery;
  fdmtbRetorno: TFDMemTable;
  vIdGrupo, vIdModoPreparo, vIdComp: String;
  vAdicionouModoPreparo: Boolean;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIFOOD.fdtrnsIFOOD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select * from                                                                                           ');
    Query.SQL.Add(' ( select tb_prod_complemento.pco_produto as produto,                                                    ');
    Query.SQL.Add('          tb_prod_complemento.pco_complemento as complemento,                                            ');
    Query.SQL.Add('          tb_complemento.com_tipo as tipo,                                                               ');
    Query.SQL.Add('          tb_complemento.com_status as status,                                                           ');
    Query.SQL.Add('          tb_complemento.com_descricao as descricao,                                                     ');
    Query.SQL.Add('          tb_complemento.com_valor as preco,                                                             ');
    Query.SQL.Add('          tb_complemento.com_id_ifood as id_complemento,                                                 ');
    Query.SQL.Add('          tb_prod_grupo_compl.pgc_id_ifood as id_grupo,                                                  ');
    Query.SQL.Add('          tb_produto.prd_id_ifood as id_produto,                                                         ');
    Query.SQL.Add('          tb_grupo_complemento.grc_min as grc_min,                                                       ');
    Query.SQL.Add('          tb_grupo_complemento.grc_max as grc_max,                                                       ');
    Query.SQL.Add('          tb_grupo_complemento.grc_ordem as ordem                                                        ');
    Query.SQL.Add('   from TB_PROD_COMPLEMENTO                                                                              ');
    Query.SQL.Add('     inner join tb_prod_grupo_compl on (tb_prod_grupo_compl.pgc_produto = tb_prod_complemento.pco_produto) ');
    Query.SQL.Add('                                   and (tb_prod_grupo_compl.pgc_grupo = tb_prod_complemento.pco_grupo)   ');
    Query.SQL.Add('     inner join tb_grupo_complemento on tb_grupo_complemento.grc_id = tb_prod_complemento.pco_grupo      ');
    Query.SQL.Add('     inner join tb_complemento on tb_complemento.com_id = tb_prod_complemento.pco_complemento            ');
    Query.SQL.Add('     inner join tb_produto on tb_prod_complemento.pco_produto = tb_produto.prd_id                        ');
    Query.SQL.Add('     inner join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                          ');
    Query.SQL.Add('   where                                                                                                 ');
    Query.SQL.Add('     tb_produto.prd_ifood = ''S''                                                                        ');
    Query.SQL.Add('  and (tb_prod_grupo.pgru_ifood = ''S'')                                                                 ');
    Query.SQL.Add('     union all                                                                                           ');
    Query.SQL.Add('   select tb_prod_modo_preparo.prmp_produto as produto,                                                  ');
    Query.SQL.Add('          tb_prod_modo_preparo.prmp_modo_preparo as complemento,                                         ');
    Query.SQL.Add('          ''M'' as tipo,                                                                                 ');
    Query.SQL.Add('          ''A'' as status,                                                                               ');
    Query.SQL.Add('          tb_modo_preparado.mdp_descricao as descricao,                                                  ');
    Query.SQL.Add('          0 as preco,                                                                                    ');
    Query.SQL.Add('          tb_modo_preparado.mdp_id_ifood as id_complemento,                                              ');
    Query.SQL.Add('          ''M'' as id_grupo,                                                                             ');
    Query.SQL.Add('          tb_produto.prd_id_ifood as id_produto,                                                         ');
    Query.SQL.Add('          1 as grc_min,                                                                                  ');
    Query.SQL.Add('          1 as grc_max,                                                                                  ');
    Query.SQL.Add('          0 as ordem                                                                                     ');
    Query.SQL.Add('   from tb_prod_modo_preparo                                                                             ');
    Query.SQL.Add('     inner join tb_modo_preparado on tb_modo_preparado.mdp_id = tb_prod_modo_preparo.prmp_modo_preparo   ');
    Query.SQL.Add('     inner join tb_produto on tb_prod_modo_preparo.prmp_produto = tb_produto.prd_id                      ');
    Query.SQL.Add('     inner join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                          ');
    Query.SQL.Add('   where                                                                                                 ');
    Query.SQL.Add('     tb_produto.prd_ifood = ''S''                                                                        ');
    Query.SQL.Add('  and (tb_prod_grupo.pgru_ifood = ''S'')                                                                 ');
    Query.SQL.Add(' )                                                                                                       ');
    Query.SQL.Add(' order by produto, iif(tipo = ''M'', 0, 1), id_grupo, descricao                                          ');

    FrmSplash := TFrmSplash.Create(nil, 'Adicionando complementos', 'V');
    try
      Query.Open;
      vGrupoControle := '';
      vProdutoControle := 0;
      vOrdemComp := 0;
      vAdicionouModoPreparo := False;
      Query.First;
      while not query.Eof do
      begin
        // se trocou produto zera grupo controle
        if (vProdutoControle <> query.FieldByName('produto').AsInteger) then
        begin
          vProdutoControle := query.FieldByName('produto').AsInteger;
          vGrupoControle := '';
          vAdicionouModoPreparo := False;
        end;

        // adicionar grupo
        if (vGrupoControle <> query.FieldByName('id_grupo').AsString) then
        begin
          vGrupoControle := query.FieldByName('id_grupo').AsString;
          if (query.FieldByName('tipo').AsString = 'M') then
          begin
            if not(vAdicionouModoPreparo) then
            begin
              vNomeGrupo := 'Modo Preparo';
              vMin := 1;
              vMax := 1;
              vOrderGroup := 0;
              if DMIFOOD.MyiFood.CardapioGrupoOpcoesAdicionar(vNomeGrupo) then
              begin
                vAdicionouModoPreparo := True;
                FrmPrincipal.mCardapio.Lines.Add('Grupo de Modo Preparo adicionado com sucesso!');
                fdmtbRetorno:= TFDMemTable.Create(nil);
                try
                  JsonToDataset(fdmtbRetorno, '[' + DMIFOOD.MyiFood.GetRetorno + ']');
                  vIdModoPreparo := fdmtbRetorno.FieldByName('id').AsString;
                finally
                  FreeAndNil(fdmtbRetorno);
                end;
              end
              else
                FrmPrincipal.mCardapio.Lines.Add('Grupo de Modo Preparo. Erro: ' + DMIFOOD.MyiFood.GetRetorno);
            end;
            vIdGrupo := vIdModoPreparo;
          end
          else
          begin
            vMin := query.FieldByName('grc_min').AsInteger;
            vMax := query.FieldByName('grc_max').AsInteger;
            vOrderGroup := query.FieldByName('ordem').AsInteger;
            vIdGrupo := query.FieldByName('id_grupo').AsString;
          end;
          // Associar grupo e produto
          if DMIFOOD.MyiFood.CardapioProdutoLinkarGrupoOpcoes(vIdGrupo, query.FieldByName('id_produto').AsString, vMin, vMax, vOrderGroup) then
          begin
            FrmPrincipal.mCardapio.Lines.Add(vNomeGrupo + ' do produto '  +  query.FieldByName('id_produto').AsString + ' linkado com sucesso!');
          end
          else
            FrmPrincipal.mCardapio.Lines.Add(vNomeGrupo + ' do produto '  +  query.FieldByName('id_produto').AsString + '. Erro: ' + DMIFOOD.MyiFood.GetRetorno);
        end;

        vStatus := query.FieldByName('status').AsString;
        vIdComp := query.FieldByName('id_complemento').AsString;
        vDescricao := query.FieldByName('descricao').AsString;
        vPreco := StringReplace(query.FieldByName('preco').AsString, ',', '.', []);
        inc(vOrdemComp);

        if (vStatus <> 'I') then
          sfStatus := sfDisponivel
        else
          sfStatus := sfIndisponivel;

        // adicionar opção no grupo do produto
        if DMIFOOD.MyiFood.CardapioOpcaoAdicionar(vIdGrupo, vIdComp, StrToFloatDef(vPreco, 0), vOrdemComp, sfStatus) then
        begin
          FrmPrincipal.mCardapio.Lines.Add('Opcional ' +  vDescricao + ' adicionado com sucesso!');
        end
        else
          FrmPrincipal.mCardapio.Lines.Add('Opcional ' + vDescricao + ' Erro: ' + DMIFOOD.MyiFood.GetRetorno);

        query.next;
      end;
    finally
      FreeAndNil(FrmSplash);
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

{$ENDREGION}

procedure JsonToDataset(aDataset : TDataSet; aJSON : string);
var
  JObj: TJSONArray;
  vConv : TCustomJSONDataSetAdapter;
begin
  if (aJSON = EmptyStr) then
  begin
    Exit;
  end;

  JObj := TJSONObject.ParseJSONValue(aJSON) as TJSONArray;
  vConv := TCustomJSONDataSetAdapter.Create(Nil);

  try
    vConv.Dataset := aDataset;
    vConv.UpdateDataSet(JObj);
  finally
    vConv.Free;
    JObj.Free;
  end;
end;

procedure addField(tabela: TFDMemTable; pNome, pTipo: String);
var
  fieldTemp : TField;
begin
  if (pTIPO = 'BLOB') then
  begin
    fieldTemp := TWideMemoField.Create(nil);
    fieldTemp.Size := 999999999;
  end
  else
  if (pTIPO = 'WIDEMEMO') then
  begin
    fieldTemp := TWideMemoField.Create(nil);
    fieldTemp.Size := 999999999;
  end
  else
  if (pTIPO = 'INTEGER') then
    fieldTemp := TIntegerField.Create(nil)
  else
  begin
    fieldTemp := TWideMemoField.Create(nil);
    fieldTemp.Size := 999999999;
  end;

  fieldTemp.FieldName := pNome;
  fieldTemp.Name := tabela.Name + fieldTemp.FieldName;
  fieldTemp.Index := tabela.FieldCount;
  fieldTemp.DataSet := tabela;
end;

procedure ExcluirTodosProdutos();
var
  fdmtbProdutoTemp, fdmtbPaginas: TFDMemTable;
  vPagina: Integer;
  vJsonItens: String;

begin
  vPagina := 1;
  FrmSplash := TFrmSplash.Create(nil, 'Excluindo produtos', 'V');
  try
    while (vPagina <> 0) do
    begin
      if DMIFOOD.MyiFood.CardapioProdutoListar(vPagina, 200) then
      begin
        fdmtbPaginas:= TFDMemTable.Create(nil);
        fdmtbPaginas.FieldOptions.AutoCreateMode := acCombineAlways;
        addField(fdmtbPaginas, 'elements', 'BLOB');
        addField(fdmtbPaginas, 'count', 'INTEGER');
        fdmtbPaginas.FieldDefs.Update;

        JsonToDataset(fdmtbPaginas, '[' + DMIFOOD.MyiFood.GetRetorno + ']');
        try
          if (fdmtbPaginas.FieldByName('count').AsInteger = 0) then
          begin
            vPagina := 0;
          end
          else
          begin
            fdmtbProdutoTemp:= TFDMemTable.Create(nil);
            try
              vJsonItens := fdmtbPaginas.FieldByName('elements').AsString;
              JsonToDataset(fdmtbProdutoTemp, vJsonItens);
              fdmtbProdutoTemp.First;
              while not(fdmtbProdutoTemp.Eof) do
              begin
                if (fdmtbProdutoTemp.FieldByName('id').AsString <> EmptyStr) then
                begin
                  if DMIFOOD.MyiFood.CardapioProdutoExcluir(fdmtbProdutoTemp.FieldByName('id').AsString) then
                    FrmPrincipal.mCardapio.Lines.Add('Produto ' + fdmtbProdutoTemp.FieldByName('name').AsString + ' excluído com sucesso!')
                  else
                    FrmPrincipal.mCardapio.Lines.Add('Produto ' + fdmtbProdutoTemp.FieldByName('name').AsString + ' Erro:' + DMIFOOD.MyiFood.GetRetorno);
                end;
                fdmtbProdutoTemp.Next;
              end;
            finally
              FreeAndNil(fdmtbProdutoTemp);
            end;
            inc(vPagina);
          end;
        finally
          FreeAndNil(fdmtbPaginas);
        end;
      end
      else
      begin
        raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);
        vPagina := 0;
      end;
    end;
  finally
     FreeAndnil(FrmSplash);
  end;

end;

{$REGION 'Entrega'}
// Entrega
function ConsultarEntregar(pId, pDisplay: String): Boolean;
var
  Entrega: TiFoodEntrega;
begin
  if (Trim(pId) = EmptyStr) then
    raise Exception.Create('ID para consultar pedido não informado.');

  Entrega := DMIFOOD.MyiFood.EntregaConsultarDisponibilidade(pId);
  if Entrega = nil then
  begin
    raise Exception.Create('Erro ao consultar entrega' + sLineBreak + inttoStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    Result := False;
  end
  else
  begin
    Application.CreateForm(TFrmDetalharPedido, FrmDetalharPedido);
    try
      FrmDetalharPedido.Entrega := Entrega;
      FrmDetalharPedido.Display := pDisplay;
      FrmDetalharPedido.ShowModal;
    finally
      FreeAndNil(FrmDetalharPedido);
      Result := TRue;
    end;
  end;
end;


end.
