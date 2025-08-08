unit URelContasPagar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvToolEdit, Vcl.Mask, JvExMask, JvExStdCtrls,
  JvCombobox, System.DateUtils, IniFiles;

type
  TfrmRelContasPagar = class(TFrmRelPadrao)
    pnlFiltro1: TPanel;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl5: TLabel;
    lbl7: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpFiltrar: TGroupBox;
    cbbTipoData: TJvComboBox;
    pnlFiltro2: TPanel;
    grpFornecedor: TGroupBox;
    edtNomeFornecedor: TEdit;
    edtCodigoFornecedor: TJvComboEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpOrdem: TGroupBox;
    cbbQuebra: TJvComboBox;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    grpDataBase: TGroupBox;
    Label1: TLabel;
    edtDataBase: TJvDateEdit;
    grpCaixa: TGroupBox;
    edtNomeCaixa: TEdit;
    edtCodigoCaixa: TJvComboEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoCaixaButtonClick(Sender: TObject);
    procedure edtCodigoCaixaExit(Sender: TObject);
    procedure cbbStatusChange(Sender: TObject);
  private
    { Private declarations }
    procedure GerarRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosFornecedor;
    procedure SalvarConfigRelatorio();
    procedure CarregarConfigRelatorio();
    procedure CarregarDadosCaixa();
  public
    { Public declarations }
  end;

var
  frmRelContasPagar: TfrmRelContasPagar;
  vTipoData, vStatus, vSistema, vFornecedor, vQuebra, vCaixa: string;
  vDataInicial, vDataFinal, vDataBase: TDate;

implementation

{$R *.dfm}

uses UDMPagamento, UClassPagamento, UClassFornecedor, UDMFornecedor,
  UClassGlobal, UntPesquisar, UClassCaixa, UDMCaixa;

procedure TfrmRelContasPagar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataBase <= 0) then
      begin
        edtDataBase.SetFocus;
        raise Exception.Create('Data Base não informada - VERIFIQUE!!!');
      end;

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

      GerarRelatorio;
    finally
      if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
        UClassPagamento.FecharQueryRelPgtoSintetico
      else
        UClassPagamento.FecharQueryRelPgtoAnalitico;
    end;
    SalvarConfigRelatorio();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelContasPagar.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  edtNomeCaixa.Clear;
  if (edtCodigoCaixa.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(edtCodigoCaixa.Text));
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      edtCodigoCaixa.Clear;
      edtCodigoCaixa.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TfrmRelContasPagar.CarregarDadosFornecedor;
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

procedure TfrmRelContasPagar.cbbStatusChange(Sender: TObject);
begin
  inherited;
  if (cbbStatus.ItemIndex <> 2) then
  begin
    grpCaixa.Enabled := False;
    edtCodigoCaixa.Clear;
    edtNomeCaixa.Clear;
  end
  else
  begin
    grpCaixa.Enabled := True;
  end;
end;

procedure TfrmRelContasPagar.edtCodigoCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassCaixa.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCaixa.fdqryLISTA_CAIXA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCaixa.Text := DMCaixa.fdqryLISTA_CAIXACAX_ID.AsString;
      CarregarDadosCaixa;
      edtCodigoCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryLista;
  end;
end;

procedure TfrmRelContasPagar.edtCodigoCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelContasPagar.edtCodigoFornecedorButtonClick(Sender: TObject);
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

procedure TfrmRelContasPagar.edtCodigoFornecedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelContasPagar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFornecedor.FecharQueryPesquisa;
end;

procedure TfrmRelContasPagar.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
//  edtDataInicial.Date := StartOfTheMonth(getNow);
//  edtDataFinal.Date := EndOfTheMonth(getNow);

  CarregarConfigRelatorio();

  edtDataBase.Date := getNow;

  cbbTipoRelatorio.SetFocus;
  // Abrir Query Pesquisa fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;
end;

