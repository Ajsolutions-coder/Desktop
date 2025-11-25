unit URelChequeEmitido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, JvToolEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox, RDprint, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  System.DateUtils, System.IniFiles;

type
  TfrmRelChequeEmitido = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpFiltro: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl3: TPanel;
    grpCliente: TGroupBox;
    edtNomeFornecedor: TEdit;
    edtCodigoFornecedor: TJvComboEdit;
    grpTipo: TGroupBox;
    cbbStatus: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosFornecedor;
    procedure GerarRelatorio;
    procedure SalvarConfigRelatorio();
    procedure CarregarConfigRelatorio();

  public
    { Public declarations }
  end;

var
  frmRelChequeEmitido: TfrmRelChequeEmitido;
  vLinha: Integer;
  vTipoData, vStatus, vFornecedor, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassFornecedor, UClassGlobal, UDMChequeEmitido, UntPesquisar,
  UDMFornecedor, UClassChequeEmitido;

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
      UClassChequeEmitido.AbrirQueryRelChequeEmitido(vStatus, vFornecedor, vTipoData, vDataInicial, vDataFinal);
      if (DMChequeEmitido.fdqryRel_Cheque_Emitido.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      UClassChequeEmitido.FecharQueryRelChequeEmitido;
    end;
    SalvarConfigRelatorio();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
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
//  edtDataInicial.Date := StartOfTheMonth(getNow);
//  edtDataFinal.Date := EndOfTheMonth(getNow);

  CarregarConfigRelatorio();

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
    DMChequeEmitido.frxrprtRel_Cheque_Emitido.Variables['vQualQuebra'] := QuotedStr(vTipoData);
    DMChequeEmitido.frxrprtRel_Cheque_Emitido.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelChequeEmitido.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vTipoData    := EmptyStr;
  vFornecedor  := EmptyStr;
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

  if (edtCodigoFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodigoFornecedor.Text
  else
    vFornecedor := EmptyStr;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;
end;

procedure TfrmRelChequeEmitido.SalvarConfigRelatorio;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfRel')) then
    CreateDir(caminhoPasta+ '\ConfRel');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfRel\RelChequeEmitido.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteInteger('CONF', 'TIPO', cbbTipoData.ItemIndex);
    Ini.WriteDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    Ini.WriteDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    Ini.WriteString('CONF', 'FORNECEDOR_ID', edtCodigoFornecedor.Text);
    Ini.WriteString('CONF', 'FORNECEDOR_NOME', edtNomeFornecedor.Text);
  finally
    Ini.Free;
  end;
end;

procedure TfrmRelChequeEmitido.CarregarConfigRelatorio;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfRel\RelChequeEmitido.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbStatus.ItemIndex      := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    cbbTipoData.ItemIndex    := ini.ReadInteger('CONF', 'TIPO', cbbTipoData.ItemIndex);
    edtDataInicial.Date      := Ini.ReadDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    edtDataFinal.Date        := Ini.ReadDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    edtCodigoFornecedor.Text := Ini.ReadString('CONF', 'FORNECEDOR_ID', edtCodigoFornecedor.Text);
    edtNomeFornecedor.Text   := Ini.ReadString('CONF', 'FORNECEDOR_NOME', edtNomeFornecedor.Text);
  finally
    ini.Free;
  end;
end;

end.
