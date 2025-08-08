unit URelResumoBorderoPagamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, JvToolEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils;

type
  TfrmRelResumoBorderoPagamento = class(TFrmRelPadrao)
    pnlFiltro1: TPanel;
    grpPeriodo: TGroupBox;
    lbl5: TLabel;
    lbl7: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpFornecedor: TGroupBox;
    edtNomeFornecedor: TEdit;
    edtCodigoFornecedor: TJvComboEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure GerarRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosFornecedor;

  public
    { Public declarations }
  end;

var
  frmRelResumoBorderoPagamento: TfrmRelResumoBorderoPagamento;
  vFornecedor: string;
  vDataInicial, vDataFinal: TDate;


implementation

uses
  UClassGlobal, UDMFornecedor, UClassFornecedor, UntPesquisar, UDMBorderoPagamento, UClassBorderoPagamento;

{$R *.dfm}

procedure TfrmRelResumoBorderoPagamento.btnConfirmarClick(Sender: TObject);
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

//      if (vFornecedor = EmptyStr) then
//      begin
//        edtCodigoFornecedor.SetFocus;
//        raise Exception.Create('Fornecedor não pode ser vazio - VERIFIQUE!!!');
//      end;

      UClassBorderoPagamento.AbrirQueryRelResumoBordero(vFornecedor, vDataInicial, vDataFinal);
      if (DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

    finally
      DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.close();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelResumoBorderoPagamento.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodigoFornecedor.Text = EmptyStr) then
  begin
    edtNomeFornecedor.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodigoFornecedor.Text));
  try
    edtCodigoFornecedor.Text := IntToStr(vFornecedor.ForId);
    edtNomeFornecedor.Text := vFornecedor.ForRSocialNome;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TfrmRelResumoBorderoPagamento.edtCodigoFornecedorButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFornecedor.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsString;
        CarregarDadosFornecedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoFornecedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelResumoBorderoPagamento.edtCodigoFornecedorExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelResumoBorderoPagamento.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;
  edtDataInicial.SetFocus;
end;

procedure TfrmRelResumoBorderoPagamento.GerarRelatorio;
begin
  DMBorderoPagamento.frxREL_RESUMO_BORDERO.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
  DMBorderoPagamento.frxREL_RESUMO_BORDERO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMBorderoPagamento.frxREL_RESUMO_BORDERO.ShowReport();
end;

procedure TfrmRelResumoBorderoPagamento.PreencherFiltros;
begin
  vFornecedor  := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtCodigoFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodigoFornecedor.Text;
end;

end.
