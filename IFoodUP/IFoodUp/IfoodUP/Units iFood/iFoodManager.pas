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
  IdMultipartFormData, IdSSLOpenSSL, REST.Json, Generics.Collections,
  {$IFDEF VCL}
    Graphics,
  {$ELSE}
    FMX.Graphics,
  {$ENDIF}
  {$IF CompilerVersion > 27.0}
    JSON
  {$ELSE}
    Data.DBXJson
  {$ENDIF};

function GetUFFusoHorario: string;

type
  TToken = class
  private
    FValue:         string;
    FExpires:       Integer;
    FExpiresDate:   TDateTime;
    FPermissions:   string;
    FType:          string;
  public
    property Value:         string    read FValue         write FValue;
    property Expires:       Integer   read FExpires;
    property ExpiresDate:   TDateTime read FExpiresDate;
    property Permissions:   string    read FPermissions;
    property &Type:         string    read FType;
  end;

type
  TCredenciais = class
  private
    FClientID:      string;
    FClientSecret:  string;
    FUsername:      string;
    FPassword:      string;
    FToken:         TToken;
  private
    constructor Create;
  public
    destructor Destroy; override;
    property ClientID:      string    read FClientID      write FClientID;
    property ClientSecret:  string    read FClientSecret  write FClientSecret;
    property Username:      string    read FUsername      write FUsername;
    property Password:      string    read FPassword      write FPassword;
    property Token:         TToken    read FToken         write FToken;
  end;

type
  TConfiguracoes = class
  private
    FCredenciais:   TCredenciais;
    class var FUFFusoHorario: string;
  private
    constructor Create;
    procedure SetUFFusoHorario(const Value: string);
  public
    destructor Destroy; override;
    function GetUFFusoHorario: string;
    property Credenciais:   TCredenciais read FCredenciais     write FCredenciais;
    property UFFusoHorario: string       read GetUFFusoHorario write SetUFFusoHorario;
  end;

type
  TRetornoUltReq = class
  private
    FCodigo:  Integer;
    FRetorno: string;
    FClasse:  string;
  public
    property Codigo:  Integer read FCodigo    write FCodigo;
    property Retorno: string  read FRetorno   write FRetorno;
    property Classe:  string  read FClasse    write FClasse;
  end;

  TiFoodManager = class
  private
    FConfiguracoes: TConfiguracoes;
    FRetornoUltReq: TRetornoUltReq;
    FStatusPedido:  TiFoodStatusPedido;
    FRetornoEnvio:  string;
    function GetClient: boolean;
    function GetUrl(aEndPoint: TiFoodEndPoint; aCompl: string): string;
    function EnvioHTTPClient(aEndPoint: TiFoodEndPoint; aReference: string = ''; aArgEnvio: TStringList = nil; aLocalArq: string = ''): boolean;
    function Credenciamento(aToken, aClientID, aClientSecret, aUsername, aPassword: string): boolean;
    procedure SetRetornoR(iCodigo: Integer; aRetorno, aClassName: string);
  public
    property Configuracoes: TConfiguracoes read FConfiguracoes write FConfiguracoes;
    property RetornoUltReq: TRetornoUltReq read FRetornoUltReq write FRetornoUltReq;
    /// <summary>Função que cria o objeto e cria um Token de acesso. Esse token é renovado automaticamente a cada hora.
    /// Só é necessário informar o parametro aToken, caso você tenha um Token. Caso deseja criar um, não é necessário preencher.</summary>
    constructor Create(aToken, aClientID, aClientSecret, aUsername, aPassword, aUFFusoHorario: string) overload;
    destructor Destroy; override;
    /// <returns>Rertona em forma de string o valor obtido através requisição enviada ao HTTPConexao</returns>
    function GetRetorno: string;

{Pedido}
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
    function PedidoDetalhar(sCorrelationId: string): TiFoodPedido;

    /// <summary> Muda o status de um pedido.</summary>
    /// <param name="sCorrelationId">Código do pedido no iFood</param>
    /// <param name="spStatus">Status que será atribuido ao pedido</param>
    /// <param name="sMotivo">Preencher apenas se o status for spRejeiction</param>
    function PedidoAlterarStatus(sCorrelationId: string;
      spStatus: TiFoodStatusPedido; sMotivo: string = ''; crCancelCode: TiFoodCancelCode = crOther): boolean;

    {$IFDEF VCL}
    /// <summary>Captura a imagem com base no tipo de pagamento informado</summary>
    /// <param name="tpPag">Código da forma de pagamento do pedido</param>
    /// <param name="aPicture">Objeto que irá receber a imagem</param>
    procedure PedidoPagamentoImagem(tpPag: TiFoodFormaPagamento; aPicture: TPicture);
    {$ENDIF}

{Restaurante}
    /// <summary>Muda o status do restaurante - Disponível ou indisponível</summary>
    /// <param name="sMerchantId">Código do restauarante no iFood</param>
    /// <param name="spStatus">Status que será atribuido ao restaurante</param>
    /// <param name="sMotivo">Necessário apenas se o status for sfIndisponivel</param>
    function RestauranteAlterarStatus(sMerchantId: string; sfStatus: TiFoodStatus;
      sMotivo: string = ''): boolean;

    /// <summary>Fecha o restaurante por alguns um tempo determinado.
    /// O restaurante é aberto automaticamente após esse prazo.</summary>
    /// <param name="sIdMerchant">Código longo do restauarante no iFood</param>
    /// <param name="sDescription">Motivo de estar fechando o restaurante</param>
    /// <param name="iMinutes">Tempo em minutos em que o restaurante irá ficar fechado</param>
    function RestauranteFechar(sIdMerchant, sDescription: string; iMinutes: Integer): Boolean;

    /// <summary>Abre o restaurante que foi fechado por um tempo determinado
    /// (abrir antes que o prazo para abrir automaticamente chegue)</summary>
    /// <param name="sIdMerchant">Código longo do restauarante no iFood</param>
    /// <param name="sIdUnavailability">Código que foi gerado quando o restaurante
    /// foi fechado por um tempo determinado. Para obter esse código é necessário executar a
    ///função RestauranteDetalhar</param>
    function RestauranteAbrir(sIdMerchant, sIdUnavailability: string): Boolean;

    /// <summary>Retorna todas as informarções dos restaurantes que pertencem ao ClientId</param>
    function RestauranteDetalhar: TiFoodRestaurante;


{Cardápio - Categoria}
    /// <summary>Lista todas as categorias do cardápio de um restaurante</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    function CardapioCategoriaListar(sMerchantId: string): boolean;

    /// <summary>Adiciona uma nova categoria no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sDescription">Descrição da catetoria</param>
    /// <param name="sExternalCode">Código da categoria no PDV</param>
    /// <param name="iOrder">Ordem da categoria no cardápio</param>
    /// <param name="ctTemplate">Template da categoria</param>
    function CardapioCategoriaAdicionar(sMerchantId, sName, sDescription,
      sExternalCode: string; iOrder: Integer = 0; ctTemplate: TiFoodCardapioTemplate = ctPadrao): boolean;

    /// <summary>Altera uma categoria existente no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sDescription">Descrição da catetoria</param>
    /// <param name="sExternalCode">Código da categoria no PDV</param>
    /// <param name="sfAvailability">Status da categoria</param>
    function CardapioCategoriaAlterar(sMerchantId, sName, sDescription,
      sExternalCode: string; sfAvailability: TiFoodStatus; iOrder: Integer = 0): boolean;

    /// <summary>Exclui uma categoria existente no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sDescription">Descrição da catetoria</param>
    /// <param name="sExternalCode">Código da categoria no PDV</param>
    function CardapioCategoriaExcluir(sMerchantId, sExternalCode: string): boolean;

    /// <summary>Linka uma categoria com um item</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCodeCategory">Código da categoria no PDV</param>
    /// <param name="sExternalCodeItem">Código do item no PDV</param>
    /// <param name="iOrder">Ordem que o item aparecerá na categoria</param>
    function CardapioCategoriaLinkarItem(sMerchantId, sExternalCodeCategory,
      sExternalCodeItem: string; iOrder: Integer): boolean;

