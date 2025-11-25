unit URelBorderoUnificado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, JvToolEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils;

type
  TfrmRelBorderoUnificado = class(TFrmRelPadrao)
    pnlPeriodo: TPanel;
    grpPeriodo: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDatainicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpFornecedor: TGroupBox;
    edtNomeFornecedor: TEdit;
    edtCodigoFornecedor: TJvComboEdit;
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  frmRelBorderoUnificado: TfrmRelBorderoUnificado;
  vEmissaoInicial, vEmissaoFinal: TDate;
  vFornecedor, vFiltro: string;

implementation

uses
  UClassGlobal, UClassFornecedor, UDMFornecedor, UntPesquisar, UClassBorderoPagamento, UDMBorderoPagamento;

{$R *.dfm}

procedure TfrmRelBorderoUnificado.btnConfirmarClick(Sender: TObject);
begin
  try
    try
      PreencherFiltros;

      if (vEmissaoInicial <= 0) then
      begin
        edtDatainicial.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vEmissaoInicial > vEmissaoFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

//      UClassBorderoPagamento.AbrirQueryRelatorioNotaFiscal(vTipoRel, vTipoNota, vEntradaSaida, vStatus, vNumeroNF, vNatOp, vDestReme, vCliente, vFornecedor, vProduto, vGrupo, vEmissaoInicial, vEmissaoFinal);
//      if (DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL.RecordCount > 0)  then
//        GerarRelatorio
//      else
//        MessageDlg('Nenhum registro encontrado.  ', mtInformation, [mbOk], 0);

    finally

    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelBorderoUnificado.CarregarDadosFornecedor;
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
    edtNomeFornecedor.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodigoFornecedor.Clear;
      edtNomeFornecedor.Clear;
      edtCodigoFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TfrmRelBorderoUnificado.edtCodigoFornecedorButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
        edtCodigoFornecedor.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelBorderoUnificado.edtCodigoFornecedorExit(Sender: TObject);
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

procedure TfrmRelBorderoUnificado.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDatainicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  edtDatainicial.SetFocus;
end;

procedure TfrmRelBorderoUnificado.PreencherFiltros;
begin
  vFornecedor       := EmptyStr;
  vEmissaoInicial   := 0;
  vEmissaoFinal     := 0;

  vEmissaoInicial  := edtDatainicial.Date;
  vEmissaoFinal    := edtDataFinal.Date;

  if (vEmissaoInicial > 0) and (vEmissaoFinal > 0) then
    vFiltro := 'Período: ' + edtDatainicial.Text + ' até ' + edtDataFinal.Text
  else
    vFiltro := EmptyStr;

  if (edtCodigoFornecedor.Text <> EmptyStr) then
  begin
    vFornecedor   := edtCodigoFornecedor.Text;
    vFiltro := '  \\ Fornecedor: ' + edtNomeFornecedor.Text;
  end
  else
    vFornecedor := EmptyStr;
end;

end.
