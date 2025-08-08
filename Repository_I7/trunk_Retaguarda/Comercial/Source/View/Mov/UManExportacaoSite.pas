unit UManExportacaoSite;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  cxGroupBox, cxRadioGroup, cxDBEdit, cxTextEdit, JvToolEdit, Vcl.Mask, JvExMask,
  FireDAC.Comp.Client;


type
  TfrmManExportacaoSite = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    pnlPeriodo: TPanel;
    grpFinal: TGroupBox;
    grpInicial: TGroupBox;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnlMarca: TPanel;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    pnlGrupo: TPanel;
    grp2: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpOpcoes: TGroupBox;
    rbTodos: TRadioButton;
    rbAlterados: TRadioButton;
    rbGrupo: TRadioButton;
    rbMarca: TRadioButton;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure rbTodosEnter(Sender: TObject);
    procedure rbAlteradosEnter(Sender: TObject);
    procedure rbGrupoEnter(Sender: TObject);
    procedure rbMarcaEnter(Sender: TObject);
    procedure rbTodosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbAlteradosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbGrupoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbMarcaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure FiltrarDados;

  public
    { Public declarations }
  end;

var
  frmManExportacaoSite: TfrmManExportacaoSite;
  ArqTxt: TextFile;
  Query: TFDQuery;
  vHint: THintWindow;

implementation

uses
  UClassProdMarca, UDMProdMarca, UDMProdGrupo, UClassProdGrupo, UClassGlobal, UntPesquisar, UDMProduto, UClassProduto, UDMBase;

{$R *.dfm}

procedure TfrmManExportacaoSite.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManExportacaoSite.btnConfirmarClick(Sender: TObject);
var
  vDiretorio, vNomeArquivo: string;
begin
  inherited;
  try
    //Mostro a 1ª mensagem
    vHint := TGlobal.GetInstance.MensagemAviso('Aguarde... Criando o arquivo.', 1500);
    //Verifica se existe a pasta para exportação
    vDiretorio := ExtractFilePath(Application.ExeName) + 'Site';
    if not DirectoryExists (vDiretorio) then
      ForceDirectories(vDiretorio);
    //Verifica se o arquivo existe para exportação
    vNomeArquivo := ExtractFilePath(Application.ExeName) + 'Site\transferencia.txt';
    //Se exitir o arquivo deleta
    if FileExists(vNomeArquivo) then
      DeleteFile(vNomeArquivo);
    //Filtrar os dados
    FiltrarDados;
    if (Query.RecordCount > 0) then
    begin
      AssignFile(ArqTxt, vNomeArquivo);
      Rewrite(ArqTxt); //abre o arquivo para escrita
      Query.First;
      while not(Query.Eof) do
      begin
        Writeln(ArqTxt, Query.FieldByName('prd_id').AsString + '|' +
                        Query.FieldByName('prd_cod_barras').AsString + '|' +
                        Query.FieldByName('prd_descricao').AsString + '|' +
                        Query.FieldByName('prd_un_venda').AsString + '|' +
                        FormatCurr('###,##0.00', Query.FieldByName('prd_preco_venda').AsCurrency) + '|' +
                        Query.FieldByName('prd_grupo').AsString + '|' +
                        Query.FieldByName('pgru_descricao').AsString);
        Query.Next;
      end;
      Closefile(ArqTxt); //fecha o handle de arquivo
      //Destruo a Query
      FreeAndNil(Query);
      //Destruo a 1ª mensagem
      FreeAndNil(vHint);
      //Mostro a 2ª mensagem
      vHint := TGlobal.GetInstance.MensagemAviso('Pronto. Arquivo criado com sucesso.', 1500);
      //Destruo a 2ª mensagem
      FreeAndNil(vHint);
      MessageDlg('Local do arquivo gerado.' +
                  sLineBreak +
                  vNomeArquivo, mtInformation, [mbOK], 0);
    end;
  except
    on E : Exception do
    begin
      FreeAndNil(vHint);
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManExportacaoSite.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmManExportacaoSite.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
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

procedure TfrmManExportacaoSite.edtCodigoGrupoButtonClick(Sender: TObject);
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

procedure TfrmManExportacaoSite.edtCodigoGrupoExit(Sender: TObject);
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