{Cardápio - Item}
    /// <summary>Lista todos os itens de uma categoria do cardápio de um restaurante</summary>
    /// <param name="slMerchantIds">Código do restaurante no iFood</param>
    /// <param name="sCategoryId">Código da categoria no iFood (para obter esse
    /// código, utilize o método CardapioCategoriaListar)</param>
    function CardapioItemListar(sMerchantId, sCategoryId: string): boolean;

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
    function CardapioItemAdicionar(sMerchantId, sName, sDescription,
    sExternalCode, sPathImage: string; dPriceOriginal, dPrice: Double;
    sfStatus, sfAvailability: TiFoodStatus): boolean;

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
    function CardapioItemAlterar(sMerchantId, sName, sDescription,
    sExternalCode, sPathImage: string; dPriceOriginal, dPrice: Double;
    sfStatus, sfAvailability: TiFoodStatus): boolean;

    /// <summary>Insere/Altera a imagem de um item</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCode">Código do item no PDV</param>
    /// <param name="sPathImage">Caminho completo da imagem do item</param>
    function CardapioItemAlterarImagem(sMerchantId, sExternalCode, sPathImage: string): boolean;

    /// <summary>Muda o status de um item - Habilita pra venda ou não.</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCode">Código do item no PDV</param>
    /// <param name="sfStatus">Status que será atribuido ao item</param>
    function CardapioItemAlterarStatus(sMerchantId, sExternalCode: string;
      sfStatus: TiFoodStatus): boolean;

    /// <summary>Muda o preço de um item para vários restaurantes (O usuário tem que ter acesso aos restaurantes informados)</summary>
    /// <param name="slMerchantIds">Lista com os códigos dos restaurantes</param>
    /// <param name="sExternalCode">Código do item no PDV</param>
    /// <param name="dPrice">Preço de venda do item</param>
    /// <param name="dtStartDate">Data que começará a valer</param>
    function CardapioItemAlterarPreco(slMerchantIds: TStringList;
      sExternalCode: string; dPrice: Double; dtStartDate: TDateTime): boolean;

    /// <summary>Linka um item a uma categoria de subitem</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCodeItem">Código do item no PDV</param>
    /// <param name="sExternalCodeSubItemCategoria">Código da categoria do
    /// SubItem no PDV</param>
    /// <param name="iOrder">Ordem que a categoria de subitem aparecerá no item</param>
    /// <param name="iQuantMin">Quant miníma de complemento/subitens para escolher</param>
    /// <param name="iQuantMax">Quant máxima de complemento/subitens para escolher</param>

    function CardapioItemLinkarCategoriaSubItem(sMerchantId, sExternalCodeItem,
      sExternalCodeSubItemCategoria: string; iOrder, iQuantMin, iQuantMax: Integer): boolean;

{Cardápio - Categoria SubItem}
    /// <summary>Adiciona uma nova categoria de sub item no cardápio
    /// Categoria sub item é: Escolha o sabor, Tipo da carne</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sExternalCode">Código da categoria sub item no PDV</param>
    /// <param name="sfAvailability">Informa se irá ficar disponível ou não</param>
    /// <param name="iSequence">A ordem que irá aparecer no aplicativo</param>
    /// <param name="iQuantMin">Quant miníma de complemento/subitens para escolher</param>
    /// <param name="iQuantMax">Quant máxima de complemento/subitens para escolher</param>
    function CardapioCategoriaSubItemAdicionar(sMerchantId, sName,
      sExternalCode: string; sfAvailability: TiFoodStatus; iSequence, iQuantMin,
      iQuantMax: Integer): boolean;

    /// <summary>Altera uma categoria de sub item no cardápio
    /// Categoria sub item é: Escolha o sabor, Tipo da carne</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome da categoria</param>
    /// <param name="sExternalCode">Código da categoria sub item no PDV</param>
    /// <param name="sfAvailability">Informa se irá ficar disponível ou não</param>
    /// <param name="iSequence">A ordem que irá aparecer no aplicativo</param>
    /// <param name="iQuantMin">Quant miníma de complemento/subitens para escolher</param>
    /// <param name="iQuantMax">Quant máxima de complemento/subitens para escolher</param>
    function CardapioCategoriaSubItemAlterar(sMerchantId, sName,
      sExternalCode: string; sfAvailability: TiFoodStatus; iSequence, iQuantMin,
      iQuantMax: Integer): boolean;

    /// <summary>Linka uma categoria de sub item com um sub item</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sExternalCodeSubItem">Código do subitem no PDV</param>
    /// <param name="sExternalCodeSubItemCategoria">Código da categoria do
    /// SubItem no PDV</param>
    /// <param name="iOrder">Ordem que a categoria de subitem aparecerá no item</param>
    function CardapioCategoriaSubItemLinkarSubItem(sMerchantId, sExternalCodeSubItemCategoria,
      sExternalCodeSubItem: string; iOrder: Integer): boolean;

{Cardápio - SubItem}
    /// <summary>Lista todos os sub itens de um item do cardápio de um restaurante
    /// Incluindo suas categorias (categoria sub item)</summary>
    /// <param name="slMerchantIds">Código do restaurante no iFood</param>
    /// <param name="sSkuId">Código do item no iFood (para obter esse código,
    /// utilize o método CardapioCategoriaItemListar)</param>
    function CardapioSubItemListar(sMerchantId, sSkuId: string): boolean;

    /// <summary>Adiciona um novo sub item/complemento no cardápio</summary>
    /// <param name="sMerchantId">Código do restaurante no iFood</param>
    /// <param name="sName">Nome do sub item</param>
    /// <param name="sDescription">Descrição do sub item</param>
    /// <param name="sExternalCode">Código do sub item no PDV</param>
    /// <param name="dPrice">Preço de venda do item</param>
    /// <param name="sfStatus">Informa se irá ficar disponível ou não</param>
    /// <param name="sfAvailability">Informa se irá ficar disponível ou não</param>
    function CardapioSubItemAdicionar(sMerchantId, sName, sDescription,
    sExternalCode: string; dPrice: Double; sfStatus, sfAvailability: TiFoodStatus): boolean;
  end;

implementation

function GetUFFusoHorario: string;
begin
  Result := TConfiguracoes.FUFFusoHorario;
end;

{Pedido}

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
  Result        := TPollings.Create;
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
  FIds   := '';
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

function TiFoodManager.PedidoDetalhar(sCorrelationId: string): TiFoodPedido;
begin
  try
    sCorrelationId := Trim(sCorrelationId);
    if sCorrelationId = '' then
      raise Exception.CreateHelp('Falta informar o código do pedido no Correlationid.', 700);

    if EnvioHTTPClient(enpPedidoDetalhar, sCorrelationId) then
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

