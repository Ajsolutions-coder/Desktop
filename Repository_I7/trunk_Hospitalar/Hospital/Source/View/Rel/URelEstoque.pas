unit URelEstoque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, frxClass, frxDBSet,
  System.DateUtils, Vcl.Mask, JvExMask, JvToolEdit;

type
  TfrmRelEstoque = class(TFrmRelPadrao)
    grpEstoque: TGroupBox;
    cbbEstoque: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    frxdbdtstProduto: TfrxDBDataset;
    frxrprtRelatorio_Estoque: TfrxReport;
    pnlMarca: TPanel;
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
  frmRelEstoque: TfrmRelEstoque;
  pStatus, pEstoque : string;

implementation

{$R *.dfm}

uses UDMProduto, UClassGlobal, UDMBase, UntPesquisar, UDMProdGrupo,
  UClassProdGrupo, UClassProdMarca, UDMProdMarca;

procedure TfrmRelEstoque.AbrirQueryRelatorio;
var
  pFiltroStatus, pFiltroEstoque : string;
begin

  DMProduto.fdqryRel_Prod_Estoque.Close;
  DMProduto.fdqryRel_Prod_Estoque.SQL.Clear;
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' select                                                                                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     tb_produto.prd_status,                                                                                                                      ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     tb_produto.prd_id,                                                                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     case when  not (tb_produto.prd_cod_barras is null) then tb_produto.prd_cod_barras                                                           ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('          when (tb_produto.prd_cod_barras is null) then tb_produto.prd_id                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('          end prd_codigo,                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     tb_produto.prd_descricao,                                                                                                                   ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     tb_produto.prd_local,                                                                                                                       ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     case :tipovalor when ''V'' then tb_produto.prd_preco_venda                                                                                  ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('                     when ''C'' then tb_produto.prd_preco_custo                                                                                  ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('                     end prd_valor,                                                                                                              ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_produto.prd_empresa, tb_produto.prd_id, :data)) as Estoque_produto,        ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     tb_prod_grupo.pgru_descricao,                                                                                                               ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     tb_prod_marca.pmar_descricao,                                                                                                               ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     (select first 1                                                                                                                             ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('          cast(tbpdv.pdv_data as date)                                                                                                           ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('      from tb_pdv_item tb_pdvitem                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('              left outer join tb_pdv  tbpdv on (tb_pdvitem.pdv_item_empresa = tbpdv.pdv_empresa) and (tb_pdvitem.pdv_item_venda_id = tbpdv.pdv_id) ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('           where                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('               (tb_pdvitem.pdv_item_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('             and                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('               (cast(tbpdv.pdv_data as date) < current_date)                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('             and                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('               (tbpdv.pdv_status <> ''C'')                                                                                                       ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('             and                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('               (tb_pdvitem.pdv_item_produto = tb_produto.prd_id)                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('       order by tbpdv.pdv_data desc) as pdv_ultima_saida,                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('      (select sp_media_vendas_mes.media_venda from sp_media_vendas_mes (' + IntToStr(TGlobal.GetInstance.EmpId) + ', tb_produto.prd_id, (current_date - 365), current_date)) as pdv_media_anual ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' from tb_produto                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)   ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add('     left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)   ');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' where (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (cbbStatus.Text <> EmptyStr) then
  begin
    if (cbbStatus.Text = 'ATIVOS') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' And (tb_produto.prd_status <> ' + QuotedStr('I') + ' )' );
    if (cbbStatus.Text = 'INATIVOS') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' And (tb_produto.prd_status = ' + QuotedStr('I') + ' )' );
  end;

  if (cbbEstoque.Text <> EmptyStr) then
  begin
    if (cbbestoque.Text = 'ZERADOS') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' And ((select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_produto.prd_empresa, tb_produto.prd_id, :data)) = 0)' );
    if (cbbestoque.Text = 'NEGATIVOS') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' And ((select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_produto.prd_empresa, tb_produto.prd_id, :data)) < 0)' );
  end;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' And (tb_produto.prd_grupo = ' + QuotedStr(edtCodigoGrupo.Text) + ' )' );

  if (edtCodigoMarca.Text <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' And (tb_produto.prd_marca = ' + QuotedStr(edtCodigoMarca.Text) + ' )' );

  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' order by tb_prod_grupo.pgru_descricao, tb_prod_marca.pmar_descricao, tb_produto.prd_descricao');
  DMProduto.fdqryRel_Prod_Estoque.ParamByName('data').AsDateTime := getNow;
  DMProduto.fdqryRel_Prod_Estoque.ParamByName('tipovalor').AsString := 'V';
  DMProduto.fdqryRel_Prod_Estoque.Open();

end;

procedure TfrmRelEstoque.btnConfirmarClick(Sender: TObject);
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

procedure TfrmRelEstoque.CarregarDadosGrupo;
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

procedure TfrmRelEstoque.CarregarDadosMarca;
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

procedure TfrmRelEstoque.edtCodigoGrupoButtonClick(Sender: TObject);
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

procedure TfrmRelEstoque.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  CarregarDadosGrupo;
end;

procedure TfrmRelEstoque.edtCodigoMarcaButtonClick(Sender: TObject);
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

procedure TfrmRelEstoque.edtCodigoMarcaExit(Sender: TObject);
begin
  inherited;
  CarregarDadosMarca;
end;

procedure TfrmRelEstoque.FecharQueryRelatorio;
begin
  DMProduto.fdqryRel_Prod_Estoque.Close;
  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
end;

procedure TfrmRelEstoque.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  cbbStatus.SetFocus;
end;

procedure TfrmRelEstoque.GerarRelatorio;
begin
  try
   frxrprtRelatorio_Estoque.variables['vTituloRelatorio'] := QuotedStr('Listagem de Estoque');
   frxrprtRelatorio_Estoque.variables['vDescFiltros']     := QuotedStr('Status: ' + cbbStatus.Text + ' / ' + 'Estoque: ' + cbbEstoque.Text);
   frxrprtRelatorio_Estoque.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
   frxrprtRelatorio_Estoque.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
   frxrprtRelatorio_Estoque.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
   frxrprtRelatorio_Estoque.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

end.
