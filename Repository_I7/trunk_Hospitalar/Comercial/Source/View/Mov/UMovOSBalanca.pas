unit UMovOSBalanca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMOsBalanca, UCadPadrao, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  cxButtons, Vcl.Buttons, Vcl.ExtCtrls, UClassOSBalanca, UClassRegistroUtilizado,
  UManOSBalanca, UDMBase, cxImageComboBox, UMovPadrao, dxGDIPlusClasses,
  UFtrOSBalanca, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter;

type
  TFrmMovOSBalanca = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1OSB_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_DT_FECHAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_FORMA_PAGTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_TECNICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_GRUPO_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_MARCA_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_NR_INMETRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_NR_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_NOSSO_LACRE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_LACRE_AZUL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_VALOR_SERVICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_VALOR_PECAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_DESCRICAO_SERVICOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_ACESSORIOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OSB_DESFEITOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TEC_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    Label1: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    img2: TImage;
    lbl7: TLabel;
    cxgrdCadastroDBTableView1OSB_DT_FATURAMENTO: TcxGridDBColumn;
    N1: TMenuItem;
    mniReplicarOrdemdeServio1: TMenuItem;
    gridItensDBTableView1OSB_GARANTIA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure mniReplicarOrdemdeServio1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure ImprimirOSBalanca();
  public
    { Public declarations }
  end;

var
  FrmMovOSBalanca: TFrmMovOSBalanca;

implementation

uses
  UClassGlobal;

{$R *.dfm}

procedure TFrmMovOSBalanca.AbrirFormularioManutencao;
begin
  if (DMOSBalanca.fdqryLISTA_OS_BALANCA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'O.S BALANCA', DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('O.S BALANCA', DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsInteger;
    FrmManOSBalanca := TFrmManOSBalanca.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManOSBalanca.ShowModal;
  finally
    FrmManOSBalanca.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('O.S BALANCA', DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsString);
  end;
  DMOSBalanca.fdqryLISTA_OS_BALANCA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovOSBalanca.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOSBalanca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOSBalanca.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOSBalanca.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrOSBalanca.ShowModal;
end;

procedure TFrmMovOSBalanca.btnImprimirClick(Sender: TObject);
begin
  inherited;
  ImprimirOSBalanca;
end;

procedure TFrmMovOSBalanca.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOSBalanca.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOSBalanca.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassOsBalanca.FecharQueryLista();
  DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrOSBalanca);
  FrmMovOSBalanca.Release;
  FrmMovOSBalanca := nil;
end;

procedure TFrmMovOSBalanca.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_OS_Balanca';
  inherited;
  Self.Height := 650;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrOSBalanca, FrmFtrOSBalanca);
  // Abrir a Query que apresenta os dados no GRID
  UClassOsBalanca.FecharQueryLista;
  UClassOsBalanca.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovOSBalanca.ImprimirOSBalanca;
begin
  UClassOSBalanca.AbrirQueryRelOSBalanca(DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsInteger);

  if (DMOSBalanca.fdqryIMP_OS.RecordCount > 0) then
  begin
    if (TGlobal.GetInstance.EmpCnpj = '12313486000105') then
    begin
    DMOSBalanca.frxIMP_OS.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMOSBalanca.frxIMP_OS.variables['vEndEmpresa']  := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                       TGlobal.GetInstance.EmpNumero + sLineBreak +
                                                       TGlobal.GetInstance.EmpBairro + ' - ' +
                                                       TGlobal.GetInstance.CidNome + ' - ' +
                                                       TGlobal.GetInstance.EstSigla + sLineBreak +
                                                       TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + '     ' +
                                                       TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone) + '     ' +
                                                       'CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);
    DMOSBalanca.frxIMP_OS.PrepareReport();
    DMOSBalanca.frxIMP_OS.Print;
    end
    else
    begin
      DMOSBalanca.frxHelpFogoes.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMOSBalanca.frxHelpFogoes.variables['vEndEmpresa']  := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                         TGlobal.GetInstance.EmpNumero + sLineBreak +
                                                         TGlobal.GetInstance.EmpBairro + ' - ' +
                                                         TGlobal.GetInstance.CidNome + ' - ' +
                                                         TGlobal.GetInstance.EstSigla + sLineBreak +
                                                         TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + '     ' +
                                                         TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone) + '     ' +
                                                         'CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);
      DMOSBalanca.frxHelpFogoes.PrepareReport();
      DMOSBalanca.frxHelpFogoes.Print;
    end;

    //dia 28/04/2020 o Thiago pediu para tirar o preview do relatório
    //DMOSBalanca.frxIMP_OS.ShowReport();
  end;
end;

procedure TFrmMovOSBalanca.mniReplicarOrdemdeServio1Click(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
  try
    if not(DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsInteger > 0)then
      exit;
    if (MessageDlg('Tem certeza que deseja duplicar a Ordem de Serviço: ' + sLineBreak + DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsString + '?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    vIdNovo := UClassOSBalanca.DuplicarOrdemServido(DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsInteger);

    // Abrir Produto
    ParametroAbertura.pInteger01 := vIdNovo;
    ParametroAbertura.pString01 := 'REPLICANDO';
    UClassRegistroUtilizado.IncluirRegistroUtilizado('O.S BALANCA', IntToStr(vIDNovo), 'A');
    try
      FrmManOSBalanca := TFrmManOSBalanca.Create(Self, 'A', ParametroAbertura);
      FrmManOSBalanca.ShowModal;
    finally
      FrmManOSBalanca.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('O.S BALANCA',
                                                       DMOSBalanca.fdqryLISTA_OS_BALANCAOSB_ID.AsString);
    end;
    DMOSBalanca.fdqryLISTA_OS_BALANCA.Refresh;
    DMOSBalanca.fdqryLISTA_OS_BALANCA.Locate('OSB_ID', vIdNovo);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
