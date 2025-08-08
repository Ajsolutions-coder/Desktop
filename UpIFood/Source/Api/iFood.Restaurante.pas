unit iFood.Restaurante;

interface

uses
  Generics.Collections, iFood.Types, iFood.Utils, SysUtils, IdGlobalProtocols;

type
  TResources = class
  private
    FId:   String; {Id do Resource}
    FPath: String; {Local do resource - Local da imagem - Usar função GetImageByUrl para obter a imagem}
    FType: String; {Tipo da imagem: Logo, Capa...}
    function GetPath: String;
  public
    property id:    String read FId     write FId;
    property path:  String read GetPath write FPath;
    property &type: String read FType   write FType;
  end;
  TArrayResources = array of TResources;

  TShifts = class
  private
    FDayOfWeek: String;   {Dia da semana}
    FDuration:  Extended; {Duração em minutos}
    FId:        String;   {Id do Shifts}
    FStart:     TTime;    {Abre às...}
    FStoreId:   String;   {Id Longa do Restaurante}
    function GetDayOfWeek: TiFoodDay;
    procedure SetDayOfWeek(const Value: TiFoodDay);
  public
    property dayOfWeek: TiFoodDay read GetDayOfWeek write SetDayOfWeek;
    property duration:  Extended  read FDuration    write FDuration;
    property id:        String    read FId          write FId;
    property start:     TTime     read FStart       write FStart;
    property storeId:   String    read FStoreId     write FStoreId;
  end;
  TArrayShifts = array of TShifts;

  TOpeningHours = class
  private
    FShifts:  TArrayShifts; {Array com os dias que o restaurante fica aberto}
    FStoreId: String;       {Id Longa do Restaurante}
  public
    function CountShifts: Integer;
    property shifts:  TArrayShifts read FShifts  write FShifts;
    property storeId: String       read FStoreId write FStoreId;
  end;


  {TCoordinates}
  TCoordinates = class
  private
    Flatitude:  Extended; {Latitude do endereço}
    Flongitude: Extended; {Longitude do endereço}
  public
    property latitude:  Extended read Flatitude  write Flatitude;
    property longitude: Extended read Flongitude write Flongitude;
  end;

  {TAddress}
  TAddress = class
  private
    FformattedAddress: string;       {Endereço formatado}
    FCoordinates:      TCoordinates; {Cordenadas}
    Fcountry:          string;       {Pais}
    Fstate:            string;       {Estado}
    Fcity:             string;       {Cidade}
    Fneighborhood:     string;       {Bairro}
    FstreetName:       string;       {Endereço (Tipo logradouro + Logradouro)}
    FstreetNumber:     string;       {Numero}
    FpostalCode:       string;       {CEP}
    constructor Create;
  public
    destructor Destroy; override;
    property formattedAddress: string       read FformattedAddress write FformattedAddress;
    property coordinates:      TCoordinates read FCoordinates      write FCoordinates;
    property country:          string       read Fcountry          write Fcountry;
    property state:            string       read Fstate            write Fstate;
    property city:             string       read Fcity             write Fcity;
    property neighborhood:     string       read Fneighborhood     write Fneighborhood;
    property streetName:       string       read FstreetName       write FstreetName;
    property streetNumber:     string       read FstreetNumber     write FstreetNumber;
    property postalCode:       string       read FpostalCode       write FpostalCode;
  end;

  TLastAvailabilityHistory = class
  private
    FDate:               TDateTime; {Data}
    FId:                 String;    {Id do }
    FMerchantId:         String;    {Id curta do restaurante}
    FStatusAvailability: String;    {Último status do restaurante}
    FUserId:             String;    {Usuário que gravou}
    Fobservation:        String;    {Observação}
    function GetStatusAvailability: TiFoodStatus;
    procedure SetStatusAvailability(const Value: TiFoodStatus);
  public
    property date:               TDateTime    read FDate                 write FDate;
    property id:                 String       read FId                   write FId;
    property merchantId:         String       read FMerchantId           write FMerchantId;
    property statusAvailability: TiFoodStatus read GetStatusAvailability write SetStatusAvailability;
    property userId:             String       read FUserId               write FUserId;
    property observation:        String       read Fobservation          write Fobservation;
  end;

  TUnavailabilities = class
  private
    FAuthorId:    String;    {Usuário que gravou}
    FDescription: String;    {Descrição da pausa - Motivo}
    FEnd:         TDateTime; {Quando finalizada}
    FId:          String;    {Id do }
    FStart:       TDateTime; {Quando inicia}
    FStoreId:     String;    {Id Longa do Restaurante}
  public
    property authorId:    String    read FAuthorId    write FAuthorId;
    property description: String    read FDescription write FDescription;
    property &end:        TDateTime read FEnd         write FEnd;
    property id:          String    read FId          write FId;
    property start:       TDateTime read FStart       write FStart;
    property storeId:     String    read FStoreId     write FStoreId;
  end;
  TArrayUnavailabilities = array of TUnavailabilities;

  TMerchant = class
  private
    FAddress:                 TAddress;                 {Dados do endereço do restaurante}
    FCompanyGroup:            string;                   {Grupo de lojas}
    //FConfigurations:          TConfigurations;          {Configurações do restaurante}
    FCreatedAt:               TDateTime;                {Data de criação do restaurante}
    FCurrency:                string;                   {Moeda utilizada}
    FDeliveryTime:            Extended;                 {Tempo médio para entrega - Visível quando a entrega é pelo iFood}
    FId:                      String;                   {Id Longa do Restaurante}
    FLastAvailabilityHistory: TLastAvailabilityHistory; {Dados do último status do restaurante}
    FLocale:                  String;                   {Localização do restaurante e idioma}
    FName:                    String;                   {Nome do restaurante}
    FOpeningHours:            TOpeningHours;            {Horário de funcionamento}
    FResources:               TArrayResources;          {Imagens, documentos...}
    FShortId:                 String;                   {Id curta do restaurante}
    FStatus:                  String;                   {Loja disponível ou indiponível (Não significa aberto ou fechado)}
    FTimezone:                String;                   {TimeZone do restaurante}
    FUnavailabilities:        TArrayUnavailabilities;   {Dados de pausa programada}
    function GetCurrency: TiFoodMoeda;
    procedure SetCurrency(const Value: TiFoodMoeda);
  public
    constructor Create;
    destructor Destrtoy;
    function CountResources: Integer;
    function CountUnavailabilities: Integer;
    property address:                 TAddress                 read FAddress                 write FAddress;
    property companyGroup:            String                   read FCompanyGroup            write FCompanyGroup;
    //property configurations:          TConfigurations          read FConfigurations          write FConfigurations;
    property createdAt:               TDateTime                read FCreatedAt               write FCreatedAt;
    property currency:                TiFoodMoeda              read GetCurrency              write SetCurrency;
    property deliveryTime:            Extended                 read FDeliveryTime            write FDeliveryTime;
    property id:                      String                   read FId                      write FId;
    property lastAvailabilityHistory: TLastAvailabilityHistory read FLastAvailabilityHistory write FLastAvailabilityHistory;
    property locale:                  String                   read FLocale                  write FLocale;
    property name:                    String                   read FName                    write FName;
    property openingHours:            TOpeningHours            read FOpeningHours            write FOpeningHours;
    property resources:               TArrayResources          read FResources               write FResources;
    property shortId:                 String                   read FShortId                 write FShortId;
    property status:                  String                   read FStatus                  write FStatus;
    property timezone:                String                   read FTimezone                write FTimezone;
    property Unavailabilities:        TArrayUnavailabilities   read FUnavailabilities        write FUnavailabilities;
  end;
  TArrayMerchant = array of TMerchant;

  TiFoodRestaurante = class
  private
    FItems: TArrayMerchant;
  public
    function Count: Integer;
    property Items: TArrayMerchant read FItems write FItems;
  end;

