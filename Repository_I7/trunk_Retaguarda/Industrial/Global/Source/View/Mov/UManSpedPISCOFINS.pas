unit UManSpedPISCOFINS;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxMemo,
  cxTextEdit, cxDBEdit, JvDBCombobox, System.DateUtils,
  JvToolEdit, JvDBControls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvExStdCtrls, JvCombobox,
  Vcl.Mask, JvExMask, dxGDIPlusClasses, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManSpedPisCofins = class(TFrmManPadrao)
    grpAquivo: TGroupBox;
    mmoArquivo: TcxMemo;
    grpErro: TGroupBox;
    mmoErro: TcxMemo;
    img1: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    btnGerarSpedPisCofins: TBitBtn;
    dbedtSPPC_DT_INICIO: TJvDBDateEdit;
    dbcbbSPPC_MES: TJvDBComboBox;
    dbedtSPPC_ANO: TcxDBTextEdit;
    dbedtSPPC_DT_FIM: TJvDBDateEdit;
    dbedtSPPC_DT_GERACAO: TJvDBDateEdit;
    dbedtSPPC_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    edtCaminhoSpedPisCofins: TcxTextEdit;
    dbcbbSPPC_TIPO: TJvDBComboBox;
    dbcbbSPPC_INDICADOR: TJvDBComboBox;
    dbcbbSPPC_ATIVIDADE: TJvDBComboBox;
    dbcbbSPPC_NATUREZA: TJvDBComboBox;
    lbl11: TLabel;
    dbcbbSPPC_COD_APROPRIACAO: TJvDBComboBox;
    lbl14: TLabel;
    dbcbbSPPC_COD_CONTRIBUICAO: TJvDBComboBox;
    lbl15: TLabel;
    dbcbbSPPC_COD_INCIDENCIA: TJvDBComboBox;
    dbcbbSPPC_IND_REG_CUM: TJvDBComboBox;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGerarSpedPisCofinsClick(Sender: TObject);
    procedure dbcbbSPPC_MESExit(Sender: TObject);
    procedure dbedtSPPC_ANOExit(Sender: TObject);
    procedure dbcbbSPPC_COD_INCIDENCIAChange(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarCampos;
    procedure PreencherData();
    procedure AlterarIncidenciaTrib;
  public
    { Public declarations }
  end;

var
  FrmManSpedPisCofins: TFrmManSpedPisCofins;

implementation

{$R *.dfm}

uses UDMSpedPisCofins, UClassSpedPisCofins, UClassGlobal, UClassUsuario;

procedure TFrmManSpedPisCofins.AlterarIncidenciaTrib;
begin
  dbcbbSPPC_COD_APROPRIACAO.Enabled := (DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_INCIDENCIA.Asinteger <> 2);
  dbcbbSPPC_IND_REG_CUM.Enabled := (DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_INCIDENCIA.Asinteger = 2);
end;

procedure TFrmManSpedPisCofins.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Sped PIS COFINS?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSpedPisCofins.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSpedPisCofins.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Sped PIS COFINS?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSpedPisCofins.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSpedPisCofins.btnGerarSpedPisCofinsClick(Sender: TObject);
var
  Hint: THintWindow;
begin
  inherited;
  try
    if (dbedtSPPC_DT_INICIO.Date > dbedtSPPC_DT_FIM.Date) then
      raise Exception.Create('Data inicial não pode ser maior que a Final');

    Hint := TGlobal.GetInstance.MensagemAviso('Gerando Arquivo do Sped Pis Cofins... ', 1000);

    try

      if (DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_INCIDENCIA.AsInteger <> 2) then
        UClassSpedPisCofins.GerarSpedPisCofins(dbedtSPPC_DT_INICIO.Date, dbedtSPPC_DT_FIM.Date, dbcbbSPPC_MES.ItemIndex + 1, StrToInt(dbedtSPPC_ANO.Text))
      else
        UClassSpedPisCofins.GerarSpedPisCofinsLP(dbedtSPPC_DT_INICIO.Date, dbedtSPPC_DT_FIM.Date, dbcbbSPPC_MES.ItemIndex + 1, StrToInt(dbedtSPPC_ANO.Text));

    finally
      FreeAndNil(Hint);
    end;

    MessageDlg('Arquivo "SpedPisCofins' + FormatFloat('00', dbcbbSPPC_MES.ItemIndex + 1) + '-' + dbedtSPPC_ANO.Text + '.txt" Gerado com Sucesso!!!',mtInformation,[mbOk],0);

    CarregarCampos;

  except on E: exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
    end;
  end;

end;

procedure TFrmManSpedPisCofins.CarregarCampos;
begin
  edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_USUARIO.AsInteger).UsuNome;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_CAMINHO_ARQUIVO.AsString := TGlobal.GetInstance.EmpCaminhoDocFiscais +
                                                                          'SpedPISCOFINS\SpedPISCOFINS' +
                                                                          '-' +
                                                                          TGlobal.GetInstance.EmpCnpj +
                                                                          '-' +
                                                                          FormatFloat('00', dbcbbSPPC_MES.ItemIndex + 1)
                                                                          + '-'
                                                                          + FormatFloat('0000', StrToInt(dbedtSPPC_ANO.Text)) + '.txt';

  if (DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_CAMINHO_ARQUIVO.AsString <> EmptyStr) then
    edtCaminhoSpedPisCofins.Text := ExtractFilePath(Application.ExeName) + DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_CAMINHO_ARQUIVO.AsString;

  mmoArquivo.Lines.Clear;

  if FileExists(edtCaminhoSpedPisCofins.Text) then
    mmoArquivo.Lines.LoadFromFile(edtCaminhoSpedPisCofins.Text);

  mmoErro.Lines.Add(DMSpedPisCofins.MsgErroSpedPisCofins);
end;

procedure TFrmManSpedPisCofins.dbcbbSPPC_COD_INCIDENCIAChange(Sender: TObject);
begin
  inherited;
  AlterarIncidenciaTrib;
end;

procedure TFrmManSpedPisCofins.dbcbbSPPC_MESExit(Sender: TObject);
begin
  inherited;
  PreencherData;
end;

procedure TFrmManSpedPisCofins.dbedtSPPC_ANOExit(Sender: TObject);
begin
  inherited;
  PreencherData;
end;

procedure TFrmManSpedPisCofins.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSpedPisCofins.IniciarCadastro(Acao, ParametroAbertura);
    UClassSpedPisCofins.AbrirQuerySpedPisCofinsConfig;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbSPPC_MES.SetFocus;
    CarregarCampos;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManSpedPisCofins.PreencherData;
var
  vDataAtual: TDate;
  vMes, vAno: string;
begin
  try
    vMes := IntToStr(dbcbbSPPC_MES.ItemIndex + 1);
    if (dbedtSPPC_ANO.Text = EmptyStr) then
      vAno := IntToStr(YearOf(getNow))
    else
      vAno := dbedtSPPC_ANO.Text;
    vDataAtual := StrToDate('01/' + TGlobal.GetInstance.PreencherEspacoEsquerda(vMes, '0', 2) + '/' + vAno);
    dbedtSPPC_DT_INICIO.Date := StartOfTheMonth(vDataAtual);
    dbedtSPPC_DT_FIM.Date    := EndOfTheMonth(vDataAtual);
  except
    //Silencioso
  end;
end;

end.
