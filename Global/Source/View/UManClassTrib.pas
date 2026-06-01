unit UManClassTrib;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxImage, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  dxLayoutLookAndFeels, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, Vcl.StdCtrls,
  cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls, cxCheckBox, cxDBEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, cxMemo,
  UClassClassTrib, dxUIAClasses, Vcl.Buttons, dxBarBuiltInMenu, cxPC;

type
  TFrmManClassTrib = class(TFrmManPadrao)
    Label1: TLabel;
    dbedtCTRB_CODIGO: TcxDBTextEdit;
    lbl38: TLabel;
    dbcbbCTRB_STATUS: TJvDBComboBox;
    Label2: TLabel;
    dbedtCTRB_CST: TcxDBTextEdit;
    edtDescricaoCST: TcxTextEdit;
    lblDescricaoCST: TLabel;
    pnlinidcadores: TPanel;
    grpReducao: TGroupBox;
    Label7: TLabel;
    Label28: TLabel;
    dbedtCTRB_PERC_REDUCAO_IBS: TJvDBCalcEdit;
    dbedtCTRB_PERC_REDUCAO_CBS: TJvDBCalcEdit;
    grpIndicadores: TGroupBox;
    dbchkCTRB_TRIBUTACAO_REGULAR: TcxDBCheckBox;
    dbchkCTRB_REDUCAO_BC: TcxDBCheckBox;
    dbchkCTRB_CREDITO_PRESUMIDO: TcxDBCheckBox;
    dbchkCTRB_ESTORNO_CREDITO: TcxDBCheckBox;
    grpDocs: TGroupBox;
    pnlLeft: TPanel;
    dbchkCTRB_NFE: TcxDBCheckBox;
    dbchkCTRB_NFCE: TcxDBCheckBox;
    dbchkCTRB_NFSE: TcxDBCheckBox;
    dbchkCTRB_CTE: TcxDBCheckBox;
    Panel1: TPanel;
    dbchkCTRB_BPE: TcxDBCheckBox;
    dbchkCTRB_BPE_TM: TcxDBCheckBox;
    grpObservacao: TGroupBox;
    dbmmoCTRB_DESCRICAO: TcxDBMemo;
    dbchkCTRB_CTE_OS: TcxDBCheckBox;
    dbchkCTRB_BPE_TA: TcxDBCheckBox;
    dbchkCTRB_DERE: TcxDBCheckBox;
    Panel2: TPanel;
    dbchkCTRB_NFCOM: TcxDBCheckBox;
    dbchkCTRB_NFABI: TcxDBCheckBox;
    dbchkCTRB_NFGAS: TcxDBCheckBox;
    dbchkCTRB_NFAG: TcxDBCheckBox;
    dbchkCTRB_NF3E: TcxDBCheckBox;
    dbchkCTRB_NFSVIA: TcxDBCheckBox;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    tsNCM: TTabSheet;
    dbedtCTRB_LEGISLACAO: TcxDBTextEdit;
    dbedtCTRB_ANEXO: TcxDBTextEdit;
    cxgrdNCM: TcxGrid;
    cxgrdbtblvwNCM: TcxGridDBTableView;
    cxGridLevel10: TcxGridLevel;
    cxgrdbtblvwNCMANX_CODIGO: TcxGridDBColumn;
    cxgrdbtblvwNCMANX_NCM_NBS: TcxGridDBColumn;
    cxgrdbtblvwNCMANX_TIPO_ANEXO: TcxGridDBColumn;
    cxgrdbtblvwNCMANX_INICIO_VIG: TcxGridDBColumn;
    cxgrdbtblvwNCMANX_FIM_VIG: TcxGridDBColumn;
    cxgrdbtblvwNCMNCM_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCTRB_CODIGOExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    vController: TClassTribController;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: String);
    procedure CarregarDadosCST();
  public
    { Public declarations }
  end;

var
  FrmManClassTrib: TFrmManClassTrib;

implementation

{$R *.dfm}

uses UDMClassTrib, UClassGlobal, UClassCST, UDMBase, UClassNCM, UntPesquisar,
  UDMNcm, UPrincipal, UClassClassTribNCM;

procedure TFrmManClassTrib.AjustarControleTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  dbedtCTRB_CODIGO.Properties.ReadOnly := (Acao <> 'I');
  CarregarDadosCST;
  if (Acao = 'I') then
    dbedtCTRB_CODIGO.SetFocus
  else
  if (Acao = 'A') then
    dbmmoCTRB_DESCRICAO.SetFocus;
end;

procedure TFrmManClassTrib.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Classificação Tributária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vController.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClassTrib.fdqryTB_CLASS_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClassTrib.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Classificação Tributária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    ParametroAbertura.pString01 := DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.AsString;
    vController.FinalizarCadastro('CON', Acao);

    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClassTrib.fdqryTB_CLASS_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClassTrib.CarregarDadosCST;
var
  vCST: TCST;
begin
  if (DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.AsString = EmptyStr) then
  begin
    if (Acao = 'I') or (Acao = 'A') then
    begin
      DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CST.Clear;
      edtDescricaoCST.Clear;
    end;
    Exit;
  end;
  if (Acao = 'I') then
  begin
    DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CST.AsString := Copy(DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.AsString, 1,3);
  end
  else
  if (DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CST.AsString = EmptyStr) then
  begin
    edtDescricaoCST.Clear;
    Exit;
  end;
  vCST := TCSTController.RetornarDadosCST(DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CST.AsString);
  try
    if (Acao = 'I') then
    begin
      if (vCST.CstCodigo = EmptyStr) then
      begin
        DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.Clear;
        DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CST.Clear;
        edtDescricaoCST.Clear;
        dbedtCTRB_CODIGO.SetFocus;
        raise Exception.Create('Os 3 primeiros dígitos do cClassTrib informado deve ser equivalente a um CST');
      end;

      if (vCST.CstStatus = 'I') then
      begin
        DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.Clear;
        DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CST.Clear;
        edtDescricaoCST.Clear;
        dbedtCTRB_CODIGO.SetFocus;
        raise Exception.Create('cClassTrib informado pertence a um CST INATIVO');
      end;
    end;
    edtDescricaoCST.Text := vCST.CstDescricao;
  finally
    FreeAndnil(vCST);
  end;
end;

procedure TFrmManClassTrib.dbedtCTRB_CODIGOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCST;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClassTrib.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  TClassTribNCMController.FecharQueryListaNCM();
  FreeAndNil(vController);
end;

procedure TFrmManClassTrib.FormShow(Sender: TObject);
begin
  vController := TClassTribController.Create();
  vAction := 'act_Cad_Class_Trib';
  inherited;
  try
    vController.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pString01 := DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.AsString;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClassTrib.fdqryTB_CLASS_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClassTrib.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsNCM') then
  begin
    TClassTribNCMController.AbrirQueryListaNCM(DMClassTrib.fdqryTB_CLASS_TRIBCTRB_ANEXO.AsInteger);
  end;
end;

function TFrmManClassTrib.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTRB_CODIGO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', DMClassTrib.fdqryTB_CLASS_TRIBCTRB_DESCRICAO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmmoCTRB_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := true;
end;

end.
