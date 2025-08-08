unit iFood.Entrega;

interface

uses
  Generics.Collections, iFood.Types, iFood.Utils, SysUtils, IdGlobalProtocols, REST.Json;

type
  TQuote = class
  private
    FgrossValue : Double; {valor bruto da entrega}
    Fdiscount   : Double; {valor do desconto da entrega}
    Fraise      : Double; {valor do acrécimo}
    FnetValue   : Double; {valor líquido da entrega}
  public
    property grossValue : Double read FgrossValue write FgrossValue;
    property discount   : Double read Fdiscount   write Fdiscount;
//    property raise      : Double read Fraise      write Fraise;
    property netValue   : Double read FnetValue   write FnetValue;
  end;


TDeliveryTime = class
  private
    Fmin: Integer; {tempo mínimo estimado para entrega em segundos}
    Fmax: Integer; {tempo máximo estimado para entrega em segundos}
  public
    property min: Integer read Fmin write Fmin;
    property max: Integer read Fmax write Fmax;
end;

  TiFoodEntrega = class
  private
    Fid:                        string;
    FdeliveryTime:              TDeliveryTime;
    Fquote:                     TQuote;
    FexpirationAt:              TDateTime;          {Timestamp do pedido}
    FcreatedAt:                 TDateTime;
    Fdistance:                  Integer;
    FpreparationTime:           Integer;
    FhasPaymentMethods:         Boolean;
    FpreparationStartDateTime: TDateTime;          {Dados do restaurante}

    function GetexpirationAt: TDateTime;
    function GetcreatedAt: TDateTime;

  public
    constructor Create;
    destructor Destroy; override;

    property id                : string    read Fid                write Fid                ;
    property deliveryTime      : TDeliveryTime read FdeliveryTime      write FdeliveryTime      ;
    property quote             : TQuote    read Fquote             write Fquote             ;
    property expirationAt      : TDateTime read GetexpirationAt      write FexpirationAt      ;
    property createdAt         : TDateTime read GetcreatedAt         write FcreatedAt         ;
    property distance          : Integer   read Fdistance          write Fdistance          ;
    property preparationTime   : Integer   read FpreparationTime   write FpreparationTime   ;
    property hasPaymentMethods : Boolean   read FhasPaymentMethods write FhasPaymentMethods ;


  end;

implementation

uses
  iFoodManager;

{ TiFoodPedido }


{ TiFoodEntrega }

constructor TiFoodEntrega.Create;
begin
  FdeliveryTime := TDeliveryTime.Create;
  Fquote        := TQuote.Create;
end;

destructor TiFoodEntrega.Destroy;
begin
  FreeAndNil(FdeliveryTime);
  FreeAndNil(Fquote);
  inherited;
end;

function TiFoodEntrega.GetcreatedAt: TDateTime;
begin
  Result := MudarTimeZone(FcreatedAt, GetUFFusoHorario);
end;

function TiFoodEntrega.GetexpirationAt: TDateTime;
begin
  Result := MudarTimeZone(expirationAt, GetUFFusoHorario);
end;


end.
