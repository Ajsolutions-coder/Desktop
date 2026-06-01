unit UFtrAuditoria;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvCombobox,
  cxContainer,
  JvToolEdit,
  cxDBLookupComboBox, cxTextEdit, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, Vcl.Mask, JvExMask, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrAuditoria = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    grpAcao: TGroupBox;
    cbbAcao: TJvComboBox;
    grpTabela: TGroupBox;
    cbbTabela: TcxLookupComboBox;
    grpCodigoRegistro: TGroupBox;
    edtCodigoRegistro: TcxTextEdit;
    grpUsuario: TGroupBox;
    cbbUsuario: TcxLookupComboBox;
    btnPesquisarGrupo: TSpeedButton;
    grpPeriodo: TGroupBox;
    edtDataInicial: TJvDateEdit;
    lbl5: TLabel;
    edtDataFinal: TJvDateEdit;
    lbl6: TLabel;
    procedure edtDataInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPesquisarGrupoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  FrmFtrAuditoria: TFrmFtrAuditoria;
  vAcao, vTabela, vCodigo, vUsuario: string;
  vDataInicial, vDataFinal: TDate;
  vQryTabela: TFDQuery;

implementation

{$R *.dfm}

uses UClassAuditoria, UClassGlobal, UClassUsuario,
  UDMUsuario, UntPesquisar;

{ TFrmAuditoria }
procedure TFrmFtrAuditoria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassUsuario.FecharQueryLista;
  Self.Close;
end;

procedure TFrmFtrAuditoria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassAuditoria.FiltrarQueryAuditoria(vAcao, vTabela, vCodigo, vUsuario, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrAuditoria.btnPesquisarGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 615, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      cbbUsuario.Text := DMUsuario.fdqryPESQUISA_USUARIOUSU_NOME.AsString;
      cbbUsuario.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrAuditoria.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmFtrAuditoria.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  //Fecha query pesquisa de usuário
  UClassUsuario.FecharQueryPesquisa;
end;

procedure TFrmFtrAuditoria.FormShow(Sender: TObject);
begin
  inherited;
  vQryTabela := TFDQuery.Create(nil);
  UClassAuditoria.AbrirQueryComboboxTabela;

  // Criar Objeto para passar dados por parametro
  vAcao          := EmptyStr;
  vTabela          := EmptyStr;
  vCodigo         := EmptyStr;
  vUsuario         := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  cbbTabela.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassUsuario.AbrirQueryLista;
  // Abrir Query Pesquisa Usuário
  UClassUsuario.AbrirQueryPesquisa;
end;

procedure TFrmFtrAuditoria.PreencherFiltros;
begin
  case cbbAcao.ItemIndex of
    0 : vAcao := EmptyStr;
    1 : vAcao := 'I';
    2 : vAcao := 'A';
    3 : vAcao := 'E';
    4 : vAcao := 'C';
  end;

  if (cbbTabela.Text <> EmptyStr) then
    vTabela   := cbbTabela.Properties.ListSource.DataSet.FieldByName('aud_tabela').AsString
  else
    vTabela := EmptyStr;

  if (cbbUsuario.Text <> EmptyStr) then
    vUsuario   := cbbUsuario.Properties.ListSource.DataSet.FieldByName('usu_id').AsString
  else
    vUsuario := EmptyStr;

  vCodigo := edtCodigoRegistro.Text;
  vDataInicial  := edtDataInicial.Date;
  vDataFinal    := edtDataFinal.Date;
end;

end.