function TiFoodManager.PedidoAlterarStatus(sCorrelationId: string; spStatus: TiFoodStatusPedido; sMotivo: string; crCancelCode: TiFoodCancelCode): boolean;
var
  aArg: TStringList;
  aPolling: TPollings;
  x, iTentativas: Integer;
  lProcessou: boolean;
begin
  try
    FStatusPedido  := spStatus;
    sCorrelationId := Trim(sCorrelationId);
    sMotivo        := Trim(sMotivo);

    if sCorrelationId = '' then
      raise Exception.CreateHelp('Falta informar o código do pedido no Correlationid.', 701);

    if not (spStatus in [spIntegrado, spRejeitado, spConfirmado, spEntregando,
                         spEntregue, spCancelar, spPronto, spAlterarTempoPreparo, spClienteCancelamentoAceito, spClienteCancelamentoNegado]) then
      raise Exception.CreateHelp('O status: ' + StatusPedidoToStrDesc(spStatus) +
        ' não pode ser enviado ao iFood por se tratar de um status que só pode ser recebido.', 702);

    if FStatusPedido in[spRejeitado, spCancelar] then
    begin
      if sMotivo = '' then
        raise Exception.CreateHelp
          ('Falta informar um motivo para alterar o status do pedido para rejeitado.', 703);
      aArg := TStringList.Create();
      try
        aArg.Text := '{"details":"' + sMotivo + '", '+#13+
                     '"cancellationCode": "'+IntToStr(Ord(crCancelCode))+'"}';
        Result    := EnvioHTTPClient(enpPedidoAlterarStatus, sCorrelationId, aArg);
      finally
        aArg.Free;
      end;
    end
    else
      Result := EnvioHTTPClient(enpPedidoAlterarStatus, sCorrelationId);

    {Verifica se o pedido foi cancelado de fato}
    if (FStatusPedido = spCancelar) and (Result = True) then
    begin
      lProcessou  := False;
      iTentativas := 0; {Número máximo de tentativas para capturar o retorno do cancelamento}
      while (lProcessou = False) and (iTentativas <= 5) do
      begin
        iTentativas := iTentativas + 1;
        aPolling    := PedidoEventoPolling;
        try
          for x := 0 to aPolling.Count - 1 do
          begin
            if aPolling.Items[x].correlationId = sCorrelationId then
            begin
              FStatusPedido := aPolling.Items[x].Code;
              if FStatusPedido in [spCancelado, spFalhaAoCancelar, spConcluido] then
              begin
                lProcessou := True;
                break;
              end;
            end;
          end;
        finally
          if aPolling <> nil then
            aPolling.Free;
        end;
      end;

      if FStatusPedido = spCancelado then
        Result := True
      else if FStatusPedido = spFalhaAoCancelar then
        Result := False
      else
        raise Exception.CreateHelp('Não foi possível verificar se o pedido "'+sCorrelationId+'" foi cancelado.'+#13+
                         'Se o pedido foi criado a mais de 12 horas não será possível verificar o retorno do cancelamento.'+#13+
                         'Verifique no portal se o mesmo foi cancelado.', 704);
    end;
  except
    On E: Exception do
    begin
      Result        := False;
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

    GetImageByUrl(
      'https://static-images.ifood.com.br/image/upload/icones/pgto/'+
      FormaPagamentoToStrAbv(tpPag),
      aPicture);
  except
    On Exception do;
  end;
end;
{$ENDIF}

{Restaurante}

function TiFoodManager.RestauranteFechar(sIdMerchant, sDescription: string; iMinutes: Integer): Boolean;
var
  aArg: TStringList;
begin
  try
    sIdMerchant  := Trim(sIdMerchant);
    sDescription := Trim(sDescription);

    if not IsGUIDValid(sIdMerchant) then
      raise Exception.CreateHelp('Falta informar o GUID do restauante no IdMerchant ou GUID informado é inválido.', 705);

    if sDescription = '' then
      raise Exception.CreateHelp('Falta informar a descrição para fechar o restaurante no Description.', 706);

    if iMinutes <= 14 then
      raise Exception.CreateHelp('Só é possível fechar o restaurante por 15 minutos ou mais.', 707);

    aArg := TStringList.Create();
    try
      aArg.Add('{"description":"' + sDescription + '","minutes":'+IntToStr(iMinutes)+'}');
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

function TiFoodManager.RestauranteAbrir(sIdMerchant, sIdUnavailability: string): Boolean;
begin
  try
    sIdMerchant       := Trim(sIdMerchant);
    sIdUnavailability := Trim(sIdUnavailability);

    if not IsGUIDValid(sIdMerchant) then
      raise Exception.CreateHelp('Falta informar o GUID do restauante no IdMerchant ou GUID informado é inválido.', 708);

    if not IsGUIDValid(sIdUnavailability) then
      raise Exception.CreateHelp('Falta informar o GUID do da indisponibilidade no IdUnavailability ou GUID informado é inválido.', 709);

    Result := EnvioHTTPClient(enpRestauranteAbrir, sIdMerchant+'/unavailabilities/'+sIdUnavailability);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.RestauranteAlterarStatus(sMerchantId: string;
  sfStatus: TiFoodStatus; sMotivo: string): boolean;
var
  aArg: TStringList;
begin
  try
    sMerchantId   := Trim(sMerchantId);
    sMotivo       := Trim(sMotivo);

    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 710);

    if not (sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 711);

    aArg := TStringList.Create();
    try
      aArg.Add('{"status":"' + StatusToStrNome(sfStatus) + '"');
      if sfStatus = sfIndisponivel then
      begin
        if sMotivo = '' then
          raise Exception.CreateHelp
            ('Falta informar um motivo para alterar o status do restaurante para indisponível.', 712);
        aArg.Add(',"reason":"' + sMotivo + '"}');
      end
      else
        aArg.Text := aArg.Text + '}';
      Result := EnvioHTTPClient(enpRestauranteAlterarStatus, sMerchantId, aArg);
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
      Result := TJSON.JsonToObject<TiFoodRestaurante>('{"Items": '+FRetornoEnvio+'}')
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

{Cardápio - Categoria}

function TiFoodManager.CardapioCategoriaListar(sMerchantId: string): boolean;
begin
  try
    sMerchantId := Trim(sMerchantId);
    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 714);

     Result := EnvioHTTPClient(enpCardapioCategoriaListar, sMerchantId);
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaAdicionar(sMerchantId, sName,
sDescription, sExternalCode: string; iOrder: Integer = 0; ctTemplate: TiFoodCardapioTemplate = ctPadrao): boolean;
var
  aArg: TStringList;
