unit URelVendasNayna;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox, RDprint, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, System.DateUtils;

type
  TfrmRelVendasNayna = class(TFrmRelPadrao)
    pnlDadosPrincipais: TPanel;
    pnl1: TPanel;
    pnl2: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipo: TGroupBox;
    cbbEscolha: TJvComboBox;
    grpEmpresa: TGroupBox;
    cbbEmpresa: TcxLookupComboBox;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio();
    procedure PreencherFiltros;

  public
    { Public declarations }
  end;

var
  frmRelVendasNayna: TfrmRelVendasNayna;
  vTitulo, vTipo, vEmpresa: string;
  vDataInicial, vDataFinal: TDate;
  vLinha: Integer;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, UDMEmpresa, UClassEmpresa;

procedure TfrmRelVendasNayna.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros; //Preencho as variaveis necessarias
      UClassPedidoVenda.AbrirQueryRelVendasNayna(vEmpresa, vTipo, vDataInicial, vDataFinal);
      if (DMPedidoVenda.fdqryREL_VENDAS_NAYNA.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
    finally
      UClassPedidoVenda.FecharQueryRelVendasNayna;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasNayna.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(now);
  edtDataFinal.Date := EndOfTheMonth(now);
  UClassEmpresa.AbrirQueryLista;
  cbbEmpresa.SetFocus;
end;

procedure TfrmRelVendasNayna.ImprimirRelatorio;
var
  vTotalFaturado: Currency;
procedure IncrementaLinha();
begin
  if (vLinha = 65) then
    RDprint.Novapagina
  else
    vLinha := vLinha + 1;
end;
begin
  vTotalFaturado := 0;
  RDprint.Abrir;
  DMPedidoVenda.fdqryREL_VENDAS_NAYNA.First;
  while not(DMPedidoVenda.fdqryREL_VENDAS_NAYNA.Eof) do
  begin
    vTotalFaturado := vTotalFaturado + DMPedidoVenda.fdqryREL_VENDAS_NAYNAPEVI_ITEM_TOTAL.AsCurrency;
    RDprint.ImpVal(vLinha, 02, '000000', DMPedidoVenda.fdqryREL_VENDAS_NAYNAPRD_CODIGO.AsInteger, [comp12]);
    RDprint.ImpF(vLinha, 10, DMPedidoVenda.fdqryREL_VENDAS_NAYNAPRD_DESCRICAO.AsString, [comp12]);
    RDprint.ImpVal(vLinha, 84, '##,###,##0.00', DMPedidoVenda.fdqryREL_VENDAS_NAYNAPEVI_ITEM_TOTAL.AsCurrency, [comp12]);
    IncrementaLinha;
    DMPedidoVenda.fdqryREL_VENDAS_NAYNA.Next;
  end;
  RDprint.LinhaH(vLinha, 01, 96, 0, false);
  IncrementaLinha;
  RDprint.ImpF(vLinha, 02,'TOTAL REGISTROS:', [comp20,  negrito]);
  RDprint.ImpF(vLinha, 12, IntToStr(DMPedidoVenda.fdqryREL_VENDAS_NAYNA.RecordCount), [comp20, negrito]);
  RDprint.ImpF(vLinha, 68,'TOTAL FATURADO', [comp12,  negrito]);
  RDprint.ImpVal(vLinha, 84, '##,###,##0.00', vTotalFaturado, [comp12, negrito]);
  IncrementaLinha;
  RDprint.Fechar;
end;

procedure TfrmRelVendasNayna.PreencherFiltros;
begin
  vEmpresa     := EmptyStr;
  vTipo        := EmptyStr;
  vTitulo      := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := 'PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text;

  if (cbbEmpresa.Text <> EmptyStr) then
  begin
    vEmpresa := DMEmpresa.fdqryLISTA_EMPRESAEMP_ID.AsString;
    vTitulo := vTitulo + ' \ EMPRESA: ' + DMEmpresa.fdqryLISTA_EMPRESAEMP_FANTASIA.AsString;
  end
  else
    vTitulo := vTitulo + ' \ EMPRESA: TODAS';

  case (cbbEscolha.ItemIndex) of
    0 : vTipo := 'GRUPO';
    1 : vTipo := 'MARCA';
  end;

  vTitulo := vTitulo + ' \ TIPO: ' + vTipo;
end;

procedure TfrmRelVendasNayna.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
{
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 RELATORIO DE VENDAS POR XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX           EMISSAO: 01/01/9999   PAG: 999
------------------------------------------------------------------------------------------------
CODIGO DESCRICAO XXXXXXXXXXXXXXXXXXXXXXXX                                         VALOR FATURADO
------------------------------------------------------------------------------------------------
XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99.999.999,99
------------------------------------------------------------------------------------------------
                                                                     TOTAL GERAL:  99.999.999,99
}
  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
  RDprint.ImpF(03, 02, vTitulo, [comp12, negrito]);
  RDprint.ImpF(04, 02, 'RELATORIO DE VENDAS POR ' + vTipo, [comp12, negrito]);
  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12,  negrito]);
  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12,  negrito]);
  RDprint.LinhaH(05, 01, 96, 0, false);
  RDprint.ImpF(06, 02,'CODIGO  DESCRICAO ' + vTipo + '                                                          VALOR FATURADO', [comp12,  negrito]);
  RDprint.LinhaH(07, 01, 96, 0, false);
  vLinha := 8;
end;

end.
