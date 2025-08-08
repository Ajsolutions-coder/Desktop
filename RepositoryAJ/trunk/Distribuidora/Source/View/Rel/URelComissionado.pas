unit URelComissionado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils;

type
  TFrmRelComissionado = class(TFrmRelPadrao)
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure ImprimirRelatorio;
  public
    { Public declarations }
  end;

var
  FrmRelComissionado: TFrmRelComissionado;
  vDataInicial, vDataFinal: TDate;
  vLinha : integer;

implementation

{$R *.dfm}

uses UClassComissionado, UDMComissionado, UClassGlobal;

procedure TFrmRelComissionado.btnConfirmarClick(Sender: TObject);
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
      UClassComissionado.AbrirQueryRelComissionado(vDataInicial, vDataFinal);
      if (DMComissionado.fdqryRelComissionado.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassComissionado.FecharQueryRelComissionado;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelComissionado.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  edtDataFinal.Date := EndOfTheMonth(edtDataInicial.Date);
end;

procedure TFrmRelComissionado.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
end;

procedure TFrmRelComissionado.ImprimirRelatorio;
var
  vTotal : Currency;

//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
begin
//  vTotal := 0;
//  RDprint.Abrir;
//
//  RDprint.ImpF(vLinha, 02, 'NOME / DESCRICAO COMISSIONADO                     ORCAMENTOS     VALOR TOTAL(R$)', [comp12, negrito]);
//  IncrementaLinha;
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//  IncrementaLinha;
//  DMComissionado.fdqryRelComissionado.First;
//
//  while not (DMComissionado.fdqryRelComissionado.Eof) do
//  begin
//    RDprint.ImpF(vLinha, 04, DMComissionado.fdqryRelComissionadoCOM_NOME_DESC.AsString, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 56, '000', DMComissionado.fdqryRelComissionadoQTD_ORCAMENTO.AsInteger, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 70, ',0.00', DMComissionado.fdqryRelComissionadoVALOR_ORCAMENTO.AsCurrency, [comp12, negrito]);
//    IncrementaLinha;
//    vTotal := vTotal + DMComissionado.fdqryRelComissionadoVALOR_ORCAMENTO.AsCurrency;
//    DMComissionado.fdqryRelComissionado.Next;
//  end;
//
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 50, 'VALOR TOTAL -> ', [comp12, negrito]);
//  RDprint.ImpVal(vLinha, 70, ',0.00', vTotal, [comp12, negrito]);
//
//  RDprint.Fechar;
end;

procedure TFrmRelComissionado.PreencherFiltros;
begin
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

procedure TFrmRelComissionado.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpFantasia)/2)), TGlobal.GetInstance.EmpFantasia, [comp12,  negrito]);
//  RDprint.ImpF(03, Round(48 - (Length('RELATORIO DE COMISSIONADOS')/2)), 'RELATORIO DE COMISSIONADOS', [comp12,  negrito]);
//  RDprint.ImpF(04, 02, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  vLinha := 6;
end;

end.
