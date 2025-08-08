unit UCadDependentes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ExtCtrls, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, cxButtons,
  cxImageComboBox, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, cxProgressBar;

type
  TfrmCadDependentes = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1DEP_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_ENDERECO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_BAIRRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CEP: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CPF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_RG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_DT_CADASTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_SEXO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_PARENTESCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_PROFISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_EST_CIVIL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_EMITIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CARTEIRA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_NOME_MAE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CARTEIRA_TRABALHO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_SERIE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_EMAIL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_OBSERVACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEP_CELULAR: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao;
  public
    { Public declarations }
  end;

var
  frmCadDependentes: TfrmCadDependentes;

implementation

uses
  UDMBase, UDMDependente, UClassDependente, UManDependente, UClassRegistroUtilizado;

{$R *.dfm}

{ TfrmCadDependentes }

procedure TfrmCadDependentes.AbrirFormularioManutencao;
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

procedure TfrmCadDependentes.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDependentes.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDependentes.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDependentes.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDependentes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassDependente.FecharQueryLista();
  DMDependente.fdqryLISTA_DEPENDENTE.SQL.Text := SqlPadrao;
end;

procedure TfrmCadDependentes.FormShow(Sender: TObject);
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
