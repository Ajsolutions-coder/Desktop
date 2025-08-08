unit UManImportacaoWGestor;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  StrUtils, System.SysUtils, cxGridLevel,
  cxGridDBTableView, cxGrid, cxTextEdit,
  cxDropDownEdit, cxDBLookupComboBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Grids, Vcl.DBGrids, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TfrmImportacaoWgestor = class(TFrmManPadrao)
    pnl1: TPanel;
    dlgOpen1: TOpenDialog;
    lblCaminhoBanco: TLabel;
    lblTotalRegistros: TLabel;
    spbParmasoft: TSpeedButton;
    lblImportando: TLabel;
    btnConectar: TBitBtn;
    edtCaminhoParmasoft: TEdit;
    dlgOpen2: TOpenDialog;
    Label1: TLabel;
    cxLookupComboBox1: TcxLookupComboBox;
    Label2: TLabel;
    gridImportacao: TDBGrid;
    grpImportacaoParmasoft: TGroupBox;
    chkClienteParmasoft: TCheckBox;
    chkFornecedorParmasoft: TCheckBox;
    chkGrupoParmasoft: TCheckBox;
    chkMarcaParmasoft: TCheckBox;
    chkProdutoParmasoft: TCheckBox;
    chkFinanceiroParmasoft: TCheckBox;
    btnImportacaoParmasoft: TButton;
    btnProcessamento: TBitBtn;
    lblStatus: TLabel;
    Label3: TLabel;
    btnLimparParmasoft: TBitBtn;
    dtpDataProcessamento: TDateTimePicker;
    chkLigacaoParmasoft: TCheckBox;
    tsExportacaoCadastros: TTabSheet;
    cbbProcessamento: TcxComboBox;
    pnl2: TPanel;
    Label4: TLabel;
    cxLookupComboBox2: TcxLookupComboBox;
    Label5: TLabel;
    cxLookupComboBox3: TcxLookupComboBox;
    GroupBox1: TGroupBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    btnExportarCadastros: TButton;
    gridExportacao: TDBGrid;
    chkSubGrupo: TCheckBox;
    chkVendedorParmasoft: TCheckBox;
    chkComposicaoParmasoft: TCheckBox;
    tsImportaçãoDigisat: TTabSheet;
    Panel1: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    spbDigisat: TSpeedButton;
    Label9: TLabel;
    Label11: TLabel;
    btnConectarDigisat: TBitBtn;
    edtCaminhoDigisat: TEdit;
    lkpEmpresaParmasoft: TcxLookupComboBox;
    gpbImportacaoDigisat: TGroupBox;
    chkClienteDigisat: TCheckBox;
    chkFornecedorDigisat: TCheckBox;
    chkGrupoDigisat: TCheckBox;
    chkMarcaDigisat: TCheckBox;
    chkProdutoDigisat: TCheckBox;
    btnImportacaoDigisat: TButton;
    btnLimparDigisat: TBitBtn;
    chkVendedorDigisat: TCheckBox;
    gridImportacaoDigisat: TDBGrid;
    Label10: TLabel;
    cbbTipoImportacao: TComboBox;
    lblImportandoDigisat: TLabel;
    Label8: TLabel;
    cbbTipoCliente: TComboBox;
    tsImportacaoGDOR: TTabSheet;
    Panel2: TPanel;
    Label12: TLabel;
    Label13: TLabel;
    spbGDOR: TSpeedButton;
    Label14: TLabel;
    lblStatusGDOR: TLabel;
    lblImportandoGDOR: TLabel;
    Label18: TLabel;
    btnConectarGDOR: TBitBtn;
    edtCaminhoGDOR: TEdit;
    lkpEmpresaGDOR: TcxLookupComboBox;
    gpbImportacaoGDOR: TGroupBox;
    chkClienteGDOR: TCheckBox;
    chkFornecedorGDOR: TCheckBox;
    chkGrupoGDOR: TCheckBox;
    chkMarcaGDOR: TCheckBox;
    chkProdutoGDOR: TCheckBox;
    btnImportarGDOR: TButton;
    btnLimparDadosGDOR: TBitBtn;
    chkFinanceiroGDOR: TCheckBox;
    cbbTipoClienteGDOR: TComboBox;
    gridGDOR: TDBGrid;
    tsImportacaoDATAC: TTabSheet;
    Panel3: TPanel;
    Label15: TLabel;
    Label16: TLabel;
    SpeedButton1: TSpeedButton;
    Label17: TLabel;
    lblStatusDATAC: TLabel;
    lblImportandoDATAC: TLabel;
    Label21: TLabel;
    btnConectarDATAC: TBitBtn;
    edtCaminhoDATAC: TEdit;
    lkpEmpresaDATAC: TcxLookupComboBox;
    gpbImportacaoDATAC: TGroupBox;
    ckbClienteDATAC: TCheckBox;
    ckbFornecedorDATAC: TCheckBox;
    ckbGrupoDATAC: TCheckBox;
    ckbVendedorDATAC: TCheckBox;
    ckbProdutoDATAC: TCheckBox;
    btnImportarDATAC: TButton;
    btnLimparDadosDATAC: TBitBtn;
    cbbTipoClienteDATAC: TComboBox;
    dbgrdDATAC: TDBGrid;
    tsImportacaoMOSAICO: TTabSheet;
    pnl3: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lblImportandoMosaico: TLabel;
    lbl6: TLabel;
    btnConectarMosaico: TBitBtn;
    edtServidorMosaico: TEdit;
    cbbEmpresaMosaico: TcxLookupComboBox;
    gpbImportacaoMosaico: TGroupBox;
    ckbClienteMosaico: TCheckBox;
    ckbFornecedorMosaico: TCheckBox;
    ckbGrupoMosaico: TCheckBox;
    ckbVendedorMosaico: TCheckBox;
    ckbProdutoMosaico: TCheckBox;
    btnImportarMosaico: TButton;
    cbbTipoImportacaoMosaico: TComboBox;
    dbgrdMosaico: TDBGrid;
    cbb2: TComboBox;
    cbb3: TComboBox;
    cbb4: TComboBox;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    edtBancoMosaico: TEdit;
    lbl10: TLabel;
    ckbMarcaMosaico: TCheckBox;
    chkComandaParmasoft: TCheckBox;
    procedure spbParmasoftClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConectarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnLimparParmasoftClick(Sender: TObject);
    procedure btnProcessamentoClick(Sender: TObject);
    procedure btnImportacaoParmasoftClick(Sender: TObject);
    procedure btnExportarCadastrosClick(Sender: TObject);
    procedure spbDigisatClick(Sender: TObject);
    procedure btnConectarDigisatClick(Sender: TObject);
    procedure btnImportacaoDigisatClick(Sender: TObject);
    procedure spbGDORClick(Sender: TObject);
    procedure btnConectarGDORClick(Sender: TObject);
    procedure btnImportarGDORClick(Sender: TObject);
    procedure btnConectarDATACClick(Sender: TObject);
    procedure btnImportarDATACClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnConectarMosaicoClick(Sender: TObject);
    procedure cbbEmpresaMosaicoEnter(Sender: TObject);
    procedure btnImportarMosaicoClick(Sender: TObject);
  private
    { Private declarations }
    procedure ImportarDadosParmasoft;
    procedure ImportarDadosDigisat;
    procedure ImportarDadosGDOR;
    procedure ImportarDadosDATAC;
    procedure ImportarDadosMOSAICO;
  public
    { Public declarations }
  end;

