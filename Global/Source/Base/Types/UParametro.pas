unit UParametro;

interface

uses db, FireDAC.Comp.Client;

type
  TNotaParametro = record
    QryEmpresa: TFDQuery;
    QryNotaFiscal: TFDQuery;
    QryLocal: TFDQuery;
    QryNFE: TFDQuery;
    QryItens: TFDQuery;
    QryFinanceiros: TFDQuery;
    QryItem: TFDQuery;
    QryDI: TFDQuery;
    QryItemAjuste: TFDQuery;
    QryItemTrib: TFDQuery;
    QryArma: TFDQuery;
    QryComb: TFDQuery;
    QryVeiculo: TFDQuery;
    QryMedicamento: TFDQuery;
    AcaoManutencao: String;
    pUsuarioLogado: Integer;
    Transacao: TFDTransaction;
    Con: TFDConnection;
  end;


  TParametro = record
    pEmpresa: Integer;
    pID: Integer;
    pCodigo: string;
    pInteger01: Integer;
    pInteger02: Integer;
    pInteger03: Integer;
    pInteger04: Integer;
    pInteger05: Integer;
    pInteger06: Integer;
    pInteger07: Integer;
    pInteger08: Integer;
    pInteger09: Integer;
    pInteger10: Integer;
    pCarga:Integer;
    pString01: string;
    pString02: string;
    pString03: string;
    pString04: string;
    pString05: string;
    pString06: string;
    pString07: string;
    pString08: string;
    pString09: string;
    pString10: string;
    pBoolean01: Boolean;
    pBoolean02: Boolean;
    pBoolean03: Boolean;
    pBoolean04: Boolean;
    pBoolean05: Boolean;
    pAction: string;
    pData01: TDate;
    pData02: TDate;
    pData03: TDate;
    pData04: TDate;
    pData05: TDate;
    pCurrency01: Currency;
    pCurrency02: Currency;
    pCurrency03: Currency;
    pCurrency04: Currency;
    pCurrency05: Currency;
    pCurrency06: Currency;
    pCurrency07: Currency;
    pCurrency08: Currency;
    pCurrency09: Currency;
    pCurrency10: Currency;
    pTransacao: TFDTransaction;
    pCon: TFDConnection;

    class function Novo: TParametro; static;
  end;


implementation


{ TParametro }

class function TParametro.Novo: TParametro;
begin
  Result := Default(TParametro);
end;

end.
