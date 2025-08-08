unit UManImpressoes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit, cxCheckBox,
  cxDBEdit, cxTextEdit, UDMImpressoes, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, UClassImpressoes, UClassUsuario, UClassGlobal, UDMUsuario,
  UManPesquisaRelatorio, UGeradorRelatorio, UntPesquisar, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxLayoutControl, Vcl.Buttons;

type
  TFrmManImpressoes = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtIMP_ID: TcxDBTextEdit;
    dbedtIMP_DESCRICAO_TELA: TcxDBTextEdit;
    dbchkIMP_PRINCIPAL: TcxDBCheckBox;
    dbchkIMP_TODOS: TcxDBCheckBox;
    Label11: TLabel;
    Label12: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtNomeUsuarioBloqueio: TcxTextEdit;
    dbedtIMP_USUARIO_ADM: TcxDBTextEdit;
    Label39: TLabel;
    Label32: TLabel;
    dbedtIMP_USUARIO: TJvDBComboEdit;
    dbcbbIMP_USUARIO: TcxDBLookupComboBox;
    dbedtIMP_ARQUIVO: TJvDBComboEdit;
    edtRelatorio: TcxTextEdit;
    edtSQL: TcxTextEdit;
    Label6: TLabel;
    edtIMP_SQL: TJvDBComboEdit;
    Label5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtIMP_USUARIOExit(Sender: TObject);
    procedure dbedtIMP_ARQUIVOButtonClick(Sender: TObject);
    procedure dbedtIMP_USUARIOButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtIMP_ARQUIVOExit(Sender: TObject);
    procedure edtIMP_SQLButtonClick(Sender: TObject);
    procedure edtIMP_SQLExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosUsuario;
    procedure CarregarDadosUsuarioAdm;
    procedure CarregarDadosRelatorio;
    procedure CarregarDadosSQL;
    procedure AjustarControleTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManImpressoes: TFrmManImpressoes;

implementation

{$R *.dfm}

//uses UClassScriptSQL, UDMGeradorSQL;

procedure TFrmManImpressoes.AjustarControleTela(pSituacao: string);
begin
  CarregarDadosUsuario;
  CarregarDadosUsuarioAdm;
  CarregarDadosRelatorio;
  CarregarDadosSQL;

  edtIMP_SQL.enabled := (DMImpressoes.fdqryTB_IMPRESSAOIMP_ARQUIVO.AsString = '');
  dbedtIMP_ARQUIVO.enabled := (DMImpressoes.fdqryTB_IMPRESSAOIMP_SQL.AsString = '');

  if ((Acao = 'I') or (Acao = 'A')) and (dbedtIMP_ARQUIVO.enabled) then
    dbedtIMP_ARQUIVO.SetFocus;
end;

procedure TFrmManImpressoes.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+ iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Impressão?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;

    UClassImpressoes.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManImpressoes.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Impressão?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;
    UClassImpressoes.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManImpressoes.CarregarDadosRelatorio;
var
  vRel: TRelatorio;