var
  frmImportacaoWgestor: TfrmImportacaoWgestor;

implementation

{$R *.dfm}

uses UClassImportacaoWGestor, UDMImportacaoWGestor, UDMBase, UClassImportacaoDigisat, UClassImportacaoGDOR,
  UDMImportacaoGDOR, UClassGlobal, UDMImportacaoDATAC, UClassImportacaoDATAC, UDMImportacaoMosaico,
  UClassImportacaoMosaico;

procedure TfrmImportacaoWgestor.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.FinalizarTransacoes;
  Self.Close;
end;

procedure TfrmImportacaoWgestor.btnConectarClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.AbrirConexaoMDB(edtCaminhoParmasoft.Text);
  grpImportacaoParmasoft.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarDATACClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoDATAC.AbrirConexaoDATAC(edtCaminhoDATAC.Text);
  TGlobal.GetInstance.EmpId := DMImportacaoDATAC.fdqryEmpresaEMP_ID.AsInteger;
  gpbImportacaoDATAC.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarDigisatClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoDigisat.AbrirConexaoDIGISAT(edtCaminhoDigisat.Text);
  gpbImportacaoDigisat.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarGDORClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoGDOR.AbrirConexaoGDOR(edtCaminhoGDOR.Text);
  TGlobal.GetInstance.EmpId := DMImportacaoGDOR.qryEmpresaEMP_ID.AsInteger;
  gpbImportacaoGDOR.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarMosaicoClick(Sender: TObject);