procedure TfrmManExportacaoSite.edtCodigoMarcaButtonClick(Sender: TObject);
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

procedure TfrmManExportacaoSite.edtCodigoMarcaExit(Sender: TObject);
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

procedure TfrmManExportacaoSite.FiltrarDados;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMProduto.fdtrnsProduto;
  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' Select                                                                                                      ');
  Query.SQL.Add('    tb_produto.prd_empresa,                                                                                  ');
  Query.SQL.Add('    tb_produto.prd_id,                                                                                       ');
  Query.SQL.Add('    tb_produto.prd_descricao,                                                                                ');
  Query.SQL.Add('    tb_produto.prd_un_venda,                                                                                 ');
  Query.SQL.Add('    tb_produto.prd_preco_venda,                                                                              ');
  Query.SQL.Add('    tb_produto.prd_grupo,                                                                                    ');
  Query.SQL.Add('    tb_prod_grupo.pgru_descricao,                                                                            ');
  Query.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                         ');
  Query.SQL.Add('        where (tb_prod_codigo_barras.prdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')             ');
  Query.SQL.Add('           and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                      ');
  Query.SQL.Add('           and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                               ');
  Query.SQL.Add('     ) as prd_cod_barras                                                                                     ');
  Query.SQL.Add('from tb_produto                                                                                              ');
  Query.SQL.Add('   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                           ');
  Query.SQL.Add(' where                                                                                                       ');
  Query.SQL.Add('    (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                   ');
  Query.SQL.Add('    and (tb_produto.prd_status <> ''I'')                                                                     ');

  if (rbAlterados.Checked = True) then
  begin
    Query.SQL.Add('    and                                                                                                      ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_dt_emissao between :DataInicial and :DataFinal)      ');
    Query.ParamByName('DataIncial').AsDate := edtDataInicial.Date;
    Query.ParamByName('DataFinal').AsDate  := edtDataFinal.Date;
  end;

  if (rbGrupo.Checked = True) then
  begin
    Query.SQL.Add('    and                                                                                                      ');
    Query.SQL.Add('    (tb_produto.prd_grupo = ' + edtCodigoGrupo.Text + ')                                                     ');
  end;

  if (rbMarca.Checked = True) then
  begin
    Query.SQL.Add('    and                                                                                                      ');
    Query.SQL.Add('    (tb_produto.prd_marca = ' + edtCodigoMarca.Text + ')                                                     ');
  end;
  Query.Open;
end;

procedure TfrmManExportacaoSite.FormShow(Sender: TObject);
begin
  inherited;
  rbTodos.SetFocus;
  UClassProdMarca.AbrirQueryLista;
  UClassProdGrupo.AbrirQueryLista;
end;

procedure TfrmManExportacaoSite.rbAlteradosEnter(Sender: TObject);
begin
  inherited;
  pnlPeriodo.Enabled := True;
  pnlGrupo.Enabled := False;
  pnlMarca.Enabled := False;
end;

procedure TfrmManExportacaoSite.rbAlteradosKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
    keybd_event(VK_TAB, 0, 0, 0);
end;

procedure TfrmManExportacaoSite.rbGrupoEnter(Sender: TObject);
begin
  inherited;
  pnlPeriodo.Enabled := False;
  pnlGrupo.Enabled := True;
  pnlMarca.Enabled := False;
end;

procedure TfrmManExportacaoSite.rbGrupoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
    keybd_event(VK_TAB, 0, 0, 0);
end;

procedure TfrmManExportacaoSite.rbMarcaEnter(Sender: TObject);
begin
  inherited;
  pnlPeriodo.Enabled := False;
  pnlGrupo.Enabled := False;
  pnlMarca.Enabled := True;
end;

procedure TfrmManExportacaoSite.rbMarcaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
    keybd_event(VK_TAB, 0, 0, 0);
end;

procedure TfrmManExportacaoSite.rbTodosEnter(Sender: TObject);
begin
  inherited;
  pnlPeriodo.Enabled := False;
  pnlGrupo.Enabled := False;
  pnlMarca.Enabled := False;
end;

procedure TfrmManExportacaoSite.rbTodosKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
    keybd_event(VK_TAB, 0, 0, 0);
end;

end.
