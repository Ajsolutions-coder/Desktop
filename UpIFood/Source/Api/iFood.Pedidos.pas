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

TWallet = class
  private
    Fname: String; {nome da carteira (somente para pagamentos com carteira digital)}
  public
    property name:              String read FName            write FName;
end;

TCard = class
  private
    Fbrand: String; {nome da bandeira do cartão}
  public
    property brand:              String read Fbrand           write Fbrand;
end;

TCash = class
  private
    FchangeFor: Double; {valor do troco}
  public
    property changeFor:              Double read FchangeFor            write FchangeFor;
end;



TMethods = class
  private
    Fvalue:             Double; {Valor pago na forma de pagamento}
    Fcurrency:          string;    {moeda}
    Ftype:              string;    {tipo de pagamento: ONLINE (pagamento já foi feito online pelo aplicativo e não deve ser cobrado na entrega) ou OFFLINE (pagamento deve ser feito no ato da entrega do pedido)}
    Fmethod:            string;    {método de pagamento (CASH / CREDIT / DEBIT / MEAL_VOUCHER / FOOD_VOUCHER / GIFT_CARD / DIGITAL_WALLET / PIX / OTHER)}
    Fwallet: TWallet;
    FCard: TCard;
    FCash: TCash;
    FformaPagtoCod: String;
    FformaPagto: TiFoodFormaPagamento;
    function GetName: TiFoodFormaPagamento;
    procedure SetName(const nome: TiFoodFormaPagamento);
  public
    constructor Create;
    destructor Destroy; override;
    function ToJsonString: string;
    property name:              TiFoodFormaPagamento read GetName         write SetName default fpNaoMapeado;
    property value:             Double               read Fvalue          write Fvalue;
    property currency:          string               read Fcurrency       write Fcurrency;
    property atype:             string               read Ftype           write Ftype;
    property method:            string               read Fmethod         write Fmethod;
    property wallet:            TWallet              read Fwallet         write Fwallet;
    property card:              TCard                read FCard           write FCard;
    property cash:              TCash                read FCash           write FCash;