begin
  try
    sName         := Trim(sName);
    sExternalCode := Trim(sExternalCode);
    sDescription  := Trim(sDescription);

    if (sName = '') or (Length(sName) > 25) then
      raise Exception.CreateHelp('O nome da categoria deve ter no mínimo 1 e no máximo 25 caractéres.', 715);
    if Length(sDescription) > 250 then
      raise Exception.CreateHelp('O nome do item deve ter no máximo 250 caractéres.', 716);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCode', 717);
    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":'+sMerchantId+',"externalCode":"'+sExternalCode+
               '","name":"'+sName+'","description":"'+sDescription+'","order":'+IntToStr(iOrder)+
               ',"template":"'+CardapioTemplateToStrNome(ctTemplate)+'"}');
      Result := EnvioHTTPClient(enpCardapioCategoriaAdicionar, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaAlterar(sMerchantId, sName, sDescription, sExternalCode: string; sfAvailability: TiFoodStatus; iOrder: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sName         := Trim(sName);
    sExternalCode := Trim(sExternalCode);
    sDescription  := Trim(sDescription);

    if (sName = '') or (Length(sName) > 25) then
      raise Exception.CreateHelp('O nome da categoria deve ter no mínimo 1 e no máximo 25 caractéres.', 715);
    if Length(sDescription) > 250 then
      raise Exception.CreateHelp('O nome do item deve ter no máximo 250 caractéres.', 716);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCode', 717);
    if not (sfAvailability in [sfDisponivel, sfIndisponivel, sfExcluir]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 734);
    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":'+sMerchantId+',"externalCode":"'+sExternalCode+
               '","name":"'+sName+'","description":"'+sDescription+'","order":'+IntToStr(iOrder)+
               ',"availability":"'+StatusToStrNome(sfAvailability)+'"}');
      Result := EnvioHTTPClient(enpCardapioCategoriaAlterar, '', aArg);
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

function TiFoodManager.CardapioCategoriaExcluir(sMerchantId, sExternalCode: string): boolean;
begin
  try
    Result := CardapioCategoriaAlterar(sMerchantId, 'Exclusão de categoria', 'Exclusão de categoria', sExternalCode, sfExcluir, 1);
  except
    On E: Exception do
    begin
      Result := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaLinkarItem(sMerchantId,
  sExternalCodeCategory, sExternalCodeItem: string; iOrder: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sMerchantId           := Trim(sMerchantId);
    sExternalCodeCategory := Trim(sExternalCodeCategory);
    sExternalCodeItem     := Trim(sExternalCodeItem);

    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 717);
    if sExternalCodeCategory = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCodeCategory.', 718);
    if sExternalCodeItem = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCodeItem.', 719);
    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":'+sMerchantId+
               ',"externalCode":"'+sExternalCodeItem+
               '","order":'+IntToStr(iOrder)+'}');
      Result := EnvioHTTPClient(enpCardapioCategoriaLinkarItem, sExternalCodeCategory, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{Cardápio Item}

function TiFoodManager.CardapioItemListar(sMerchantId, sCategoryId: string): boolean;
begin
  try
    sMerchantId := Trim(sMerchantId);
    sCategoryId := Trim(sCategoryId);

    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 720);
    if not IsGUIDValid(sCategoryId) then
      raise Exception.CreateHelp('Falta informar o GUID da categoria no CategoryId.', 721);

     Result := EnvioHTTPClient(enpCardapioItemListar, sMerchantId+'/menus/categories/'+sCategoryId);
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAdicionar(sMerchantId, sName, sDescription,
  sExternalCode, sPathImage: string; dPriceOriginal, dPrice: Double; sfStatus,
  sfAvailability: TiFoodStatus): boolean;
var
  aArg: TStringList;
  aPromocao: string;
begin
  try
    sName         := Trim(sName);
    sExternalCode := Trim(sExternalCode);
    sDescription  := Trim(sDescription);
    sPathImage    := Trim(sPathImage);

    if (sName = '') or (Length(sName) > 55) then
      raise Exception.CreateHelp('O nome do item deve ter no mínimo 1 e no máximo 55 caractéres.', 722);
    if Length(sDescription) > 250 then
      raise Exception.CreateHelp('A descrição do item deve ter no máximo 250 caractéres.', 723);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCode.', 724);
    if dPrice < 0 then
      raise Exception.CreateHelp('Falta informar o preço do sub item no Price.', 725);

    if sPathImage <> '' then
      if not FileExists(sPathImage) then
        raise Exception.CreateHelp('Não foi possível localizar a imagem do item: '+sPathImage, 726);


    if sfAvailability = sfNaoMapeado then
      sfAvailability := sfDisponivel;

    if sfStatus = sfNaoMapeado then
      sfStatus := sfDisponivel;

    if not (sfAvailability in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 727);

    if not (sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 728);

    if dPriceOriginal <= 0 then
      dPriceOriginal := dPrice;

    if dPrice < dPriceOriginal then
      aPromocao := 'true'
    else
      aPromocao := 'false';

    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":'+sMerchantId+
                ',"externalCode":"'+sExternalCode+
                '","status":"'+StatusToStrNome(sfStatus)+
                '","name":"'+sName+
                '","description":"'+sDescription+
                '","schedules":[{"dayOfWeek":"SUNDAY"},{"dayOfWeek":"MONDAY"},'+
                '{"dayOfWeek":"TUESDAY"},{"dayOfWeek":"WEDNESDAY"},'+
                '{"dayOfWeek":"THURSDAY"},{"dayOfWeek":"FRIDAY"},'+
                '{"dayOfWeek":"SATURDAY"}],'+
                '"availability":"'+StatusToStrNome(sfAvailability)+
                '","price":{"originalValue": '+FloatToStr(dPriceOriginal)+
                '," promotional": '+aPromocao+
                ',"value":'+FloatToStr(dPrice)+'}}');
      Result := EnvioHTTPClient(enpCardapioItemAdicionar, '', aArg, sPathImage);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAlterar(sMerchantId, sName, sDescription,
  sExternalCode, sPathImage: string; dPriceOriginal, dPrice: Double; sfStatus,
  sfAvailability: TiFoodStatus): boolean;
var
  aArg: TStringList;
  aPromocao: string;
begin
  try
    sName         := Trim(sName);
    sExternalCode := Trim(sExternalCode);
    sDescription  := Trim(sDescription);
    sPathImage    := Trim(sPathImage);

    if (sName = '') or (Length(sName) > 55) then
      raise Exception.CreateHelp('O nome do item deve ter no mínimo 1 e no máximo 55 caractéres.', 729);
    if Length(sDescription) > 250 then
      raise Exception.CreateHelp('O nome do item deve ter no máximo 250 caractéres.', 730);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCode.', 731);
    if dPrice <= 0 then
      raise Exception.CreateHelp('Falta informar o preço do sub item no Price.', 732);

    if sPathImage <> '' then
      if not FileExists(sPathImage) then
        raise Exception.CreateHelp('Não foi possível localizar a imagem do item: '+sPathImage, 733);

    if sfAvailability = sfNaoMapeado then
      sfAvailability := sfDisponivel;

    if sfStatus = sfNaoMapeado then
      sfStatus := sfDisponivel;

    if not (sfAvailability in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 734);

    if not (sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 735);

    if dPriceOriginal <= 0 then
      dPriceOriginal := dPrice;

    if dPrice < dPriceOriginal then
      aPromocao := 'true'
    else
      aPromocao := 'false';

    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":'+sMerchantId+
                ',"externalCode":"'+sExternalCode+
                '","status":"'+StatusToStrNome(sfStatus)+
                '","name":"'+sName+
                '","description":"'+sDescription+
                '","schedules":[{"dayOfWeek":"SUNDAY"},{"dayOfWeek":"MONDAY"},'+
                '{"dayOfWeek":"TUESDAY"},{"dayOfWeek":"WEDNESDAY"},'+
                '{"dayOfWeek":"THURSDAY"},{"dayOfWeek":"FRIDAY"},'+
                '{"dayOfWeek":"SATURDAY"}],"availability":"'+StatusToStrNome(sfAvailability)+
                '","price":{"originalValue": '+FloatToStr(dPriceOriginal)+
                '," promotional": '+aPromocao+
                ',"value":'+FloatToStr(dPrice)+'}}');
      Result := EnvioHTTPClient(enpCardapioItemAlterar, sExternalCode, aArg, sPathImage);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAlterarImagem(sMerchantId, sExternalCode,
  sPathImage: string): boolean;
