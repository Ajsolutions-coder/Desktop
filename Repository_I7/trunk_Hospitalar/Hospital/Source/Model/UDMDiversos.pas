unit UDMDiversos;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMDiversos = class(TDataModule)
    fdtrnsDiversos: TFDTransaction;
    fdqryTB_EST_CIVIL: TFDQuery;
    dsTB_EST_CIVIL: TDataSource;
    fdqryTB_PARENTESCO: TFDQuery;
    dsTB_PARENTESCO: TDataSource;
    fdqryTB_EST_CIVILESC_ID: TIntegerField;
    fdqryTB_EST_CIVILESC_DESCRICAO: TStringField;
    fdqryTB_PARENTESCOPAR_ID: TIntegerField;
    fdqryTB_PARENTESCOPAR_DESCRICAO: TStringField;
    fdqryPESQUISA_EST_CIVIL: TFDQuery;
    dsPESQUISA_EST_CIVIL: TDataSource;
    fdqryPESQUISA_PARENTESCO: TFDQuery;
    dsPESQUISA_PARENTESCO: TDataSource;
    fdqryPESQUISA_PARENTESCOPAR_DESCRICAO: TStringField;
    fdqryPESQUISA_EST_CIVILESC_DESCRICAO: TStringField;
    fdqryTB_PROFISSAO: TFDQuery;
    dsTB_PROFISSAO: TDataSource;
    fdqryPESQUISA_PROFISSAO: TFDQuery;
    fdqry3: TStringField;
    dsPESQUISA_PROFISSAO: TDataSource;
    fdqryTB_PROFISSAOPRO_ID: TIntegerField;
    fdqryTB_PROFISSAOPRO_DESCRICAO: TStringField;
    fdqryTB_TIPO_GUIA: TFDQuery;
    dsTB_TIPO_GUIA: TDataSource;
    fdqryPESQUISA_TIPO_GUIA: TFDQuery;
    dsPESQUISA_TIPO_GUIA: TDataSource;
    fdqryPESQUISA_TIPO_GUIATPS_DESCRICAO: TStringField;
    fdqryTB_TIPO_GUIATPS_ID: TIntegerField;
    fdqryTB_TIPO_GUIATPS_DESCRICAO: TStringField;
    fdqryPESQUISA_TIPO_GUIATPS_ID: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMDiversos: TDMDiversos;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