end;
TArrayMethods = array of TMethods;
  {TPayments}
  TPayments = class
  private
    Fpeding:             Double; {valor pendente que deve ser cobrado no ato da entrega (OFFLINE)}
    Fprepaid:           Double;
    Fmethods: TArrayMethods;
  public
    constructor Create;
    destructor Destroy; override;
    function ToJsonString: string;
    function CountMethods: Integer;
    property peding:             Double             read Fpeding             write Fpeding;
    property prepaid:           Double              read Fprepaid           write Fprepaid;
    property methods:           TArrayMethods              read Fmethods           write Fmethods;
  end;


  TPhone = class
    private
      Fnumber: String;
      Flocalizer: String;
      FlocalizerExpiration: TDateTime;
      function GetlocalizerExpiration: TDateTime;

    public
      function ToJsonString: string;
      property number:               string    read Fnumber            write Fnumber;
      property localizer:            string    read Flocalizer         write Flocalizer;
      property localizerExpiration:  TDateTime read GetlocalizerExpiration  write FlocalizerExpiration;
  end;
  {TCustomer}
  TCustomer = class
  private
    Fid:                           string;  {Código do cliente}
    Fname:                         string;  {Nome do cliente}
    FdocumentNumber:                string;  {CPF/CNPJ do cliente}
    Fphone:                        TPhone;  {Telefone do cliente}
    FordersCountOnMerchant:      Integer; {Compras realizadas no restaurante}

    // Não encontrado na nova api
    Femail:                        string;  {E-mail do cliente}
  public
    constructor Create;
    destructor Destroy; override;
    function ToJsonString: string;
    property id:                           string  read Fid                           write Fid;
    property name:                         string  read Fname                         write Fname;
    property taxPayerIdentificationNumber: string  read FdocumentNumber               write FdocumentNumber;
    property phone:                        TPhone  read Fphone                        write Fphone;
    property ordersCountOnMerchant:        Integer read FordersCountOnMerchant      write FordersCountOnMerchant;
    // Não encontrado na nova api
    property email:                        string  read Femail                        write Femail;
  end;

  {TSubItems}
  TOptions = class
  private
    Fid:            string;   {Id do subitem}
    Fname:          string;   {Nome do item}
    FexternalCode:  string;   {Código do item no PDV}
    Funit:          string;   {Nome do item}
    Fquantity:      Double;   {Quantidade}
    FunitPrice:     Extended; {Preço de venda}
    Fprice:         Extended; {Preço de venda total}
    Faddition:      Extended; {Adição}

    // Não encontrado na Nova API
    Fdiscount:      Extended; {Desconto}
  public
    function ToJsonString: string;
    property id:            string   read Fid            write Fid;
    property name:          string   read Fname          write Fname;
    property externalCode:  string   read FexternalCode  write FexternalCode;
    property un:            string   read Funit          write Funit;
    property quantity:      Double   read Fquantity      write Fquantity;
    property unitPrice:         Extended read FunitPrice         write FunitPrice;
    property price:    Extended read Fprice    write Fprice;
    property addition:      Extended read Faddition      write Faddition;
    // Não encontrado na Nova API
    property discount:      Extended read Fdiscount      write Fdiscount;
  end;
  TArrayoptions = array of TOptions;

  {TItems}
  TItems = class
  private
    Findex:            integer;
    Fid:            string;         {Id do item}
    FuniqueId:      string;
    Fname:          string;         {Nome do item}
    FexternalCode:  string;         {Código do item no PDV/cadastrado no portal}
    Funit:          string;
    Fquantity:      Double;         {Quantidade}
    FunitPrice:     Extended;
    FoptionsPrice: Extended;
    FtotalPrice:    Extended;       {Preço de venda total}
    Fprice:         Extended;       {Preço de venda}
    Foptions:      TArrayoptions;

    // Não encontrados nova api
    FexternalId:    string;         {v3.0 - Código do item no catálogo do iFood}
    Fdiscount:      Extended;       {Desconto}
    Faddition:      Extended;       {Adição}
    Fobservations:  string;         {Observações por parte do usuário}


  public
    function CountOptions: Integer;
    function ToJsonString: string;
    property iindex:        integer         read Findex            write Findex;
    property id:            string         read Fid            write Fid;
    property uniqueId:      string         read FuniqueId      write FuniqueId;
    property name:          string         read Fname          write Fname;
    property externalCode:  string         read FexternalCode  write FexternalCode;
    property un:            string         read Funit          write Funit;
    property quantity:      Double         read Fquantity      write Fquantity;
    property unitPrice:     Extended       read FunitPrice     write FunitPrice;
    property optionsPrice:  Extended       read FoptionsPrice  write FoptionsPrice;
    property totalPrice:    Extended       read FtotalPrice    write FtotalPrice;
    property price:         Extended       read Fprice         write Fprice;
    property options:      TArrayOptions read Foptions      write Foptions;

    property externalId:    string         read FexternalId    write FexternalId;
    property discount:      Extended       read Fdiscount      write Fdiscount;