begin
  try
    sMerchantId   := Trim(sMerchantId);
    sExternalCode := Trim(sExternalCode);
    sPathImage    := Trim(sPathImage);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCode.', 736);
    if sPathImage <> '' then
    begin
      if not FileExists(sPathImage) then
        raise Exception.CreateHelp('Não foi possível localizar a imagem do item: '+sPathImage, 737);
    end
    else
      raise Exception.CreateHelp('Falta informar o caminho da imagem no PathImage.', 738);
    Result := EnvioHTTPClient(enpCardapioItemAlterarImagem, sExternalCode+'/image?restaurant_id='+sMerchantId, nil, sPathImage);
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioItemAlterarPreco(slMerchantIds: TStringList;
  sExternalCode: string; dPrice: Double; dtStartDate: TDateTime): boolean;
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

    if dPrice < 0 then {Aqui pode receber valores zerados}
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
      sData := DateTimeTodhUTC(dtStartDate, GetUTC(Configuracoes.UFFusoHorario, dtStartDate));
      aArg.Text := '{"merchantIds":' + FIds + ',"externalCode":"' +
        sExternalCode + '","price":' + FloatToStr(dPrice) + ',"startDate":"' +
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

function TiFoodManager.CardapioItemAlterarStatus(sMerchantId, sExternalCode: string;
  sfStatus: TiFoodStatus): boolean;
var
  aArg: TStringList;
begin
  try
    sMerchantId   := Trim(sMerchantId);
    sExternalCode := Trim(sExternalCode);

    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 743);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCode.', 744);
    if not (sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 745);

    aArg := TStringList.Create();
    try
      aArg.Add('{"status":"' + StatusToStrNome(sfStatus) + '"}');
      Result := EnvioHTTPClient(enpCardapioItemAlterarStatus, sMerchantId + '/skus/' +
        sExternalCode, aArg);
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

