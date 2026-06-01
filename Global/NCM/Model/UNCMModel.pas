unit UNCMModel;

interface

uses
  System.SysUtils;

type
  TNCM = class
  private
    FNcmCodigo: string;
    FNcmDescricao: string;
    FNcmTipo: string;
    FNcmVersao: string;
    FNcmStatus: string;
    FNcmSituacao: string;
    FNcmDtInicio: TDate;
    FNcmDtFim: TDate;
    FNcmAliqNac: Currency;
    FNcmAliqImp: Currency;
    FNcmAliqEst: Currency;
    FNcmAliqMun: Currency;
  published
    property NcmCodigo: string read FNcmCodigo write FNcmCodigo;
    property NcmDescricao: string read FNcmDescricao write FNcmDescricao;
    property NcmTipo: string read FNcmTipo write FNcmTipo;
    property NcmVersao: string read FNcmVersao write FNcmVersao;
    property NcmStatus: string read FNcmStatus write FNcmStatus;
    property NcmSituacao: string read FNcmSituacao write FNcmSituacao;
    property NcmDtInicio: TDate read FNcmDtInicio write FNcmDtInicio;
    property NcmDtFim: TDate read FNcmDtFim write FNcmDtFim;
    property NcmAliqNac: Currency read FNcmAliqNac write FNcmAliqNac;
    property NcmAliqImp: Currency read FNcmAliqImp write FNcmAliqImp;
    property NcmAliqEst: Currency read FNcmAliqEst write FNcmAliqEst;
    property NcmAliqMun: Currency read FNcmAliqMun write FNcmAliqMun;
  end;

implementation

end.
