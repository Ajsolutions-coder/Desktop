unit URelMovimentacaoVendasPowerBi;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.ExtDlgs, System.Win.ComObj, JvBaseDlg, JvSelectDirectory, cxProgressBar, System.DateUtils;

type
  TfrmRelMovimentacaoVendaPowerBi = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl2: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpSubGrupo: TGroupBox;
    edtSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    grpProduto: TGroupBox;
    edtProduto: TJvComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    pnlDadosPrincipais: TPanel;
    Panel1: TPanel;
    grpArquivoImpressao: TGroupBox;
    btnArquivo: TBitBtn;
    edtArquivo: TEdit;
    lblStatus: TLabel;
    gProgressBar: TcxProgressBar;
    dlgOpen: TOpenDialog;
    JvSelectDirectory1: TJvSelectDirectory;
    procedure edtProdutoButtonClick(Sender: TObject);
    procedure edtProdutoExit(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtSubGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtSubGrupoButtonClick(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure CarregarDadosGrupo;
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosProduto;

    procedure PreencherFiltros;
    procedure MontandoArquivoExcel(CaminhoArquivo : string);

  public
    { Public declarations }
  end;

var
  frmRelMovimentacaoVendaPowerBi: TfrmRelMovimentacaoVendaPowerBi;
  vProduto, vGrupo, vSubGrupo, vMarca: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UntPesquisar, UDMProduto, UClassProduto, UClassGlobal, UClassProdGrupo, UClassProdMarca, UClassProdSubGrupo, UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UDMProdGrupo, UDMProdSubGrupo, UDMProdMarca;

{$R *.dfm}

procedure TfrmRelMovimentacaoVendaPowerBi.btnArquivoClick(Sender: TObject);
var
  vCaminho: string;
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
  begin
    vCaminho := JvSelectDirectory1.Directory + '\Vendas_por_periodo.xlsx';
    edtArquivo.Text := StringReplace(vCaminho, ':\\', ':\', [rfReplaceAll, rfIgnoreCase]);
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;

      if (vDataInicial <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      gProgressBar.Visible := False;
      lblStatus.Visible := True;
      lblStatus.Refresh;

      UClassNotaFiscalEmitida.AbrirQueryRelatorioPowerBi(vProduto,
                                                         vGrupo,
                                                         vSubGrupo,
                                                         vMarca,
                                                         vDataInicial,
                                                         vDataFinal);

      if (DMNotaFiscalEmitida.fdqryRelPowerBi.RecordCount > 0)  then
      begin
        try
          gProgressBar.Visible := True;
          lblStatus.Visible := False;

          gProgressBar.Position := 0;
          gProgressBar.Refresh;
          MontandoArquivoExcel(Trim(edtArquivo.Text));
          MessageDlg(Trim(edtArquivo.Text), mtInformation, [mbOk], 0);
        except
          gProgressBar.Visible := False;
          lblStatus.Visible := False;
          MessageDlg('Erro ao gerar o arquivo.' +
                     sLineBreak +
                     'O arquivo pode estar aberto em segundo plano. Verifique!', mtInformation, [mbOk], 0);
        end;
      end
      else
      begin
        gProgressBar.Visible := False;
        lblStatus.Visible := False;
        MessageDlg('Nenhum registro encontrado.  ', mtInformation, [mbOk], 0);
      end;
    finally
        DMNotaFiscalEmitida.fdqryRelPowerBi.close;
    end;
  except
    on E : Exception do
    begin
      gProgressBar.Visible := False;
      lblStatus.Visible := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  edtDescricaoGrupo.Clear;
  if (edtCodigoGrupo.Text = '0') then
  begin
    edtDescricaoGrupo.Text := 'SEM GRUPO';
    Exit;
  end;
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  edtDescricaoMarca.Clear;
  if (edtCodigoMarca.Text = '0') then
  begin
    edtDescricaoMarca.Text := 'SEM MARCA';
    Exit;
  end;
  if (edtCodigoMarca.Text = EmptyStr) then
  begin
    edtDescricaoMarca.Clear;
    Exit;
  end;
  vProdMarca := UClassProdMarca.RetornaDadosMarca(StrToInt(edtCodigoMarca.Text));
  try
    if (vProdMarca.PMarId = 0) then
    begin
      edtDescricaoMarca.Clear;
      edtCodigoMarca.Clear;
      edtCodigoMarca.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (edtProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtProduto.Text));
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtProduto.Clear;
      edtProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.CarregarDadosSubGrupo;
var
  vSubGrupo: TProdSubGrupo;
begin
  edtDescricaoSubGrupo.Clear;
  if (edtSubGrupo.Text = EmptyStr) then
    Exit;
  vSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtSubGrupo.Text));
  try
    edtDescricaoProduto.Text := vSubGrupo.PSubGrupoNome;
    if (vSubGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtProduto.Clear;
      edtProduto.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
  finally
    FreeAndNil(vSubGrupo);
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.edtCodigoMarcaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMarca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.edtProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtProduto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.edtProdutoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.edtSubGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo;
      edtSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.edtSubGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdSubGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;
  edtDataInicial.SetFocus;

  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Grupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.MontandoArquivoExcel(CaminhoArquivo: string);
var
  // para usar no TXT
  CaminhoArqExcel : string;
  objExcel,Sheet,Chart,s : Variant;
  cTitulo                : string;
  i                      : integer;
begin

  // Se existir o arquivo deleto
  if FileExists(CaminhoArquivo) then
    DeleteFile(CaminhoArquivo);

  //OBS: Voce deve usar a Clausula ComObj no USES para usar o EXCEL
  // Utilize também a Clausula Clipbrd pois neste exemplo faremos uso da memória

  // Cria uma instancia para utilizar o Excel
  cTitulo          := 'Planilha de Produtos';
  objExcel         := CreateOleObject('Excel.Application');
  objExcel.Visible := False;
  objExcel.Caption := cTitulo;

  // Adiciona planilha(sheet)
  objExcel.Workbooks.Add;
  objExcel.Workbooks[1].Sheets.Add;
  objExcel.Workbooks[1].WorkSheets[1].Name := cTitulo;
  Sheet := objExcel.Workbooks[1].WorkSheets[cTitulo];

  i := 0;

  DMNotaFiscalEmitida.fdqryRelPowerBi.Last;
  DMNotaFiscalEmitida.fdqryRelPowerBi.First;

  gProgressBar.Properties.Max := DMNotaFiscalEmitida.fdqryRelPowerBi.RecordCount;

  while not DMNotaFiscalEmitida.fdqryRelPowerBi.Eof do
  begin
    with DMNotaFiscalEmitida.fdqryRelPowerBi do
    begin
      i := i + 1;
      if (i = 1) then     // para elaborar a linha do cabeçalho
      begin
        Sheet.Range['A1'] := 'Ramo de Atividade';
        Sheet.Range['A1'].ColumnWidth := 18;

        Sheet.Range['B1'] := 'Nome Fantasia';
        Sheet.Range['B1'].ColumnWidth := 47;

        Sheet.Range['C1'] := 'Razão Social';
        Sheet.Range['C1'].ColumnWidth := 30;

        Sheet.Range['D1'] := 'CNPJ';
        Sheet.Range['D1'].ColumnWidth := 15;

        Sheet.Range['E1'] := 'Endereço';
        Sheet.Range['E1'].ColumnWidth := 46;

        Sheet.Range['F1'] := 'Número';
        Sheet.Range['F1'].ColumnWidth := 9;

        Sheet.Range['G1'] := 'Cidade';
        Sheet.Range['G1'].ColumnWidth := 26;

        Sheet.Range['H1'] := 'Telefone';
        Sheet.Range['H1'].ColumnWidth := 15;

        Sheet.Range['I1'] := 'CEP';
        Sheet.Range['I1'].ColumnWidth := 9;

        Sheet.Range['J1'] := 'UF';
        Sheet.Range['J1'].ColumnWidth := 4;

        Sheet.Range['K1'] := 'Segmento do Produto';
        Sheet.Range['K1'].ColumnWidth := 27;

        Sheet.Range['L1'] := 'Código de Barra';
        Sheet.Range['L1'].ColumnWidth := 15;

        Sheet.Range['M1'] := 'Marca do Produto';
        Sheet.Range['M1'].ColumnWidth := 40;

        Sheet.Range['N1'] := 'Produto';
        Sheet.Range['N1'].ColumnWidth := 50;

        Sheet.Range['O1'] := 'Descrição do Produto';
        Sheet.Range['O1'].ColumnWidth := 50;

        Sheet.Range['P1'] := 'Vendedor';
        Sheet.Range['P1'].ColumnWidth := 10;

        Sheet.Range['Q1'] := 'Filial';
        Sheet.Range['Q1'].ColumnWidth := 40;

        Sheet.Range['R1'] := 'Data Emissão NF';
        Sheet.Range['R1'].ColumnWidth := 15;

        Sheet.Range['S1'] := 'Nota Fiscal';
        Sheet.Range['S1'].ColumnWidth := 10;

        Sheet.Range['T1'] := 'Qtde Unitária';
        Sheet.Range['T1'].ColumnWidth := 13;

        Sheet.Range['U1'] := 'Preco unitário';
        Sheet.Range['U1'].ColumnWidth := 13;

        Sheet.Range['V1'] := 'Rede';
        Sheet.Range['V1'].ColumnWidth := 40;

        i := i + 1;     // pulando para linha nº 2 e não atrapalhar o cabeçalho
      end;

      Sheet.Cells[i,1] := '';                                                                //A
      Sheet.Cells[i,2] := DMNotaFiscalEmitida.fdqryRelPowerBiCLI_RSOCIAL_NOME.AsString;      //B
      Sheet.Cells[i,3] := DMNotaFiscalEmitida.fdqryRelPowerBiCLI_FANTASIA_APELIDO.AsString;  //C

      Sheet.Cells[i,4].NumberFormat := '##############_);(##############)';
      Sheet.Cells[i,4] := DMNotaFiscalEmitida.fdqryRelPowerBiCLI_CNPJ_CPF.AsExtended;        //D

      Sheet.Cells[i,5] := DMNotaFiscalEmitida.fdqryRelPowerBiCLI_ENDERECO.AsString;          //E
      Sheet.Cells[i,6] := DMNotaFiscalEmitida.fdqryRelPowerBiCLI_NUMERO.AsString;            //F

      Sheet.Cells[i,7] := DMNotaFiscalEmitida.fdqryRelPowerBiCID_NOME.AsString;              //G
      Sheet.Cells[i,8] := DMNotaFiscalEmitida.fdqryRelPowerBiCLI_TELEFONE.AsString;          //H
      Sheet.Cells[i,9] := DMNotaFiscalEmitida.fdqryRelPowerBiCLI_CEP.AsString;               //I
      Sheet.Cells[i,10] := DMNotaFiscalEmitida.fdqryRelPowerBiEST_SIGLA.AsString;            //J
      Sheet.Cells[i,11] := DMNotaFiscalEmitida.fdqryRelPowerBiPGRU_DESCRICAO.AsString;       //K

      Sheet.Cells[i,12].NumberFormat := '##############_);(##############)';
      Sheet.Cells[i,12] := DMNotaFiscalEmitida.fdqryRelPowerBiPRD_COD_BARRAS.AsString;       //L Barras

      Sheet.Cells[i,13] := DMNotaFiscalEmitida.fdqryRelPowerBiPMAR_DESCRICAO.AsString;       //M
      Sheet.Cells[i,14] := DMNotaFiscalEmitida.fdqryRelPowerBiNFI_PRODUTO.AsString;          //N
      Sheet.Cells[i,15] := DMNotaFiscalEmitida.fdqryRelPowerBiNFI_DESCRICAO.AsString;        //O
      Sheet.Cells[i,16] := DMNotaFiscalEmitida.fdqryRelPowerBiVDR_FANTASIA_APELIDO.AsString; //P
      Sheet.Cells[i,17] := TGlobal.GetInstance.EmpFantasia;                                  //Q
      Sheet.Cells[i,18] := DMNotaFiscalEmitida.fdqryRelPowerBiNF_DT_EMISSAO.AsDateTime;      //R
      Sheet.Cells[i,19] := DMNotaFiscalEmitida.fdqryRelPowerBiNF_NUMERO.AsInteger;           //S
      Sheet.Cells[i,20] := DMNotaFiscalEmitida.fdqryRelPowerBiNFI_QUANTIDADE.AsExtended;     //T
      Sheet.Cells[i,21] := DMNotaFiscalEmitida.fdqryRelPowerBiNFI_VALOR_UNITARIO.AsExtended; //U
      Sheet.Cells[i,22] := DMNotaFiscalEmitida.fdqryRelPowerBiCLIG_DESCRICAO.AsString;       //V

    end;

    gProgressBar.Position := gProgressBar.Position + 1;
    gProgressBar.Refresh;

    DMNotaFiscalEmitida.fdqryRelPowerBi.Next
  end;

  objExcel.columns.AutoFit;
  objExcel.DisplayAlerts := false;     //Evita pedir a confirmação de sobreposição
  objExcel.ActiveWorkbook.SaveAs(CaminhoArquivo);

  {Fecha o Excel}
  if not VarIsEmpty(objExcel) then
  begin
    objExcel.Quit;
    objExcel := Unassigned;
    Sheet := Unassigned;
  end;
end;

procedure TfrmRelMovimentacaoVendaPowerBi.PreencherFiltros;
begin
  vProduto       := EmptyStr;
  vGrupo         := EmptyStr;
  vSubGrupo      := EmptyStr;
  vMarca         := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtProduto.Text <> EmptyStr) then
    vProduto  := edtProduto.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo  := edtCodigoGrupo.Text;

  if (edtSubGrupo.Text <> EmptyStr) then
    vSubGrupo  := edtSubGrupo.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca  := edtCodigoMarca.Text;
end;

end.
