unit iFoodManager;

interface

{$IFDEF FrameWork_FMX}
{$DEFINE FMX}
{$ELSE}
{$DEFINE VCL}
{$ENDIF}

uses
  iFood.Types, iFood.Utils, iFood.Restaurante, iFood.Pedidos, iFood.Polling,
  Classes, SysUtils, DB, DateUtils, IdComponent, IdTCPConnection, IdTCPClient, IdHTTP,
  IdMultipartFormData, IdSSLOpenSSL, REST.Json, Generics.Collections, IdSSL,
  Winapi.Windows, Winapi.Messages, System.Variants,
  IdServerIOHandler, IdBaseComponent, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdCoderMIME, Forms,
  System.NetEncoding,
  iFood.Entrega,
{$IFDEF VCL}
  Graphics,
{$ELSE}
  FMX.Graphics,
{$ENDIF}
{$IF CompilerVersion > 27.0}
  Json
{$ELSE}
  Data.DBXJson
{$ENDIF};

function GetUFFusoHorario: string;

type
  TToken = class
  private
    FValue: string;
    FRefreshToken: string;
    FExpires: Integer;
    FExpiresDate: TDateTime;
    FPermissions: string;
    FType: string;
  public
    property Value: string read FValue write FValue;
    property RefreshToken: string read FRefreshToken write FRefreshToken;
    property Expires: Integer read FExpires;
    property ExpiresDate: TDateTime read FExpiresDate write FExpiresDate;
    property Permissions: string read FPermissions;
    property &Type: string read FType;
  end;

type
  TCredenciais = class
  private
    FClientID: string;
    FClientSecret: string;
    FUserCode: string;
    FAuthorizationCode: string;
    FAuthorizationCodeVerifier: string;
    FVerificationUrl: string;
    FVerificationUrlComplete: string;
    FMerchantID: string;
    FExpiresIn: Integer;
    FExpiresCodeDate: TDateTime;
    FToken: TToken;
  private
    constructor Create;
  public
    destructor Destroy; override;
    property ClientID: string read FClientID write FClientID;
    property ClientSecret: string read FClientSecret write FClientSecret;
    property UserCode: string read FUserCode write FUserCode;
    property AuthorizationCode: string read FAuthorizationCode write FAuthorizationCode;
    property AuthorizationCodeVerifier: string read FAuthorizationCodeVerifier write FAuthorizationCodeVerifier;
    property VerificationUrl: string read FVerificationUrl write FVerificationUrl;
    property VerificationUrlComplete: string read FVerificationUrlComplete write FVerificationUrlComplete;
    property MerchantID: string read FMerchantID write FMerchantID;
    property ExpiresIn: Integer read FExpiresIn write FExpiresIn;
    property ExpiresCodeDate: TDateTime read FExpiresCodeDate;
    property Token: TToken read FToken write FToken;
  end;

type
  TConfiguracoes = class
  private
    FCredenciais: TCredenciais;
    class var FUFFusoHorario: string;
  private
    constructor Create;
    procedure SetUFFusoHorario(const Value: string);
  public
    destructor Destroy; override;
    function GetUFFusoHorario: string;
    property Credenciais: TCredenciais read FCredenciais write FCredenciais;
    property UFFusoHorario: string read GetUFFusoHorario write SetUFFusoHorario;
  end;

type
  TRetornoUltReq = class
  private
    FCodigo: Integer;
    FRetorno: string;
    FClasse: string;
  public
    property Codigo: Integer read FCodigo write FCodigo;
    property Retorno: string read FRetorno write FRetorno;
    property Classe: string read FClasse write FClasse;
  end;

  TiFoodManager = class
  private
    FConfiguracoes: TConfiguracoes;
    FRetornoUltReq: TRetornoUltReq;
    FStatusPedido: TiFoodStatusPedido;
    FRetornoEnvio: string;
    function GetClient: boolean;
    function GetUrl(aEndPoint: TiFoodEndPoint; aCompl: string): string;
    function EnvioHTTPClient(aEndPoint: TiFoodEndPoint; aReference: string = ''; aArgEnvio: TStringList = nil; aLocalArq: string = ''): boolean;
    function AtualizarToken(aToken, aClientID, aClientSecret, aAuthorizationCode, aAuthorizationCodeVerifier: string): boolean;
    procedure SetRetornoR(iCodigo: Integer; aRetorno, aClassName: string);
  public
    property Configuracoes: TConfiguracoes read FConfiguracoes write FConfiguracoes;
    property RetornoUltReq: TRetornoUltReq read FRetornoUltReq write FRetornoUltReq;
    /// <summary>Função que cria o objeto e cria um Token de acesso. Esse token é renovado automaticamente a cada hora.
    /// Só é necessário informar o parametro aToken, caso você tenha um Token. Caso deseja criar um, não é necessário preencher.</summary>
    constructor Create(aToken, aTokenRefresh, aClientID, aClientSecret, aAuthorizationCode, aAuthorizationCodeVerifier, aMerchantID, aUFFusoHorario: string;
      aExpiresDate: TDateTime)overload;

    function ObterCodigoAutorizacao(): boolean;
    function ObterToken(aAuthorizationCode, aAuthorizationCodeVerifier: string; aAtualizar: boolean): boolean;

    destructor Destroy; override;
    /// <returns>Rertona em forma de string o valor obtido através requisição enviada ao HTTPConexao</returns>
    function GetRetorno: string;

    { Pedido }
{$IF CompilerVersion > 27.0}
    /// <summary>Retorna em forma de dataset uma listagem com os eventos vinculados a pedidos do iFood.</summary>
    /// <param name="dsDataSet">DataSet que receberá a listagem de eventos</param>
    function PedidoEventoPolling(dsDataSet: TDataSet): boolean overload;
{$ENDIF}
    /// <summary>Retorna em forma de ObjectList uma listagem com os eventos vinculados a pedidos do iFood.</summary>
    /// <returns>ObjectList do tipo TPollings</returns>
    function PedidoEventoPolling: TPollings; overload;

    /// <summary>Apaga os eventos informados no sIds. </summary>
    /// <param name="slIds">Listagem de Id's que serão deletadas</param>
    function PedidoEventoAcknowledgment(slIds: TStringList): boolean;

    /// <summary>Retorna todas as informações de um pedido.</summary>
    /// <param name="sCorrelationId">Código do pedido no iFood</param>
    /// <returns>Rertona o objeto em forma de TiFoodPedido com o detalhamento do pedido</returns>
    function PedidoDetalhar(sOrderId: string): TiFoodPedido;

    /// <summary> Muda o status de um pedido.</summary>
    /// <param name="sCorrelationId">Código do pedido no iFood</param>
    /// <param name="spStatus">Status que será atribuido ao pedido</param>
    /// <param name="sMotivo">Preencher apenas se o status for spRejeiction</param>
    function PedidoAlterarStatus(sOrderId: string; spStatus: TiFoodStatusPedido; sCancelCode: string = ''; sMotivo: string = ''): boolean;

{$IFDEF VCL}
    /// <summary>Captura a imagem com base no tipo de pagamento informado</summary>
    /// <param name="tpPag">Código da forma de pagamento do pedido</param>
    /// <param name="aPicture">Objeto que irá receber a imagem</param>
    procedure PedidoPagamentoImagem(tpPag: TiFoodFormaPagamento; aPicture: TPicture);
{$ENDIF}
    { Restaurante }
    /// <summary>Muda o status do restaurante - Disponível ou indisponível</summary>
    /// <param name="sMerchantId">Código do restauarante no iFood</param>
    /// <param name="spStatus">Status que será atribuido ao restaurante</param>
    /// <param name="sMotivo">Necessário apenas se o status for sfIndisponivel</param>
    function RestauranteAlterarStatus(sfStatus: TiFoodStatus; sMotivo: string = ''): boolean;

    /// <summary>Fecha o restaurante por alguns um tempo determinado.
    /// O restaurante é aberto automaticamente após esse prazo.</summary>
    /// <param name="sIdMerchant">Código longo do restauarante no iFood</param>
    /// <param name="sDescription">Motivo de estar fechando o restaurante</param>
    /// <param name="iMinutes">Tempo em minutos em que o restaurante irá ficar fechado</param>
    function RestauranteFechar(sIdMerchant, sDescription: string; iMinutes: Integer): boolean;

    /// <summary>Abre o restaurante que foi fechado por um tempo determinado
    /// (abrir antes que o prazo para abrir automaticamente chegue)</summary>
    /// <param name="sIdMerchant">Código longo do restauarante no iFood</param>
    /// <param name="sIdUnavailability">Código que foi gerado quando o restaurante
    /// foi fechado por um tempo determinado. Para obter esse código é necessário executar a
    /// função RestauranteDetalhar</param>
    function RestauranteAbrir(sIdUnavailability: string): boolean;

    /// <summary>Retorna todas as informarções dos restaurantes que pertencem ao ClientId</param>
    function RestauranteDetalhar: TiFoodRestaurante;

    function ListarRestaurantes(): boolean;
    function RestauranteStatus(): boolean;
    function RestauranteStatusOperacao(sOperation: string): boolean;
    function BuscarRestaurante(): boolean;
    function ListarInterrupcoes(): boolean;
    function InterrupcaoAdicionar(sDescricao: String; dtStart, stEnd: TDateTime): Boolean;
    function ExcluirInterrupcao(sInterruptionId: string): boolean;

{$REGION 'Catalogo'}
    function CardapioCatalogoListar(): boolean;

    { Cardápio - Categoria }
    /// <summary>Lista todas as categorias do cardápio de um restaurante</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    function CardapioCategoriaListar(sCatalogId, sCategorieId: string): boolean;

    /// <summary>Adiciona uma nova categoria no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sDescription">Descrição da catetoria</param>
    /// <param name="sExternalCode">Código da categoria no PDV</param>
    /// <param name="iOrder">Ordem da categoria no cardápio</param>
    /// <param name="ctTemplate">Template da categoria</param>
    function CardapioCategoriaAdicionar(sCatalogId, sName, sExternalCode: string; iOrder: Integer = 0; ctStatus: TiFoodStatus = sfDisponivel;
      ctTemplate: TiFoodCardapioTemplate = ctPadrao): boolean;

    /// <summary>Altera uma categoria existente no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sDescription">Descrição da catetoria</param>
    /// <param name="sExternalCode">Código da categoria no PDV</param>
    /// <param name="sfAvailability">Status da categoria</param>
    function CardapioCategoriaAlterar(sCatalogId, sCategorieId, sName, sExternalCode: string; iOrder: Integer = 0;
      ctStatus: TiFoodStatus = sfDisponivel; ctTemplate: TiFoodCardapioTemplate = ctPadrao): boolean;

    /// <summary>Exclui uma categoria existente no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sDescription">Descrição da catetoria</param>
    /// <param name="sExternalCode">Código da categoria no PDV</param>
    function CardapioCategoriaExcluir(sCatalogId, sCategorieId: string): boolean;

    /// <summary>Linka uma categoria com um item</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCodeCategory">Código da categoria no PDV</param>
    /// <param name="sExternalCodeItem">Código do item no PDV</param>
    /// <param name="iOrder">Ordem que o item aparecerá na categoria</param>
    function CardapioCategoriaLinkarItem(sCategorieId, sProductId: string; iOrder: Integer; dPrice: Double;
      ctStatus: TiFoodStatus = sfDisponivel): boolean;

    function CardapioCategoriaLinkarItemAlterar(sCategorieId, sProductId: string; iOrder: Integer; dPrice: Double;
      ctStatus: TiFoodStatus = sfDisponivel): boolean;