begin
  if (DMImpressoes.fdqryTB_IMPRESSAOIMP_ARQUIVO.AsString = EmptyStr) then
    begin
      edtIMP_SQL.enabled := true;
      Exit;
    end;
  vRel := UGeradorRelatorio.RetornarDadosRelatorio(DMImpressoes.fdqryTB_IMPRESSAOIMP_ARQUIVO.AsString);
  try
    if (Acao = 'I') and (vRel.CDArquivo = EmptyStr) then
    begin
      MessageDlg('Impressão não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMImpressoes.fdqryTB_IMPRESSAOIMP_ARQUIVO.Clear;
      if dbedtIMP_ARQUIVO.enabled then
        dbedtIMP_ARQUIVO.SetFocus;
      edtIMP_SQL.enabled := true;
      Exit;
    end;
    if DMImpressoes.fdqryTB_IMPRESSAOIMP_ARQUIVO.asString <> '' then
    begin
      edtRelatorio.Text := vRel.Nome;
      edtIMP_SQL.text := '';
      edtIMP_SQL.enabled := false;
    end
    else
    begin
      edtIMP_SQL.enabled := true;
    end;
  finally
    FreeAndNil(vRel);
  end;
end;

procedure TFrmManImpressoes.CarregarDadosSQL;
//var
//vRel: TTelaPersonalizada;
begin
//  if (DMImpressoes.fdqryTB_IMPRESSAOIMP_SQL.AsString = EmptyStr) then
//    begin
//       edtSql.Text := '';
//       dbedtIMP_ARQUIVO.enabled := true;
//       Exit;
//    end;
//  vRel := UClassScriptSQL.RetornarDadosTelaPersonalizada(DMImpressoes.fdqryTB_IMPRESSAOIMP_SQL.AsString);
//  try
//    if (Acao = 'I') and (vRel.Codigo = EmptyStr) then
//    begin
//      MessageDlg('Tela Personalizada não encontrada, verifique!', mtWarning, [mbOk], 0);
//      DMImpressoes.fdqryTB_IMPRESSAOIMP_SQL.Clear;
//      dbedtIMP_ARQUIVO.enabled := true;
//      if edtIMP_SQL.enabled then
//        edtIMP_SQL.SetFocus;
//      Exit;
//    end;
//    if DMImpressoes.fdqryTB_IMPRESSAOIMP_SQL.asString <> '' then
//    begin
//      edtSQL.Text := vRel.Nome;
//      dbedtIMP_ARQUIVO.text := '';
//      dbedtIMP_ARQUIVO.enabled := false;
//      end;
//
//  finally
//    FreeAndNil(vRel);
//  end;
end;

procedure TFrmManImpressoes.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  if not(DMImpressoes.fdqryTB_IMPRESSAOIMP_USUARIO.AsInteger > 0) then
    Exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMImpressoes.fdqryTB_IMPRESSAOIMP_USUARIO.AsInteger);
  try
    if (Acao = 'I') and (vUsuario.UsuId = 0) then
    begin
      MessageDlg('Usuário não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMImpressoes.fdqryTB_IMPRESSAOIMP_USUARIO.Clear;
      dbedtIMP_USUARIO.SetFocus;
      Exit;
    end;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManImpressoes.CarregarDadosUsuarioAdm;
var
  vUsuario: TUsuario;
begin
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMImpressoes.fdqryTB_IMPRESSAOIMP_USUARIO_ADM.AsInteger);
  try
    edtNomeUsuarioBloqueio.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManImpressoes.dbedtIMP_ARQUIVOButtonClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPesquisaRelatorio, FrmManPesquisaRelatorio);
  try
    if (FrmManPesquisaRelatorio.ShowModal = mrOk) then
    begin
      DMImpressoes.fdqryTB_IMPRESSAOIMP_ARQUIVO.AsString := FrmManPesquisaRelatorio.vRelatorio;
      CarregarDadosRelatorio;
      if dbedtIMP_ARQUIVO.enabled then
      dbedtIMP_ARQUIVO.SetFocus;
    end;
  finally
    FreeAndNil(FrmManPesquisaRelatorio);
  end;
end;

procedure TFrmManImpressoes.dbedtIMP_ARQUIVOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRelatorio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManImpressoes.edtIMP_SQLButtonClick(Sender: TObject);
begin
  inherited;
//  UClassScriptSQL.AbrirQueryPesquisa;
//
//  FrmPesquisar := TFrmPesquisar.Create(Self, DMGeradorSQL.fdqryPESQUISA_SQL, 800, 600);
//  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Telas Personalizadas';
//  try
//    if frmPesquisar.ShowModal = mrOk then
//    begin
//      DMImpressoes.fdqryTB_IMPRESSAOIMP_SQL.AsString := DMGeradorSQL.fdqryPESQUISA_SQLCDARQUIVO.asstring;
//      dbedtIMP_ARQUIVO.enabled := false;
//      CarregarDadosSQL;
//    end
//    else
//      dbedtIMP_ARQUIVO.enabled := true;
//  finally
//    UClassScriptSQL.FecharQueryPesquisa;
//    FrmPesquisar.Release;
//  end;
end;

procedure TFrmManImpressoes.edtIMP_SQLExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSql;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManImpressoes.dbedtIMP_USUARIOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuário';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      CarregarDadosUsuario;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManImpressoes.dbedtIMP_USUARIOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosUsuario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManImpressoes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassUsuario.FecharQueryPesquisa;
end;

procedure TFrmManImpressoes.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassUsuario.AbrirQueryPesquisa;
    UClassImpressoes.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