//    property addition:      Extended       read Faddition      write Faddition;
    property observations:  string         read Fobservations  write Fobservations;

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
    Fname:              string;
    Fvalue:             Extended;           {Total do desconto}
    FIFOOD:    Extended; {Quem paga o desconto é o iFood}
    FMERCHANT: Extended; {Quem paga o desconto é a Loja}
  public
    function ToJsonString: string;
    property IFOOD:     Extended read FIFOOD    write FIFOOD;
    property MERCHANT:  Extended read FMERCHANT write FMERCHANT;
    property name:      string   read Fname     write Fname;
    property value:     Extended read Fvalue    write Fvalue;
  end;
  TArraySponsorshipValues = array of TSponsorshipValues;
  {TBenefits}
  TBenefits = class
  private
    Ftype:              string;             {Origem do desconto (Porque houve o desconto}
    FsponsorshipValues: TArraySponsorshipValues; {Quem paga o desconto}
    Ftarget:            string;             {Alvo do desconto (Em que será aplicado o desconto)}
    FtargetId:          string;             {v3.0 - Recebe o externalId do item caso o target seja tabItem}

    function GetType: TiFoodTypeBenefits;
    procedure SetType(const Value: TiFoodTypeBenefits);
    function GetTarget: TiFoodTargetBenefits;
    procedure SetTarget(const Value: TiFoodTargetBenefits);
  public
    constructor Create;
    destructor Destroy; override;
    function ToJsonString: string;
    function CountSponsorshipValues: integer;
    property typeBenefif:       TiFoodTypeBenefits   read GetType            write SetType             default tbNaoMapeado;

    property sponsorshipValues: TArraySponsorshipValues   read FsponsorshipValues write FsponsorshipValues;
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

  TTotal = class
  private
    FsubTotal:       Extended;
    FdeliveryFee:    Extended;
    Fbenefits:     Extended;
    ForderAmount:    Extended;
    FadditionalFees:    Extended;
  public
    function ToJsonString:   string;
    property subTotal:       Extended read FsubTotal        write FsubTotal;
    property deliveryFee:    Extended read FdeliveryFee     write FdeliveryFee;
    property benefits:       Extended read Fbenefits        write Fbenefits;
    property orderAmount:    Extended read ForderAmount     write ForderAmount;
    property additionalFees: Extended read FadditionalFees  write FadditionalFees;
  end;

  TDelivery = class
    private
      Fmode:                   string;
      FdeliveredBy:            string;
      FdeliveryDateTime:       TDateTime;
      Fobservations:           string;
      FdeliveryAddress:           TDeliveryAddress;
      function GetdeliveryDateTime: TDateTime;
    public
      constructor Create;
      destructor Destroy; override;
      function ToJsonString: string;
      property mode:                     string             read Fmode                       write Fmode;
      property deliveredBy:              string             read FdeliveredBy                write FdeliveredBy;
      property deliveryDateTime:         TDateTime          read GetdeliveryDateTime         write FdeliveryDateTime;
      property observations:              string             read Fobservations                write Fobservations;
      property deliveryAddress:          TDeliveryAddress   read FdeliveryAddress            write FdeliveryAddress;
  end;

  Tschedule = class
    private
      FdeliveryDateTimeStart: TDateTime;
      FdeliveryDateTimeEnd: TDateTime;
      function GetdeliveryDateTimeStart: TDateTime;
      function GetdeliveryDateTimeEnd: TDateTime;
    public
      function ToJsonString: string;
      property deliveryDateTimeStart: TDateTime  read GetdeliveryDateTimeStart write FdeliveryDateTimeStart;
      property deliveryDateTimeEnd: TDateTime    read GetdeliveryDateTimeEnd write FdeliveryDateTimeEnd;
  end;

  TTakeout = class
    private
      Fmode: String;
      FtakeoutDateTime: TDateTime;
      Fobservations: String;
      function GettakeOutDateTime: TDateTime;
    public
      function ToJsonString: string;
      property mode: String  read Fmode write Fmode;
      property takeoutDateTime: TDateTime  read GettakeOutDateTime write FtakeoutDateTime;
      property observations: String  read Fobservations write Fobservations;
  end;

  TIndoor = class
    private
      Fmode: String;
      Ftable: String;
      FdeliveryDateTime: TDateTime;
      Fobservations: String;
      function GetdeliveryDateTime: TDateTime;
    public
      function ToJsonString: string;
      property mode: String  read Fmode write Fmode;
      property table: String  read Ftable write Ftable;
      property deliveryDateTime: TDateTime  read GetdeliveryDateTime write FdeliveryDateTime;
      property observations: String  read Fobservations write Fobservations;
  end;

  TiFoodPedido = class
  private
    Fid:                        string;
    Fdelivery:                  TDelivery;
    Ftakeout:                   TTakeout;
    Findoor:                    TIndoor;
    ForderType:                 string;
    Fschedule:                  Tschedule;
    ForderTiming:               string;
    FdisplayId:                 string;
    FcreatedAt:                 TDateTime;          {Timestamp do pedido}
    FpreparationStartDateTime:  TDateTime;
    FisTest:                    Boolean;
    Fmerchant:                  TMerchant;          {Dados do restaurante}
    Fcustomer:                  TCustomer;          {Dados do cliente}
    Fitems:                     TArrayItems;        {Items do pedido}
    FsalesChannel:              string;
    Ftotal:                     TTotal;
    Fpayments:                  TPayments;     {Dados de pagamento}
    Fbenefits:                  TArrayBenefits;


            {v2.0 - Schedule - Inicio do preparo}
    FpreparationTimeInSeconds:  Integer;            {Schedule - Inicio do preparo em segundos}
    FtakeOutDateTime:           TDateTime;          {To Go - Data/Hora somando preparationStartDateTime e takeOutTimeInSeconds}
    FtakeOutTimeInSeconds:      Integer;            {To Go - Segundos adicionado ao preparationStartDateTime}
    Flocalizer:                 TLocalizer;         {Localizar pedido - Telefone e/ou entregador (QRCode)}
       {v2.0 - Consiste numa lista de benefícios que o pedido pode possuir}
    FStatusPedido:              string;             {Apenas para a aplicação guardar o status atual do pedido}
    FIdEvento:                  string;             {Apenas para a aplicação guardar o código do evento atual do pedido}
    FDataStatus:                TDateTime;          {Apenas para a aplicação guardar a data do último status do pedido}


    function GetStatusPedido: TiFoodStatusPedido;
    procedure SetStatusPedido(const Value: TiFoodStatusPedido);
    function GetOrderType: TiFoodTypePedido;
    procedure SetOrderType(const Value: TiFoodTypePedido);
    function GetOrderTimming: TiFoodTiming;
    procedure SetOrderTimming(const Value: TiFoodTiming);
    function GetpreparationStartDateTime: TDateTime;
    function GetcreatedAt: TDateTime;
  public
    constructor Create;
    destructor Destroy; override;
    function CountItems:    integer;
    function CountBenefits: integer;
    function ToJsonString: string;

    property id:                     string             read Fid                write Fid;
    property delivery:               TDelivery          read Fdelivery          write Fdelivery;
    property takeout:                TTakeout           read FTakeout          write FTakeout;
    property indoor:                 TIndoor            read Findoor          write Findoor;
    property orderType:              TiFoodTypePedido   read GetOrderType         write SetOrderType;
    property schedule:               Tschedule          read Fschedule          write Fschedule;
    property orderTiming:            TiFoodTiming       read GetOrderTimming       write SetOrderTimming;
    property displayId:              string             read FdisplayId         write FdisplayId;
    property createdAt:                TDateTime        read GetcreatedAt                write FcreatedAt;
    property preparationStartDateTime: TDateTime        read GetpreparationStartDateTime write FpreparationStartDateTime;
    property isTest:                   boolean          read FisTest                     write FisTest;
    property merchant:                 TMerchant        read Fmerchant                   write Fmerchant;
    property customer:                 TCustomer        read Fcustomer                   write Fcustomer;
    property items:                    TArrayItems      read Fitems                      write Fitems;
    property salesChannel:              string          read FsalesChannel         write FsalesChannel;
    property total:                    TTotal           read Ftotal                   write Ftotal;
    property payments:                 TPayments        read Fpayments                   write Fpayments;
    property benefits:                 TArrayBenefits   read Fbenefits                   write Fbenefits;


    // Não encontrados no Json da nova api
    property localizer:                TLocalizer         read Flocalizer                  write Flocalizer;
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

constructor TiFoodPedido.Create;
begin
  FMerchant        := TMerchant.Create;
  FCustomer        := TCustomer.Create;
  Fpayments        := TPayments.Create;
  FTotal           := TTotal.Create;
  FLocalizer       := TLocalizer.Create;
  FDelivery        := TDelivery.Create;
  Ftakeout         := TTakeout.Create;
  Findoor          := TIndoor.Create;
end;

destructor TiFoodPedido.Destroy;
begin
  FreeAndNil(FMerchant);
  FreeAndNil(FCustomer);
  FreeAndNil(Fpayments);
  FreeAndNil(FTotal);
  FreeAndNil(FLocalizer);
  FreeAndNil(FDelivery);
  FreeAndNil(Ftakeout);
  FreeAndNil(Findoor);
end;

function TiFoodPedido.GetcreatedAt: TDateTime;
begin
  Result := MudarTimeZone(FcreatedAt, GetUFFusoHorario);
end;

function TiFoodPedido.GetOrderTimming: TiFoodTiming;
var
ok: boolean;
begin
  Result := StrToTimingNome(ok, ForderTiming);
end;

function TiFoodPedido.GetOrderType: TiFoodTypePedido;
var
ok: boolean;
begin
  Result := StrToTypePedidoNome(ok, ForderType);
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

procedure TiFoodPedido.SetOrderTimming(const Value: TiFoodTiming);
begin
  ForderTiming := TimingToStrNome(Value);
end;

procedure TiFoodPedido.SetOrderType(const Value: TiFoodTypePedido);
begin
  ForderType := TypePedidoToStrNome(Value);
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

function TPayments.CountMethods: Integer;
begin
  result := Length(methods);
end;

constructor TPayments.Create;
begin

end;

destructor TPayments.Destroy;
begin

  inherited;
end;


function TPayments.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TItems }