begin
  inherited;
  {Conectar MSSQL Server}
  UClassImportacaoMOSAICO.AbrirConexaoMOSAICO(edtServidorMosaico.Text, edtBancoMosaico.Text);
  TGlobal.GetInstance.EmpId := DMImportacaoMOSAICO.fdqryEmpresaEMP_ID.AsInteger;
  gpbImportacaoMosaico.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnExportarCadastrosClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.ExportarGrupo(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, DMImportacaoWGestor.qryEmpresaDestrinoEMP_ID.AsInteger, DMBase.fdtrnsBase);
  UClassImportacaoWGestor.ExportarSubGrupo(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, DMImportacaoWGestor.qryEmpresaDestrinoEMP_ID.AsInteger, DMBase.fdtrnsBase);
  UClassImportacaoWGestor.ExportarMarca(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, DMImportacaoWGestor.qryEmpresaDestrinoEMP_ID.AsInteger, DMBase.fdtrnsBase);
  UClassImportacaoWGestor.ExportarProduto(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, DMImportacaoWGestor.qryEmpresaDestrinoEMP_ID.AsInteger, DMBase.fdtrnsBase);
end;

procedure TfrmImportacaoWgestor.btnImportacaoParmasoftClick(Sender: TObject);
begin
  inherited;
  if (chkFinanceiroParmasoft.Checked = True) then
    chkClienteParmasoft.Checked := True;

  if (chkProdutoParmasoft.Checked = True) then
  begin
    chkGrupoParmasoft.Checked := True;
    chkMarcaParmasoft.Checked := True;
    chkLigacaoParmasoft.Checked := True;
  end;

  //LimparTabelasImportacao;
  ImportarDadosParmasoft;
end;

procedure TfrmImportacaoWgestor.btnImportarDATACClick(Sender: TObject);
begin
  inherited;
if (ckbProdutoDATAC.Checked = True) then
  begin
    ckbGrupoDATAC.Checked := True;
  end;
  //LimparTabelasImportacao;
  ImportarDadosDATAC;
end;

procedure TfrmImportacaoWgestor.btnImportarGDORClick(Sender: TObject);
begin
  inherited;
  if (chkProdutoGDOR.Checked = True) then
  begin
    chkGrupoGDOR.Checked := True;
    chkMarcaGDOR.Checked := True;
  end;
  //LimparTabelasImportacao;
  ImportarDadosGDOR;
end;

procedure TfrmImportacaoWgestor.btnImportarMosaicoClick(Sender: TObject);
begin
  inherited;
  if (ckbProdutoMosaico.Checked = True) then
  begin
//    ckbGrupoMosaico.Checked := True;
//    ckbMarcaMosaico.Checked := True;
  end;
  ImportarDadosMosaico;
end;

procedure TfrmImportacaoWgestor.btnFecharClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.FinalizarTransacoes;
  Self.Close;
end;

procedure TfrmImportacaoWgestor.btnLimparParmasoftClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.LimparTabelasImportacao;
  MessageDlg('Processamento executado com sucesso!',  mtInformation, [mbOK], 0);
end;