{$ENDREGION}
{$REGION 'Item'}
    { Cardápio - Item }
    /// <summary>Lista todos os itens de uma categoria do cardápio de um restaurante</summary>
    /// <param name="slMerchantIds">Código do restaurante no iFood</param>
    /// <param name="sCategoryId">Código da categoria no iFood (para obter esse
    /// código, utilize o método CardapioCategoriaListar)</param>
    function CardapioItemListar(sCategoryId: string): boolean;

    /// <summary>Adiciona um novo item no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome do item</param>
    /// <param name="sDescription">Descrição do item</param>
    /// <param name="sExternalCode">Código do item no PDV</param>
    /// <param name="sPathImage">Caminho completo da imagem do item</param>
    /// <param name="dPriceOriginal">Preço original do item</param>
    /// <param name="dPrice">Preço de venda do item
    /// (se o dPrice for menor que o dPriceOriginal.
    /// O item será marcado como em promoção)</param>
    /// <param name="sfStatus">Informa se irá ficar disponível ou não</param>
    /// <param name="sfAvailability">Informa se irá ficar disponível ou não</param>
    function CardapioItemAdicionar(sName, sDescription, sExternalCode, sPathImage: string; sfStatus: TiFoodStatus): boolean;

    /// <summary>Altera um item no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome do item</param>
    /// <param name="sDescription">Descrição do item</param>
    /// <param name="sExternalCode">Código do item no PDV</param>
    /// <param name="sPathImage">Caminho completo da imagem do item</param>
    /// <param name="dPriceOriginal">Preço original do item</param>
    /// <param name="dPrice">Preço de venda do item
    /// (se o dPrice for menor que o dPriceOriginal.
    /// O item será marcado como em promoção)</param>
    /// <param name="sfStatus">Informa se irá ficar disponível ou não</param>
    /// <param name="sfAvailability">Informa se irá ficar disponível ou não</param>
    function CardapioItemAlterar(sProductId, sName, sDescription, sExternalCode, sPathImage: string; sfStatus: TiFoodStatus): boolean;

    /// <summary>Insere/Altera a imagem de um item</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCode">Código do item no PDV</param>
    /// <param name="sPathImage">Caminho completo da imagem do item</param>
    function CardapioItemAlterarImagem(sExternalCode, sPathImage: string): boolean;

    /// <summary>Muda o status de um item - Habilita pra venda ou não.</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCode">Código do item no PDV</param>
    /// <param name="sfStatus">Status que será atribuido ao item</param>
    function CardapioItemAlterarStatus(sExternalCode: string; sfStatus: TiFoodStatus): boolean;

    /// <summary>Muda o preço de um item para vários restaurantes (O usuário tem que ter acesso aos restaurantes informados)</summary>
    /// <param name="slMerchantIds">Lista com os códigos dos restaurantes</param>
    /// <param name="sExternalCode">Código do item no PDV</param>
    /// <param name="dPrice">Preço de venda do item</param>
    /// <param name="dtStartDate">Data que começará a valer</param>
    function CardapioItemAlterarPreco(slMerchantIds: TStringList; sExternalCode: string; dPrice: Double; dtStartDate: TDateTime): boolean;

    /// <summary>Linka um item a uma categoria de subitem</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCodeItem">Código do item no PDV</param>
    /// <param name="sExternalCodeSubItemCategoria">Código da categoria do
    /// SubItem no PDV</param>
    /// <param name="iOrder">Ordem que a categoria de subitem aparecerá no item</param>
    /// <param name="iQuantMin">Quant miníma de complemento/subitens para escolher</param>
    /// <param name="iQuantMax">Quant máxima de complemento/subitens para escolher</param>

    function CardapioItemLinkarCategoriaSubItem(sExternalCodeItem, sExternalCodeSubItemCategoria: string;
      iOrder, iQuantMin, iQuantMax: Integer): boolean;
{$ENDREGION}
{$REGION 'Produto'}
    function CardapioProdutoListar(page, limit: Integer): boolean;
    function CardapioProdutoExcluir(sProdutoId: string): boolean;
{$ENDREGION}
{$REGION 'Opções'}
    function CardapioGrupoOpcoesLista(): boolean;
    function CardapioGrupoOpcoesAdicionar(sName: String): boolean;
    function CardapioGrupoOpcoesExcluir(sGroupOptionId: String): boolean;
    function CardapioProdutoLinkarGrupoOpcoes(sGroupOptionId, sProductId: string; iMin, iMax, iIndex: Integer): boolean;
    function CardapioOpcaoLista(): boolean;
    function CardapioOpcaoAdicionar(sGroupOptionId, sProductId: string; dPrice: Double; iIndex: Integer; sfStatus: TiFoodStatus): boolean;

{$ENDREGION}
{$REGION 'Cardápio - Categoria SubItem' }
    /// <summary>Adiciona uma nova categoria de sub item no cardápio
    /// Categoria sub item é: Escolha o sabor, Tipo da carne</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sExternalCode">Código da categoria sub item no PDV</param>
    /// <param name="sfAvailability">Informa se irá ficar disponível ou não</param>
    /// <param name="iSequence">A ordem que irá aparecer no aplicativo</param>
    /// <param name="iQuantMin">Quant miníma de complemento/subitens para escolher</param>
    /// <param name="iQuantMax">Quant máxima de complemento/subitens para escolher</param>
    function CardapioCategoriaSubItemAdicionar(sGroupOptionId, sProductId: string; iMin, iMax, iIndex: Integer): boolean;

    /// <summary>Altera uma categoria de sub item no cardápio
    /// Categoria sub item é: Escolha o sabor, Tipo da carne</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sExternalCode">Código da categoria sub item no PDV</param>
    /// <param name="sfAvailability">Informa se irá ficar disponível ou não</param>
    /// <param name="iSequence">A ordem que irá aparecer no aplicativo</param>
    /// <param name="iQuantMin">Quant miníma de complemento/subitens para escolher</param>
    /// <param name="iQuantMax">Quant máxima de complemento/subitens para escolher</param>
    function CardapioCategoriaSubItemAlterar(sName, sExternalCode: string; sfAvailability: TiFoodStatus;
      iSequence, iQuantMin, iQuantMax: Integer): boolean;

    /// <summary>Linka uma categoria de sub item com um sub item</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCodeSubItem">Código do subitem no PDV</param>
    /// <param name="sExternalCodeSubItemCategoria">Código da categoria do
    /// SubItem no PDV</param>
    /// <param name="iOrder">Ordem que a categoria de subitem aparecerá no item</param>
    function CardapioCategoriaSubItemLinkarSubItem(sExternalCodeSubItemCategoria, sExternalCodeSubItem: string; iOrder: Integer)
      : boolean;

    { Cardápio - SubItem }
    /// <summary>Lista todos os sub itens de um item do cardápio de um restaurante
    /// Incluindo suas categorias (categoria sub item)</summary>
    /// <param name="slMerchantIds">Código do restaurante no iFood</param>
    /// <param name="sSkuId">Código do item no iFood (para obter esse código,
    /// utilize o método CardapioCategoriaItemListar)</param>
    function CardapioSubItemListar(sSkuId: string): boolean;

    /// <summary>Adiciona um novo sub item/complemento no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome do sub item</param>
    /// <param name="sDescription">Descrição do sub item</param>
    /// <param name="sExternalCode">Código do sub item no PDV</param>
    /// <param name="dPrice">Preço de venda do item</param>
    /// <param name="sfStatus">Informa se irá ficar disponível ou não</param>
    /// <param name="sfAvailability">Informa se irá ficar disponível ou não</param>
    function CardapioSubItemAdicionar(sName, sDescription, sExternalCode: string; dPrice: Double;
      sfStatus, sfAvailability: TiFoodStatus): boolean;
{$ENDREGION}

{$REGION 'Entrega'}
    function EntregaSolicitarMotorista(sOrderId, sQuoteId: string): boolean;
    function EntregaConsultarDisponibilidade(sOrderId: string): TiFoodEntrega;

{$ENDREGION}

  end;

implementation


function GetUFFusoHorario: string;
begin
  Result := TConfiguracoes.FUFFusoHorario;
end;

{ Pedido }

{$IF CompilerVersion > 27.0}

function TiFoodManager.PedidoEventoPolling(dsDataSet: TDataSet): boolean;
begin
  Result := False;
  if dsDataSet <> nil then
  begin
    if EnvioHTTPClient(enpPedidoEventoPolling) then
    begin
      Result := True;
      if FRetornoEnvio <> '' then
      begin
        if JsonToDataset(dsDataSet, FRetornoEnvio) = False then
          Result := False;
      end;
    end;
  end;
end;
{$ENDIF}

function TiFoodManager.PedidoEventoPolling: TPollings;
var
  x: Integer;
  aJSON: TJSONArray;
begin
  Result := TPollings.Create;
  FRetornoEnvio := '';

  if EnvioHTTPClient(enpPedidoEventoPolling) then
  begin
    if FRetornoEnvio <> '' then
    begin
      aJSON := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(FRetornoEnvio), 0) as TJSONArray;
      try
        for x := 0 to {$IF CompilerVersion > 27.0}aJSON.Count {$ELSE} aJSON.Size {$ENDIF} - 1 do
        begin
          Result.Add(TJSON.JsonToObject<TPolling>(
{$IF CompilerVersion > 27.0}
            aJSON.Items[x].ToJSON
{$ELSE}
            aJSON.Get(x).ToString
{$ENDIF}) as TPolling);
        end;
      finally
        aJSON.Free;
      end;
    end;
  end;
end;

function TiFoodManager.PedidoEventoAcknowledgment(slIds: TStringList): boolean;
var
  aArg: TStringList;
  FIds: string;
  x: Integer;
begin
  Result := True;
  FIds := '';
  for x := 0 to slIds.Count - 1 do
  begin
    if FIds <> '' then
      FIds := FIds + ', ';
    FIds := FIds + '{"id":"' + slIds[x] + '"}';
  end;

  if FIds <> '' then
  begin
    FIds := '[' + FIds + ']';
    aArg := TStringList.Create();
    try
      aArg.Text := FIds;
      if not EnvioHTTPClient(enpPedidoEventoAcknowledgment, '', aArg) then
        Result := False;
    finally
      aArg.Free;
    end;
  end;
end;

function TiFoodManager.PedidoDetalhar(sOrderId: string): TiFoodPedido;
begin
  try
    sOrderId := Trim(sOrderId);
    if sOrderId = '' then
      raise Exception.CreateHelp('Falta informar o código do pedido no Correlationid.', 700);

    if EnvioHTTPClient(enpPedidoDetalhar, sOrderId) then
      Result := TJSON.JsonToObject<TiFoodPedido>(FRetornoEnvio)
    else
      Result := nil;
  except
    On E: Exception do
    begin
      Result := nil;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;

