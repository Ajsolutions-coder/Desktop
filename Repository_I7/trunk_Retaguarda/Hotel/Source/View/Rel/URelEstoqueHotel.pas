unit URelEstoqueHotel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, frxClass, frxDBSet,
  System.DateUtils, Vcl.Mask, JvExMask, JvToolEdit;

type
  TfrmRelEstoqueHotel = class(TFrmRelPadrao)
    frxdbdtstProduto: TfrxDBDataset;
    frxrprtRelatorio_Estoque: TfrxReport;
    pnlGrupo: TPanel;
    grpGrupo: TGroupBox;
    edtDescricaoGrupo: TEdit;
    edtCodigoGrupo: TJvComboEdit;
    grpMarca: TGroupBox;
    edtDescricaoMarca: TEdit;
    edtCodigoMarca: TJvComboEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirQueryRelatorio;
    procedure FecharQueryRelatorio();
    procedure GerarRelatorio();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
  public
    { Public declarations }
  end;

var
  frmRelEstoqueHotel: TfrmRelEstoqueHotel;
  pStatus, pEstoque : string;

implementation

{$R *.dfm}

uses UDMProduto, UClassGlobal, UDMBase, UntPesquisar, UDMProdGrupo,
  UClassProdGrupo, UClassProdMarca, UDMProdMarca;

procedure TfrmRelEstoqueHotel.AbrirQueryRelatorio;
var
  sqlPadrao, pFiltroStatus, pFiltroEstoque : string;
begin

  DMProduto.fdqryREL_LISTA_PRODUTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProduto.fdqryREL_LISTA_PRODUTO);
  DMProduto.fdqryREL_LISTA_PRODUTO.SQL.Clear;
  DMProduto.fdqryREL_LISTA_PRODUTO.SQL.Add(SqlPadrao);

  DMProduto.fdqryREL_LISTA_PRODUTO.SQL.Add(' where (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  DMProduto.fdqryREL_LISTA_PRODUTO.SQL.Add(' And (tb_produto.prd_status = ''A'') ');

  if (edtCodigoGrupo.Text <> EmptyStr) then
    DMProduto.fdqryREL_LISTA_PRODUTO.SQL.Add(' And (tb_produto.prd_grupo = ' + QuotedStr(edtCodigoGrupo.Text) + ' )' );

  if (edtCodigoMarca.Text <> EmptyStr) then
    DMProduto.fdqryREL_LISTA_PRODUTO.SQL.Add(' And (tb_produto.prd_marca = ' + QuotedStr(edtCodigoMarca.Text) + ' )' );

  DMProduto.fdqryREL_LISTA_PRODUTO.SQL.Add(' order by tb_prod_grupo.pgru_descricao, tb_prod_marca.pmar_descricao, tb_produto.prd_descricao');
  DMProduto.fdqryREL_LISTA_PRODUTO.Open();
end;

procedure TfrmRelEstoqueHotel.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  AbrirQueryRelatorio;
  try
    // Abrir Relatorio
    GerarRelatorio;
  finally
    FecharQueryRelatorio;
  end;
end;

procedure TfrmRelEstoqueHotel.CarregarDadosGrupo;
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
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmRelEstoqueHotel.CarregarDadosMarca;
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
      edtCodigoMarca.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TfrmRelEstoqueHotel.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    // Abrir Query Lista Grupo para Lookup
    UClassProdGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      edtDescricaoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_DESCRICAO.AsString;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TfrmRelEstoqueHotel.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  CarregarDadosGrupo;
end;

procedure TfrmRelEstoqueHotel.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    // Abrir Query Lista Marca para Lookup
    UClassProdMarca.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      edtDescricaoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_DESCRICAO.AsString;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdMarca.FecharQueryLista;
  end;
end;

procedure TfrmRelEstoqueHotel.edtCodigoMarcaExit(Sender: TObject);
begin
  inherited;
  CarregarDadosMarca;
end;

procedure TfrmRelEstoqueHotel.FecharQueryRelatorio;
begin
  DMProduto.fdqryRel_Prod_Estoque.Close;
  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
end;

procedure TfrmRelEstoqueHotel.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  edtCodigoGrupo.SetFocus
end;

procedure TfrmRelEstoqueHotel.GerarRelatorio;
begin
  try
   frxrprtRelatorio_Estoque.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
   frxrprtRelatorio_Estoque.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

end.
