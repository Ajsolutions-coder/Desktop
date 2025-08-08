unit iFood.Pedidos;

interface

uses
  Generics.Collections, iFood.Types, iFood.Utils, SysUtils, IdGlobalProtocols, REST.Json;

type
  {TAddress}
  TAddress = class
  private
    FformattedAddress: string; {Endereço formatado}
    Fcountry:          string; {Pais}
    Fstate:            string; {Estado}
    Fcity:             string; {Cidade}
    Fneighborhood:     string; {Bairro}
    FstreetName:       string; {Endereço (Tipo logradouro + Logradouro)}
    FstreetNumber:     string; {Numero}
    FpostalCode:       string; {CEP}
  public
    function ToJsonString: string;
    property formattedAddress: string read FformattedAddress write FformattedAddress;
    property country:          string read Fcountry          write Fcountry;
    property state:            string read Fstate            write Fstate;
    property city:             string read Fcity             write Fcity;
    property neighborhood:     string read Fneighborhood     write Fneighborhood;
    property streetName:       string read FstreetName       write FstreetName;
    property streetNumber:     string read FstreetNumber     write FstreetNumber;
    property postalCode:       string read FpostalCode       write FpostalCode;
  end;

  {TMerchant}
  TMerchant = class
  private
    Fid:      string;   {Identificador unico do restaurante}
    FshortId: string;   {Código do restaurante (para alterar preços)}
    Fname:    string;   {Nome do restaurante}
    Faddress: TAddress; {Dados de endereço}
  public
    constructor Create;
    destructor Destroy; override;
    function ToJsonString: string;
    property id:      string   read Fid      write Fid;
    property shortId: string   read FshortId write FshortId;
    property name:    string   read Fname    write Fname;
    property address: TAddress read Faddress write Faddress;
  end;

  {TPayments}
  TPayments = class
  private
    Fname:              string;   {Nome da forma de pagamento}
    Fcode:              string;   {Codigo da forma de pagamento}
    Fvalue:             Extended; {Valor pago na forma de pagamento}
    Fprepaid:           boolean;  {Pedido pago}
    FchangeFor:         Extended; {Troco para}
    Ftransaction:       string;   {Código da transação}
    Fissuer:            string;   {Bandeira}
    FauthorizationCode: string;   {Código da autorização}
    Fcollector:         string;   {Recebedor da forma de pagamento}
    FexternalCode:      string;   {Código da forma de pagamento no PDV}
    function GetCode: TiFoodFormaPagamento;
    procedure SetCode(const Value: TiFoodFormaPagamento);
    function GetName: TiFoodFormaPagamento;
    procedure SetName(const Value: TiFoodFormaPagamento);
  public
    function ToJsonString: string;
    property name:              TiFoodFormaPagamento read GetName            write SetName default fpNaoMapeado;
    property code:              TiFoodFormaPagamento read GetCode            write SetCode default fpNaoMapeado;
    property value:             Extended             read Fvalue             write Fvalue;
    property prepaid:           boolean              read Fprepaid           write Fprepaid;
    property changeFor:         Extended             read FchangeFor         write FchangeFor;
    property transaction:       string               read Ftransaction       write Ftransaction;
    property issuer:            string               read Fissuer            write Fissuer;
    property authorizationCode: string               read FauthorizationCode write FauthorizationCode;
    property collector:         string               read Fcollector         write Fcollector;
    property externalCode:      string               read FexternalCode      write FexternalCode;
  end;
  TArrayPayments = array of TPayments;

  {TCustomer}
  TCustomer = class
  private
    Fid:                           string;  {Código do cliente}
    Fuuid:                         string;  {uuid do cliente}
    Fname:                         string;  {Nome do cliente}
    FtaxPayerIdentificationNumber: string;  {CPF/CNPJ do cliente}
    Fphone:                        string;  {Telefone do cliente}
    Femail:                        string;  {E-mail do cliente}
    FordersCountOnRestaurant:      Integer; {Compras realizadas no restaurante}
  public
    function ToJsonString: string;
    property id:                           string  read Fid                           write Fid;
    property uuid:                         string  read Fuuid                         write Fuuid;
    property name:                         string  read Fname                         write Fname;
    property taxPayerIdentificationNumber: string  read FtaxPayerIdentificationNumber write FtaxPayerIdentificationNumber;
    property phone:                        string  read Fphone                        write Fphone;
    property email:                        string  read Femail                        write Femail;
    property ordersCountOnRestaurant:      Integer read FordersCountOnRestaurant      write FordersCountOnRestaurant;
  end;

  {TSubItems}
  TSubItems = class
  private
    Fid:            string;   {Id do subitem}
    Fname:          string;   {Nome do item}
    Fquantity:      Double;   {Quantidade}
    Fprice:         Extended; {Preço de venda}
    FtotalPrice:    Extended; {Preço de venda total}
    Fdiscount:      Extended; {Desconto}
    Faddition:      Extended; {Adição}
    FexternalCode:  string;   {Código do item no PDV}
  public
    function ToJsonString: string;
    property id:            string   read Fid            write Fid;
    property name:          string   read Fname          write Fname;
    property quantity:      Double   read Fquantity      write Fquantity;
    property price:         Extended read Fprice         write Fprice;
    property totalPrice:    Extended read FtotalPrice    write FtotalPrice;
    property discount:      Extended read Fdiscount      write Fdiscount;
    property addition:      Extended read Faddition      write Faddition;
    property externalCode:  string   read FexternalCode  write FexternalCode;
  end;
  TArraySubItems = array of TSubItems;

  {TItems}
  TItems = class
  private
    Fid:            string;         {Id do item}
    Fname:          string;         {Nome do item}
    Fquantity:      Double;         {Quantidade}
    Fprice:         Extended;       {Preço de venda}
    FsubItemsPrice: Extended;       {Preço dos subitens}
    FtotalPrice:    Extended;       {Preço de venda total}
    Fdiscount:      Extended;       {Desconto}
    Faddition:      Extended;       {Adição}
    FexternalCode:  string;         {Código do item no PDV/cadastrado no portal}
    FexternalId:    string;         {v3.0 - Código do item no catálogo do iFood}
    Fobservations:  string;         {Observações por parte do usuário}
    FsubItems:      TArraySubItems; {Dados dos subitens}
  public
    function CountSubItems: Integer;
    function ToJsonString: string;
    property id:            string         read Fid            write Fid;
    property name:          string         read Fname          write Fname;
    property quantity:      Double         read Fquantity      write Fquantity;
    property price:         Extended       read Fprice         write Fprice;
    property subItemsPrice: Extended       read FsubItemsPrice write FsubItemsPrice;
    property totalPrice:    Extended       read FtotalPrice    write FtotalPrice;
    property discount:      Extended       read Fdiscount      write Fdiscount;
    property addition:      Extended       read Faddition      write Faddition;
    property externalCode:  string         read FexternalCode  write FexternalCode;
    property externalId:    string         read FexternalId    write FexternalId;
    property observations:  string         read Fobservations  write Fobservations;
    property subItems:      TArraySubItems read FsubItems      write FsubItems;
  end;
  TArrayItems = array of TItems;

  {TCoordinates}
  TCoordinates = class
  private
    Flatitude:  Extended; {Latitude do endereço}
    Flongitude: Extended; {Longitude do endereço}
  public
    function ToJsonString: string;
    property latitude:  Extended read Flatitude  write Flatitude;
    property longitude: Extended read Flongitude write Flongitude;
  end;

  {TDeliveryAddress}
  TDeliveryAddress = class
  private
    FformattedAddress: string;       {Endereço formatado}
    Fcountry:          string;       {Pais}
    Fstate:            string;       {Estado}
    Fcity:             string;       {Cidade}
    Fcoordinates:      TCoordinates; {Cordenadas}
    Fneighborhood:     string;       {Bairro}
    FstreetName:       string;       {Endereço (Tipo logradouro + Logradouro)}
    FstreetNumber:     string;       {Numero}
    FpostalCode:       string;       {CEP}
    Freference:        string;       {Ponto de referencia}
    Fcomplement:       string;       {Complemento do endereço}
  public
    constructor Create;
    destructor Destroy; override;
    function ToJsonString: string;
    property formattedAddress: string       read FformattedAddress write FformattedAddress;
    property country:          string       read Fcountry          write Fcountry;
    property state:            string       read Fstate            write Fstate;
    property city:             string       read Fcity             write Fcity;
    property coordinates:      TCoordinates read Fcoordinates      write Fcoordinates;
    property neighborhood:     string       read Fneighborhood     write Fneighborhood;
    property streetName:       string       read FstreetName       write FstreetName;
    property streetNumber:     string       read FstreetNumber     write FstreetNumber;
    property postalCode:       string       read FpostalCode       write FpostalCode;
    property reference:        string       read Freference        write Freference;
    property complement:       string       read Fcomplement       write Fcomplement;
  end;

  {TLocalizer}
  TLocalizer = class
  private
    Fid:  string; {Código do localizador}
  public
    property id: string read Fid  write Fid;
  end;

  {TValue}
  TValue = class
  private
    Fcurrency: string;   {Tipo da moeada que está sendo utilizada, Ex: BRL}
    Fvalue:    Extended; {Valor}
    function Getcurrency: TiFoodMoeda;
    procedure Setcurrency(const Value: TiFoodMoeda);
  public
    function ToJsonString: string;
    property currency: TiFoodMoeda read Getcurrency write Setcurrency default moBRL;
    property value:    Extended    read Fvalue      write Fvalue;
  end;

  {TSponsorshipValues}
  TSponsorshipValues = class
  private
    FIFOOD:    Extended; {Quem paga o desconto é o iFood}
    FMERCHANT: Extended; {Quem paga o desconto é a Loja}
  public
    function ToJsonString: string;
    property IFOOD:    Extended read FIFOOD    write FIFOOD;
    property MERCHANT:  Extended read FMERCHANT write FMERCHANT;
  end;

  {TBenefits}
  TBenefits = class
  private
    Ftype:              string;             {Origem do desconto (Porque houve o desconto}
    Fvalue:             Extended;           {Total do desconto}
    FsponsorshipValues: TSponsorshipValues; {Quem paga o desconto}
    Ftarget:            string;             {Alvo do desconto (Em que será aplicado o desconto)}
    FtargetId:          string;             {v3.0 - Recebe o externalId do item caso o target seja tabItem}

    function GetType: TiFoodTypeBenefits;
    procedure SetType(const Value: TiFoodTypeBenefits);
    function GetTarget: TiFoodTargetBenefits;
    procedure SetTarget(const Value: TiFoodTargetBenefits);
  public
    function ToJsonString: string;
    property typeBenefif:       TiFoodTypeBenefits   read GetType            write SetType             default tbNaoMapeado;
    property value:             Extended             read Fvalue             write Fvalue;
    property sponsorshipValues: TSponsorshipValues   read FsponsorshipValues write FsponsorshipValues;
    property target:            TiFoodTargetBenefits read GetTarget          write SetTarget           default tabNaoMapeado;
    property targetId:          string               read FtargetId          write FtargetId;
  end;
  TArrayBenefits = array of TBenefits;

  {v3.0 - TDeliveryMethod}
  TDeliveryMethod = class
  private
    Fid:          string;   {Indica o método de entrega}
    Fvalue:       Extended; {Valor pago pela entrega}
    FminTime:     Integer;  {Tempo mínimo esperado}
    FmaxTime:     Integer;  {Tempo máximo esperado}
    Fmode:        string;   {Modo de entrega - Antigo type do pedido}
    FdeliveredBy: string;   {Responsável pelo deslocamento do pedido até o endereço final}
    function GetDeliveredBy: TiFoodDeliveredBy;
    function GetIdDelivery: TiFoodIdDelivery;
    procedure SetDeliveredBy(const Value: TiFoodDeliveredBy);
    procedure SetIdDelivery(const Value: TiFoodIdDelivery);
    function GetMode: TiFoodTypePedido;
    procedure SetMode(const Value: TiFoodTypePedido);
  public
    function ToJsonString: string;
    property id:          TiFoodIdDelivery  read GetIdDelivery  write SetIdDelivery   default idDefault;
    property value:       Extended          read Fvalue         write Fvalue;
    property minTime:     Integer           read FminTime       write FminTime;
    property maxTime:     Integer           read FmaxTime       write FmaxTime;
    property mode:        TiFoodTypePedido  read GetMode        write SetMode         default tpNaoMapeado;
    property deliveredBy: TiFoodDeliveredBy read GetDeliveredBy write SetDeliveredBy  default dbNotApplicable;
  end;

  TiFoodPedido = class
  private
    Fid:                        string;             {v1.0 - Id de referencia interno - DEPRECATED}
    ForderId:                   string;             {v2.0 - Id de referencia interno}
    Freference:                 string;             {Id de referencia do pedido}
    Fshortreference:            string;             {Extranet Id}
    FcreatedAt:                 TDateTime;          {Timestamp do pedido}
    Fscheduled:                 boolean;            {v2.0 - Entrega agendada}
    Fmerchant:                  TMerchant;          {Dados do restaurante}
    Fpayments:                  TArrayPayments;     {Dados de pagamento}
    Fcustomer:                  TCustomer;          {Dados do cliente}
    Fitems:                     TArrayItems;        {Items do pedido}
    Fsubtotal:                  Extended;           {Total do pedido(Sem taxa de entrega)}
    FtotalPrice:                Extended;           {Total do pedido(Com taxa de entrega)}
    FdeliveryFee:               Extended;           {Taxa de entrega}
    FdeliveryAddress:           TDeliveryAddress;   {Endereço para entrega}
    FdeliveryMethod:            TDeliveryMethod;    {v3.0 - Dados da entrega}
    FdeliveryDateTime:          TDateTime;          {Schedule - Hora da entrega do pedido}
    FpreparationStartDateTime:  TDateTime;          {v2.0 - Schedule - Inicio do preparo}
    FpreparationTimeInSeconds:  Integer;            {Schedule - Inicio do preparo em segundos}
    FtakeOutDateTime:           TDateTime;          {To Go - Data/Hora somando preparationStartDateTime e takeOutTimeInSeconds}
    FtakeOutTimeInSeconds:      Integer;            {To Go - Segundos adicionado ao preparationStartDateTime}
    Flocalizer:                 TLocalizer;         {Localizar pedido - Telefone e/ou entregador (QRCode)}
    Fbenefits:                  TArrayBenefits;     {v2.0 - Consiste numa lista de benefícios que o pedido pode possuir}
    FisTest:                    boolean;            {v2.0 - Pedido de teste - homologação}
    FStatusPedido:              string;             {Apenas para a aplicação guardar o status atual do pedido}
    FIdEvento:                  string;             {Apenas para a aplicação guardar o código do evento atual do pedido}
    FDataStatus:                TDateTime;          {Apenas para a aplicação guardar a data do último status do pedido}

    function GetStatusPedido: TiFoodStatusPedido;
    procedure SetStatusPedido(const Value: TiFoodStatusPedido);
    function GetpreparationStartDateTime: TDateTime;
    function GetcreatedAt: TDateTime;
    function GetdeliveryDateTime: TDateTime;
    function GettakeOutDateTime: TDateTime;
  public
    constructor Create;
    destructor Destroy; override;
    function CountItems:    integer;
    function CountPayments: integer;
    function CountBenefits: integer;
    function ToJsonString: string;
    property id:                       string             read Fid                         write Fid;
    property orderId:                  string             read ForderId                    write ForderId;
    property reference:                string             read Freference                  write Freference;
    property shortreference:           string             read Fshortreference             write Fshortreference;
    property createdAt:                TDateTime          read GetcreatedAt                write FcreatedAt;
    property scheduled:                boolean            read Fscheduled                  write Fscheduled;
    property merchant:                 TMerchant          read Fmerchant                   write Fmerchant;
    property payments:                 TArrayPayments     read Fpayments                   write Fpayments;
    property customer:                 TCustomer          read Fcustomer                   write Fcustomer;
    property items:                    TArrayItems        read Fitems                      write Fitems;
    property subtotal:                 Extended           read Fsubtotal                   write Fsubtotal;
    property totalPrice:               Extended           read FtotalPrice                 write FtotalPrice;
    property deliveryFee:              Extended           read FdeliveryFee                write FdeliveryFee;
    property deliveryAddress:          TDeliveryAddress   read FdeliveryAddress            write FdeliveryAddress;
    property deliveryMethod:           TdeliveryMethod    read FdeliveryMethod             write FdeliveryMethod;
    property deliveryDateTime:         TDateTime          read GetdeliveryDateTime         write FdeliveryDateTime;
    property preparationStartDateTime: TDateTime          read GetpreparationStartDateTime write FpreparationStartDateTime;
    property preparationTimeInSeconds: Integer            read FpreparationTimeInSeconds   write FpreparationTimeInSeconds;
    property takeOutDateTime:          TDateTime          read GettakeOutDateTime          write FtakeOutDateTime;
    property takeOutTimeInSeconds:     Integer            read FtakeOutTimeInSeconds       write FtakeOutTimeInSeconds;
    property localizer:                TLocalizer         read Flocalizer                  write Flocalizer;
    property benefits:                 TArrayBenefits     read Fbenefits                   write Fbenefits;
    property isTest:                   boolean            read FisTest                     write FisTest;
    property StatusPedido:             TiFoodStatusPedido read GetStatusPedido             write SetStatusPedido;
    property IdEvento:                 string             read FIdEvento                   write FIdEvento;
    property DataStatus:               TDateTime          read FDataStatus                 write FDataStatus;
  end;
  TiFoodPedidos = TObjectList<TiFoodPedido>;

implementation

uses
  iFoodManager;

{ TiFoodPedido }

function TiFoodPedido.CountBenefits: integer;
begin
  Result := Length(Fbenefits);
end;

function TiFoodPedido.CountItems: integer;
begin
  Result := Length(Fitems);
end;

function TiFoodPedido.CountPayments: integer;
begin
  Result := Length(Fpayments);
end;

constructor TiFoodPedido.Create;
begin
  FMerchant        := TMerchant.Create;
  FCustomer        := TCustomer.Create;
  FLocalizer       := TLocalizer.Create;
  FDeliveryAddress := TDeliveryAddress.Create;
  FdeliveryMethod  := TDeliveryMethod.Create;
end;

destructor TiFoodPedido.Destroy;
begin
  FreeAndNil(FMerchant);
  FreeAndNil(FCustomer);
  FreeAndNil(FLocalizer);
  FreeAndNil(FDeliveryAddress);
  FreeAndNil(FdeliveryMethod);
end;

function TiFoodPedido.GetcreatedAt: TDateTime;
begin
  Result := MudarTimeZone(FcreatedAt, GetUFFusoHorario);
end;

function TiFoodPedido.GetdeliveryDateTime: TDateTime;
begin
  Result := MudarTimeZone(FdeliveryDateTime, GetUFFusoHorario);
end;

function TiFoodPedido.GetpreparationStartDateTime: TDateTime;
begin
  Result := MudarTimeZone(FpreparationStartDateTime, GetUFFusoHorario);
end;

function TiFoodPedido.GetStatusPedido: TiFoodStatusPedido;
var
ok: boolean;
begin
  Result := StrToStatusPedidoNome(ok, FStatusPedido);
end;

function TiFoodPedido.GettakeOutDateTime: TDateTime;
begin
  Result := MudarTimeZone(FtakeOutDateTime, GetUFFusoHorario);
end;

procedure TiFoodPedido.SetStatusPedido(const Value: TiFoodStatusPedido);
begin
  FStatusPedido := StatusPedidoToStrNome(Value);
end;

function TiFoodPedido.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TMerchant }