end;

function TiFoodManager.PedidoAlterarStatus(sOrderId: string; spStatus: TiFoodStatusPedido; sCancelCode: string = ''; sMotivo: string = ''): boolean;
var
  aArg: TStringList;
  aPolling: TPollings;
  x, iTentativas: Integer;
  lProcessou: boolean;
begin
  try
    FStatusPedido := spStatus;
    sOrderId := Trim(sOrderId);
    sMotivo := Trim(sMotivo);

    if sOrderId = '' then
      raise Exception.CreateHelp('Falta informar o código do pedido no Correlationid.', 701);

    if not(spStatus in [spRejeitado, spConfirmado, spIniciarPreparacao, spEntregando, spIniciarPreparacao, spEntregue, spSolicitarCancelamento, spProntoParaRetirar, spAlterarTempoPreparo,
      spClienteCancelamentoAceito, spClienteCancelamentoNegado, spSolicitarEntregador]) then
      raise Exception.CreateHelp('O status: ' + StatusPedidoToStrDesc(spStatus) +
        ' não pode ser enviado ao iFood por se tratar de um status que só pode ser recebido.', 702);

    if FStatusPedido in [spRejeitado, spSolicitarCancelamento] then
    begin
      if sMotivo = '' then
        raise Exception.CreateHelp('Falta informar um motivo para alterar o status do pedido para rejeitado.', 703);
      aArg := TStringList.Create();
      try
        aArg.Text := '{"reason":"' + sMotivo + '", ' + #13 + '"cancellationCode": "' + sCancelCode + '"}';
        Result := EnvioHTTPClient(enpPedidoAlterarStatus, sOrderId, aArg);
      finally
        aArg.Free;
      end;
    end
    else
      Result := EnvioHTTPClient(enpPedidoAlterarStatus, sOrderId);

    { Verifica se o pedido foi cancelado de fato }
//    if (FStatusPedido = spSolicitarCancelamento) and (Result = True) then
//    begin
//      lProcessou := False;
//      iTentativas := 0; { Número máximo de tentativas para capturar o retorno do cancelamento }
//      while (lProcessou = False) and (iTentativas <= 5) do
//      begin
//        iTentativas := iTentativas + 1;
//        aPolling := PedidoEventoPolling;
//        try
//          for x := 0 to aPolling.Count - 1 do
//          begin
//            if aPolling.Items[x].orderId = sOrderId then
//            begin
//              FStatusPedido := aPolling.Items[x].status;
//              if FStatusPedido in [spCancelado, spFalhaAoCancelar, spConcluido] then
//              begin
//                lProcessou := True;
//                break;
//              end;
//            end;
//          end;
//        finally
//          if aPolling <> nil then
//            aPolling.Free;
//        end;
//      end;
//
//      if FStatusPedido = spCancelado then
//        Result := True
//      else if FStatusPedido = spFalhaAoCancelar then
//        Result := False
//      else
//        raise Exception.CreateHelp('Não foi possível verificar se o pedido "' + sOrderId + '" foi cancelado.' + #13 +
//          'Se o pedido foi criado a mais de 12 horas não será possível verificar o retorno do cancelamento.' + #13 +
//          'Verifique no portal se o mesmo foi cancelado.', 704);
//    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{$IFDEF VCL}

procedure TiFoodManager.PedidoPagamentoImagem(tpPag: TiFoodFormaPagamento; aPicture: TPicture);
begin
  try
    if (tpPag = fpNaoMapeado) then
      exit;

    GetImageByUrl('https://static-images.ifood.com.br/image/upload/icones/pgto/' + FormaPagamentoToStrAbv(tpPag), aPicture);
  except
    On Exception do;
  end;
end;
{$ENDIF}
{ Restaurante }

function TiFoodManager.RestauranteFechar(sIdMerchant, sDescription: string; iMinutes: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sIdMerchant := Trim(sIdMerchant);
    sDescription := Trim(sDescription);

    if not IsGUIDValid(sIdMerchant) then
      raise Exception.CreateHelp('Falta informar o GUID do restauante no IdMerchant ou GUID informado é inválido.', 705);

    if sDescription = '' then
      raise Exception.CreateHelp('Falta informar a descrição para fechar o restaurante no Description.', 706);

    if iMinutes <= 14 then
      raise Exception.CreateHelp('Só é possível fechar o restaurante por 15 minutos ou mais.', 707);

    aArg := TStringList.Create();
    try
      aArg.Add('{"description":"' + sDescription + '","minutes":' + IntToStr(iMinutes) + '}');
      Result := EnvioHTTPClient(enpRestauranteFechar, sIdMerchant, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.RestauranteStatus(): boolean;
begin
  try
    if not IsGUIDValid(Configuracoes.Credenciais.FMerchantID) then
      raise Exception.CreateHelp('Falta informar o GUID do restauante no IdMerchant ou GUID informado é inválido.', 708);


    Result := EnvioHTTPClient(enpRestauranteStatus, Configuracoes.Credenciais.FMerchantID);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.RestauranteStatusOperacao(sOperation: string): boolean;
begin
  try

    if not IsGUIDValid(Configuracoes.Credenciais.FMerchantID) then
      raise Exception.CreateHelp('Falta informar o GUID do restauante no IdMerchant ou GUID informado é inválido.', 708);


    Result := EnvioHTTPClient(enpRestauranteAbrir, sOperation);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.RestauranteAbrir(sIdUnavailability: string): boolean;
begin
  try
    sIdUnavailability := Trim(sIdUnavailability);

    if not IsGUIDValid(Configuracoes.Credenciais.FMerchantID) then
      raise Exception.CreateHelp('Falta informar o GUID do restauante no IdMerchant ou GUID informado é inválido.', 708);

    if not IsGUIDValid(sIdUnavailability) then
      raise Exception.CreateHelp('Falta informar o GUID do da indisponibilidade no IdUnavailability ou GUID informado é inválido.', 709);

    Result := EnvioHTTPClient(enpRestauranteAbrir, '/unavailabilities/' + sIdUnavailability);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.RestauranteAlterarStatus(sfStatus: TiFoodStatus; sMotivo: string): boolean;
var
  aArg: TStringList;
begin
  try
    sMotivo := Trim(sMotivo);

    if Configuracoes.Credenciais.MerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 710);

    if not(sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 711);

    aArg := TStringList.Create();
    try
      aArg.Add('{"status":"' + StatusToStrNome(sfStatus) + '"');
      if sfStatus = sfIndisponivel then
      begin
        if sMotivo = '' then
          raise Exception.CreateHelp('Falta informar um motivo para alterar o status do restaurante para indisponível.', 712);
        aArg.Add(',"reason":"' + sMotivo + '"}');
      end
      else
        aArg.Text := aArg.Text + '}';
      Result := EnvioHTTPClient(enpRestauranteAlterarStatus, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.RestauranteDetalhar: TiFoodRestaurante;
begin
  try
    if Pos('pos', LowerCase(Configuracoes.Credenciais.Token.Permissions)) = 0 then
      raise Exception.CreateHelp('O ClientId não possui permissão para utilizar essa função.', 713);

    FRetornoEnvio := '';
    if EnvioHTTPClient(enpRestauranteDetalhar) and (FRetornoEnvio <> '') then
      Result := TJSON.JsonToObject<TiFoodRestaurante>('{"Items": ' + FRetornoEnvio + '}')
    else
      Result := nil;
  except
    On E: Exception do
    begin
      Result := nil;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{ Cardápio - Categoria }

function TiFoodManager.CardapioCategoriaListar(sCatalogId, sCategorieId: string): boolean;
begin
  try
    if Configuracoes.Credenciais.FMerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 714);

    sCatalogId := Trim(sCatalogId);
    if sCatalogId = '' then
      raise Exception.CreateHelp('Falta informar o código do catálogo.', 714);

    Result := EnvioHTTPClient(enpCardapioCategoriaListar, sCatalogId + '/categories/' + sCategorieId);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.BuscarRestaurante(): boolean;
begin
  try
    // if Pos('pos', LowerCase(Configuracoes.Credenciais.Token.Permissions)) = 0 then
    // raise Exception.CreateHelp('O ClientId não possui permissão para utilizar essa função.', 713);

    FRetornoEnvio := '';
    Result := EnvioHTTPClient(enpMerchantID, Configuracoes.Credenciais.FMerchantID);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCatalogoListar(): boolean;
begin
  try
    if Configuracoes.Credenciais.MerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 714);

    Result := EnvioHTTPClient(enpCardapioCatalogoListar);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaAdicionar(sCatalogId, sName, sExternalCode: string; iOrder: Integer = 0;
  ctStatus: TiFoodStatus = sfDisponivel; ctTemplate: TiFoodCardapioTemplate = ctPadrao): boolean;
var
  aArg: TStringList;
