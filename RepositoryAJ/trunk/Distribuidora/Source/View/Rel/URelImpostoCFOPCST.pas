unit URelImpostoCFOPCST;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.DateUtils;

type
  TFrmRelImpostoCFOPCST = class(TFrmRelPadrao)
    lbl11: TLabel;
    lbl12: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    fdqryRel_Imposto: TFDQuery;
    fdqryRel_ImpostoNFI_CFOP: TStringField;
    fdqryRel_ImpostoNFI_ICMS_ORIGEM: TStringField;
    fdqryRel_ImpostoNFI_ICMS_CST: TStringField;
    fdqryRel_ImpostoVALOR_FATURADO: TBCDField;
    fdqryRel_ImpostoVALOR_ICMS: TBCDField;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio;
    procedure PreencherFiltros;
    procedure AbrirQueryImposto;
    procedure FecharQueryImposto;
  public
    { Public declarations }
  end;

var
  FrmRelImpostoCFOPCST: TFrmRelImpostoCFOPCST;
  vLinha : integer;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UDMBase, UClassGlobal;

procedure TFrmRelImpostoCFOPCST.AbrirQueryImposto;
begin
  fdqryRel_Imposto.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  fdqryRel_Imposto.ParamByName('data_inicial').AsDate   := vDataInicial;
  fdqryRel_Imposto.ParamByName('data_final').AsDate     := vDataFinal;
  fdqryRel_Imposto.Open();
end;

procedure TFrmRelImpostoCFOPCST.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      AbrirQueryImposto;
      ImprimirRelatorio;
    finally
      FecharQueryImposto;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelImpostoCFOPCST.FecharQueryImposto;
begin
  fdqryRel_Imposto.Close;
end;

procedure TFrmRelImpostoCFOPCST.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
end;

procedure TFrmRelImpostoCFOPCST.ImprimirRelatorio;
var
  vTotalFaturado, vTotalICMS: Currency;
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
begin
//  vTotalFaturado  := 0;
//  vTotalICMS      := 0;
//  RDprint.Abrir;
//  fdqryRel_Imposto.First;
//  while not (fdqryRel_Imposto.Eof) do
//  begin
//    RDprint.ImpF(vLinha, 02, fdqryRel_ImpostoNFI_CFOP.AsString, []);
//    RDprint.ImpF(vLinha, 08, fdqryRel_ImpostoNFI_ICMS_ORIGEM.AsString + fdqryRel_ImpostoNFI_ICMS_CST.AsString, []);
//    RDprint.ImpVal(vLinha, 14, '#,###,##0.00', fdqryRel_ImpostoVALOR_FATURADO.AsCurrency, []);
//    RDprint.ImpVal(vLinha, 29, '#,###,##0.00', fdqryRel_ImpostoVALOR_ICMS.AsCurrency, []);
//
//    // Alimentar Totalizadores
//    vTotalFaturado := vTotalFaturado + fdqryRel_ImpostoVALOR_FATURADO.AsCurrency;
//    vTotalICMS     := vTotalICMS     + fdqryRel_ImpostoVALOR_ICMS.AsCurrency;
//    IncrementaLinha;
//    fdqryRel_Imposto.Next;
//  end;
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 02, 'TOTAL GERAL ->       TOTAL FATURADO:                 TOTAL ICMS:             ', [negrito]);
//  RDprint.ImpF(vLinha, 39, FormatFloat('#,###,##0.00', vTotalFaturado), []);
//  RDprint.ImpF(vLinha, 67, FormatFloat('#,###,##0.00', vTotalICMS), []);
//  IncrementaLinha;
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//  RDprint.Fechar;
//
end;

procedure TFrmRelImpostoCFOPCST.PreencherFiltros;
begin
  vDataInicial  := edtDataInicial.Date;
  vDataFinal    := edtDataFinal.Date;
end;

procedure TFrmRelImpostoCFOPCST.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
//                                     RAZAO SOCIAL DA EMPRESA
// LISTAGEM DE IMPOSTO POR CFOP E CST
// PERIODO DE DD/MM/AAAA A DD/MM/AAAA                         EMISSAO: 01/01/9999         PAG: 999
//------------------------------------------------------------------------------------------------
// CFOP  CST   VLR FATURADO       VLR ICMS
//------------------------------------------------------------------------------------------------
// 5101  000   #,###,##0.00   #,###,##0.00
// 5101  090   #,###,##0.00   #,###,##0.00
//------------------------------------------------------------------------------------------------
// TOTAL GERAL ->       TOTAL FATURADO: 0.000.000,00    TOTAL ICMS: 0.000.000,00
//------------------------------------------------------------------------------------------------


//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, 'LISTAGEM DE IMPOSTO POR CFOP E CST' , [negrito]);
//  RDprint.ImpF(04, 02, 'PERIODO DE ' + FormatDateTime('dd/mm/yyyy', edtDataInicial.Date) + ' A ' + FormatDateTime('dd/mm/yyyy', edtDataFinal.Date), []);
//  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  RDprint.ImpF(06, 02, 'CFOP  CST   VLR FATURADO       VLR ICMS' , [negrito]);
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;
end;

end.