implementation

{ TMerchant }

function TMerchant.CountResources: Integer;
begin
  Result := Length(FResources);
end;

function TMerchant.CountUnavailabilities: Integer;
begin
  Result := Length(FUnavailabilities);
end;

constructor TMerchant.Create;
begin
  FAddress                  := TAddress.Create;
  FLastAvailabilityHistory  := TLastAvailabilityHistory.Create;
  FOpeningHours             := TOpeningHours.Create;
end;

destructor TMerchant.Destrtoy;
begin
  FAddress.Free;
  FLastAvailabilityHistory.Free;
  FOpeningHours.Free;
end;

function TMerchant.GetCurrency: TiFoodMoeda;
var
ok: boolean;
begin
  Result := StrToMoedatoNome(ok, FCurrency);
end;

procedure TMerchant.SetCurrency(const Value: TiFoodMoeda);
begin
  FCurrency := MoedatoToStrNome(Value);
end;

{ TAddress }

constructor TAddress.Create;
begin
  FCoordinates := TCoordinates.Create;
end;

destructor TAddress.Destroy;
begin
  inherited;
  FCoordinates.Free;
end;

{ TLastAvailabilityHistory }

function TLastAvailabilityHistory.GetStatusAvailability: TiFoodStatus;
var
ok: boolean;
begin
  Result := StrToStatusNome(ok, FStatusAvailability);
end;

procedure TLastAvailabilityHistory.SetStatusAvailability(
  const Value: TiFoodStatus);
begin
  FStatusAvailability := StatusToStrNome(Value);
end;

{ TShifts }

function TShifts.GetDayOfWeek: TiFoodDay;
var
ok: boolean;
begin
  Result := StrToiFoodDayNome(ok, FDayOfWeek);
end;

procedure TShifts.SetDayOfWeek(const Value: TiFoodDay);
begin
  FDayOfWeek := iFoodDayToStrNome(Value);
end;

{ TiFoodRestaurante }

function TiFoodRestaurante.Count: Integer;
begin
  Result := Length(FItems);
end;

{ TOpeningHours }

function TOpeningHours.CountShifts: Integer;
begin
  Result := Length(FShifts);
end;

{ TResources }

function TResources.GetPath: String;
begin
  if FType = 'COVER' then
    Result := 'https://static-images.ifood.com.br/image/upload/capa/'+FPath
  else if FType = 'LOGO' then
    Result := 'https://static-images.ifood.com.br/image/upload/logosdge/'+FPath;
end;

end.