begin
  try
    sName := Trim(sName);
    sExternalCode := Trim(sExternalCode);

    if (sName = '') or (Length(sName) > 25) then
      raise Exception.CreateHelp('O nome da categoria deve ter no mínimo 1 e no máximo 25 caractéres.', 715);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCode', 717);
    aArg := TStringList.Create();
    try
      aArg.Add('{"name":"' + sName + '"' + ',"externalCode":"' + sExternalCode + '"' + ',"status":"' + StatusToStrNome(ctStatus) + '"' + ',"index":' +
        IntToStr(iOrder) + ',"template":"' + CardapioTemplateToStrNome(ctTemplate) + '"' + '}');
      Result := EnvioHTTPClient(enpCardapioCategoriaAdicionar, sCatalogId + '/categories', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaAlterar(sCatalogId, sCategorieId, sName, sExternalCode: string; iOrder: Integer = 0;
  ctStatus: TiFoodStatus = sfDisponivel; ctTemplate: TiFoodCardapioTemplate = ctPadrao): boolean;
var
  aArg: TStringList;
begin
  try
    sName := Trim(sName);
    sExternalCode := Trim(sExternalCode);

    if (sName = '') or (Length(sName) > 25) then
      raise Exception.CreateHelp('O nome da categoria deve ter no mínimo 1 e no máximo 25 caractéres.', 715);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCode', 717);
    if not(ctStatus in [sfDisponivel, sfIndisponivel, sfExcluir]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 734);
    aArg := TStringList.Create();
    try
      aArg.Add('{"name":"' + sName + '"' + ',"externalCode":"' + sExternalCode + '"' + ',"status":"' + StatusToStrNome(ctStatus) + '"' + ',"index":' +
        IntToStr(iOrder) + ',"template":"' + CardapioTemplateToStrNome(ctTemplate) + '"' + '}');

      Result := EnvioHTTPClient(enpCardapioCategoriaAlterar, sCatalogId + '/categories/' + sCategorieId, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaExcluir(sCatalogId, sCategorieId: string): boolean;
begin
  try
    if (Trim(sCatalogId) = '') then
      raise Exception.CreateHelp('Id do catálogo não informada.', 715);
    if (Trim(sCategorieId) = '') then
      raise Exception.CreateHelp('Id da categoria não informada', 717);

    Result := EnvioHTTPClient(enpCardapioCategoriaExcluir, sCatalogId + '/categories/' + sCategorieId);

  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaLinkarItem(sCategorieId, sProductId: string; iOrder: Integer; dPrice: Double;
  ctStatus: TiFoodStatus = sfDisponivel): boolean;
var
  aArg: TStringList;
begin
  try
    sCategorieId := Trim(sCategorieId);
    sProductId := Trim(sProductId);

    if sCategorieId = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCodeCategory.', 718);
    if sProductId = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCodeItem.', 719);
    aArg := TStringList.Create();
    try
      aArg.Add('{"status":"' + StatusToStrNome(ctStatus) + '",' + '"index":' + IntToStr(iOrder) + ',' + '"price": {' + '"value": ' +
        FloatToJson(dPrice) + '}' + '}');
      Result := EnvioHTTPClient(enpCardapioCategoriaLinkarItem, sCategorieId + '/products/' + sProductId, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaLinkarItemAlterar(sCategorieId,
  sProductId: string; iOrder: Integer; dPrice: Double;
  ctStatus: TiFoodStatus): boolean;
var
  aArg: TStringList;
begin
  try
    sCategorieId := Trim(sCategorieId);
    sProductId := Trim(sProductId);

    if sCategorieId = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCodeCategory.', 718);
    if sProductId = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCodeItem.', 719);
    aArg := TStringList.Create();
    try
      aArg.Add('{"status":"' + StatusToStrNome(ctStatus) + '",' + '"index":' + IntToStr(iOrder) + ',' + '"price": {' + '"value": ' +
        FloatToJson(dPrice) + '}' + '}');
      Result := EnvioHTTPClient(enpCardapioCategoriaLinkarItemAlterar, sCategorieId + '/products/' + sProductId, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{ Cardápio Item }
function TiFoodManager.CardapioItemListar(sCategoryId: string): boolean;
begin
  try
//    sMerchantId := Trim(sMerchantId);
    sCategoryId := Trim(sCategoryId);

    if Configuracoes.Credenciais.FMerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 720);
    if not IsGUIDValid(sCategoryId) then
      raise Exception.CreateHelp('Falta informar o GUID da categoria no CategoryId.', 721);

    Result := EnvioHTTPClient(enpCardapioItemListar, '/menus/categories/' + sCategoryId);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;


function TiFoodManager.CardapioOpcaoAdicionar(sGroupOptionId, sProductId: string; dPrice: Double; iIndex: Integer; sfStatus: TiFoodStatus): boolean;
var
  aArg: TStringList;
begin
  try
    sGroupOptionId := Trim(sGroupOptionId);
    sProductId := Trim(sProductId);

    if sProductId = '' then
      raise Exception.CreateHelp('Falta informar o id do adicional.', 724);
    if sGroupOptionId = '' then
      raise Exception.CreateHelp('Falta informar o id do grupo de adicionais.', 724);

    aArg := TStringList.Create();
    try
        aArg.Add('{"status":"' + StatusToStrNome(sfStatus) + '",' +
                 '"price": {"value": ' + StringReplace(FloatToStr(dPrice), ',', '.', []) + '},' +
                 '"sequence": ' + IntToStr(iIndex) + ',' +
                 '"index": ' + IntToStr(iIndex) + '}');

      Result := EnvioHTTPClient(enpCardapioOpcaosAdicionar, sGroupOptionId + '/products/' + sProductId + '/option', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioOpcaoLista: boolean;
begin

end;

function TiFoodManager.CardapioProdutoExcluir(sProdutoId: string): boolean;
begin
  try
    if (Trim(sProdutoId) = '') then
      raise Exception.CreateHelp('Id do produto não informado.', 715);

    Result := EnvioHTTPClient(enpCardapioProdutoExcluir, sProdutoId);

  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioProdutoLinkarGrupoOpcoes(sGroupOptionId, sProductId: string; iMin, iMax, iIndex: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    if iIndex < 0 then { A sequencia não pode ser menor que 1 }
      iIndex := 1;

    if iMin < 0 then { A quantidade mínima não pode ser negativa }
      iMin := 0;

    if iMax > 99 then { A quantidade máxima não pode ser maior que 99 }
      iMax := 99;

    aArg := TStringList.Create();
    try
      aArg.Add('{"min":' + IntToStr(iMin) + ',"max":' + IntToStr(iMax) + ',"index":' + IntToStr(iIndex) + '}');
      Result := EnvioHTTPClient(enpCardapioProdutoLinkarGrupoOpcoes, sGroupOptionId +'/products/' + sProductId, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioProdutoListar(page, limit: Integer): boolean;
begin
  try
    if Configuracoes.Credenciais.FMerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 714);

    Result := EnvioHTTPClient(enpCardapioProdutoListar, '?page=' + IntToStr(page) + '&limit=' + IntToStr(limit));
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAdicionar(sName, sDescription, sExternalCode, sPathImage: string; sfStatus: TiFoodStatus): boolean;
var
  aArg: TStringList;
  vImagem, vExtensao: string;

  LInput : TMemoryStream;
  LOutput: TStringStream;
begin
  try
    sName := Trim(sName);
    sExternalCode := Trim(sExternalCode);
    sDescription := Trim(sDescription);
    sPathImage := Trim(sPathImage);

    if (sName = '') or (Length(sName) > 55) then
      raise Exception.CreateHelp('O nome do item deve ter no mínimo 1 e no máximo 55 caractéres.', 722);
    if Length(sDescription) > 250 then
      raise Exception.CreateHelp('A descrição do item deve ter no máximo 250 caractéres.', 723);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCode.', 724);

    if sPathImage <> '' then
      if not FileExists(sPathImage) then
        raise Exception.CreateHelp('Não foi possível localizar a imagem do item: ' + sPathImage, 726);

    if sfStatus = sfNaoMapeado then
      sfStatus := sfDisponivel;

    if not(sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 728);


    if (FileExists(sPathImage)) then
    begin
      LInput := TMemoryStream.Create();
      LOutput := TStringStream.Create('', TEncoding.ANSI);
      // write picture to stream and encode
      try
        vExtensao := ExtractFileExt(sPathImage);
        if (vExtensao = EmptyStr) then
          vExtensao := 'jpg'
        else
          vExtensao := StringReplace(vExtensao, '.', '', []);
        LInput.LoadFromFile(sPathImage);
        LInput.Position := 0;
        TNetEncoding.Base64.Encode( LInput, LOutput );
        LOutput.Position := 0;
        vImagem := 'data:image/' + vExtensao + ';base64,' +  LOutput.DataString;
        vImagem := StringReplace(vImagem, #$D#$A, '', [rfReplaceAll]);
      finally
        LInput.Free;
        LOutput.Free;
      end;
    end;

    aArg := TStringList.Create();
    try
      if (sDescription <> EmptyStr) then
        aArg.Add('{"name":"' + sName + '",' + '"description":"' + sDescription + '",' + '"externalCode":"' + sExternalCode + '",' +
        '"image": "' + vImagem + '",' +
          '"serving": "SERVES_1"' + '}')
      else
        aArg.Add('{"name":"' + sName + '",' +
                 '"externalCode":"' + sExternalCode + '",' +
                 '"image": "' + vImagem + '",' +
                 '"serving": "SERVES_1"' +
                 '}');

      Result := EnvioHTTPClient(enpCardapioItemAdicionar, '', aArg, sPathImage);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAlterar(sProductId, sName, sDescription, sExternalCode, sPathImage: string; sfStatus: TiFoodStatus): boolean;
var
  aArg: TStringList;
  vImagem, vExtensao: string;

  LInput : TMemoryStream;
  LOutput: TStringStream;
begin
  try
    sName := Trim(sName);
    sExternalCode := Trim(sExternalCode);
    sDescription := Trim(sDescription);
    sPathImage := Trim(sPathImage);

    if (sName = '') or (Length(sName) > 55) then
      raise Exception.CreateHelp('O nome do item deve ter no mínimo 1 e no máximo 55 caractéres.', 729);
    if Length(sDescription) > 250 then
      raise Exception.CreateHelp('O nome do item deve ter no máximo 250 caractéres.', 730);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCode.', 731);

    if sProductId = '' then
      raise Exception.CreateHelp('Falta informar o id do item.', 731);

    if sPathImage <> '' then
      if not FileExists(sPathImage) then
        raise Exception.CreateHelp('Não foi possível localizar a imagem do item: ' + sPathImage, 733);

    if (FileExists(sPathImage)) then
    begin
      LInput := TMemoryStream.Create();
      LOutput := TStringStream.Create('', TEncoding.ANSI);
      // write picture to stream and encode
      try
        vExtensao := ExtractFileExt(sPathImage);
        if (vExtensao = EmptyStr) then
          vExtensao := 'jpg'
        else
          vExtensao := StringReplace(vExtensao, '.', '', []);
        LInput.LoadFromFile(sPathImage);
        LInput.Position := 0;
        TNetEncoding.Base64.Encode( LInput, LOutput );
        LOutput.Position := 0;
        vImagem := 'data:image/' + vExtensao + ';base64,' +  LOutput.DataString;
        vImagem := StringReplace(vImagem, #$D#$A, '', [rfReplaceAll]);
      finally
        LInput.Free;
        LOutput.Free;
      end;
    end;

    aArg := TStringList.Create();
    try
      if (sDescription <> EmptyStr) then
        aArg.Add('{"name":"' + sName + '",' +
                 '"description":"' + sDescription + '",' +
                 '"externalCode":"' + sExternalCode + '",' +
                 '"image": "' + vImagem + '",' +
                '"serving": "SERVES_1"' + '}')
      else
        aArg.Add('{"name":"' + sName + '",' +
                 '"externalCode":"' + sExternalCode + '",' +
                 '"image": "' + vImagem + '",' +
                 '"serving": "SERVES_1"' +
                 '}');

      Result := EnvioHTTPClient(enpCardapioItemAlterar, sProductId, aArg, sPathImage);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAlterarImagem(sExternalCode, sPathImage: string): boolean;
begin
  try
    sExternalCode := Trim(sExternalCode);
    sPathImage := Trim(sPathImage);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCode.', 736);
    if sPathImage <> '' then
    begin
      if not FileExists(sPathImage) then
        raise Exception.CreateHelp('Não foi possível localizar a imagem do item: ' + sPathImage, 737);
    end
    else
      raise Exception.CreateHelp('Falta informar o caminho da imagem no PathImage.', 738);
    Result := EnvioHTTPClient(enpCardapioItemAlterarImagem, sExternalCode + '/image?restaurant_id=' + Configuracoes.Credenciais.FMerchantID, nil, sPathImage);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAlterarPreco(slMerchantIds: TStringList; sExternalCode: string; dPrice: Double; dtStartDate: TDateTime): boolean;
var
  FIds, sData: string;
  x: Integer;
  aArg: TStringList;
begin
  try
    sExternalCode := Trim(sExternalCode);

    if dtStartDate <= Now then
      IncMinute(Now, 2);

    if slMerchantIds = nil then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantIds.', 739);

    if slMerchantIds.Count <= 0 then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantIds.', 740);

    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCode.', 741);

    if dPrice < 0 then { Aqui pode receber valores zerados }
      raise Exception.CreateHelp('Falta informar o preço do item no Price.', 742);

    FIds := '';
    for x := 0 to slMerchantIds.Count - 1 do
    begin
      if FIds <> '' then
        FIds := FIds + ', ';
      FIds := FIds + '"' + slMerchantIds[x] + '"';
    end;
    FIds := '[' + FIds + ']';

    aArg := TStringList.Create();
    try
      sData := FormatDateTime('yyyy-mm-dd"T"hh:nn:ss.zzz', dtStartDate); //DateTimeTodhUTC(dtStartDate, GetUTC(Configuracoes.UFFusoHorario, dtStartDate));
      aArg.Text := '{"merchantIds":' + FIds + ',"externalCode":"' + sExternalCode + '","price":' + FloatToStr(dPrice) + ',"startDate":"' +
        sData + '"}"';
      Result := EnvioHTTPClient(enpCardapioItemAlterarPreco, sExternalCode, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAlterarStatus(sExternalCode: string; sfStatus: TiFoodStatus): boolean;
var
  aArg: TStringList;
begin
  try
//    sMerchantId := Trim(sMerchantId);
    sExternalCode := Trim(sExternalCode);

    if Configuracoes.Credenciais.FMerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 743);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCode.', 744);
    if not(sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 745);

    aArg := TStringList.Create();
    try
      aArg.Add('{"status":"' + StatusToStrNome(sfStatus) + '"}');
      Result := EnvioHTTPClient(enpCardapioItemAlterarStatus, Configuracoes.Credenciais.FMerchantID + '/skus/' + sExternalCode, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemLinkarCategoriaSubItem(sExternalCodeItem, sExternalCodeSubItemCategoria: string;
  iOrder, iQuantMin, iQuantMax: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sExternalCodeItem := Trim(sExternalCodeItem);
    sExternalCodeSubItemCategoria := Trim(sExternalCodeSubItemCategoria);

    if Configuracoes.Credenciais.FMerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 746);
    if sExternalCodeSubItemCategoria = '' then
      raise Exception.CreateHelp('Falta informar o código do sub-item categoria no ExternalCodeSubItemCategoria.', 747);
    if sExternalCodeItem = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCodeItem.', 748);

    if iQuantMin < 0 then { A quantidade mínima não pode ser negativa }
      iQuantMin := 0;

    if iQuantMax > 99 then { A quantidade máxima não pode ser maior que 99 }
      iQuantMin := 99;

    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":' + Configuracoes.Credenciais.FMerchantID + ',"skuExternalCode":"' + sExternalCodeSubItemCategoria + '","minQuantity":' + IntToStr(iQuantMin) +
        ',"maxQuantity":' + IntToStr(iQuantMax) + ',"order":' + IntToStr(iOrder) + '}');
      Result := EnvioHTTPClient(enpCardapioItemLinkarCategoriaSubItem, sExternalCodeItem, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{ Cardápio - Categoria Sub Item }

function TiFoodManager.CardapioCategoriaSubItemAdicionar(sGroupOptionId, sProductId: string; iMin, iMax, iIndex: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    if iIndex < 0 then { A sequencia não pode ser menor que 1 }
      iIndex := 1;

    if iMin < 0 then { A quantidade mínima não pode ser negativa }
      iMin := 0;

    if iMax > 99 then { A quantidade máxima não pode ser maior que 99 }
      iMax := 99;

    aArg := TStringList.Create();
    try
      aArg.Add('{"min":' + IntToStr(iMin) + ',"max":' + IntToStr(iMax) + ',"index":' + IntToStr(iIndex) + '}');
      Result := EnvioHTTPClient(enpCardapioProdutoLinkarGrupoOpcoes, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaSubItemAlterar(sName, sExternalCode: string; sfAvailability: TiFoodStatus;
  iSequence, iQuantMin, iQuantMax: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sName := Trim(sName);
    sExternalCode := Trim(sExternalCode);

    if Configuracoes.Credenciais.FMerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 752);
    if sName = '' then
      raise Exception.CreateHelp('Falta informar o nome da categoria do sub item no Name.', 753);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código da categoria do sub item no ExternalCode.', 754);

    if sfAvailability = sfNaoMapeado then
      sfAvailability := sfDisponivel;

    if not(sfAvailability in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 755);

    if iSequence < 0 then { A sequencia não pode ser menor que 1 }
      iSequence := 1;

    if iQuantMin < 0 then { A quantidade mínima não pode ser negativa }
      iQuantMin := 0;

    if iQuantMax > 99 then { A quantidade máxima não pode ser maior que 99 }
      iQuantMin := 99;

    aArg := TStringList.Create();
    try
      aArg.Add('{"externalCode":"' + sExternalCode + '","name":"' + sName + '","availability":"' + StatusToStrNome(sfAvailability) + '","sequence":' +
        IntToStr(iSequence) + ',"minQuantity":' + IntToStr(iQuantMin) + ',"maxQuantity":' + IntToStr(iQuantMax) + ',"merchantId":' +
        Configuracoes.Credenciais.FMerchantID + '}');
      Result := EnvioHTTPClient(enpCardapioCategoriaSubItemAlterar, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaSubItemLinkarSubItem(sExternalCodeSubItemCategoria, sExternalCodeSubItem: string;
  iOrder: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sExternalCodeSubItemCategoria := Trim(sExternalCodeSubItemCategoria);
    sExternalCodeSubItem := Trim(sExternalCodeSubItem);

    if Configuracoes.Credenciais.FMerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 756);
    if sExternalCodeSubItemCategoria = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item categoria no ExternalCodeSubItemCategoria.', 757);
    if sExternalCodeSubItem = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCodeSubItem.', 758);

    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":' + Configuracoes.Credenciais.FMerchantID + ',"externalCode":"' + sExternalCodeSubItem + '","order":' + IntToStr(iOrder) + '}');
      Result := EnvioHTTPClient(enpCardapioCategoriaSubItemLinkarSubItem, sExternalCodeSubItemCategoria, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioGrupoOpcoesAdicionar(sName: String): boolean;
var
  aArg: TStringList;
  aPromocao: string;
begin
  try
    sName := Trim(sName);
    aArg := TStringList.Create();
    try
      aArg.Add('{"name":"' + sName + '"}');

      Result := EnvioHTTPClient(enpCardapioGrupoOpcoesAdicionar, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioGrupoOpcoesExcluir(
  sGroupOptionId: String): boolean;
begin
  try
    if (Trim(sGroupOptionId) = '') then
      raise Exception.CreateHelp('Id do produto não informado.', 715);

    Result := EnvioHTTPClient(enpCardapioGrupoOpcoesExcluir, sGroupOptionId);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioGrupoOpcoesLista: boolean;
begin
  try
    Result := EnvioHTTPClient(enpCardapioGrupoOpcoesListar, '');
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{ Cardápio - SubItem }

function TiFoodManager.CardapioSubItemListar(sSkuId: string): boolean;
begin
  try
    sSkuId := Trim(sSkuId);

    if Configuracoes.Credenciais.FMerchantID = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 759);
    if not IsGUIDValid(sSkuId) then
      raise Exception.CreateHelp('Falta informar o GUID da categoria no SkuId.', 760);

    Result := EnvioHTTPClient(enpCardapioSubItemListar, Configuracoes.Credenciais.FMerchantID + '/skus/' + sSkuId + '/option_groups');
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioSubItemAdicionar(sName, sDescription, sExternalCode: string; dPrice: Double;
  sfStatus, sfAvailability: TiFoodStatus): boolean;
var
  aArg: TStringList;
begin
  try
    sName := Trim(sName);
    sDescription := Trim(sDescription);
    sExternalCode := Trim(sExternalCode);

    if (sName = '') or (Length(sName) > 45) then
      raise Exception.CreateHelp('O nome do sub item deve ter no mínimo 1 e no máximo 45 caractéres.', 761);
    if Length(sDescription) > 100 then
      raise Exception.CreateHelp('A descrição do sub item deve ter no máximo 100 caractéres.', 762);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCode.', 763);
    if dPrice < 0 then { Aqui pode receber valores zerados }
      raise Exception.CreateHelp('Falta informar o preço do sub item no Price.', 764);

    if sfAvailability = sfNaoMapeado then
      sfAvailability := sfDisponivel;

    if sfStatus = sfNaoMapeado then
      sfStatus := sfDisponivel;

    if not(sfAvailability in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 765);

    if not(sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 766);

    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":' + Configuracoes.Credenciais.FMerchantID + ',"externalCode":"' + sExternalCode + '","status":"' + StatusToStrNome(sfStatus) + '","name":"' +
        sName + '","description":"' + sDescription + '","schedules":[{"dayOfWeek":"SUNDAY"},{"dayOfWeek":"MONDAY"},' +
        '{"dayOfWeek":"TUESDAY"},{"dayOfWeek":"WEDNESDAY"},' + '{"dayOfWeek":"THURSDAY"},{"dayOfWeek":"FRIDAY"},' +
        '{"dayOfWeek":"SATURDAY"}],"availability":"' + StatusToStrNome(sfAvailability) + '","price":{"value":' + FloatToStr(dPrice) + '}}');
      Result := EnvioHTTPClient(enpCardapioSubItemAdicionar, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{ TiFoodManager }
function TiFoodManager.EntregaConsultarDisponibilidade(
  sOrderId: string): TiFoodEntrega;
begin
  try
    sOrderId := Trim(sOrderId);
    if sOrderId = '' then
      raise Exception.CreateHelp('Falta informar o código do pedido no Correlationid.', 700);

    if EnvioHTTPClient(enpEntregaConsultarDisponibilidade, sOrderId) then
      Result := TJSON.JsonToObject<TiFoodEntrega>(FRetornoEnvio)
    else
      Result := nil;
  except
    On E: Exception do
    begin
      Result := nil;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;

end;

function TiFoodManager.EntregaSolicitarMotorista(sOrderId, sQuoteId: string): boolean;
 var
  aArg: TStringList;
  aPolling: TPollings;
  x, iTentativas: Integer;
  lProcessou: boolean;
begin
  try
    if sOrderId = '' then
      raise Exception.CreateHelp('Falta informar o código do pedido no Correlationid.', 701);

    aArg := TStringList.Create();
    try
      aArg.Text := '{"quoteId":"' + sQuoteId + '"}';
      Result := EnvioHTTPClient(enpEntregaSolicitarMotorista, sOrderId, aArg);
    finally
      aArg.Free;
    end;


  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.EnvioHTTPClient(aEndPoint: TiFoodEndPoint; aReference: string = ''; aArgEnvio: TStringList = nil;
  aLocalArq: string = ''): boolean;
var
  aJSONRetorno, aDataStream: TStringStream;
  aUrl: String;
  IdHTTPConexao: TIdHttp;
  aParam: TIdMultiPartFormDataStream;
  IdSSL: TIdSSLIOHandlerSocketOpenSSL;
  Stream: TStringStream;
begin
  FRetornoEnvio := '';
  IdSSL := TIdSSLIOHandlerSocketOpenSSL.Create();
  IdHTTPConexao := TIdHttp.Create();
  try
    try
    // if not(aEndPoint in [enpToken, enpUserCode]) then
    // if (not GetClient) then
    // raise Exception.CreateHelp('Não foi possível conseguir obter a autorização.', 767);

      aUrl := GetUrl(aEndPoint, aReference);
      if (aUrl = 'FALSE') or (Length(Trim(aUrl)) <= 0) then
        raise Exception.CreateHelp('Não foi possível carregar a URL.', 768);


      with IdHTTPConexao do
      begin
        IdSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
        IdSSL.SSLOptions.Method := sslvTLSv1_2;
        IdSSL.SSLOptions.Mode := sslmUnassigned;
//        ProtocolVersion := pv1_1;
//        HTTPOptions := [hoKeepOrigProtocol];
        IOHandler := IdSSL;
        Request.CustomHeaders.Clear;
        Request.Clear;
        Request.Charset := 'UTF-8';
        Request.BasicAuthentication := False;
        Request.CustomHeaders.FoldLines := False;
        Request.Accept := '*/*';
        Request.Connection := 'keep-alive';
        Request.CacheControl := 'no-cache';
        Request.CustomHeaders.Add('Authorization: ' + Configuracoes.Credenciais.Token.&Type + ' ' + Configuracoes.Credenciais.Token.Value);
        Request.CustomHeaders.Add('Sec-Fetch-Mode: cors');

        { Token }
        if aEndPoint = enpToken then
        begin
          Request.CustomHeaders.Clear;
          Request.AcceptEncoding := '';
          FRetornoEnvio := Post(aUrl, aArgEnvio);
        end
        { User /code }
        else if aEndPoint = enpUserCode then
        begin
          Request.CustomHeaders.Clear;
          Request.AcceptEncoding := '';
          FRetornoEnvio := Post(aUrl, aArgEnvio);
        end
        { GET }
        else if aEndPoint in [enpMerchants,
                              enpMerchantID,
                              enpCardapioCatalogoListar,
                              enpCardapioProdutoListar,
                              enpCardapioGrupoOpcoesListar,
                              enpCardapioOpcaoListar,
                              enpRestauranteStatus,
                              enpInterrupcaoListar,
                              enpRestauranteStatusOperacao,
                              enpPedidoEventoPolling,
                              enpPedidoDetalhar,
                              enpCardapioCategoriaListar,
                              enpCardapioItemListar,
                              enpCardapioSubItemListar,
                              enpRestauranteDetalhar] then
        begin
          aJSONRetorno := TStringStream.Create('', TEncoding.UTF8);
          try
            Get(aUrl, aJSONRetorno);
            try
              FRetornoEnvio := aJSONRetorno.DataString;
            except
            end;
          finally
            if Assigned(aJSONRetorno) then
              aJSONRetorno.Free;
          end;
        end
        else if aEndPoint in [enpEntregaConsultarDisponibilidade] then
        begin
          aJSONRetorno := TStringStream.Create('', TEncoding.UTF8);
          try
            Request.AcceptEncoding := 'gzip, deflate';
            Request.ContentType := 'application/json; charset=UTF-8';
            Get(aUrl, aJSONRetorno);
            try
              FRetornoEnvio := UTF8Decode(aJSONRetorno.DataString);
            except
            end;
          finally
            if Assigned(aJSONRetorno) then
              aJSONRetorno.Free;
          end;
        end
        { multipart/form-data }
        else if aEndPoint in [
//         enpCardapioItemAdicionar,
//          enpCardapioItemAlterar,
          enpCardapioItemAlterarImagem, enpCardapioSubItemAdicionar] then
        begin
          aParam := TIdMultiPartFormDataStream.Create;
          try
            if aEndPoint <> enpCardapioItemAlterarImagem then
              aParam.AddFormField('products', aArgEnvio.Text, 'UTF-8', 'application/json').ContentTransfer := '8bit';

            if aLocalArq <> '' then
              aParam.AddFile('image', aLocalArq);

            Request.AcceptEncoding := 'gzip, deflate';
            Request.ContentType := sContentTypeFormData + aParam.Boundary;
//            Request.ContentType := 'application/json';
//            Stream := TStringStream.Create('');
//            try
//              aParam.CopyFrom(Stream, aParam.Boundary.Length);
//              Stream.SaveToFile(ExtractFilePath(Application.ExeName) + 'testeJson.json');
//            finally
//              FreeAndNil(Stream);
//            end;

            case aEndPoint of
//              enpCardapioItemAdicionar:
//                FRetornoEnvio := Post(aUrl, aParam);
//              enpCardapioItemAlterar:
//                FRetornoEnvio := Patch(aUrl, aParam);
              enpCardapioItemAlterarImagem:
                FRetornoEnvio := Patch(aUrl, aParam);
              enpCardapioSubItemAdicionar:
                FRetornoEnvio := Post(aUrl, aParam);
            end;
          finally
            aParam.Free;
          end;
        end
        else
        begin
          if (aEndPoint <> enpPedidoAlterarStatus) then
           Request.ContentType := 'application/json'
          else
          begin
            if not(FStatusPedido in [spRejeitado, spSolicitarCancelamento]) then
            begin
               // depois que atualizou o delphi começou dar erro e foi só tirar essa informação que resolveu
              //  Request.CustomHeaders.Add('Content-Length: 0');
            end
            else
              Request.ContentType := 'application/json';
          end;

          if (aEndPoint in [enpCardapioItemAdicionar,
                            enpCardapioCategoriaLinkarItemAlterar,
                            enpCardapioCategoriaLinkarItem]) then
            Request.AcceptEncoding := 'gzip, deflate';


          if aArgEnvio <> nil then
            aDataStream := TStringStream.Create(aArgEnvio.Text, TEncoding.UTF8)
          else
            aDataStream := TStringStream.Create('', TEncoding.UTF8);
          try
            case aEndPoint of
              enpCardapioItemAdicionar:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioItemAlterar:
                FRetornoEnvio := Put(aUrl, aDataStream);
              enpCardapioCategoriaAdicionar:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioCategoriaAlterar:
                FRetornoEnvio := Patch(aUrl, aDataStream);
              enpCardapioCategoriaExcluir:
                FRetornoEnvio := Delete(aUrl);
              enpCardapioCategoriaLinkarItem:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioCategoriaLinkarItemAlterar:
                FRetornoEnvio := Patch(aUrl, aDataStream);


              enpCardapioProdutoLinkarGrupoOpcoes:
              FRetornoEnvio := Post(aUrl, aDataStream);

              enpCardapioGrupoOpcoesAdicionar:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioGrupoOpcoesExcluir:
                FRetornoEnvio := Delete(aUrl);
              enpCardapioOpcaosAdicionar:
                FRetornoEnvio := Post(aUrl, aDataStream);

              enpInterrupcaoAdcionar:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpInterrupcaoExcluir:
                FRetornoEnvio := Delete(aUrl);


              enpPedidoEventoAcknowledgment:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpRestauranteAlterarStatus:
                FRetornoEnvio := Put(aUrl, aDataStream);
              enpRestauranteFechar:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpRestauranteAbrir:
                Delete(aUrl, aDataStream);




              enpCardapioItemLinkarCategoriaSubItem:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioItemAlterarStatus:
                FRetornoEnvio := Patch(aUrl, aDataStream);
              enpCardapioItemAlterarPreco:
                FRetornoEnvio := Patch(aUrl, aDataStream);
              enpCardapioCategoriaSubItemAdicionar:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioCategoriaSubItemLinkarSubItem:
                FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioCategoriaSubItemAlterar:
                FRetornoEnvio := Put(aUrl, aDataStream);
              enpPedidoAlterarStatus:
                begin
                  if FStatusPedido in [spRejeitado, spSolicitarCancelamento] then
                    FRetornoEnvio := Post(aUrl, aDataStream)
                  else
                  begin
                    FRetornoEnvio := Post(aUrl, aArgEnvio);
                  end;
                end;
               enpEntregaSolicitarMotorista:
                FRetornoEnvio := Post(aUrl, aDataStream);
               enpEntregaCancelarSolicitacao:
                FRetornoEnvio := Post(aUrl, aDataStream);

              enpCardapioProdutoExcluir:
                FRetornoEnvio := Delete(aUrl);
            end;
          finally
            aDataStream.Free;
          end;
        end;
        SetRetornoR(ResponseCode, FRetornoEnvio, ClassName);
      end;
      Result := True;
    except
      on E: Exception do
      begin
        Result := False;
        FRetornoEnvio := '';
        if E is EIdHTTPProtocolException then
        begin
          FRetornoEnvio := UTF8Decode(EIdHTTPProtocolException(E).ErrorMessage);
          FRetornoEnvio := EIdHTTPProtocolException(E).Message;
          FRetornoEnvio := IdHTTPConexao.Response.ResponseText;
          case EIdHTTPProtocolException(E).ErrorCode of
            400:
              FRetornoEnvio :=
                'Bad Request - Verifique o body da requisição.' + sLineBreak + EIdHTTPProtocolException(E).Message + sLineBreak + UTF8Decode(EIdHTTPProtocolException(E).ErrorMessage);
            401:
              FRetornoEnvio :=
                ' Unauthorized - Token/Credencial invalido. Obtenha um novo token antes da utilização das APIs.';
            403:
              FRetornoEnvio := 'Forbidden - Sem autorização para obter a requisição.';
            404:
              begin
                case aEndPoint of
                  enpPedidoDetalhar:
                    FRetornoEnvio := 'Not found - Não foi possível acessar o pedido: ' + aReference +
                      ' pois o mesmo não foi localizado para o usuário/restaurante.';
                  enpCardapioItemAlterarPreco:
                    FRetornoEnvio := 'Not found - Não foi possível alterar o preço do item pois o mesmo não foi localizado para o usuário/restaurante.';
                  enpPedidoAlterarStatus:
                    FRetornoEnvio := 'Not found - Não foi possível alterar o status do pedido: ' + aReference +
                      ' pois o mesmo não foi localizado para o usuário/restaurante.';
                  enpCardapioItemAlterarStatus:
                    FRetornoEnvio :=
                      'Not found - Não foi possível alterar o status do item pois o mesmo não foi localizado para o usuário/restaurante.';
                  enpRestauranteAlterarStatus:
                    FRetornoEnvio :=
                      'Not found - Não foi possível alterar o status da restaurante pois o mesmo não foi localizado para o usuário/restaurante.';
                  enpPedidoEventoPolling:
                    Result := True;
                  enpPedidoEventoAcknowledgment:
                    Result := True;
                  enpCardapioCategoriaListar:
                    FRetornoEnvio := 'Not found - Nenhuma categoria não foi localizada para o usuário/restaurante.';
                  enpCardapioItemListar:
                    FRetornoEnvio := 'Not found - Nenhum item não foi localizado para o usuário/restaurante.';
                  enpCardapioSubItemListar:
                    FRetornoEnvio := 'Not found - Nenhum sub item não foi localizado para o usuário/restaurante.';
                end;
              end;
            409:
              begin
                case aEndPoint of
                  enpCardapioCategoriaAdicionar:
                    FRetornoEnvio := 'Conflict - Já existe uma categoria cadastrada com o ExternalCode informado.';
                  enpCardapioItemAdicionar:
                    FRetornoEnvio := 'Conflict - Já existe um item cadastrado com o ExternalCode informado.';
                  enpCardapioCategoriaLinkarItem:
                    FRetornoEnvio := 'Conflict - Já existe um item cadastrado com o ExternalCode associado a categoria.';
                  enpCardapioCategoriaSubItemAdicionar:
                    FRetornoEnvio := 'Conflict - Já existe uma categoria de sub item cadastrada com o ExternalCode informado.';
                  enpCardapioSubItemAdicionar:
                    FRetornoEnvio := 'Conflict - Já existe um sub item cadastrado com o ExternalCode informado.';

                end;
              end;
            429:
              FRetornoEnvio :=
                'Too many requests - Muitas requisições foram realizadas em um curto espaço de tempo. Aguarde e tente novamente mais tarde.';
            500:
              FRetornoEnvio := '500 - Internal server error - ' + EIdHTTPProtocolException(E).ErrorMessage;
            503:
              FRetornoEnvio := 'Service unavailable - A API iFood está passando por problemas/manutenção - Aguarde 30min e tente novamente.';
          end;
        end
        else if E is EIdOSSLCouldNotLoadSSLLibrary then
          FRetornoEnvio := 'Configuração SSL - ' + E.Message + #13 +
            'Não foi localizado a(s) dll(s) libeay32.dll e/ou ssleay32.dll ou as mesmas estão desatualizadas.';

        if Result = False then
        begin
          if (FRetornoEnvio = '') and (not(aEndPoint in [enpPedidoEventoPolling, enpPedidoEventoAcknowledgment])) then
            FRetornoEnvio := E.Message;

          FRetornoEnvio := FRetornoEnvio + #13 + 'URL: ' + aUrl;
          if aArgEnvio <> nil then
            FRetornoEnvio := FRetornoEnvio + #13 + 'Argumentos: ' +  aArgEnvio.Text;

          if E is EIdOSSLCouldNotLoadSSLLibrary then
            SetRetornoR(769, FRetornoEnvio, E.ClassName)
          else if E is EIdHTTPProtocolException then
            SetRetornoR(EIdHTTPProtocolException(E).ErrorCode, FRetornoEnvio, E.ClassName)
          else
            SetRetornoR(E.HelpContext, FRetornoEnvio, E.ClassName);
        end;
      end;
    end;
  finally
    if IdHTTPConexao <> nil then
      IdHTTPConexao.Free;
    if IdSSL <> nil then
      IdSSL.Free;
  end;
end;

function TiFoodManager.ExcluirInterrupcao(sInterruptionId: string): boolean;
begin
  try
    if (Trim(sInterruptionId) = '') then
      raise Exception.CreateHelp('Id do produto não informado.', 715);

    Result := EnvioHTTPClient(enpInterrupcaoExcluir, sInterruptionId);

  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;
function TiFoodManager.GetRetorno: string;
begin
  Result := FRetornoEnvio;
end;

procedure TiFoodManager.SetRetornoR(iCodigo: Integer; aRetorno, aClassName: string);
begin
  RetornoUltReq.Codigo := iCodigo;
  RetornoUltReq.Retorno := aRetorno;
  RetornoUltReq.Classe := aClassName;
  FRetornoEnvio := aRetorno;
end;

constructor TiFoodManager.Create(aToken, aTokenRefresh, aClientID, aClientSecret, aAuthorizationCode, aAuthorizationCodeVerifier, aMerchantID, aUFFusoHorario: string;
  aExpiresDate: TDateTime);
begin
  inherited Create();
  FConfiguracoes := TConfiguracoes.Create();
  FConfiguracoes.SetUFFusoHorario(aUFFusoHorario);
  FRetornoUltReq := TRetornoUltReq.Create();
  with Configuracoes.Credenciais do
  begin
    Token.FType := 'Bearer';
    Token.Value := aToken;
    Token.RefreshToken := aTokenRefresh;
    Token.ExpiresDate := aExpiresDate;
    ClientID := aClientID;
    ClientSecret := aClientSecret;
    AuthorizationCode := aAuthorizationCode;
    AuthorizationCodeVerifier := aAuthorizationCodeVerifier;
    MerchantID := aMerchantID;
    // Credenciamento(Token.Value, ClientID, ClientSecret);
  end;
end;

function TiFoodManager.AtualizarToken(aToken, aClientID, aClientSecret, aAuthorizationCode, aAuthorizationCodeVerifier: string): boolean;
var
  aArg: TStringList;
begin
  try
    aClientID := Trim(aClientID);
    aClientSecret := Trim(aClientSecret);
    if aClientID = '' then
      raise Exception.CreateHelp('Falta informar o ClientID.', 770);
    if aClientSecret = '' then
      raise Exception.CreateHelp('Falta informar o ClientSecret.', 771);

    Result := False;
    with Configuracoes.Credenciais.Token do
    begin
      if (Value <> '') and (Now > ExpiresDate) then
      begin
        aArg := TStringList.Create;
        try
          aArg.Add('grantType=refresh_token');
          aArg.Add('clientId=' + aClientID);
          aArg.Add('clientSecret=' + aClientSecret);
          aArg.Add('authorizationCode=' + aAuthorizationCode);
          aArg.Add('authorizationCodeVerifier=' + aAuthorizationCodeVerifier);
          if EnvioHTTPClient(enpToken, '', aArg) then
          begin
            Result := True;
            Value := JsonGetValue(FRetornoEnvio, 'accessToken');
            FExpires := StrToIntDef(JsonGetValue(FRetornoEnvio, 'expiresIn'), 0);
            FExpiresDate := IncSecond(Now, Expires);
            FType := JsonGetValue(FRetornoEnvio, 'type');
          end
          else
          begin
            Value := '';
            FExpires := 0;
            FExpiresDate := 0;
            FPermissions := '';
            FType := '';
          end;
        finally
          aArg.Free;
        end;
      end
      else
        Result := True;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

destructor TiFoodManager.Destroy;
begin
  inherited;
  FreeAndNil(FConfiguracoes);
  FreeAndNil(FRetornoUltReq);
end;

function TiFoodManager.GetClient: boolean;
begin
  // with Configuracoes.Credenciais do
  // if Credenciamento(Token.Value, ClientID, ClientSecret, AuthorizationCode, AuthorizationCodeVerifier) then
  // Result := True
  // else
  // Result := False;
end;

function TiFoodManager.GetUrl(aEndPoint: TiFoodEndPoint; aCompl: string): string;
var
  aUrlEndPoint: string;
const
  aUrlBase = 'https://merchant-api.ifood.com.br/';

  function GetVersao(aEndPoint: TiFoodEndPoint): string;
  begin
    if (aEndPoint in [enpToken, enpUserCode]) then
      Result := 'authentication/v1.0'
      // else if (aEndPoint in [enpPedidoDetalhar]) or
      // ((aEndPoint = enpPedidoAlterarStatus) and
      // (FStatusPedido in [spCancelar, spPronto])) then
      // Result := 'v3.0'
      // else if (aEndPoint in [enpPedidoEventoAcknowledgment,
      // enpRestauranteDetalhar]) or((aEndPoint = enpPedidoAlterarStatus) and
      // (FStatusPedido in [spClienteCancelamentoAceito, spClienteCancelamentoNegado])) then
      // Result := 'v2.0'
      // else if aEndPoint = enpPedidoEventoPolling then
      // Result := 'v2.0'
    else if (aEndPoint in [enpCardapioCatalogoListar,
                           enpCardapioCategoriaListar,
                           enpCardapioCategoriaAdicionar,
                           enpCardapioCategoriaAlterar,
                           enpCardapioCategoriaExcluir,
                           enpCardapioItemAdicionar,
                           enpCardapioItemAlterar,
                           enpCardapioItemAlterarPreco,
                           enpCardapioCategoriaLinkarItem,
                           enpCardapioCategoriaLinkarItemAlterar,
                           enpCardapioSubItemListar,
                           enpCardapioProdutoListar,
                           enpCardapioProdutoExcluir,
                           enpCardapioProdutoLinkarGrupoOpcoes,
                           enpCardapioGrupoOpcoesListar,
                           enpCardapioGrupoOpcoesAdicionar,
                           enpCardapioGrupoOpcoesExcluir,
                           enpCardapioOpcaoListar,
                           enpCardapioOpcaosAdicionar]) then
      Result := 'catalog/v1.0'
    else if (aEndPoint in [enpPedidoEventoPolling,
                           enpPedidoEventoAcknowledgment,
                           enpPedidoDetalhar,
                           enpPedidoAlterarStatus]) then
      Result := 'order/v1.0'

    else if (aEndPoint in [enpEntregaSolicitarMotorista,
                           enpEntregaCancelarSolicitacao,
                           enpEntregaConsultarDisponibilidade]) then
      Result := 'shipping/v1.0'
    else
      Result := 'merchant/v1.0';
  end;

// aUrlBase = 'https://merchant-api.ifood.com.br/';
// function GetVersao(aEndPoint: TiFoodEndPoint): string;
// begin                                                                            111111111111111
// if aEndPoint = enpToken then
// Result := ''
// else if (aEndPoint in [enpPedidoDetalhar]) or
// ((aEndPoint = enpPedidoAlterarStatus) and
// (FStatusPedido in [spCancelar, spPronto])) then
// Result := 'v1.0'
// else if (aEndPoint in [enpPedidoEventoAcknowledgment,
// enpRestauranteDetalhar]) or((aEndPoint = enpPedidoAlterarStatus) and
// (FStatusPedido in [spClienteCancelamentoAceito, spClienteCancelamentoNegado])) then
// Result := 'v1.0'
// else if aEndPoint = enpPedidoEventoPolling then
// Result := 'v1.0'
// else
// Result := 'v1.0';
// end;
begin
  aCompl := Trim(aCompl);
  if (aEndPoint in [enpMerchantID,

    enpRestauranteAlterarStatus, enpPedidoDetalhar, enpPedidoAlterarStatus, enpCardapioCategoriaListar, enpCardapioCategoriaLinkarItem,
    enpCardapioItemListar, enpCardapioItemAlterar, enpCardapioItemAlterarImagem, enpCardapioItemAlterarStatus, enpCardapioItemAlterarPreco,
    enpCardapioItemLinkarCategoriaSubItem, enpCardapioCategoriaSubItemAlterar, enpCardapioCategoriaSubItemLinkarSubItem, enpCardapioSubItemListar,
    enpRestauranteFechar, enpRestauranteAbrir]) and (Length(aCompl) <= 0) then
  begin
    Result := 'FALSE';
    exit;
  end;
  Result := '';
  aUrlEndPoint := '';
  case aEndPoint of
    enpToken:
      aUrlEndPoint := '/oauth/token';
    enpUserCode:
      aUrlEndPoint := '/oauth/userCode';
    enpMerchants:
      aUrlEndPoint := '/merchants';
    enpMerchantID:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID;
    enpCardapioCatalogoListar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/catalogs';
    enpCardapioCategoriaListar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/catalogs/' + aCompl;
    enpCardapioCategoriaAdicionar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/catalogs/' + aCompl;
    enpCardapioCategoriaAlterar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/catalogs/' + aCompl;
    enpCardapioCategoriaExcluir:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/catalogs/' + aCompl;

    enpCardapioItemAdicionar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/products';

    enpCardapioItemAlterar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/products/' + aCompl;

    enpCardapioItemAlterarPreco:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/products/price';

    enpCardapioCategoriaLinkarItem:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/categories/' + aCompl;

    enpCardapioCategoriaLinkarItemAlterar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/categories/' + aCompl;

    enpCardapioProdutoListar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/products' + aCompl;

    enpCardapioProdutoExcluir:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/products/' + aCompl;

    enpCardapioGrupoOpcoesListar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/optionGroups';

    enpCardapioGrupoOpcoesAdicionar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/optionGroups';
    enpCardapioGrupoOpcoesExcluir:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/optionGroups/' + aCompl;

    enpCardapioProdutoLinkarGrupoOpcoes:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/optionGroups/' + aCompl;

    enpCardapioOpcaoListar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/optionGroups/' + aCompl;
    enpCardapioOpcaosAdicionar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/optionGroups/' + aCompl;

    enpPedidoEventoPolling:
      aUrlEndPoint := '/events:polling';
    enpPedidoEventoAcknowledgment:
      aUrlEndPoint := '/events/acknowledgment';

    enpPedidoDetalhar:
      aUrlEndPoint := '/orders/' + aCompl;

    enpPedidoAlterarStatus:
      begin
        aUrlEndPoint := '/orders/' + aCompl;
        case FStatusPedido of
          spConfirmado:
            aUrlEndPoint := aUrlEndPoint + '/confirm';
          spIniciarPreparacao:
            aUrlEndPoint := aUrlEndPoint + '/startPreparation';
          spProntoParaRetirar:
            aUrlEndPoint := aUrlEndPoint + '/readyToPickup';
          spEntregando:
            aUrlEndPoint := aUrlEndPoint + '/dispatch';
          spSolicitarCancelamento:
            aUrlEndPoint := aUrlEndPoint + '/requestCancellation';
          spClienteCancelamentoAceito:
            aUrlEndPoint := aUrlEndPoint + '/acceptCancellation';
          spClienteCancelamentoNegado:
            aUrlEndPoint := aUrlEndPoint + '/denyCancellation';


          spRejeitado:
            aUrlEndPoint := aUrlEndPoint + 'rejection';
          spEntregue:
            aUrlEndPoint := aUrlEndPoint + 'delivery';

          spSolicitarEntregador:
            aUrlEndPoint := aUrlEndPoint + '/requestDriver';
        end;
      end;

    enpEntregaConsultarDisponibilidade:
      aUrlEndPoint := aUrlEndPoint + '/orders/' + aCompl + '/deliveryAvailabilities';

    enpEntregaSolicitarMotorista:
      aUrlEndPoint := aUrlEndPoint + '/orders/' + aCompl + '/requestDriver';

    enpEntregaCancelarSolicitacao:
      aUrlEndPoint := aUrlEndPoint + '/orders/' + aCompl + '/cancelRequestDriver';

    enpRestauranteStatus:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/status';
    enpRestauranteDetalhar:
      aUrlEndPoint := '/merchants/';

    enpInterrupcaoListar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/interruptions';
    enpInterrupcaoAdcionar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/interruptions';
    enpInterrupcaoExcluir:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/interruptions/' + aCompl;


    // revisar daqui pra baixo
    enpRestauranteStatusOperacao:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID;
    enpRestauranteAlterarStatus:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/statuses';
    enpRestauranteFechar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/unavailabilities:now';
    enpRestauranteAbrir:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/' + aCompl;


    // enpCardapioCategoriaAdicionar:
    // aUrlEndPoint := '/categories';
    // enpCardapioCategoriaAlterar:
    // aUrlEndPoint := '/categories';
    // enpCardapioCategoriaListar:
    // aUrlEndPoint := '/merchants/' + aCompl + '/catalogs/categories';
    // enpCardapioCategoriaLinkarItem:
    // aUrlEndPoint := '/categories/'+ aCompl + '/skus:link';

    enpCardapioSubItemListar:
      aUrlEndPoint := '/merchants/' + Configuracoes.Credenciais.MerchantID + '/catalogs/' + aCompl;

    enpCardapioItemListar:
      aUrlEndPoint := '/merchants/' + aCompl;

    enpCardapioItemLinkarCategoriaSubItem:
      aUrlEndPoint := '/skus/' + aCompl + '/option-groups:link';

    enpCardapioCategoriaSubItemAdicionar:
      aUrlEndPoint := '/option-groups';

    enpCardapioCategoriaSubItemAlterar:
      aUrlEndPoint := '/option-groups/' + aCompl;
    enpCardapioCategoriaSubItemLinkarSubItem:
      aUrlEndPoint := '/option-groups/' + aCompl + '/skus:link';

    // enpCardapioSubItemListar:
    // aUrlEndPoint := '/merchants/' + aCompl;
    enpCardapioSubItemAdicionar:
      aUrlEndPoint := '/skus';
  end;
  aUrlEndPoint := Trim(aUrlEndPoint);
  if aUrlEndPoint = '' then
    Result := 'FALSE'
  else
    Result := aUrlBase + GetVersao(aEndPoint) + aUrlEndPoint;
end;

function TiFoodManager.InterrupcaoAdicionar(sDescricao: String; dtStart,
  stEnd: TDateTime): Boolean;
var
  aArg: TStringList;
  sDataStart, sDataEnd: String;
begin
  try
    sDescricao := Trim(sDescricao);

    if (sDescricao = '') then
      raise Exception.CreateHelp('Descrição não informada.', 715);

    aArg := TStringList.Create();
    try
      sDataStart := FormatDateTime('yyyy-mm-dd"T"hh:nn:ss.zzz', dtStart); // DateTimeTodhUTC(dtStart, GetUTC(Configuracoes.UFFusoHorario, dtStart));
      sDataEnd := FormatDateTime('yyyy-mm-dd"T"hh:nn:ss.zzz', stEnd); //DateTimeTodhUTC(stEnd, GetUTC(Configuracoes.UFFusoHorario, stEnd));

      aArg.Add('{"description":"' + sDescricao + '"' + ',"start":"' + sDataStart + '"' + ',"end":"' + sDataEnd + '"' + '}');
      Result := EnvioHTTPClient(enpInterrupcaoAdcionar, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;


function TiFoodManager.ListarInterrupcoes(): boolean;
begin
  try
    Result := EnvioHTTPClient(enpInterrupcaoListar);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.ListarRestaurantes: boolean;
begin
  try
    Result := EnvioHTTPClient(enpMerchants);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.ObterCodigoAutorizacao(): boolean;
var
  aArg: TStringList;
begin
  try
    Result := False;
    with Configuracoes.Credenciais do
    begin
      if ClientID = '' then
        raise Exception.CreateHelp('Falta informar o ClientID.', 770);
      // if ClientSecret = '' then
      // raise Exception.CreateHelp('Falta informar o ClientSecret.', 771);
      aArg := TStringList.Create;
      try
        aArg.Add('clientId=' + ClientID);

        if EnvioHTTPClient(enpUserCode, '', aArg) then
        begin
          Result := True;
          UserCode := JsonGetValue(FRetornoEnvio, 'userCode');
          AuthorizationCodeVerifier := JsonGetValue(FRetornoEnvio, 'authorizationCodeVerifier');
          VerificationUrl := JsonGetValue(FRetornoEnvio, 'verificationUrl');
          VerificationUrlComplete := JsonGetValue(FRetornoEnvio, 'verificationUrlComplete');
          ExpiresIn := StrToIntDef(JsonGetValue(FRetornoEnvio, 'expiresIn'), 0);
          FExpiresCodeDate := IncSecond(Now, ExpiresIn);
        end
        else
        begin
          UserCode := '';
          AuthorizationCodeVerifier := '';
          VerificationUrl := '';
          VerificationUrlComplete := '';
          ExpiresIn := 0;
          FExpiresCodeDate := 0;
        end;
      finally
        aArg.Free;
      end;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.ObterToken(aAuthorizationCode, aAuthorizationCodeVerifier: string; aAtualizar: boolean): boolean;
var
  aArg: TStringList;
begin
  try
    Result := False;
    aAuthorizationCode := Trim(aAuthorizationCode);
    aAuthorizationCodeVerifier := Trim(aAuthorizationCodeVerifier);
    if aAuthorizationCode = '' then
      raise Exception.CreateHelp('Falta informar o AuthorizationCode.', 770);
    if aAuthorizationCodeVerifier = '' then
      raise Exception.CreateHelp('Falta informar o AuthorizationCodeVerifier.', 771);

    with Configuracoes.Credenciais do
    begin
      if ClientID = '' then
        raise Exception.CreateHelp('Falta informar o ClientID.', 770);
      if ClientSecret = '' then
        raise Exception.CreateHelp('Falta informar o ClientSecret.', 771);
      aArg := TStringList.Create;
      try
        if (aAtualizar) then
        begin
          aArg.Add('grantType=refresh_token');
          aArg.Add('clientId=' + ClientID);
          aArg.Add('clientSecret=' + ClientSecret);
          aArg.Add('refreshToken=' + Token.RefreshToken);
        end
        else
        begin
          aArg.Add('grantType=authorization_code');
          aArg.Add('clientId=' + ClientID);
          aArg.Add('clientSecret=' + ClientSecret);
          aArg.Add('authorizationCode=' + aAuthorizationCode);
          aArg.Add('authorizationCodeVerifier=' + aAuthorizationCodeVerifier);
        end;

        if EnvioHTTPClient(enpToken, '', aArg) then
        begin
          Result := True;
          with Token do
          begin
            Value := JsonGetValue(FRetornoEnvio, 'accessToken');
            RefreshToken := JsonGetValue(FRetornoEnvio, 'refreshToken');
            FExpires := StrToIntDef(JsonGetValue(FRetornoEnvio, 'expiresIn'), 0);
            FExpiresDate := IncSecond(Now, Expires);
            FType := JsonGetValue(FRetornoEnvio, 'type');
          end;
        end
        else
        begin
          UserCode := '';
          AuthorizationCodeVerifier := '';
          VerificationUrl := '';
          VerificationUrlComplete := '';
          ExpiresIn := 0;
          FExpiresCodeDate := 0;
        end;
      finally
        aArg.Free;
      end;
    end;
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{ TConfiguracoes }

constructor TConfiguracoes.Create;
begin
  FCredenciais := TCredenciais.Create;
end;

destructor TConfiguracoes.Destroy;
begin
  inherited;
  FreeAndNil(FCredenciais);
end;

function TConfiguracoes.GetUFFusoHorario: string;
begin
  Result := FUFFusoHorario;
end;

procedure TConfiguracoes.SetUFFusoHorario(const Value: string);
begin
  FUFFusoHorario := Value;
end;

{ TCredenciais }

constructor TCredenciais.Create;
begin
  FToken := TToken.Create;
end;

destructor TCredenciais.Destroy;
begin
  inherited;
  FreeAndNil(FToken);
end;

end.
