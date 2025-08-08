unit UCadDependente;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxContainer, Data.DB,
  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  cxGridCustomTableView, cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGrid,
  cxMaskEdit, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.IniFiles, System.StrUtils, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
   TFrmCadDependente = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1DEP_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_ENDERECO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_BAIRRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CEP: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CPF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_RG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_DT_CADASTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_PROFISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CARTEIRA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_NOME_MAE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CARTEIRA_TRABALHO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_SERIE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_EMAIL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_OBSERVACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_EST_CIVIL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_PARENTESCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_SEXO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_EMITIDA: TcxGridDBColumn;

    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);

  private
    { Private declarations }
    procedure AbrirFormularioManutencao;
  public
    { Public declarations }
  end;

var
  FrmCadDependente: TFrmCadDependente;

implementation

{$R *.dfm}

uses UDMDependente, UClassRegistroUtilizado, UManDependente, UClassDependente, UDMBase;

procedure TFrmCadDependente.AbrirFormularioManutencao;
begin
  if (DMDependente.fdqryLISTA_DEPENDENTE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'DEPENDENTE', DMDependente.fdqryLISTA_DEPENDENTEDEP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('DEPENDENTE', DMDependente.fdqryLISTA_DEPENDENTEDEP_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMDependente.fdqryLISTA_DEPENDENTEDEP_ID.AsInteger;
    FrmManDependente := TFrmManDependente.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManDependente.ShowModal;
  finally
    FrmManDependente.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('DEPENDENTE', DMDependente.fdqryLISTA_DEPENDENTEDEP_ID.AsString);
  end;
  DMDependente.fdqryLISTA_DEPENDENTE.Refresh;
end;

procedure TFrmCadDependente.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadDependente.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadDependente.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadDependente.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadDependente.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TFrmCadDependente.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'dep_nome';
//    1: vCampo := 'dep_id';
//    2: vCampo := 'dep_cpf';
//  end;
//  vValor := edtPesquisa.Text;
//  vTodaParte := chkTodaParte.Checked;
//  UClassDependente.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadDependente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassDependente.FecharQueryLista();
  DMDependente.fdqryLISTA_DEPENDENTE.SQL.Text := SqlPadrao;
end;

procedure TFrmCadDependente.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Dependente';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMDependente.fdqryLISTA_DEPENDENTE.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassDependente.FecharQueryLista;
  UClassDependente.AbrirQueryLista();
end;

end.
