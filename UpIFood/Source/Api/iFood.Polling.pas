unit iFood.Polling;

interface

uses
  iFood.Types, iFood.Utils, Generics.Collections, SysUtils, REST.JSON;

type

  { TMetaData }
  TMetaData = class
  private
    FOrigin:                          string;  { Origem da integração - Pode mudar a cada status novo do mesmo pedido}
    FClient_Id:                       string;  { Client Id utilizado - Pode mudar a cada status novo do mesmo pedido}
    FCancel_User:                     string;  { Usuário que solicitou o cancelamento }
    FCancel_Origin:                   string;  { Origem do cancelamento }
    FCancel_Reason:                   string;  { Motivo do cancelamento }
    FCancel_Code:                     string;  { Descrição do cancelamento }
    FCancellation_Requested_Event_Id: string;  { Id do cancelamento }
    FPayment_Type:                    Integer; { Tipo do pagamento }
    function GetCancelOrigin: TiFoodCancelOrigin;
    procedure SetCancelOrigin(const Value: TiFoodCancelOrigin);
    function GetCancelCode: TiFoodCancelCode;
    procedure SetCancelCode(const Value: TiFoodCancelCode);
  public
    function ToJsonString: string;
    property Origin:                          string             read FOrigin                          write FOrigin;
    property Client_Id:                       string             read FClient_Id                       write FClient_Id;
    property Cancel_User:                     string             read FCancel_User                     write FCancel_User;
    property Cancel_Origin:                   TiFoodCancelOrigin read GetCancelOrigin                  write SetCancelOrigin default coDefault;
    property Cancel_Reason:                   string             read FCancel_Reason                   write FCancel_Reason;
    property Cancel_Code:                     TiFoodCancelCode   read GetCancelCode                    write SetCancelCode;
    property Cancellation_Requested_Event_Id: string             read FCancellation_Requested_Event_Id write FCancellation_Requested_Event_Id;
    property Payment_Type:                    Integer            read FPayment_Type                    write FPayment_Type;
  end;


  { TPolling }
  TPolling = class
  private
    Fid:            string; { Código do evento }
    Fcode:          string; { Código Status do pedido }
    FfullCode:      string; { Status do pedido }
    ForderId:       string; { Código do pedido }
    FcreatedAt:     TDateTime; { Data de criação do evento }
    FmetaData:      TMetaData;
    function GetStatus: TiFoodStatusPedido;
    procedure SetStatus(const Value: TiFoodStatusPedido);
    function GetcreatedAt: TDateTime;
  public
    function ToJsonString: string;
    constructor Create;
    destructor Destroy; override;
    property id:            string             read Fid            write Fid;
    property status:        TiFoodStatusPedido read GetStatus      write SetStatus  default spNaoMapeado;
    property code:          string             read Fcode          write Fcode;
    property fullCode:      string             read FfullCode      write FfullCode;
    property orderId:       string             read ForderId       write ForderId;
    property createdAt:     TDateTime          read GetcreatedAt   write FcreatedAt;
    property metaData:      TMetaData          read FmetaData      write FmetaData;
  end;
  TPollings = TObjectList<TPolling>;

implementation

uses
  iFoodManager;

{ TPolling }

constructor TPolling.Create;
begin
  FMetaData := TMetaData.Create;
end;

destructor TPolling.Destroy;
begin
  FMetaData.Free;
end;

function TPolling.GetStatus: TiFoodStatusPedido;
var
  ok: boolean;
begin
  Result := StrToStatusPedidoNome(ok, FfullCode);
end;

function TPolling.GetcreatedAt: TDateTime;
begin
  Result := MudarTimeZone(FcreatedAt, GetUFFusoHorario);
end;

procedure TPolling.SetStatus(const Value: TiFoodStatusPedido);
begin
  FfullCode := StatusPedidoToStrNome(Value);
end;

function TPolling.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self);
end;

{ TMetaData }

function TMetaData.GetCancelCode: TiFoodCancelCode;
begin
  Result := IntToCancelCodeNome(StrToInt(FCancel_Code));
end;

function TMetaData.GetCancelOrigin: TiFoodCancelOrigin;
var
  ok: boolean;
begin
  Result := StrToCancelOriginNome(ok, FCancel_Origin);
end;

procedure TMetaData.SetCancelCode(const Value: TiFoodCancelCode);
begin
  FCancel_Code :=  IntToStr(Ord(Value));
end;

procedure TMetaData.SetCancelOrigin(const Value: TiFoodCancelOrigin);
begin
  FCancel_Origin := CancelOriginToStrNome(Value);
end;

function TMetaData.ToJsonString: string;
begin
  Result := TJson.ObjectToJsonString(self, [joIgnoreEmptyStrings, joIgnoreEmptyArrays]);
end;

end.