procedure TfrmRelContasPagar.GerarRelatorio;
begin
  try
    //Abrir Query Filtrando
    if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
    begin
      UClassPagamento.AbrirQueryRelPgtoSintetico(vStatus,
                                                 vSistema,
                                                 vFornecedor,
                                                 vTipoData,
                                                 vCaixa,
                                                 vDataInicial,
                                                 vDataFinal,
                                                 vDataBase);

      if (DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.RecordCount > 0) then
      begin
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.variables['vTituloRelatorio'] := QuotedStr('Contas a Pagar Sintético por ' + cbbTipoData.Text);
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text + ' - Data base: ' + edtDataBase.Text);
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPagamento.frxrprtRELATORIO_PGTO_SINTETICO.ShowReport();
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0)
    end
    else
    begin
      UClassPagamento.AbrirQueryRelPgtoAnalitico(vStatus, vSistema, vFornecedor, vTipoData, vQuebra, vCaixa, vDataInicial, vDataFinal, vDataBase);

      if (DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.RecordCount > 0) then
      begin
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.variables['vTituloRelatorio'] := QuotedStr('Contas a Pagar Analítico por ' + cbbTipoData.Text);
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + ' - Data base: ' + edtDataBase.Text);
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.variables['vTipoData']        := QuotedStr(vTipoData);
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPagamento.frxrprtRELATORIO_PGTO_ANALITICO.ShowReport();
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelContasPagar.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vSistema     := EmptyStr;
  vTipoData    := EmptyStr;
  vFornecedor  := EmptyStr;
  vQuebra      := EmptyStr;
  vCaixa       := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;
  vDataBase    := 0;

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'V';
    2 : vTipoData := 'P';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
  end;

  case cbbSistema.ItemIndex of
    0 : vSistema := EmptyStr;
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  case cbbQuebra.ItemIndex of
    0 : vQuebra := 'F';
    1 : vQuebra := 'E';
    2 : vQuebra := 'V';
    3 : vQuebra := 'P';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vDataBase    := edtDataBase.Date;

  if (edtCodigoFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodigoFornecedor.Text;

  if (edtCodigoCaixa.Text <> EmptyStr) then
    vCaixa := edtCodigoCaixa.Text;
end;

procedure TfrmRelContasPagar.SalvarConfigRelatorio;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfRel')) then
    CreateDir(caminhoPasta+ '\ConfRel');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfRel\RelContasPagar.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'TIPO', cbbTipoRelatorio.ItemIndex);
    Ini.WriteInteger('CONF', 'SISTEMA', cbbSistema.ItemIndex);
    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteInteger('CONF', 'TIPO_DATA', cbbTipoData.ItemIndex);
    Ini.WriteDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    Ini.WriteDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    Ini.WriteInteger('CONF', 'QUEBRA', cbbQuebra.ItemIndex);
    Ini.WriteString('CONF', 'FORNECEDOR_ID', edtCodigoFornecedor.Text);
    Ini.WriteString('CONF', 'FORNECEDOR_NOME', edtNomeFornecedor.Text);
    Ini.WriteString('CONF', 'CAIXA', edtCodigoCaixa.Text);
  finally
    Ini.Free;
  end;
end;

procedure TfrmRelContasPagar.CarregarConfigRelatorio;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfRel\RelContasPagar.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbTipoRelatorio.ItemIndex := ini.ReadInteger('CONF', 'TIPO', cbbTipoRelatorio.ItemIndex);
    cbbSistema.ItemIndex       := ini.ReadInteger('CONF', 'SISTEMA', cbbSistema.ItemIndex);
    cbbStatus.ItemIndex        := Ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    cbbTipoData.ItemIndex      := Ini.ReadInteger('CONF', 'TIPO_DATA', cbbTipoData.ItemIndex);
    edtDataInicial.Date        := Ini.ReadDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    edtDataFinal.Date          := Ini.ReadDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    cbbQuebra.ItemIndex        := Ini.ReadInteger('CONF', 'QUEBRA', cbbQuebra.ItemIndex);
    edtCodigoFornecedor.Text   := Ini.ReadString('CONF', 'FORNECEDOR_ID', edtCodigoFornecedor.Text);
    edtNomeFornecedor.Text     := Ini.ReadString('CONF', 'FORNECEDOR_NOME', edtNomeFornecedor.Text);
    edtCodigoCaixa.Text        := Ini.ReadString('CONF', 'CAIXA', edtCodigoCaixa.Text);
  finally
    ini.Free;
  end;

  CarregarDadosFornecedor;
  CarregarDadosCaixa;
end;


end.
