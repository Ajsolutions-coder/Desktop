unit URelOrdemProducaoSintetico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox, RDprint, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  System.DateUtils, UClassGlobal;

type
  TfrmRelOrdemProducaoSintetico = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpRelatorio: TGroupBox;
    cbbTipo: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmRelOrdemProducaoSintetico: TfrmRelOrdemProducaoSintetico;
  vTipo, vTitulo: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UDMOrdemProducao, UClassOrdemProducao;

{$R *.dfm}

procedure TfrmRelOrdemProducaoSintetico.btnConfirmarClick(Sender: TObject);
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
      UClassOrdemProducao.AbrirQueryRelOrdemProducaoSintetico(vTipo, vDataInicial, vDataFinal);
      GerarRelatorio;
      //ImprimirRelatorio;
    finally
      UClassOrdemProducao.FecharQueryRelOrdemProducaoSintetico;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelOrdemProducaoSintetico.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipo.SetFocus;
end;

procedure TfrmRelOrdemProducaoSintetico.GerarRelatorio;
begin
  try
    if (vTipo = 'A') then
    begin
      DMOrdemProducao.frxRel_Prod_Ordem_Prod_Analitico.variables['vTituloRelatorio'] := QuotedStr('Ordem de Produção - Listagem Analítica');
      DMOrdemProducao.frxRel_Prod_Ordem_Prod_Analitico.variables['vDescFiltros']     := QuotedStr(vTitulo);
      DMOrdemProducao.frxRel_Prod_Ordem_Prod_Analitico.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia +
                                                                                        TGlobal.GetInstance.EmpEndereco +
                                                                                        TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                        '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                        '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMOrdemProducao.frxRel_Prod_Ordem_Prod_Analitico.ShowReport();
    end
    else
    if (vTipo = 'S') then
    begin
      DMOrdemProducao.frxRel_Prod_Ordem_Prod_Sintetico.variables['vTituloRelatorio'] := QuotedStr('Ordem de Produção - Listagem Sintética');
      DMOrdemProducao.frxRel_Prod_Ordem_Prod_Sintetico.variables['vDescFiltros']     := QuotedStr(vTitulo);
      DMOrdemProducao.frxRel_Prod_Ordem_Prod_Sintetico.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia +
                                                                                        TGlobal.GetInstance.EmpEndereco +
                                                                                        TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                        '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                        '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMOrdemProducao.frxRel_Prod_Ordem_Prod_Sintetico.ShowReport();
    end
    else
    if (vTipo = 'P') then
    begin
      DMOrdemProducao.frxRel_Prod_Ordem_Producao.variables['vTituloRelatorio'] := QuotedStr('Ordem de Produção - Listagem Produzidos');
      DMOrdemProducao.frxRel_Prod_Ordem_Producao.variables['vDescFiltros']     := QuotedStr(vTitulo);
      DMOrdemProducao.frxRel_Prod_Ordem_Producao.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia +
                                                                                  TGlobal.GetInstance.EmpEndereco +
                                                                                  TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                  '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                  '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMOrdemProducao.frxRel_Prod_Ordem_Producao.ShowReport();
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelOrdemProducaoSintetico.PreencherFiltros;
begin
  vTipo        := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := 'PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text;

  case (cbbTipo.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
    2 : vTipo := 'P';
  end;
end;

end.
