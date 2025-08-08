unit URelChequeEmitido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, JvToolEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox, RDprint, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  System.DateUtils;

type
  TfrmRelChequeEmitido = class(TFrmRelPadrao)
    pnlDiversos: TPanel;
    grpFiltro: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnlFornecedor: TPanel;
    grpCliente: TGroupBox;
    edtNomeFornecedor: TEdit;
    edtCodigoFornecedor: TJvComboEdit;
    grpTipo: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlBanco: TPanel;
    GroupBox1: TGroupBox;
    edtAgencia: TEdit;
    edtContaBancaria: TJvComboEdit;
    lblNumeroConta: TLabel;
    lblAgencia: TLabel;
    edtBanco: TEdit;
    edtNomeBanco: TEdit;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtContaBancariaButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosFornecedor;
    procedure GerarRelatorio;
    procedure CarregarDadosContaBancaria;

  public
    { Public declarations }
  end;

var
  frmRelChequeEmitido: TfrmRelChequeEmitido;
  vLinha: Integer;
  vTipoData, vStatus, vFornecedor, vFiltro, vBanco, vAgencia, vNumeroConta: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassFornecedor, UClassGlobal, UDMChequeEmitido, UntPesquisar,
  UDMFornecedor, UClassChequeEmitido, UClassContaBancaria;

procedure TfrmRelChequeEmitido.btnConfirmarClick(Sender: TObject);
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
      UClassChequeEmitido.AbrirQueryRelChequeEmitido(vStatus,
                                                    vFornecedor,
                                                    vTipoData,
                                                    vNumeroConta,
                                                    vAgencia,
                                                    vBanco,
                                                    vDataInicial,
                                                    vDataFinal);
      if (DMChequeEmitido.fdqryRel_Cheque_Emitido.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      UClassChequeEmitido.FecharQueryRelChequeEmitido;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelChequeEmitido.CarregarDadosContaBancaria;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBanco.Text := EmptyStr;
  edtBanco.Text := EmptyStr;
  edtAgencia.Text := EmptyStr;
  if (edtContaBancaria.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(edtContaBancaria.Text,
                                                                   edtBanco.Text,
                                                                   edtAgencia.Text);
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      edtBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
      edtAgencia.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada com os dados informados', mtWarning, [mbOK], 0);
      edtContaBancaria.Clear;
      edtBanco.Clear;
      edtAgencia.Clear;
      edtContaBancaria.SetFocus;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TfrmRelChequeEmitido.CarregarDadosFornecedor;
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

procedure TfrmRelChequeEmitido.edtCodigoFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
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

procedure TfrmRelChequeEmitido.edtCodigoFornecedorExit(Sender: TObject);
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

procedure TfrmRelChequeEmitido.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigoFornecedor.Clear;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelChequeEmitido.GerarRelatorio;
begin
  try
    DMChequeEmitido.frxrprtRel_Cheque_Emitido.variables['vTituloRelatorio'] := QuotedStr('Listagem de Cheques Recebidos');
    DMChequeEmitido.frxrprtRel_Cheque_Emitido.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMChequeEmitido.frxrprtRel_Cheque_Emitido.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMChequeEmitido.frxrprtRel_Cheque_Emitido.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    DMChequeEmitido.frxrprtRel_Cheque_Emitido.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                 '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                 '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));

    DMChequeEmitido.frxrprtRel_Cheque_Emitido.Variables['vQualQuebra'] := QuotedStr(vTipoData);
    DMChequeEmitido.frxrprtRel_Cheque_Emitido.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelChequeEmitido.edtContaBancariaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 820, 550);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtContaBancaria.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_numero_conta').AsString;
        edtAgencia.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco_agencia').AsString;
        edtBanco.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco').AsString;
        edtNomeBanco.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('bco_nome_banco').AsString;
        CarregarDadosContaBancaria;
        edtContaBancaria.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelChequeEmitido.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vTipoData    := EmptyStr;
  vFornecedor  := EmptyStr;
  vNumeroConta := EmptyStr;
  vBanco       := EmptyStr;
  vAgencia     := EmptyStr;

  vDataInicial := 0;
  vDataFinal   := 0;

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'V';
    2 : vTipoData := 'C';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'AB';
    2 : vStatus := 'CP';
    3 : vStatus := 'CN';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtContaBancaria.Text <> EmptyStr) then
  begin
    vNumeroConta := edtContaBancaria.Text;
    vBanco := edtBanco.Text;
    vAgencia := edtAgencia.Text;
    vFiltro := vFiltro + ' \ Conta: ' + edtContaBancaria.Text;
    vFiltro := vFiltro + ' \ Agência: ' + edtAgencia.Text;
    vFiltro := vFiltro + ' \ Banco: ' + edtNomeBanco.Text;
  end;

  if (edtCodigoFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodigoFornecedor.Text
  else
    vFornecedor := EmptyStr;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;

  if (edtContaBancaria.Text <> EmptyStr) then
  begin
    vFiltro := vFiltro + ' \ Conta: ' + edtContaBancaria.Text;
    vFiltro := vFiltro + ' \ Agência: ' + edtAgencia.Text;
    vFiltro := vFiltro + ' \ Banco: ' + edtNomeBanco.Text;
  end;
end;

end.