function TItems.CountOptions: Integer;
begin
  Result := Length(Foptions);
end;

function TBenefits.CountSponsorshipValues: integer;
begin
 Result := Length(FsponsorshipValues);
end;

constructor TBenefits.Create;
begin
end;

destructor TBenefits.Destroy;
begin
  inherited;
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

constructor TCustomer.Create;
begin
  Fphone := TPhone.Create;
end;

destructor TCustomer.Destroy;
begin
  FreeAndNil(Fphone);
  inherited;
end;

function TCustomer.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TSubItems }

function TOptions.ToJsonString: string;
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

{ TTotal }

function TTotal.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TDelivery }

constructor TDelivery.Create;
begin
  FdeliveryAddress        := TDeliveryAddress.Create;
end;

destructor TDelivery.Destroy;
begin
  FreeAndNil(FdeliveryAddress);
  inherited;
end;

function TDelivery.GetdeliveryDateTime: TDateTime;
begin
  Result := MudarTimeZone(FdeliveryDateTime, GetUFFusoHorario);
end;

function TDelivery.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ Tschedule }
function Tschedule.GetdeliveryDateTimeEnd: TDateTime;
begin
  Result := MudarTimeZone(FdeliveryDateTimeEnd, GetUFFusoHorario);
end;

function Tschedule.GetdeliveryDateTimeStart: TDateTime;
begin
  Result := MudarTimeZone(FdeliveryDateTimeStart, GetUFFusoHorario);