constructor TMerchant.Create;
begin
  FAddress := TAddress.Create;
end;

destructor TMerchant.Destroy;
begin
  inherited;
  FreeAndNil(FAddress);
end;

function TMerchant.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TDeliveryAddress }

constructor TDeliveryAddress.Create;
begin
  FCoordinates := TCoordinates.Create;
end;

destructor TDeliveryAddress.Destroy;
begin
  inherited;
  FreeAndNil(FCoordinates);
end;

function TDeliveryAddress.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TPayments }

function TPayments.GetCode: TiFoodFormaPagamento;
var
ok: boolean;
begin
  Result := StrToFormaPagamentoAbv(ok, FCode);
end;

function TPayments.GetName: TiFoodFormaPagamento;
var
ok: boolean;
begin
  Result := StrToFormaPagamentoDesc(ok, FName);
end;

procedure TPayments.SetCode(const Value: TiFoodFormaPagamento);
begin
  FCode := FormaPagamentoToStrAbv(Value);
end;

procedure TPayments.SetName(const Value: TiFoodFormaPagamento);
begin
  FName := FormaPagamentoToStrDesc(Value);
end;

function TPayments.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TItems }

function TItems.CountSubItems: Integer;
begin
  Result := Length(FsubItems);
end;

function TBenefits.GetTarget: TiFoodTargetBenefits;
var
ok: boolean;
begin
  Result := StrToTargetBenefitsNome(ok, Ftarget);