procedure TfrmImportacaoWgestor.btnProcessamentoClick(Sender: TObject);
begin
  inherited;
  if MessageDlg('CERTIFIQUE-SE DE QUE TODAS AS ESTAÇÕES ESTÃO FECHADAS!', mtWarning, mbOKCancel, 0) = mrOk then
  begin
    //Atualização de estoque por linha de movimentação:
    if cbbProcessamento.ItemIndex = 0 then
      UClassImportacaoWGestor.CorrigeMovimentacao('R', dtpDataProcessamento.Date) //Real
    else
    if cbbProcessamento.ItemIndex = 1 then
      UClassImportacaoWGestor.CorrigeMovimentacao('F', dtpDataProcessamento.Date) //Fiscal
    else
    //Atualização de data de ultimo movimento Armol (relatório Adriano).
    if cbbProcessamento.ItemIndex = 2 then
      UClassImportacaoWGestor.AtualizaDataUltimaEntrada
    else
    if cbbProcessamento.ItemIndex = 3 then
      UClassImportacaoWGestor.AtualizaQuantidadeCaixaMaster
    else
    if cbbProcessamento.ItemIndex = 4 then
      UClassImportacaoWGestor.AtualizaProdutoLigacao
    else
    if cbbProcessamento.ItemIndex = 5 then
      UClassImportacaoWGestor.AtualizaFinanceiroComercial('E:\DADOS\SR Farinha\COMERCIAL.FDB')
    else
    if cbbProcessamento.ItemIndex = 6 then
      UClassImportacaoWGestor.AtualizaPrecoVenda;
  end;
end;

procedure TfrmImportacaoWgestor.cbbEmpresaMosaicoEnter(Sender: TObject);
begin
  inherited;
  UClassImportacaoMosaico.CarregarEmpresas;
end;

procedure TfrmImportacaoWgestor.btnImportacaoDigisatClick(Sender: TObject);
begin
  inherited;
  if (chkProdutoDigisat.Checked = True) then
  begin
    chkGrupoDigisat.Checked := True;
    chkMarcaDigisat.Checked := True;
  end;
  //LimparTabelasImportacao;
  ImportarDadosDigisat;
end;

procedure TfrmImportacaoWgestor.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.TabIndex := 0;

  UClassImportacaoWGestor.CarregarEmpresas;

  btnCancelar.Enabled := False;
  btnCancelar.Visible := False;
  btnConfirmar.Enabled := False;
  btnConfirmar.Visible := False;
  btnFechar.Enabled := True;
  btnFechar.Visible := True;
  //Parmasoft
  grpImportacaoParmasoft.Enabled := False;
  //Digisat
  gpbImportacaoDigisat.Enabled := False;

end;