end;

function Tschedule.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TPhone }

function TPhone.GetlocalizerExpiration: TDateTime;
begin
  Result := MudarTimeZone(FlocalizerExpiration, GetUFFusoHorario);
end;

function TPhone.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TMethods }


constructor TMethods.Create;
begin
  Fwallet := TWallet.Create;
  FCard := TCard.Create;
  FCash := TCash.Create;
end;

destructor TMethods.Destroy;
begin
  FreeAndNil(Fwallet);
  FreeAndNil(FCard);
  FreeAndNil(FCash);
  inherited;
end;


function TMethods.GetName: TiFoodFormaPagamento;
var
ok: boolean;
begin
  Result := StrToFormaPagamentoAbv(ok, Fmethod);
end;


procedure TMethods.SetName(const nome: TiFoodFormaPagamento);
begin
  FformaPagtoCod := FormaPagamentoToStrAbv(nome);
end;

function TMethods.ToJsonString: string;
begin

end;

{ TTakeout }

function TTakeout.GettakeOutDateTime: TDateTime;
begin
  Result := MudarTimeZone(FtakeoutDateTime, GetUFFusoHorario);
end;

function TTakeout.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TIndoor }

function TIndoor.GetdeliveryDateTime: TDateTime;
begin
  Result := MudarTimeZone(FdeliveryDateTime, GetUFFusoHorario);
end;

function TIndoor.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

end.