function TiFoodManager.CardapioItemLinkarCategoriaSubItem(sMerchantId,
  sExternalCodeItem, sExternalCodeSubItemCategoria: string; iOrder, iQuantMin,
  iQuantMax: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sMerchantId                   := Trim(sMerchantId);
    sExternalCodeItem             := Trim(sExternalCodeItem);
    sExternalCodeSubItemCategoria := Trim(sExternalCodeSubItemCategoria);

    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 746);
    if sExternalCodeSubItemCategoria = '' then
      raise Exception.CreateHelp('Falta informar o código do sub-item categoria no ExternalCodeSubItemCategoria.', 747);
    if sExternalCodeItem = '' then
      raise Exception.CreateHelp('Falta informar o código do item no ExternalCodeItem.', 748);

    if iQuantMin < 0 then  {A quantidade mínima não pode ser negativa}
      iQuantMin := 0;

    if iQuantMax > 99 then {A quantidade máxima não pode ser maior que 99}
      iQuantMin := 99;


    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":'+sMerchantId+
               ',"skuExternalCode":"'+sExternalCodeSubItemCategoria+
               '","minQuantity":'+IntToStr(iQuantMin)+
               ',"maxQuantity":'+IntToStr(iQuantMax)+
               ',"order":'+IntToStr(iOrder)+'}');
      Result := EnvioHTTPClient(enpCardapioItemLinkarCategoriaSubItem, sExternalCodeItem, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{Cardápio - Categoria Sub Item}

function TiFoodManager.CardapioCategoriaSubItemAdicionar(sMerchantId, sName,
  sExternalCode: string; sfAvailability: TiFoodStatus; iSequence, iQuantMin,
  iQuantMax: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sName         := Trim(sName);
    sExternalCode := Trim(sExternalCode);

    if (sName = '') or (Length(sName) > 25) then
      raise Exception.CreateHelp('O nome da categoria de sub item deve ter no mínimo 1 e no máximo 25 caractéres.', 749);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código da categoria do sub item no ExternalCode.', 750);

    if sfAvailability = sfNaoMapeado then
      sfAvailability := sfDisponivel;

    if not (sfAvailability in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 751);

    if iSequence < 0 then   {A sequencia não pode ser menor que 1}
      iSequence := 1;

    if iQuantMin < 0 then   {A quantidade mínima não pode ser negativa}
      iQuantMin := 0;

    if iQuantMax > 99 then {A quantidade máxima não pode ser maior que 99}
      iQuantMin := 99;

    aArg := TStringList.Create();
    try
      aArg.Add('{"externalCode":"'+sExternalCode+
               '","name":"'+sName+
               '","availability":"'+StatusToStrNome(sfAvailability)+
               '","sequence":'+IntToStr(iSequence)+
               ',"minQuantity":'+IntToStr(iQuantMin)+
               ',"maxQuantity":'+IntToStr(iQuantMax)+
               ',"merchantId":'+sMerchantId+'}');
      Result := EnvioHTTPClient(enpCardapioCategoriaSubItemAdicionar, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaSubItemAlterar(sMerchantId, sName,
  sExternalCode: string; sfAvailability: TiFoodStatus; iSequence, iQuantMin,
  iQuantMax: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sMerchantId   := Trim(sMerchantId);
    sName         := Trim(sName);
    sExternalCode := Trim(sExternalCode);

    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 752);
    if sName = '' then
      raise Exception.CreateHelp('Falta informar o nome da categoria do sub item no Name.', 753);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código da categoria do sub item no ExternalCode.', 754);

    if sfAvailability = sfNaoMapeado then
      sfAvailability := sfDisponivel;

    if not (sfAvailability in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 755);

    if iSequence < 0 then  {A sequencia não pode ser menor que 1}
      iSequence := 1;

    if iQuantMin < 0 then  {A quantidade mínima não pode ser negativa}
      iQuantMin := 0;

    if iQuantMax > 99 then {A quantidade máxima não pode ser maior que 99}
      iQuantMin := 99;

    aArg := TStringList.Create();
    try
      aArg.Add('{"externalCode":"'+sExternalCode+
               '","name":"'+sName+
               '","availability":"'+StatusToStrNome(sfAvailability)+
               '","sequence":'+IntToStr(iSequence)+
               ',"minQuantity":'+IntToStr(iQuantMin)+
               ',"maxQuantity":'+IntToStr(iQuantMax)+
               ',"merchantId":'+sMerchantId+'}');
      Result := EnvioHTTPClient(enpCardapioCategoriaSubItemAlterar, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioCategoriaSubItemLinkarSubItem(sMerchantId,
  sExternalCodeSubItemCategoria, sExternalCodeSubItem: string;
  iOrder: Integer): boolean;
var
  aArg: TStringList;
begin
  try
    sMerchantId                   := Trim(sMerchantId);
    sExternalCodeSubItemCategoria := Trim(sExternalCodeSubItemCategoria);
    sExternalCodeSubItem          := Trim(sExternalCodeSubItem);

    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 756);
    if sExternalCodeSubItemCategoria = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item categoria no ExternalCodeSubItemCategoria.', 757);
    if sExternalCodeSubItem = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCodeSubItem.', 758);

    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":'+sMerchantId+
               ',"externalCode":"'+sExternalCodeSubItem+
               '","order":'+IntToStr(iOrder)+'}');
      Result := EnvioHTTPClient(enpCardapioCategoriaSubItemLinkarSubItem, sExternalCodeSubItemCategoria, aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{Cardápio - SubItem}

function TiFoodManager.CardapioSubItemListar(sMerchantId, sSkuId: string): boolean;
begin
  try
    sMerchantId := Trim(sMerchantId);
    sSkuId      := Trim(sSkuId);

    if sMerchantId = '' then
      raise Exception.CreateHelp('Falta informar o código do restaurante no MerchantId.', 759);
    if not IsGUIDValid(sSkuId) then
      raise Exception.CreateHelp('Falta informar o GUID da categoria no SkuId.', 760);

     Result := EnvioHTTPClient(enpCardapioSubItemListar, sMerchantId+'/skus/'+sSkuId+'/option_groups');
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

function TiFoodManager.CardapioSubItemAdicionar(sMerchantId, sName,
  sDescription, sExternalCode: string; dPrice: Double; sfStatus,
  sfAvailability: TiFoodStatus): boolean;
var
  aArg: TStringList;
begin
  try
    sName         := Trim(sName);
    sDescription  := Trim(sDescription);
    sExternalCode := Trim(sExternalCode);

    if (sName = '') or (Length(sName) > 45) then
      raise Exception.CreateHelp('O nome do sub item deve ter no mínimo 1 e no máximo 45 caractéres.', 761);
    if Length(sDescription) > 100 then
      raise Exception.CreateHelp('A descrição do sub item deve ter no máximo 100 caractéres.', 762);
    if sExternalCode = '' then
      raise Exception.CreateHelp('Falta informar o código do sub item no ExternalCode.', 763);
    if dPrice < 0 then {Aqui pode receber valores zerados}
      raise Exception.CreateHelp('Falta informar o preço do sub item no Price.', 764);

    if sfAvailability = sfNaoMapeado then
      sfAvailability := sfDisponivel;

    if sfStatus = sfNaoMapeado then
      sfStatus := sfDisponivel;

    if not (sfAvailability in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 765);

    if not (sfStatus in [sfDisponivel, sfIndisponivel]) then
      raise Exception.CreateHelp('Apenas os status "Disponível" e "Indisponível" pode ser enviado.', 766);

    aArg := TStringList.Create();
    try
      aArg.Add('{"merchantId":'+sMerchantId+
                ',"externalCode":"'+sExternalCode+
                '","status":"'+StatusToStrNome(sfStatus)+
                '","name":"'+sName+
                '","description":"'+sDescription+
                '","schedules":[{"dayOfWeek":"SUNDAY"},{"dayOfWeek":"MONDAY"},'+
                '{"dayOfWeek":"TUESDAY"},{"dayOfWeek":"WEDNESDAY"},'+
                '{"dayOfWeek":"THURSDAY"},{"dayOfWeek":"FRIDAY"},'+
                '{"dayOfWeek":"SATURDAY"}],"availability":"'+StatusToStrNome(sfAvailability)+
                '","price":{"value":'+FloatToStr(dPrice)+'}}');
      Result := EnvioHTTPClient(enpCardapioSubItemAdicionar, '', aArg);
    finally
      aArg.Free;
    end;
  except
    On E: Exception do
    begin
      Result        := False;
      SetRetornoR(E.HelpContext, E.Message, E.ClassName);
    end;
  end;
end;

{TiFoodManager}

function TiFoodManager.EnvioHTTPClient(aEndPoint: TiFoodEndPoint;
  aReference: string = ''; aArgEnvio: TStringList = nil; aLocalArq: string = ''): boolean;
var
  aJSONRetorno, aDataStream: TStringStream;
  aUrl: String;
  IdHTTPConexao: TIdHttp;
  aParam: TIdMultiPartFormDataStream;
  IdSSL: TIdSSLIOHandlerSocketOpenSSL;
begin
  FRetornoEnvio := '';
  try
    if aEndPoint <> enpToken then
      if (not GetClient) then
        raise Exception.CreateHelp('Não foi possível conseguir obter a autorização.', 767);

    aUrl := GetUrl(aEndPoint, aReference);
    if (aUrl = 'FALSE') or (Length(Trim(aUrl)) <= 0) then
      raise Exception.CreateHelp('Não foi possível carregar a URL.', 768);

    IdSSL         := TIdSSLIOHandlerSocketOpenSSL.Create();
    IdHTTPConexao := TIdHttp.Create();
    try
      with IdHTTPConexao do
      begin
        IdSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
        IOHandler := IdSSL;
        Request.CustomHeaders.Clear;
        Request.Clear;
        Request.Charset                 := 'UTF-8';
        Request.BasicAuthentication     := False;
        Request.CustomHeaders.FoldLines := False;
        Request.Accept                  := '*/*';
        Request.Connection              := 'keep-alive';
        Request.CacheControl            := 'no-cache';
        Request.CustomHeaders.Add('Authorization: '+Configuracoes.Credenciais.Token.&Type+' '+Configuracoes.Credenciais.Token.Value);
        Request.CustomHeaders.Add('Sec-Fetch-Mode: cors');

        {Token}
        if aEndPoint = enpToken then
        begin
          Request.CustomHeaders.Clear;
          Request.AcceptEncoding := '';
          FRetornoEnvio          := Post(aUrl, aArgEnvio);
        end
        {GET}
        else if aEndPoint in [enpPedidoEventoPolling,
                              enpPedidoDetalhar,
                              enpCardapioCategoriaListar,
                              enpCardapioItemListar,
                              enpCardapioSubItemListar,
                              enpRestauranteDetalhar] then
        begin
          aJSONRetorno := TStringStream.Create('', TEncoding.UTF8);
          try
            Get(aUrl, aJSONRetorno);
            FRetornoEnvio := aJSONRetorno.DataString;
          finally
            aJSONRetorno.Free;
          end;
        end
        {multipart/form-data}
        else if aEndPoint in [enpCardapioItemAdicionar,
                              enpCardapioItemAlterar,
                              enpCardapioItemAlterarImagem,
                              enpCardapioSubItemAdicionar] then
        begin
          aParam := TIdMultiPartFormDataStream.Create;
          try
            if aEndPoint <> enpCardapioItemAlterarImagem then
              aParam.AddFormField('sku',aArgEnvio.Text, 'UTF-8', 'application/json').ContentTransfer:= '8bit';
            if aLocalArq <> '' then
              aParam.AddFile('file', aLocalArq);

            Request.AcceptEncoding := 'gzip, deflate';
            Request.ContentType    :=  sContentTypeFormData + aParam.Boundary;
            case aEndPoint of
              enpCardapioItemAdicionar:     FRetornoEnvio := Post(aUrl, aParam);
              enpCardapioItemAlterar:       FRetornoEnvio := Patch(aUrl, aParam);
              enpCardapioItemAlterarImagem: FRetornoEnvio := Patch(aUrl, aParam);
              enpCardapioSubItemAdicionar:  FRetornoEnvio := Post(aUrl, aParam);
            end;
          finally
            aParam.Free;
          end;
        end
        else
        begin
          Request.ContentType := 'application/json';
          if aArgEnvio <> nil then
            aDataStream       := TStringStream.Create(aArgEnvio.Text, TEncoding.UTF8)
          else
            aDataStream       := TStringStream.Create('', TEncoding.UTF8);
          try
            case aEndPoint of
              enpPedidoEventoAcknowledgment:            FRetornoEnvio := Post(aUrl, aDataStream);
              enpRestauranteAlterarStatus:              FRetornoEnvio := Put(aUrl, aDataStream);
              enpRestauranteFechar:                     FRetornoEnvio := Post(aUrl, aDataStream);
              enpRestauranteAbrir:                      Delete(aUrl, aDataStream);
              enpCardapioCategoriaAdicionar:            FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioCategoriaAlterar:              FRetornoEnvio := Put(aUrl, aDataStream);
              enpCardapioCategoriaLinkarItem:           FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioItemLinkarCategoriaSubItem:    FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioItemAlterarStatus:             FRetornoEnvio := Patch(aUrl, aDataStream);
              enpCardapioItemAlterarPreco:              FRetornoEnvio := Patch(aUrl, aDataStream);
              enpCardapioCategoriaSubItemAdicionar:     FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioCategoriaSubItemLinkarSubItem: FRetornoEnvio := Post(aUrl, aDataStream);
              enpCardapioCategoriaSubItemAlterar:       FRetornoEnvio := Put(aUrl, aDataStream);
              enpPedidoAlterarStatus:
                begin
                  if FStatusPedido in[spRejeitado, spCancelar] then
                    FRetornoEnvio := Post(aUrl, aDataStream)
                  else
                    FRetornoEnvio := Post(aUrl, aArgEnvio);
                end;
            end;
          finally
            aDataStream.Free;
          end;
        end;
        SetRetornoR(ResponseCode, FRetornoEnvio, ClassName);
      end;
      Result := True;
    finally
      if IdHTTPConexao <> nil then
        IdHTTPConexao.Free;
      if IdSSL <> nil then
        IdSSL.Free;
    end;
  except
    on E: Exception do
    begin
      Result        := False;
      FRetornoEnvio := '';
      if E is EIdHTTPProtocolException then
      begin
        case EIdHTTPProtocolException(E).ErrorCode of
          400:
            FRetornoEnvio :=
              'Bad Request - Verifique o body da requisição, campos obrigatórios e a estrutura da requisição. Caso tenha alguma duvida sobre a composição, pode olhar nos exemplos disponíveis nos próprios endpoints.';
          401:
            FRetornoEnvio :=
              ' Unauthorized - Token/Credencial invalido. Obtenha um novo token antes da utilização das APIs. Caso ainda persista, verifique se o seu token possui permissão suficiente para acessar o restaurante/função informado ou se as credenciais estão corretas.';
          403:
            FRetornoEnvio :=
              'Forbidden - Sem autorização para obter a requisição.';
          404:
            begin
              case aEndPoint of
                enpPedidoDetalhar:
                  FRetornoEnvio :=
                    'Not found - Não foi possível acessar o pedido: ' +
                    aReference +
                    ' pois o mesmo não foi localizado para o usuário/restaurante.';
                enpCardapioItemAlterarPreco:
                  FRetornoEnvio :=
                    'Not found - Não foi possível alterar o preço do item pois o mesmo não foi localizado para o usuário/restaurante.';
                enpPedidoAlterarStatus:
                  FRetornoEnvio :=
                    'Not found - Não foi possível alterar o status do pedido: '
                    + aReference +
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
                  FRetornoEnvio :=
                    'Not found - Nenhuma categoria não foi localizada para o usuário/restaurante.';
                enpCardapioItemListar:
                  FRetornoEnvio :=
                    'Not found - Nenhum item não foi localizado para o usuário/restaurante.';
                enpCardapioSubItemListar:
                  FRetornoEnvio :=
                    'Not found - Nenhum sub item não foi localizado para o usuário/restaurante.';
              end;
            end;
          409:
            begin
              case aEndPoint of
                enpCardapioCategoriaAdicionar:
                  FRetornoEnvio :=
                    'Conflict - Já existe uma categoria cadastrada com o ExternalCode informado.';
                enpCardapioItemAdicionar:
                  FRetornoEnvio :=
                    'Conflict - Já existe um item cadastrado com o ExternalCode informado.';
                enpCardapioCategoriaSubItemAdicionar:
                  FRetornoEnvio :=
                    'Conflict - Já existe uma categoria de sub item cadastrada com o ExternalCode informado.';
                enpCardapioSubItemAdicionar:
                  FRetornoEnvio :=
                    'Conflict - Já existe um sub item cadastrado com o ExternalCode informado.';
              end;
            end;
          429:
            FRetornoEnvio :=
              'Too many requests - Muitas requisições foram realizadas em um curto espaço de tempo. Aguarde e tente novamente mais tarde.';
          500:
            FRetornoEnvio := '500 - Internal server error - ' +
              EIdHTTPProtocolException(E).ErrorMessage;
          503:
            FRetornoEnvio :=
              'Service unavailable - A API iFood está passando por problemas/manutenção - Aguarde 30min e tente novamente.';
        end;
      end
      else if E is EIdOSSLCouldNotLoadSSLLibrary then
        FRetornoEnvio := 'Configuração SSL - ' + E.Message + #13 +'Não foi localizado a(s) dll(s) libeay32.dll e/ou ssleay32.dll ou as mesmas estão desatualizadas.';

      if Result = False then
      begin
        if (FRetornoEnvio = '') and (not(aEndPoint in [enpPedidoEventoPolling, enpPedidoEventoAcknowledgment])) then
            FRetornoEnvio := E.Message;

        FRetornoEnvio := FRetornoEnvio + #13 + #13 + 'URL: ' + #13 + aUrl;
        if aArgEnvio <> nil then
          FRetornoEnvio := FRetornoEnvio + #13 + #13 + 'Argumentos: ' + #13 + aArgEnvio.Text;

        if E is EIdOSSLCouldNotLoadSSLLibrary then
          SetRetornoR(769, FRetornoEnvio, E.ClassName)
        else if E is EIdHTTPProtocolException then
          SetRetornoR(EIdHTTPProtocolException(E).ErrorCode, FRetornoEnvio, E.ClassName)
        else
          SetRetornoR(E.HelpContext, FRetornoEnvio, E.ClassName);
      end;
    end;
  end;
end;

function TiFoodManager.GetRetorno: string;
begin
  Result := FRetornoEnvio;
end;

procedure TiFoodManager.SetRetornoR(iCodigo: Integer; aRetorno, aClassName: string);
begin
  RetornoUltReq.Codigo  := iCodigo;
  RetornoUltReq.Retorno := aRetorno;
  RetornoUltReq.Classe  := aClassName;
  FRetornoEnvio         := aRetorno;
end;

constructor TiFoodManager.Create(aToken, aClientID, aClientSecret, aUsername,
  aPassword, aUFFusoHorario: string);
begin
  inherited Create();
  FConfiguracoes := TConfiguracoes.Create();
  FRetornoUltReq := TRetornoUltReq.Create();
  Configuracoes.UFFusoHorario := aUFFusoHorario;
  with Configuracoes.Credenciais do
  begin
    Token.Value   := aToken;
    ClientID      := aClientID;
    ClientSecret  := aClientSecret;
    Username      := aUsername;
    Password      := aPassword;
    Credenciamento(Token.Value, ClientID, ClientSecret, Username, Password);
  end;
end;

function TiFoodManager.Credenciamento(aToken, aClientID, aClientSecret,
  aUsername, aPassword: string): boolean;
var
  aArg: TStringList;
begin
  try
    aClientID     := Trim(aClientID);
    aClientSecret := Trim(aClientSecret);
    aUsername     := UpperCase(Trim(aUsername)); {Sempre em letras maiusculas}
    aPassword     := Trim(aPassword);
    if aClientID = '' then
      raise Exception.CreateHelp('Falta informar o ClientID.', 770);
    if aClientSecret = '' then
      raise Exception.CreateHelp('Falta informar o ClientSecret.', 771);
    if aUsername = '' then
      raise Exception.CreateHelp('Falta informar o Username.', 772);
    if aPassword = '' then
      raise Exception.CreateHelp('Falta informar o Password.', 773);

    Result := False;
    with Configuracoes.Credenciais.Token do
    begin
      if (Value = '') or (Now > ExpiresDate) then
      begin
        aArg := TStringList.Create;
        try
          aArg.Add('client_id=' + aClientID);
          aArg.Add('client_secret=' + aClientSecret);
          aArg.Add('grant_type=password');
          aArg.Add('username=' + aUsername);
          aArg.Add('password=' + aPassword);
          if EnvioHTTPClient(enpToken, '', aArg) then
          begin
            Result       := True;
            Value        := JsonGetValue(FRetornoEnvio, 'access_token');
            FExpires     := StrToIntDef(JsonGetValue(FRetornoEnvio, 'expires_in'), 0);
            FExpiresDate := IncSecond(Now, Expires);
            FPermissions := JsonGetValue(FRetornoEnvio, 'scope');
            FType        := JsonGetValue(FRetornoEnvio, 'token_type');
          end
          else
          begin
            Value        := '';
            FExpires     := 0;
            FExpiresDate := 0;
            FPermissions := '';
            FType        := '';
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
      Result        := False;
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
  with Configuracoes.Credenciais do
    if Credenciamento(Token.Value, ClientID, ClientSecret, Username, Password) then
      Result := True
    else
      Result := False;
end;

function TiFoodManager.GetUrl(aEndPoint: TiFoodEndPoint; aCompl: string): string;
var
  aUrlEndPoint: string;
const
  aUrlBase = 'https://pos-api.ifood.com.br/';

  function GetVersao(aEndPoint: TiFoodEndPoint): string;
  begin
    if aEndPoint = enpToken then
      Result := ''
    else if (aEndPoint in [enpPedidoDetalhar]) or
                         ((aEndPoint = enpPedidoAlterarStatus) and 
                         (FStatusPedido in [spCancelar, spPronto])) then
      Result := 'v3.0'
    else if (aEndPoint in [enpPedidoEventoAcknowledgment,
                           enpRestauranteDetalhar]) or((aEndPoint = enpPedidoAlterarStatus) and 
                                                      (FStatusPedido in [spClienteCancelamentoAceito, spClienteCancelamentoNegado])) then
      Result := 'v2.0'
    else if aEndPoint = enpPedidoEventoPolling then
      Result := 'v2.0'     
    else
      Result := 'v1.0';
  end;
begin
  aCompl := Trim(aCompl);
  if (aEndPoint in [
        enpRestauranteAlterarStatus,
        enpPedidoDetalhar,
        enpPedidoAlterarStatus,
        enpCardapioCategoriaListar,
        enpCardapioCategoriaLinkarItem,
        enpCardapioItemListar,
        enpCardapioItemAlterar,
        enpCardapioItemAlterarImagem,
        enpCardapioItemAlterarStatus,
        enpCardapioItemAlterarPreco,
        enpCardapioItemLinkarCategoriaSubItem,
        enpCardapioCategoriaSubItemAlterar,
        enpCardapioCategoriaSubItemLinkarSubItem,
        enpCardapioSubItemListar,
        enpRestauranteFechar,
        enpRestauranteAbrir])
    and (Length(aCompl) <= 0) then
  begin
    Result := 'FALSE';
    exit;
  end;
  Result       := '';
  aUrlEndPoint := '';
  case aEndPoint of
    enpToken:
        aUrlEndPoint := 'oauth/token';
    enpPedidoEventoPolling:
        aUrlEndPoint := '/events%3Apolling';
    enpPedidoEventoAcknowledgment:
      aUrlEndPoint := '/events/acknowledgment';
    enpPedidoDetalhar:
        aUrlEndPoint := '/orders/' + aCompl;
    enpPedidoAlterarStatus:
      begin
        aUrlEndPoint := '/orders/' + aCompl + '/statuses/';
        case FStatusPedido of
          spIntegrado:
            aUrlEndPoint   := aUrlEndPoint + 'integration';
          spConfirmado:
            aUrlEndPoint   := aUrlEndPoint + 'confirmation';
          spEntregando:
            aUrlEndPoint   := aUrlEndPoint + 'dispatch';
          spEntregue:
            aUrlEndPoint   := aUrlEndPoint + 'delivery';
          spRejeitado:
            aUrlEndPoint   := aUrlEndPoint + 'rejection';
          spCancelar:
            aUrlEndPoint := aUrlEndPoint + 'cancellationRequested';
          spPronto:
            aUrlEndPoint := aUrlEndPoint + 'readyToDeliver';
          spClienteCancelamentoAceito:
            aUrlEndPoint := aUrlEndPoint + 'consumerCancellationAccepted';
          spClienteCancelamentoNegado:
            aUrlEndPoint := aUrlEndPoint + 'consumerCancellationDenied';
        end;
      end;
    enpRestauranteAlterarStatus:
      aUrlEndPoint := '/merchants/' + aCompl + '/statuses';
    enpRestauranteFechar:
      aUrlEndPoint := '/merchants/' + aCompl + '/unavailabilities:now';
    enpRestauranteAbrir:
      aUrlEndPoint := '/merchants/' + aCompl;
    enpRestauranteDetalhar:
      aUrlEndPoint := '/merchants/';

    enpCardapioCategoriaAdicionar:
      aUrlEndPoint := '/categories';
    enpCardapioCategoriaAlterar:
      aUrlEndPoint := '/categories';
    enpCardapioCategoriaListar:
      aUrlEndPoint := '/merchants/' + aCompl + '/menus/categories';
    enpCardapioCategoriaLinkarItem:
      aUrlEndPoint := '/categories/'+ aCompl + '/skus:link';

    enpCardapioItemListar:
      aUrlEndPoint := '/merchants/' + aCompl;
    enpCardapioItemAdicionar:
      aUrlEndPoint := '/skus';
    enpCardapioItemAlterar:
      aUrlEndPoint := '/skus/' + aCompl;
    enpCardapioItemAlterarImagem:
      aUrlEndPoint := '/skus/' + aCompl;
    enpCardapioItemAlterarPreco:
      aUrlEndPoint := '/skus/' + aCompl + '/prices';
    enpCardapioItemAlterarStatus:
      aUrlEndPoint := '/merchants/' + aCompl;

    enpCardapioItemLinkarCategoriaSubItem:
      aUrlEndPoint := '/skus/' + aCompl + '/option-groups:link';

    enpCardapioCategoriaSubItemAdicionar:
      aUrlEndPoint := '/option-groups';

    enpCardapioCategoriaSubItemAlterar:
      aUrlEndPoint := '/option-groups/' + aCompl;
    enpCardapioCategoriaSubItemLinkarSubItem:
      aUrlEndPoint := '/option-groups/' + aCompl + '/skus:link';

    enpCardapioSubItemListar:
      aUrlEndPoint := '/merchants/' + aCompl;
    enpCardapioSubItemAdicionar:
      aUrlEndPoint := '/skus';
  end;
  aUrlEndPoint := Trim(aUrlEndPoint);
  if aUrlEndPoint = '' then
    Result := 'FALSE'
  else
    Result := aUrlBase + GetVersao(aEndPoint) + aUrlEndPoint;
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
