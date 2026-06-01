unit UManViagensSelecionarTFD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxCalc, cxContainer, JvToolEdit, cxTextEdit, Vcl.Mask,
  JvExMask, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit;

type
  TfrmManViagensSelecionarTFD = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    btnFiltrar: TBitBtn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    grpPaciente: TGroupBox;
    edtCodPaciente: TJvComboEdit;
    edtNomePaciente: TcxTextEdit;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpCidade: TGroupBox;
    edtEstado: TcxTextEdit;
    edtCodCidade: TJvComboEdit;
    edtNomeCidade: TcxTextEdit;
    cxgrdTFDs: TcxGrid;
    cxgrdTFDsDBTableView1: TcxGridDBTableView;
    cxgrdbclmnTFDsDBTableView1TFD_SELECIONAR: TcxGridDBColumn;
    cxgrdTFDsLevel1: TcxGridLevel;
    cxgrdbclmnTFDsDBTableView1TFD_ID: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1TFD_STATUS: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1TFD_TIPO_GUIA: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1TFD_DT_CONSULTA: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1TFD_HORA_CONSULTA: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1PAC_NOME: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1MED_NOME_SAIDA: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1PRO_NO_PROCEDIMENTO_SAIDA: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1CON_NOME: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1CID_CONVENIADO: TcxGridDBColumn;
    cxgrdbclmnTFDsDBTableView1EST_CONVENIADO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtCodPacienteButtonClick(Sender: TObject);
    procedure edtCodPacienteExit(Sender: TObject);
    procedure edtCodCidadeButtonClick(Sender: TObject);
    procedure edtCodCidadeExit(Sender: TObject);
    procedure gridItensDBTableViewTFDDBTableView1TFD_SELECIONARPropertiesChange(
      Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosPaciente();
    procedure CarregarDadosCidade();
  public
    { Public declarations }
  end;

var
  frmManViagensSelecionarTFD: TfrmManViagensSelecionarTFD;
  vSqlPadrao: string;

implementation

uses
  UDMViagens, UDMCidade, UClassViagens, UClassGlobal, UDMBase, UClassCidade, UntPesquisar, UClassPaciente, UDMPaciente;

{$R *.dfm}

procedure TfrmManViagensSelecionarTFD.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManViagensSelecionarTFD.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados

    if (DMViagens.fdqrySEL_TFD.State in [dsEdit, dsInsert]) then
      DMViagens.fdqrySEL_TFD.Post;

    if (DMViagens.fdqrySEL_TFD.Active) then
      UClassViagens.IncluirViagensItem();

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMViagens.fdqrySEL_TFD), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManViagensSelecionarTFD.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassViagens.MarcarTFD('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagensSelecionarTFD.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtDataFinal.Date < edtDataInicial.Date) then
    begin
      raise Exception.Create('A DATA DA CONSULTA INICIAL não pode ser maior que a DATA DA CONSULTA FINAL');
      edtDataInicial.SetFocus;
    end;
    UClassViagens.MarcarTFD('N');

    UClassViagens.FiltrarQuerySelecionarTFD(DMViagens.fdqryTB_VIAGENSVGN_ID.AsString,
                                            edtCodPaciente.Text,
                                            edtCodCidade.Text,
                                            edtDataInicial.Date,
                                            edtDataFinal.Date);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMViagens.fdqrySEL_TFD), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagensSelecionarTFD.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassViagens.MarcarTFD('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagensSelecionarTFD.CarregarDadosCidade;
Var
  vCidade : TCidade;
begin
  edtNomeCidade.Clear;
  edtEstado.Clear;
  if (edtCodCidade.Text = EmptyStr) then
    Exit;
  vCidade := UClassCidade.RetornarDadosCidade(StrToInt(edtCodCidade.Text));

  if (vCidade.CidId = 0) then
  begin
    edtCodCidade.Clear;
    edtCodCidade.SetFocus;
    raise Exception.Create('Cidade informada não existe.');
  end
  else
  begin
    edtNomeCidade.Text := vCidade.CidNome;
    edtEstado.Text := vCidade.CidUF;
  end
end;

procedure TfrmManViagensSelecionarTFD.CarregarDadosPaciente;
Var
  vPaciente : TPaciente;
begin
  edtNomePaciente.Clear;
  if (edtCodPaciente.Text = EmptyStr) then
    Exit;
  vPaciente := UClassPaciente.RetornaDadosPaciente(StrToInt(edtCodPaciente.Text));

  if (vPaciente.PacId = 0) then
  begin
    edtCodPaciente.Clear;
    edtCodPaciente.SetFocus;
    raise Exception.Create('Paciente informado não existe.');
  end
  else
  begin
    edtNomePaciente.Text := vPaciente.PacNome;
  end
end;

procedure TfrmManViagensSelecionarTFD.edtCodCidadeButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCidade.RetornaQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cidades';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCidade.Text := DMCidade.fdqryPESQUISA_CIDADECID_ID.AsString;
        CarregarDadosCidade;
        edtCodCidade.SetFocus;
      end
      else
        edtCodCidade.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCidade.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagensSelecionarTFD.edtCodCidadeExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMViagens.fdqrySEL_TFD), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagensSelecionarTFD.edtCodPacienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassPaciente.RetornaQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Paciente';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodPaciente.Text := DMPaciente.fdqryPESQUISA_PACIENTEPAC_ID.AsString;
        CarregarDadosPaciente;
        edtCodPaciente.SetFocus;
      end
      else
        edtCodPaciente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassPaciente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagensSelecionarTFD.edtCodPacienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPaciente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagensSelecionarTFD.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassViagens.MarcarTFD('N');
  // Fechar Query Selecionar
  UClassViagens.FecharQuerySelecionarTFD();
  DMViagens.fdqrySEL_TFD.SQL.Text := vSqlPadrao;
  cxgrdTFDsDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TfrmManViagensSelecionarTFD.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TfrmManViagensSelecionarTFD.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir Query Selecionar Recebimentos
  cxgrdTFDsDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vSqlPadrao := DMViagens.fdqrySEL_TFD.SQL.Text;
  UClassViagens.AbrirQuerySelecionarTFD(ParametroAbertura);
  UClassViagens.MarcarTFD('N');
  edtCodCidade.SetFocus;
  if (ParametroAbertura.pString01 <> EmptyStr) then
  begin
    edtCodCidade.Text := ParametroAbertura.pString01;
    CarregarDadosCidade;
  end;

  if (ParametroAbertura.pData01 > 0) then
  begin
    edtDataInicial.Date := ParametroAbertura.pData01;
    edtDataFinal.Date := ParametroAbertura.pData01;
  end;

  if ((ParametroAbertura.pString01 <> EmptyStr) or (ParametroAbertura.pData01 > 0)) then
    btnFiltrarClick(Self);
end;

procedure TfrmManViagensSelecionarTFD.gridItensDBTableViewTFDDBTableView1TFD_SELECIONARPropertiesChange(
  Sender: TObject);
begin
  inherited;
//  if (DMViagens.dsSEL_TFD.State in [dsEdit, dsInsert]) then
//    DMViagens.dsSEL_TFD.Post;
end;

end.