end;

function TBenefits.GetType: TiFoodTypeBenefits;
var
ok: boolean;
begin
  Result := StrToTypeBenefitsNome(ok, Ftype);
end;

procedure TBenefits.SetTarget(const Value: TiFoodTargetBenefits);
begin
  Ftarget := TargetBenefitsToStrNome(Value);
end;

procedure TBenefits.SetType(const Value: TiFoodTypeBenefits);
begin
  Ftype := TypeBenefitsToStrNome(Value);
end;

function TBenefits.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

function TItems.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TValue }

function TValue.Getcurrency: TiFoodMoeda;
var
ok: boolean;
begin
  Result := StrToMoedatoNome(ok, Fcurrency);
end;

procedure TValue.Setcurrency(const Value: TiFoodMoeda);
begin
  Fcurrency := MoedatoToStrNome(Value);
end;

function TValue.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TAddress }

function TAddress.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TCustomer }

function TCustomer.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TSubItems }

function TSubItems.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TCoordinates }

function TCoordinates.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TSponsorshipValues }

function TSponsorshipValues.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TDeliveryMethod }

function TDeliveryMethod.GetDeliveredBy: TiFoodDeliveredBy;
var
ok: boolean;
begin
  Result := StrToDeliveredByNome(ok, FdeliveredBy);
end;

function TDeliveryMethod.GetIdDelivery: TiFoodIdDelivery;
var
ok: boolean;
begin
  Result := StrToIdDeliveryNome(ok, Fid);
end;

function TDeliveryMethod.GetMode: TiFoodTypePedido;
var
ok: boolean;
begin
  Result := StrToTypePedidoNome(ok, Fmode);
end;

procedure TDeliveryMethod.SetDeliveredBy(const Value: TiFoodDeliveredBy);
begin
  FdeliveredBy := DeliveredByToStrNome(Value);
end;

procedure TDeliveryMethod.SetIdDelivery(const Value: TiFoodIdDelivery);
begin
  Fid := IdDeliveryToStrNome(Value);
end;

procedure TDeliveryMethod.SetMode(const Value: TiFoodTypePedido);
begin
  Fmode := TypePedidoToStrNome(Value);
end;

function TDeliveryMethod.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

end.