procedure TfrmImportacaoWgestor.ImportarDadosParmasoft;
begin
  try
    if (chkClienteParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarClienteMDB;
    end;

    if (chkFornecedorParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarFornecedorMDB;
    end;

    if (chkGrupoParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarGrupoMDB;
    end;

    if (chkMarcaParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarMarcaMDB;
    end;

    if (chkLigacaoParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarLigacaoMDB;
    end;

    if (chkProdutoParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarProdutoMDB;
    end;

    if (chkFinanceiroParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarFinanceiroMDB;
    end;

    if (chkVendedorParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarVendedorMDB;
    end;

    if (chkComposicaoParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarComposicaoMDB;
    end;

    if (chkComandaParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarComandaMDB;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosDATAC;
begin
  try
    if (ckbVendedorDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarVendedorDATAC;
    end;

    if (ckbClienteDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarClienteDATAC();
    end;

    if (ckbFornecedorDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarFornecedorDATAC;
    end;

    if (ckbGrupoDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarGrupoDATAC;
    end;

    if (ckbProdutoDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarProdutoDATAC;
    end;

//    if (ckFinanceiroGDOR.Checked = True) then
//    begin
//      UClassImportacaoGDOR.ImportarContasReceberGDOR;
//    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosDigisat;
var
  vVersaoDigisat, vTipoCliente : string;
begin
  vTipoCliente := EmptyStr;
  vVersaoDigisat := EmptyStr;

  case (cbbTipoImportacao.ItemIndex) of
    0 : vVersaoDigisat := 'G4';
    1 : vVersaoDigisat := 'G5';
  end;

  case (cbbTipoCliente.ItemIndex) of
    0 : vTipoCliente := 'C';
    1 : vTipoCliente := 'M';
    2 : vTipoCliente := 'I';
    3 : vTipoCliente := 'S';
    4 : vTipoCliente := 'P';
    5 : vTipoCliente := 'N';
  end;

  try
    if (chkClienteDigisat.Checked = True) then
    begin
      UClassImportacaoDigisat.ImportarClienteDigisat(vVersaoDigisat, vTipoCliente);
    end;

    if (chkFornecedorDigisat.Checked = True) then
    begin
      UClassImportacaoDigisat.ImportarFornecedorDigisat(vVersaoDigisat);
    end;

    if (chkGrupoDigisat.Checked = True) then
    begin
      //UClassImportacaoDigisat.ImportarGrupoDigisat;
    end;

    if (chkMarcaDigisat.Checked = True) then
    begin
      //UClassImportacaoDigisat.ImportarMarcaDigisat;
    end;

    if (chkProdutoDigisat.Checked = True) then
    begin
      UClassImportacaoDigisat.ImportarProdutoDigisat(vVersaoDigisat);
    end;

    if (chkVendedorDigisat.Checked = True) then
    begin
      //UClassImportacaoWGestor.ImportarVendedorDigisat;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosGDOR;
begin
  try
    if (chkClienteGDOR.Checked = True) then
    begin
      UClassImportacaoGDOR.ImportarClienteGDOR();
    end;

    if (chkFornecedorGDOR.Checked = True) then
    begin
      UClassImportacaoGDOR.ImportarForncedorGDOR();
    end;

    if (chkGrupoGDOR.Checked = True) then
    begin
      //UClassImportacaoDigisat.ImportarGrupoDigisat;
    end;

    if (chkMarcaGDOR.Checked = True) then
    begin
      //UClassImportacaoDigisat.ImportarMarcaDigisat;
    end;

    if (chkProdutoGDOR.Checked = True) then
    begin
      UClassImportacaoGDOR.ImportarProdutoGDOR;
    end;

    if (chkFinanceiroGDOR.Checked = True) then
    begin
      UClassImportacaoGDOR.ImportarContasReceberGDOR;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosMOSAICO;
begin
  try
    if (ckbClienteMOSAICO.Checked = True) then
    begin
      UClassImportacaoMOSAICO.ImportarClienteMOSAICO();
    end;

    if (ckbFornecedorMOSAICO.Checked = True) then
    begin
      UClassImportacaoMOSAICO.ImportarFornecedorMOSAICO();
    end;

    if (ckbVendedorMosaico.Checked = True) then
    begin
      UClassImportacaoMosaico.ImportarVendedorMOSAICO;
    end;

    if (ckbGrupoMOSAICO.Checked = True) then
    begin
      UClassImportacaoMosaico.ImportarGrupoMOSAICO;
    end;

    if (ckbMarcaMOSAICO.Checked = True) then
    begin
      UClassImportacaoMosaico.ImportarMarcaMOSAICO;
    end;

    if (ckbProdutoMOSAICO.Checked = True) then
    begin
      UClassImportacaoMOSAICO.ImportarProdutoMOSAICO;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.spbDigisatClick(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminhoDigisat.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados FDB válido!');
end;

procedure TfrmImportacaoWgestor.spbGDORClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoGDOR.CarregarEmpresas;

  if dlgOpen2.execute then
  begin
    edtCaminhoGDOR.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados válido!');
end;

procedure TfrmImportacaoWgestor.spbParmasoftClick(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminhoParmasoft.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo válido!');
end;

procedure TfrmImportacaoWgestor.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  UClassImportacaoDATAC.CarregarEmpresas;

  if dlgOpen2.execute then
  begin
    edtCaminhoDATAC.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados válido!');
end;

end.
