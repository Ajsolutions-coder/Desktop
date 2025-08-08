unit uMenu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  DateUtils,
  StdCtrls, ComCtrls, ExtCtrls, Grids, Dialogs, DBGrids, UITypes, DBClient, DB,
  {iFood}
  iFoodManager, {Controle de envio e retorno das requisições do iFood}
  iFood.Types, {Tipos padrões que foram criados para usar os End-Point's}
  iFood.Utils, {Lista de funções uteis que podem ser utilizadas}
  iFood.Polling, {Guarda informações retornadas do polling}
  iFood.Pedidos, {Guarda informações retornadas do pedido}
  iFood.Restaurante, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,
  Vcl.Buttons; { Guarda informações retornadas do restaurante }

type
  TfrmMenu = class(TForm)
    pgMenu: TPageControl;
    tbRetorno: TTabSheet;
    tbFila: TTabSheet;
    tbPedido: TTabSheet;
    mRetorno: TMemo;
    gbxEvento: TGroupBox;
    btnEventoLimpar: TButton;
    btnEventoDetalharPedido: TButton;
    gbxPedido: TGroupBox;
    tPolling: TTimer;
    dsPolling: TDataSource;
    tbLoja: TTabSheet;
    ckbMonitorar: TCheckBox;
    grdEvento: TDBGrid;
    cdsPolling: TClientDataSet;
    cdsPollingid: TStringField;
    cdsPollingcode: TStringField;
    cdsPollingcorrelationId: TStringField;
    cdsPollingcreatedAt: TDateTimeField;
    tbCardapio: TTabSheet;
    mPedido: TMemo;
    lblPedido: TLabel;
    btnPedidoVoltar: TButton;
    gbxPedidoAlterarStatus: TGroupBox;
    rgPedidoAlterarStatus: TRadioGroup;
    btnPedidoAlterarStatus: TButton;
    gbxCardapio: TGroupBox;
    mCardapio: TMemo;
    gbxCardapioCategoria: TGroupBox;
    btnCardapioCategoriaListar: TButton;
    btnCardapioCategoriaAdd: TButton;
    btnCardapioCategoriaLinkar: TButton;
    gbxCardapioItem: TGroupBox;
    btnCardapioItemListar: TButton;
    btnCardapioItemAdd: TButton;
    btnCardapioItemAlterarStatus: TButton;
    btnCardapioItemAlterarPreco: TButton;
    btnCardapioItemAlterar: TButton;
    btnCardapioItemImagem: TButton;
    gbxCardapioSubItem: TGroupBox;
    btnCardapioSubItemListar: TButton;
    btnCardapioSubItemAdd: TButton;
    btnCardapioSubItemAlterarStatus: TButton;
    btnCardapioSubItemAlterarPreco: TButton;
    btnCardapioSubItemAlterar: TButton;
    mLoja: TMemo;
    gbxCardapioCategoriaComplemento: TGroupBox;
    btnCarcadpioCategoriaComplementoAdd: TButton;
    btnCarcadpioCategoriaComplementoLinkar: TButton;
    Label1: TLabel;
    btnCarcadpioCategoriaComplementoAlterar: TButton;
    imgPgto: TImage;
    Label2: TLabel;
    cdsPollingmetaData: TStringField;
    gbxRestauranteFecharPorTempo: TGroupBox;
    btnRestauranteFechar: TButton;
    btnRestauranteAbrir: TButton;
    Label3: TLabel;
    gbxRestauranteAlterarStatus: TGroupBox;
    Label4: TLabel;
    btnLojaAltStatus: TButton;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    brnRestauranteVisualizarDetalhes: TButton;
    Label6: TLabel;
    StatusBar1: TStatusBar;
    Label7: TLabel;
    tbToken: TTabSheet;
    mToken: TMemo;
    btnCardapioCategoriaAlterar: TButton;
    btnCardapioCategoriaExcluir: TButton;
    ComboBox1: TComboBox;
    gbxConfig: TGroupBox;
    lblConfigClientId: TLabel;
    lblConfigClientSecret: TLabel;
    lblConfigUsuario: TLabel;
    lblConfigSenha: TLabel;
    lblConfigFusoHorario: TLabel;
    lblConfigMerchantId: TLabel;
    Label8: TLabel;
    edtClientID: TEdit;
    edtClientSecret: TEdit;
    edtUsuario: TEdit;
    edtSenha: TEdit;
    pnConfig: TPanel;
    btnConfigObterAutorizacao: TButton;
    edtUFFusoHorario: TEdit;
    edtMerchantId: TEdit;
    Edit1: TEdit;
    Button1: TButton;
    btnCardapioItemLinkar: TButton;
    btnAceitar: TButton;
    Panel1: TPanel;
    BtnIntegrar: TBitBtn;
    btnEmPreparo: TBitBtn;
    btnSaiu: TBitBtn;
    btnFim: TBitBtn;
    btnNegar: TBitBtn;
    procedure btnConfigObterAutorizacaoClick(Sender: TObject);
    procedure tPollingTimer(Sender: TObject);
    procedure btnEventoDetalharPedidoClick(Sender: TObject);
    procedure btnPedidoVoltarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ckbMonitorarClick(Sender: TObject);
    procedure btnPedidoAlterarStatusClick(Sender: TObject);
    procedure btnEventoLimparClick(Sender: TObject);
    procedure btnLojaAltStatusClick(Sender: TObject);
    procedure cdsPollingcreatedAtGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure btnCardapioItemAlterarStatusClick(Sender: TObject);
    procedure btnCardapioItemAlterarPrecoClick(Sender: TObject);
    procedure btnCardapioItemListarClick(Sender: TObject);
    procedure btnCardapioCategoriaListarClick(Sender: TObject);
    procedure btnCardapioCategoriaAddClick(Sender: TObject);
    procedure btnCardapioCategoriaLinkarClick(Sender: TObject);
    procedure btnCardapioSubItemListarClick(Sender: TObject);
    procedure btnCardapioSubItemAlterarPrecoClick(Sender: TObject);
    procedure btnCardapioSubItemAlterarStatusClick(Sender: TObject);
    procedure btnCardapioItemAddClick(Sender: TObject);
    procedure btnCardapioSubItemAddClick(Sender: TObject);
    procedure btnCardapioItemLinkarClick(Sender: TObject);
    procedure btnCardapioSubItemLinkarClick(Sender: TObject);
    procedure btnCarcadpioCategoriaComplementoAddClick(Sender: TObject);
    procedure btnCarcadpioCategoriaComplementoAlterarClick(Sender: TObject);
    procedure btnCardapioItemAlterarClick(Sender: TObject);
    procedure btnCardapioSubItemAlterarClick(Sender: TObject);
    procedure btnCardapioItemImagemClick(Sender: TObject);
    procedure btnRestauranteFecharClick(Sender: TObject);
    procedure btnRestauranteAbrirClick(Sender: TObject);
    procedure brnRestauranteVisualizarDetalhesClick(Sender: TObject);
    procedure btnCardapioCategoriaAlterarClick(Sender: TObject);
    procedure btnCardapioCategoriaExcluirClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Button1Click(Sender: TObject);
    procedure btnNegarClick(Sender: TObject);
    procedure BtnIntegrarClick(Sender: TObject);
    procedure btnEmPreparoClick(Sender: TObject);
    procedure btnSaiuClick(Sender: TObject);
    procedure btnFimClick(Sender: TObject);
  private
    procedure Botoes;
    procedure AlteraStatus(aStatus: TiFoodStatusPedido; pPedido, motivo: string);
  public
    // Declaração da variável que será utilizada no projeto
    MyiFood: TiFoodManager;
  end;

var
  frmMenu: TfrmMenu;

implementation

{$R *.dfm}

uses FrmPrincipalDS, uBotDAO;

procedure TfrmMenu.btnNegarClick(Sender: TObject);
begin
  AlteraStatus(spRejeitado, cdsPollingcorrelationId.AsString, 'Pedido Cancelado.');
  btnPedidoVoltarClick(self);
end;

procedure TfrmMenu.btnSaiuClick(Sender: TObject);
begin
  AlteraStatus(spEntregando, cdsPollingcorrelationId.AsString, '');
  btnPedidoVoltarClick(self);
end;

procedure TfrmMenu.btnFimClick(Sender: TObject);
begin

  AlteraStatus(spEntregue, cdsPollingcorrelationId.AsString, '');
  btnPedidoVoltarClick(self);

end;

procedure TfrmMenu.brnRestauranteVisualizarDetalhesClick(Sender: TObject);
var
  aRestaurante: TiFoodRestaurante;
begin
  aRestaurante := MyiFood.RestauranteDetalhar;
  if aRestaurante <> nil then
  begin
    mLoja.Lines.Clear;
    with mLoja.Lines, aRestaurante.Items[0] do
    begin
      Add('name: ' + name);
      Add('createdAt: ' + DateTimeToStr(createdAt));
      Add('companyGroup: ' + companyGroup);
      Add('locale: ' + locale);
      Add('status: ' + status);
      Add('timezone: ' + timezone);
      Add('Id: ' + Id);
      Add('currency: ' + MoedatoToStrNome(currency));
      Add('Existem mais campos que podem ser visualizados...');
    end;
    mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
      MyiFood.RetornoUltReq.Retorno;
  end
  else
    mLoja.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
      MyiFood.RetornoUltReq.Retorno;
end;

procedure TfrmMenu.btnCarcadpioCategoriaComplementoAddClick(Sender: TObject);
var
  Name, QuantMin, QuantMax, Sequence, ExternalCode, status: string;
  sfStatus: TiFoodStatus;
  ok: Boolean;
  sResponse, sql: string;
  query: TFDQuery;

begin
  try

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    // codigo 1 para acrescimos 2 para retiradas e 3 para modo de preparo

    mCardapio.Lines.Clear;
    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := ' select distinct pco_produto, com_tipo from ( ';

    sql := sql +
      ' SELECT tb_prod_complemento.pco_produto, tb_prod_complemento.pco_complemento, tb_complemento.com_descricao, tb_complemento.com_status, tb_complemento.com_valor, tb_complemento.com_tipo ';
    sql := sql +
      ' FROM TB_PROD_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PCO_EMPRESA';
    sql := sql +
      ' inner join tb_complemento on tb_complemento.com_id = tb_prod_complemento.pco_complemento';
    sql := sql + ' WHERE PCO_EMPRESA = ' + FrmServidor.empresa;
    sql := sql + ' union all           ';
    sql := sql +
      ' SELECT tb_prod_modo_preparo.prmp_produto, tb_prod_modo_preparo.prmp_modo_preparo  , tb_modo_preparado.mdp_descricao, tb_modo_preparado.mdp_status, 0  , ''M''';
    sql := sql +
      ' FROM tb_prod_modo_preparo inner join TB_EMPRESA on TB_EMPRESA.emp_id = prmp_EMPRESA ';
    sql := sql +
      ' inner join tb_modo_preparado on tb_modo_preparado.mdp_id = tb_prod_modo_preparo.prmp_modo_preparo ';

    sql := sql + ' WHERE prmp_EMPRESA = ' + FrmServidor.empresa + ')';

    query.sql.Text := sql;

    query.open;

    query.First;
    while not query.Eof do
    begin

      if query.FieldByName('COM_TIPO').AsString = 'A' then
      begin
        Name := 'Acréscimo (' + query.FieldByName('pco_produto').AsString + ')';
        ExternalCode := 'A' + query.FieldByName('pco_produto').AsString;
      end;

      if query.FieldByName('COM_TIPO').AsString = 'R' then
      begin
        Name := 'Retirada (' + query.FieldByName('pco_produto').AsString + ')';
        ExternalCode := 'R' + query.FieldByName('pco_produto').AsString;
      end;

      if query.FieldByName('COM_TIPO').AsString = 'M' then
      begin
        Name := 'Modo Preparo (' + query.FieldByName('pco_produto')
          .AsString + ')';
        ExternalCode := 'M' + query.FieldByName('pco_produto').AsString;
      end;

      status := 'AVAILABLE';

      Sequence := '0';
      { Mínimo 0 }
      QuantMin := '1';
      { Máximo 99 }
      QuantMax := '1';

      sfStatus := StrToStatusNome(ok, status);

      if not ok then
        raise Exception.Create
          ('Status invalido, informe: AVAILABLE ou UNAVAILABLE');

      if MyiFood.CardapioCategoriaSubItemAdicionar(edtMerchantId.Text, Name,
        ExternalCode, sfStatus, StrToIntDef(Sequence, 1),
        StrToIntDef(QuantMin, 1), StrToIntDef(QuantMax, 1)) then
        mCardapio.Lines.Add('Categoria complemento ' + ExternalCode + '-' + Name
          + ' adicionado com sucesso!')
      else
        mCardapio.Lines.Add('Categoria complemento ' + ExternalCode + '-' + Name
          + ' Erro: ' + MyiFood.GetRetorno);

      query.next;

    end;

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

end;

procedure TfrmMenu.btnCarcadpioCategoriaComplementoAlterarClick
  (Sender: TObject);
var
  Name, QuantMin, QuantMax, Sequence, ExternalCode, status: string;
  sfStatus: TiFoodStatus;
  ok: Boolean;

  sResponse, sql: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    Name := 'Acréscimos';
    ExternalCode := '1';
    status := 'AVAILABLE';
    Sequence := '1';
    { Mínimo 0 }
    QuantMin := '1';
    { Máximo 99 }
    QuantMax := '1';

    sfStatus := StrToStatusNome(ok, status);

    Sequence := IntToStr(1);

    if MyiFood.CardapioCategoriaSubItemAlterar(edtMerchantId.Text, Name,
      ExternalCode, sfStatus, StrToIntDef(Sequence, 1),
      StrToIntDef(QuantMin, 1), StrToIntDef(QuantMax, 1)) then
      mCardapio.Lines.Text := 'Categoria complemento ' + Name +
        ' alterada com sucesso!'
    else
      mCardapio.Lines.Text := 'Anteração Categoria complemento ' + Name +
        ' erro !';

    Name := 'Retiradas';
    ExternalCode := '2';
    status := 'AVAILABLE';
    Sequence := '2';
    { Mínimo 0 }
    QuantMin := '1';
    { Máximo 99 }
    QuantMax := '1';

    sfStatus := StrToStatusNome(ok, status);

    Sequence := IntToStr(1);

    if MyiFood.CardapioCategoriaSubItemAlterar(edtMerchantId.Text, Name,
      ExternalCode, sfStatus, StrToIntDef(Sequence, 1),
      StrToIntDef(QuantMin, 1), StrToIntDef(QuantMax, 1)) then
      mCardapio.Lines.Text := 'Categoria complemento ' + Name +
        ' alterada com sucesso!'
    else
      mCardapio.Lines.Text := 'Anteração Categoria complemento ' + Name +
        ' erro !';

    Name := 'Modo de Preparo';
    ExternalCode := '3';
    status := 'AVAILABLE';
    Sequence := '3';
    { Mínimo 0 }
    QuantMin := '1';
    { Máximo 99 }
    QuantMax := '1';

    sfStatus := StrToStatusNome(ok, status);

    Sequence := IntToStr(1);

    if MyiFood.CardapioCategoriaSubItemAlterar(edtMerchantId.Text, Name,
      ExternalCode, sfStatus, StrToIntDef(Sequence, 1),
      StrToIntDef(QuantMin, 1), StrToIntDef(QuantMax, 1)) then
      mCardapio.Lines.Text := 'Categoria complemento ' + Name +
        ' alterada com sucesso!'
    else
      mCardapio.Lines.Text := 'Anteração Categoria complemento ' + Name +
        ' erro !';

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioCategoriaAddClick(Sender: TObject);
var
  Name, Description, ExternalCode, Order: string;
  sResponse, sql: string;
  query: TFDQuery;
begin

  try

    mCardapio.Lines.Clear;
    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := ' SELECT pgru_empresa, pgru_id, pgru_descricao, pgru_exibir_touch, coalesce(pgru_ordem_touch, 0) as pgru_ordem_touch, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_GRUPO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PGRU_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + FrmServidor.empresa + ' and PGRU_EXIBIR_TOUCH = ''S'' ';

    query.sql.Text := sql;

    query.open;

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    query.First;

    while not query.Eof do
    begin
      Name := query.FieldByName('pgru_descricao').AsString;

      Description := query.FieldByName('pgru_descricao').AsString;

      ExternalCode := query.FieldByName('pgru_id').AsString;

      Order := query.FieldByName('pgru_ordem_touch').AsString;

      { Ainda não é possível criar uma categoria usando o template "Pizza" }

      if MyiFood.CardapioCategoriaAdicionar(edtMerchantId.Text, Name,
        Description, ExternalCode, StrToIntDef(Order, 0), ctPadrao) then
        mCardapio.Lines.Add('Categoria ' + ExternalCode + '-' + Name +
          ' adicionada com sucesso')
      else
        mCardapio.Lines.Add('Categoria ' + ExternalCode + '-' + Name + ' Erro:'
          + MyiFood.GetRetorno);
      query.next;

    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioCategoriaAlterarClick(Sender: TObject);
var
  Name, Description, ExternalCode, Order, status: string;
  ok: Boolean;
  sfStatus: TiFoodStatus;
  sResponse, sql: string;
  query: TFDQuery;
begin
  try

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := ' SELECT pgru_empresa, pgru_id, pgru_descricao, pgru_exibir_touch, coalesce(pgru_ordem_touch, 0) as pgru_ordem_touch , TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_GRUPO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PGRU_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    query.First;
    while query.Eof do
    begin

      Name := query.FieldByName('pgru_descricao').AsString;

      Description := query.FieldByName('pgru_descricao').AsString;

      ExternalCode := query.FieldByName('pgru_id').AsString;

      Order := query.FieldByName('pgru_ordem_touch').AsString;

      if query.FieldByName('pgru_exibir_touch').AsString = 'S' then
        status := 'AVAILABLE'
      else
        status := 'UNAVAILABLE';

      sfStatus := StrToStatusNome(ok, status);

      if MyiFood.CardapioCategoriaAlterar(edtMerchantId.Text, Name, Description,
        ExternalCode, sfStatus, StrToIntDef(Order, 0)) then
        mCardapio.Lines.Add('Categoria ' + name + ' alterada com sucesso')
      else
        raise Exception.Create(MyiFood.GetRetorno);

      query.next;
    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioCategoriaExcluirClick(Sender: TObject);
var
  ExternalCode: string;
  sResponse, sql: string;
  query: TFDQuery;
begin
  try

    FrmServidor.LogWeb.Lines.Clear;
    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := ' SELECT pgru_empresa, pgru_id, pgru_descricao, pgru_exibir_touch, coalesce(pgru_ordem_touch, 0) as pgru_ordem_touch, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_PROD_GRUPO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PGRU_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + FrmServidor.empresa + ' where PGRU_EXIBIR_TOUCH = ''S'' ';

    query.sql.Text := sql;

    query.open;

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    query.First;
    while not query.Eof do
    begin
      ExternalCode := query.FieldByName('pgru_id').AsString;

      if MyiFood.CardapioCategoriaExcluir(edtMerchantId.Text, ExternalCode) then
        mCardapio.Lines.Add('Categoria ' + query.FieldByName('pgru_descricao')
          .AsString + ' excluída com sucesso')
      else
        raise Exception.Create(MyiFood.GetRetorno);

      query.next;

    end;

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioCategoriaLinkarClick(Sender: TObject);
var
  Order, ExternalCodeCategory, ExternalCodeItem: string;
  sResponse, sql, CAMPOESTOQUE: string;
  query: TFDQuery;

begin

  try

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    CAMPOESTOQUE := '';
    if FrmServidor.ESTOQUE = 'CONTABIL' then
      CAMPOESTOQUE := ' , PE.prde_estoque_nf AS PRD_ESTOQUE_ATUAL '
    ELSE
      CAMPOESTOQUE := ' , PE.prde_estoque AS PRD_ESTOQUE_ATUAL ';

    sql := ' SELECT EMP_CNPJ, PRD_EMPRESA, PRD_STATUS, PRD_ID, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_UN_VENDA, PRD_PRECO_VENDA, REPLACE( PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO '
      + CAMPOESTOQUE;
    sql := sql +
      ' FROM TB_PRODUTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRD_EMPRESA LEFT JOIN tb_produto_estoque PE ON PE.prde_empresa = PRD_EMPRESA AND PE.prde_produto = PRD_ID and pe.prde_local = '
      + FrmServidor.LOCALESTOQUE;
    sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' +
      FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;

    while not query.Eof do
    begin

      Order := query.FieldByName('PRD_ID').AsString;

      ExternalCodeCategory := query.FieldByName('PRD_GRUPO').AsString;

      ExternalCodeItem := query.FieldByName('PRD_ID').AsString;

      if MyiFood.CardapioCategoriaLinkarItem(edtMerchantId.Text,
        ExternalCodeCategory, ExternalCodeItem, StrToIntDef(Order, 1)) then
        mCardapio.Lines.Add('Produto ' + ExternalCodeItem +
          ' adicionado à categoria ' + ExternalCodeCategory)
      else
        raise Exception.Create(MyiFood.GetRetorno);

      query.next;

    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioCategoriaListarClick(Sender: TObject);
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    if MyiFood.CardapioCategoriaListar(edtMerchantId.Text) then
      mCardapio.Lines.Text := MyiFood.GetRetorno
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemAddClick(Sender: TObject);
var
  Name, Description, ExternalCode, PathImage, PriceOriginal, Price,
    status: string;
  sfStatus: TiFoodStatus;
  ok: Boolean;

  sResponse, sql, CAMPOESTOQUE: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    CAMPOESTOQUE := '';
    if FrmServidor.ESTOQUE = 'CONTABIL' then
      CAMPOESTOQUE := ' , PE.prde_estoque_nf AS PRD_ESTOQUE_ATUAL '
    ELSE
      CAMPOESTOQUE := ' , PE.prde_estoque AS PRD_ESTOQUE_ATUAL ';

    sql := ' SELECT EMP_CNPJ, PRD_EMPRESA, PRD_STATUS, PRD_ID, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_UN_VENDA, PRD_PRECO_VENDA, REPLACE( PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO '
      + CAMPOESTOQUE;
    sql := sql +
      ' FROM TB_PRODUTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRD_EMPRESA LEFT JOIN tb_produto_estoque PE ON PE.prde_empresa = PRD_EMPRESA AND PE.prde_produto = PRD_ID and pe.prde_local = '
      + FrmServidor.LOCALESTOQUE;
    sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' +
      FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;

    while not query.Eof do
    begin

      Name := query.FieldByName('PRD_DESCRICAO').AsString;

      Description := query.FieldByName('PRD_OBSERVACAO').AsString;

      ExternalCode := query.FieldByName('PRD_ID').AsString;

      PathImage := '';

      PriceOriginal := StringReplace(query.FieldByName('PRD_PRECO_VENDA')
        .AsString, ',', '.', []);

      Price := StringReplace(query.FieldByName('PRD_PRECO_VENDA').AsString,
        ',', '.', []);

      status := 'AVAILABLE'; // UNAVAILABLE

      sfStatus := StrToStatusNome(ok, status);

      if MyiFood.CardapioItemAdicionar(edtMerchantId.Text, Name, Description,
        ExternalCode, PathImage, StrToFloatDef(PriceOriginal, 1),
        StrToFloatDef(Price, 1), sfStatus, sfStatus) then
        mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name +
          ' adicionado com sucesso')
      else
        mCardapio.Lines.Add('Item ' + ExternalCode + '-' + name + ' Erro:' +
          MyiFood.GetRetorno);

      query.next;
    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemAlterarClick(Sender: TObject);
var
  Name, Description, ExternalCode, PathImage, PriceOriginal, Price,
    status: string;
  sfStatus: TiFoodStatus;
  ok: Boolean;

  sResponse, sql, CAMPOESTOQUE: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    CAMPOESTOQUE := '';
    if FrmServidor.ESTOQUE = 'CONTABIL' then
      CAMPOESTOQUE := ' , PE.prde_estoque_nf AS PRD_ESTOQUE_ATUAL '
    ELSE
      CAMPOESTOQUE := ' , PE.prde_estoque AS PRD_ESTOQUE_ATUAL ';

    sql := ' SELECT EMP_CNPJ, PRD_EMPRESA, PRD_STATUS, PRD_ID, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_UN_VENDA, PRD_PRECO_VENDA, REPLACE( PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO '
      + CAMPOESTOQUE;
    sql := sql +
      ' FROM TB_PRODUTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRD_EMPRESA LEFT JOIN tb_produto_estoque PE ON PE.prde_empresa = PRD_EMPRESA AND PE.prde_produto = PRD_ID and pe.prde_local = '
      + FrmServidor.LOCALESTOQUE;
    sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' +
      FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;

    while not query.Eof do
    begin

      Name := query.FieldByName('PRD_DESCRICAO').AsString;

      Description := query.FieldByName('PRD_OBSERVACAO').AsString;

      ExternalCode := query.FieldByName('PRD_ID').AsString;

      PathImage := '';

      PriceOriginal := StringReplace(query.FieldByName('PRD_PRECO_VENDA')
        .AsString, ',', '.', []);

      Price := StringReplace(query.FieldByName('PRD_PRECO_VENDA').AsString,
        ',', '.', []);

      if (query.FieldByName('PRD_STATUS').AsString = 'A') or
        (query.FieldByName('PRD_STATUS').AsString = 'P') then
        status := 'AVAILABLE'
      else
        status := 'UNAVAILABLE';

      sfStatus := StrToStatusNome(ok, status);
      if not ok then
        raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');

      if MyiFood.CardapioItemAlterar(edtMerchantId.Text, Name, Description,
        ExternalCode, PathImage, StrToFloatDef(PriceOriginal, 1),
        StrToFloatDef(Price, 1), sfStatus, sfStatus) then
        mCardapio.Lines.Add('Item ' + ExternalCode + '-' + Name +
          ' alterado com sucesso')
      else
        raise Exception.Create(MyiFood.GetRetorno);

      query.next;
    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemAlterarPrecoClick(Sender: TObject);
var
  ExternalCode, Price: string;
  aStringList: TStringlist;

  sResponse, sql, CAMPOESTOQUE: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    CAMPOESTOQUE := '';
    if FrmServidor.ESTOQUE = 'CONTABIL' then
      CAMPOESTOQUE := ' , PE.prde_estoque_nf AS PRD_ESTOQUE_ATUAL '
    ELSE
      CAMPOESTOQUE := ' , PE.prde_estoque AS PRD_ESTOQUE_ATUAL ';

    sql := ' SELECT EMP_CNPJ, PRD_EMPRESA, PRD_STATUS, PRD_ID, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_UN_VENDA, PRD_PRECO_VENDA, REPLACE( PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO '
      + CAMPOESTOQUE;
    sql := sql +
      ' FROM TB_PRODUTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRD_EMPRESA LEFT JOIN tb_produto_estoque PE ON PE.prde_empresa = PRD_EMPRESA AND PE.prde_produto = PRD_ID and pe.prde_local = '
      + FrmServidor.LOCALESTOQUE;
    sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' +
      FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;

    while not query.Eof do
    begin
      ExternalCode := query.FieldByName('PRD_ID').AsString;

      Price := StringReplace(query.FieldByName('PRD_PRECO_VENDA').AsString,
        ',', '.', []);

      aStringList := TStringlist.Create;
      try
        aStringList.Add(edtMerchantId.Text);
        { Sempre incremente 2 minutos na data. Se colocar menos, pode dar erro. }
        if MyiFood.CardapioItemAlterarPreco(aStringList, ExternalCode,
          StrToFloatDef(Price, 0), IncMinute(now, 2)) then
          mCardapio.Lines.Add('Preço do item ' + ExternalCode +
            ' alterado com sucesso!')
        else
          raise Exception.Create(MyiFood.GetRetorno);
      finally
        aStringList.Free;
      end;

      query.next;
    end;

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemAlterarStatusClick(Sender: TObject);
var
  ExternalCode, status: string;
  ok: Boolean;
  sfStatus: TiFoodStatus;
  sResponse, sql, CAMPOESTOQUE: string;
  query: TFDQuery;

begin
  try
    // Infelizmente se ficar mudando o status de um produto em um curto espaço de tempo o iFood dirá que deu certo. Porém na verdade não alterou
    // Recomenda-se esperar um intervalo de 10min entre cada alteração de status do produto

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    CAMPOESTOQUE := '';
    if FrmServidor.ESTOQUE = 'CONTABIL' then
      CAMPOESTOQUE := ' , PE.prde_estoque_nf AS PRD_ESTOQUE_ATUAL '
    ELSE
      CAMPOESTOQUE := ' , PE.prde_estoque AS PRD_ESTOQUE_ATUAL ';

    sql := ' SELECT EMP_CNPJ, PRD_EMPRESA, PRD_STATUS, PRD_ID, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_UN_VENDA, PRD_PRECO_VENDA, REPLACE( PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO '
      + CAMPOESTOQUE;
    sql := sql +
      ' FROM TB_PRODUTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRD_EMPRESA LEFT JOIN tb_produto_estoque PE ON PE.prde_empresa = PRD_EMPRESA AND PE.prde_produto = PRD_ID and pe.prde_local = '
      + FrmServidor.LOCALESTOQUE;
    sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' +
      FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;

    while not query.Eof do
    begin

      ExternalCode := query.FieldByName('PRD_ID').AsString;

      if (query.FieldByName('PRD_ID').AsString = 'A') or
        (query.FieldByName('PRD_ID').AsString = 'P') then
        status := 'AVAILABLE'
      else
        status := 'UNAVAILABLE';

      sfStatus := StrToStatusNome(ok, status);
      if not ok then
        raise Exception.Create
          ('Status invalido, informe: AVAILABLE ou UNAVAILABLE');

      if MyiFood.CardapioItemAlterarStatus(edtMerchantId.Text, ExternalCode,
        sfStatus) then
        mCardapio.Lines.Add('Status do produto ' + ExternalCode +
          ' alterado com sucesso.')
      else
        raise Exception.Create(MyiFood.GetRetorno);

      query.next;

    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemImagemClick(Sender: TObject);
var
  ExternalCode, PathImage: string;
  sResponse, sql: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;


    sql := ' SELECT PRD_FOTO, PRD_ID ' ;
    sql := sql +
      ' FROM TB_PRODUTO ' ;
    sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' +
      FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;

    while not query.Eof do
    begin

      ExternalCode := query.FieldByName('PRD_ID').AsString;

      TBlobField(query.FieldByName('PRD_FOTO')).SaveToFile(query.FieldByName('PRD_ID').AsString + '.jpg');

      PathImage := query.FieldByName('PRD_ID').AsString + '.jpg';

      if MyiFood.CardapioItemAlterarImagem(edtMerchantId.Text, ExternalCode,
        PathImage) then
        mCardapio.Lines.Add('Imagem item ' + ExternalCode +
          ' adicionada/alterada com sucesso')
      else
       mCardapio.Lines.Add('Imagem item ' + ExternalCode +
          ' adicionada/alterada erro: ' + MyiFood.GetRetorno);

      query.next;

    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemLinkarClick(Sender: TObject);
var
  QuantMin, QuantMax, Order, ExternalCodeCategoriaComplemento, ExternalCodeItem,
    sql: string;

  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := ' SELECT  DISTINCT pco_produto, COM_TIPO FROM ( ';

    sql := sql +
      '    SELECT tb_prod_complemento.pco_produto, tb_prod_complemento.pco_complemento, tb_complemento.com_descricao, tb_complemento.com_status, tb_complemento.com_valor, tb_complemento.com_tipo ';
    sql := sql +
      ' FROM TB_PROD_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PCO_EMPRESA ';
    sql := sql +
      ' inner join tb_complemento on tb_complemento.com_id = tb_prod_complemento.pco_complemento ';
    sql := sql + ' WHERE PCO_EMPRESA = ' + FrmServidor.empresa;
    sql := sql + ' union all    ';
    sql := sql +
      ' SELECT tb_prod_modo_preparo.prmp_produto, tb_prod_modo_preparo.prmp_modo_preparo  , tb_modo_preparado.mdp_descricao, tb_modo_preparado.mdp_status, 0  , ''M'' ';
    sql := sql +
      ' FROM tb_prod_modo_preparo inner join TB_EMPRESA on TB_EMPRESA.emp_id = prmp_EMPRESA';
    sql := sql +
      ' inner join tb_modo_preparado on tb_modo_preparado.mdp_id = tb_prod_modo_preparo.prmp_modo_preparo';
    sql := sql + ' WHERE prmp_EMPRESA = ' + FrmServidor.empresa + ')';

    query.sql.Text := sql;

    query.open;

    query.First;

    while not query.Eof do
    begin

      ExternalCodeItem := query.FieldByName('pco_produto').AsString;

      if query.FieldByName('COM_TIPO').AsString = 'A' then
      BEGIN
        ExternalCodeCategoriaComplemento :=
          'A' + query.FieldByName('pco_produto').AsString;
        QuantMin := '0';
        QuantMax := '1';
      END;

      if query.FieldByName('COM_TIPO').AsString = 'R' then
      BEGIN
        ExternalCodeCategoriaComplemento :=
          'R' + query.FieldByName('pco_produto').AsString;
        QuantMin := '0';
        QuantMax := '1';
      END;

      if query.FieldByName('COM_TIPO').AsString = 'M' then
      BEGIN
        ExternalCodeCategoriaComplemento :=
          'M' + query.FieldByName('pco_produto').AsString;
        QuantMin := '1';
        QuantMax := '1';
      END;

      Order := IntToStr(query.RecNo);

      if MyiFood.CardapioItemLinkarCategoriaSubItem(edtMerchantId.Text,
        ExternalCodeItem, ExternalCodeCategoriaComplemento,
        StrToIntDef(Order, 1), StrToIntDef(QuantMin, 1),
        StrToIntDef(QuantMax, 1)) then
        mCardapio.Lines.Add('Item ' + ExternalCodeItem +
          ' linkado com complemento ' + ExternalCodeCategoriaComplemento +
          ' com sucesso.')
      else
        mCardapio.Lines.Add('Item ' + ExternalCodeItem +
          ' linkado com complemento ' + ExternalCodeCategoriaComplemento +
          ' Erro:' + MyiFood.GetRetorno);
      query.next;
    end;

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioItemListarClick(Sender: TObject);
var
  CategoryId: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Item Listar', 'CategoryId', CategoryId)) then
      exit;

    if MyiFood.CardapioItemListar(edtMerchantId.Text, CategoryId) then
      mCardapio.Lines.Text := MyiFood.GetRetorno
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioSubItemAddClick(Sender: TObject);
var
  Name, Description, ExternalCode, Price, status: string;
  sfStatus: TiFoodStatus;
  ok: Boolean;
  sResponse, sql: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;
    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := '   select distinct pco_complemento, com_descricao, com_status, com_valor, com_tipo  from ( ';

    sql := sql +
      ' SELECT tb_prod_complemento.pco_produto, tb_prod_complemento.pco_complemento, tb_complemento.com_descricao, tb_complemento.com_status, coalesce(tb_complemento.com_valor, 0) COM_VALOR, tb_complemento.com_tipo ';
    sql := sql +
      ' FROM TB_PROD_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PCO_EMPRESA ';
    sql := sql +
      ' inner join tb_complemento on tb_complemento.com_id = tb_prod_complemento.pco_complemento';
    sql := sql + ' WHERE PCO_EMPRESA = ' + FrmServidor.empresa;
    sql := sql + ' union all ';
    sql := sql +
      ' SELECT tb_prod_modo_preparo.prmp_produto, tb_prod_modo_preparo.prmp_modo_preparo  , tb_modo_preparado.mdp_descricao, tb_modo_preparado.mdp_status, 0  , ''M''';
    sql := sql +
      ' FROM tb_prod_modo_preparo inner join TB_EMPRESA on TB_EMPRESA.emp_id = prmp_EMPRESA ';
    sql := sql +
      ' inner join tb_modo_preparado on tb_modo_preparado.mdp_id = tb_prod_modo_preparo.prmp_modo_preparo ';

    sql := sql + ' WHERE prmp_EMPRESA = ' + FrmServidor.empresa +
      ' )  order by com_tipo ';

    query.sql.Text := sql;

    query.open;

    query.First;
    while not query.Eof do
    begin

      Name := query.FieldByName('COM_DESCRICAO').AsString;

      Description := query.FieldByName('COM_DESCRICAO').AsString;

      if query.FieldByName('COM_TIPO').AsString = 'A' then
        ExternalCode := 'A' + query.FieldByName('pco_complemento').AsString;

      if query.FieldByName('COM_TIPO').AsString = 'R' then
        ExternalCode := 'R' + query.FieldByName('pco_complemento').AsString;

      if query.FieldByName('COM_TIPO').AsString = 'M' then
        ExternalCode := 'M' + query.FieldByName('pco_complemento').AsString;

      Price := query.FieldByName('COM_VALOR').AsString;

      if query.FieldByName('COM_STATUS').AsString = 'A' then
        status := 'AVAILABLE'
      else
        status := 'UNAVAILABLE';

      sfStatus := StrToStatusNome(ok, status);

      if not ok then
        raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');

      if MyiFood.CardapioSubItemAdicionar(edtMerchantId.Text, Name, Description,
        ExternalCode, StrToFloatDef(Price, 1), sfStatus, sfStatus) then
        mCardapio.Lines.Add('Complemento ' + ExternalCode + '-' + Description +
          ' adicionado com sucesso')
      else
        mCardapio.Lines.Add('Complemento ' + ExternalCode + '-' + Description +
          ' Erro:' + MyiFood.GetRetorno);

      query.next;

    end;

    query.Close;

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioSubItemAlterarClick(Sender: TObject);
var
  Name, Description, ExternalCode, PathImage, PriceOriginal, Price,
    status: string;
  sfStatus: TiFoodStatus;
  ok: Boolean;

  sResponse, sql: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;
    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := ' SELECT COM_ID, COM_EMPRESA, COM_DESCRICAO,  COM_STATUS, COM_VALOR, COM_TIPO, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = COM_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;
    while not query.Eof do
    begin

      Name := query.FieldByName('COM_DESCRICAO').AsString;

      Description := query.FieldByName('COM_DESCRICAO').AsString;

      ExternalCode := 'C' + query.FieldByName('COM_ID').AsString;

      PathImage := '';

      PriceOriginal := query.FieldByName('COM_VALOR').AsString;

      Price := query.FieldByName('COM_VALOR').AsString;

      if query.FieldByName('COM_VALOR').AsString = 'A' then
        status := 'AVAILABLE'
      else
        status := 'UNAVAILABLE';

      sfStatus := StrToStatusNome(ok, status);
      if not ok then
        raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');
      // Utiliza o mesmo End-point de alterar um Item base
      if MyiFood.CardapioItemAlterar(edtMerchantId.Text, Name, Description,
        ExternalCode, PathImage, StrToFloatDef(PriceOriginal, 1),
        StrToFloatDef(Price, 1), sfStatus, sfStatus) then
        mCardapio.Lines.Add('Complemento ' + ExternalCode + '-' + Name +
          ' alterado com sucesso')
      else
        raise Exception.Create(MyiFood.GetRetorno);
      query.next;
    end;

    query.Close;

    sql := ' SELECT TB_MODO_PREPARADO.*, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_MODO_PREPARADO inner join TB_EMPRESA on TB_EMPRESA.emp_id = MDP_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;
    while not query.Eof do
    begin

      Name := query.FieldByName('MDP_DESCRICAO').AsString;

      Description := query.FieldByName('MDP_DESCRICAO').AsString;

      ExternalCode := 'M' + query.FieldByName('MDP_ID').AsString;

      PathImage := '';

      Price := '0.00';

      PriceOriginal := '0.00';

      if query.FieldByName('MDP_STATUS').AsString = 'A' then
        status := 'AVAILABLE'
      else
        status := 'UNAVAILABLE';

      sfStatus := StrToStatusNome(ok, status);
      if not ok then
        raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');
      // Utiliza o mesmo End-point de alterar um Item base
      if MyiFood.CardapioItemAlterar(edtMerchantId.Text, Name, Description,
        ExternalCode, PathImage, StrToFloatDef(PriceOriginal, 1),
        StrToFloatDef(Price, 1), sfStatus, sfStatus) then
        mCardapio.Lines.Add('Complemento ' + ExternalCode + '-' + Name +
          ' alterado com sucesso')

    end;

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioSubItemAlterarPrecoClick(Sender: TObject);
var
  ExternalCode, Price: string;
  aStringList: TStringlist;
  sResponse, sql: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;
    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := ' SELECT COM_ID, COM_EMPRESA, COM_DESCRICAO,  COM_STATUS, COM_VALOR, COM_TIPO, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = COM_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;
    while not query.Eof do
    begin

      ExternalCode := query.FieldByName('COM_ID').AsString;

      Price := query.FieldByName('COM_VALOR').AsString;

      aStringList := TStringlist.Create;
      try
        aStringList.Add(edtMerchantId.Text);
        // Utiliza o mesmo End-point de alterar um Item base
        { Sempre incremente 2 minutos na data. Se colocar menos, pode dar erro. }
        if MyiFood.CardapioItemAlterarPreco(aStringList, ExternalCode,
          StrToFloatDef(Price, 0), IncMinute(now, 2)) then
          mCardapio.Lines.Add('Preço do item ' + ExternalCode +
            '  alterado com sucesso!')
        else
          raise Exception.Create(MyiFood.GetRetorno);
      finally
        aStringList.Free;
      end;

      query.next;

    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioSubItemAlterarStatusClick(Sender: TObject);
var
  ExternalCode, status: string;
  ok: Boolean;
  sfStatus: TiFoodStatus;

  sResponse, sql: string;
  query: TFDQuery;

begin
  try
    // Infelizmente se ficar mudando o status de um produto em um curto espaço de tempo o iFood dirá que deu certo. Porém na verdade não alterou
    // Recomenda-se esperar um intervalo de 10min entre cada alteração de status do produto

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;
    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := ' SELECT COM_ID, COM_EMPRESA, COM_DESCRICAO,  COM_STATUS, COM_VALOR, COM_TIPO, TB_EMPRESA.EMP_CNPJ  ';
    sql := sql +
      ' FROM TB_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = COM_EMPRESA WHERE TB_EMPRESA.EMP_ID = '
      + FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;
    while not query.Eof do
    begin

      ExternalCode := query.FieldByName('COM_ID').AsString;

      if query.FieldByName('COM_VALOR').AsString = 'A' then
        status := 'AVAILABLE'
      else
        status := 'UNAVAILABLE';

      sfStatus := StrToStatusNome(ok, status);
      if not ok then
        raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');

      // Utiliza o mesmo End-point de alterar um Item base
      if MyiFood.CardapioItemAlterarStatus(edtMerchantId.Text, ExternalCode,
        sfStatus) then
        mCardapio.Lines.Add('Status do complemento ' + ExternalCode +
          ' alterado com sucesso.')
      else
        raise Exception.Create(MyiFood.GetRetorno);

      query.next;

    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioSubItemLinkarClick(Sender: TObject);
var
  Order, ExternalCodeCategoriaComplemento, ExternalCodeSubItem: string;

  sResponse, sql: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    sql := '    SELECT tb_prod_complemento.pco_produto, tb_prod_complemento.pco_complemento, tb_complemento.com_descricao, tb_complemento.com_status, tb_complemento.com_valor, tb_complemento.com_tipo ';
    sql := sql +
      ' FROM TB_PROD_COMPLEMENTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PCO_EMPRESA ';
    sql := sql +
      ' inner join tb_complemento on tb_complemento.com_id = tb_prod_complemento.pco_complemento ';
    sql := sql + ' WHERE PCO_EMPRESA = ' + FrmServidor.empresa;
    sql := sql + ' union all    ';
    sql := sql +
      ' SELECT tb_prod_modo_preparo.prmp_produto, tb_prod_modo_preparo.prmp_modo_preparo  , tb_modo_preparado.mdp_descricao, tb_modo_preparado.mdp_status, 0  , ''M'' ';
    sql := sql +
      ' FROM tb_prod_modo_preparo inner join TB_EMPRESA on TB_EMPRESA.emp_id = prmp_EMPRESA';
    sql := sql +
      ' inner join tb_modo_preparado on tb_modo_preparado.mdp_id = tb_prod_modo_preparo.prmp_modo_preparo';
    sql := sql + ' WHERE prmp_EMPRESA = ' + FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;
    while not query.Eof do
    begin

      if query.FieldByName('COM_TIPO').AsString = 'A' then
      begin
        ExternalCodeSubItem := 'A' + query.FieldByName
          ('pco_complemento').AsString;

        ExternalCodeCategoriaComplemento :=
          'A' + query.FieldByName('pco_produto').AsString;
      end;

      if query.FieldByName('COM_TIPO').AsString = 'R' then
      begin
        ExternalCodeSubItem := 'R' + query.FieldByName
          ('pco_complemento').AsString;

        ExternalCodeCategoriaComplemento :=
          'R' + query.FieldByName('pco_produto').AsString;
      end;

      if query.FieldByName('COM_TIPO').AsString = 'M' then
      begin
        ExternalCodeSubItem := 'M' + query.FieldByName
          ('pco_complemento').AsString;

        ExternalCodeCategoriaComplemento :=
          'M' + query.FieldByName('pco_produto').AsString;
      end;

      Order := IntToStr(query.RecNo);

      if MyiFood.CardapioCategoriaSubItemLinkarSubItem(edtMerchantId.Text,
        ExternalCodeCategoriaComplemento, ExternalCodeSubItem,
        StrToIntDef(Order, 1)) then
        mCardapio.Lines.Add('Categoria ' + ExternalCodeCategoriaComplemento +
          ' linkado com complemento ' + ExternalCodeSubItem + ' com sucesso')
      else
        mCardapio.Lines.Add('Categoria ' + ExternalCodeCategoriaComplemento +
          ' linkado com complemento ' + ExternalCodeSubItem + ' Erro: ' +
          MyiFood.GetRetorno);

      query.next;

    end;

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;

  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.btnCardapioSubItemListarClick(Sender: TObject);
var
  SkuId: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('SubItem Listar', 'SkuId', SkuId)) then
      exit;

    if MyiFood.CardapioSubItemListar(edtMerchantId.Text, SkuId) then
      mCardapio.Lines.Text := MyiFood.GetRetorno
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnLojaAltStatusClick(Sender: TObject);
var
  status, Motivo: string;
  sfStatus: TiFoodStatus;
  ok: Boolean;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Restaurante Alterar Status', 'Status', status)) then
      exit;

    sfStatus := StrToStatusNome(ok, status);
    if not ok then
      raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');

    if sfStatus = sfIndisponivel then
    begin
      repeat
        InputQuery('Restaurante Alterar Status', 'Motivo', Motivo);
        if Motivo = '' then
          Motivo := 'a';
      until Motivo <> '';
      if Motivo = 'a' then
        exit;
      sfStatus := sfIndisponivel;
    end;

    if MyiFood.RestauranteAlterarStatus(edtMerchantId.Text, sfStatus, Motivo)
    then
      mLoja.Lines.Text := 'Status do restaurante alterado com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.cdsPollingcreatedAtGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
  { Muda o fuso horário dos eventos - Metodo apenas para a função PedidoEventoPolling (via dataset)
    Por PedidoEventoPolling (via TPollings) não precisa pois a data já vem correta) }
  // Text := DateTimeToStr(MudarTimeZone(TField(Sender).AsDateTime, MyiFood.Configuracoes.UFFusoHorario));

  Text := TField(Sender).AsString;
end;

procedure TfrmMenu.ckbMonitorarClick(Sender: TObject);
begin
  tPolling.Enabled := False;
  if ckbMonitorar.Checked then
  begin
    pgMenu.ActivePage := tbFila;
    tPolling.Interval := 2000;
    tPolling.Enabled := True;
  end;
end;

procedure TfrmMenu.btnPedidoAlterarStatusClick(Sender: TObject);
var
  aStatus: TiFoodStatusPedido;
  aMotivo, aCodigoCancel: string;
  crCodeCancel: TiFoodCancelCode;
begin
  if cdsPolling.IsEmpty then
    exit;
  if cdsPolling.RecordCount > 0 then
  begin
    crCodeCancel := crOther;
    case rgPedidoAlterarStatus.ItemIndex of
      // Um pedido PLACED deve receber esse status antes de qualquer outro
      0:
        aStatus := spIntegrado;

      // Em preparo
      1:
        aStatus := spConfirmado;

      // Pronto para retirar/entregar
      // Para retirar - Avisa o cliente que já pode ir retirar
      // Entrega pelo iFood - Avisa o entregador que o pedido já está pronto
      // Esse status gera um evento novo no polling. (a partir da v2)
      2:
        aStatus := spPronto;

      // Saiu para entrega
      3:
        aStatus := spEntregando;

      // No gestor de pedidos a descrição desse status aparece como: "Entregador no Cliente"
      4:
        aStatus := spEntregue;

      // Não cancela o pedido.
      // Apenas informa a central do iFood que o pedido não foi integrado ao PDV
      5:
        begin
          aStatus := spRejeitado;
          repeat
            InputQuery('Informe um motivo', 'Motivo:', aMotivo);
            if aMotivo = '' then
              aMotivo := 'a';

          until aMotivo <> '';
          if aMotivo = 'a' then
            exit;
        end;

      { Solicita o cancelamento pro iFood.
        Esse endpoint gera um evento CANCELLATION_REQUESTED.
        No polling, um evento será retornado em cima do mesmo reference com um
        evento de CANCELLED em caso de sucesso ou
        CANCELLATION_REQUEST_FAILED em caso de falha no cancelamento.

        spCancelar        = CANCELLATION_REQUESTED
        spCancelado       = CANCELLED
        spFalhaAoCancelar = CANCELLATION_REQUEST_FAILED

        Outro ponto importante, se ao solicitar o cancelamento, o mesmo for aceito
        O método PedidoAlterarStatus retornará True, caso contrário, retornará False.
        Ou seja, o próprio método fica aguardando o retorno do iFood. }
      6:
        begin
          aStatus := spCancelar;
          repeat
            InputQuery('Informe um motivo', 'Motivo:', aMotivo);
            if aMotivo = '' then
              aMotivo := 'a';

          until aMotivo <> '';
          if aMotivo = 'a' then
            exit;

          { Código do cancelamento }
          repeat
            InputQuery('Informe o Código de cancelamento', 'Código:',
              aCodigoCancel);
            if aCodigoCancel = '' then
              aCodigoCancel := 'a';

          until (aCodigoCancel <> '');
          if aCodigoCancel = 'a' then
            exit
          else
            crCodeCancel := IntToCancelCodeNome(StrToIntDef(aCodigoCancel, 0));
        end;

      { O cliente pode solicitar o cancelamento do pedido. Com isso cabe o restaurante aceitar esse cancelamento ou não.
        Quando o cliente solicita o cancelamento, virá um novo registro no polling com um dos status abaixo:

        spCancelar                     = CANCELLATION_REQUESTED ou
        spClienteCancelamentoSolicitou = CONSUMER_CANCELLATION_REQUESTED

        Um detalhe importante: Esse status só será retornado na versão 3.0 do polling. E por padrão nossa classe usa a versão 2.0
        O motivo disso é que a versão 3.0 mantem o histórico no polling. Exemplo: Quando você altera o status do pedido de X para Y.
        O Polling mantem os dois registros, no caso o X e o Y. (na versão 2.0 o polling X é apagado automaticamente, ficando apenas o Y).


        Caso queira utilizar a versão 3.0 do polling. Altere a função GetVersao dentro de iFoodManager.
        Como pode ser visto nessa print https://prnt.sc/q6vxp0.

        Além disso cada vez que processar um evento novo no polling deverá chamar o ACK já que o mesmo não é automático }
      7:
        aStatus := spClienteCancelamentoAceito;

      8:
        aStatus := spClienteCancelamentoNegado;
    else
      exit;
      // A confirmação do pedido é feita automaticamente pelo iFood.
      // 2 horas após o pedido receber o status Confirmado (pode levar mais tempo)
    end;

    btnPedidoVoltarClick(Self);
    if MyiFood.PedidoAlterarStatus(cdsPolling.FieldByName('correlationId')
      .AsString, aStatus, aMotivo, crCodeCancel) = False then
      pgMenu.ActivePage := tbRetorno
    else
      ckbMonitorarClick(Self);
    mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
      MyiFood.RetornoUltReq.Retorno;
  end;
end;

procedure TfrmMenu.AlteraStatus(aStatus: TiFoodStatusPedido; pPedido, motivo: string);
var
  aMotivo, aCodigoCancel: string;
  crCodeCancel: TiFoodCancelCode;
  Pedido: TiFoodPedido;
begin
  if cdsPolling.RecordCount > 0 then
  begin
    Pedido := MyiFood.PedidoDetalhar(pPedido);
  end
  else
    ShowMessage('Pedido não encontrado');

  if cdsPolling.IsEmpty then
    exit;

  crCodeCancel := crOther;

  // Um pedido PLACED deve receber esse status antes de qualquer outro
  // aStatus := spIntegrado;

  // Em preparo
  // aStatus := spConfirmado;

  // Pronto para retirar/entregar
  // Para retirar - Avisa o cliente que já pode ir retirar
  // Entrega pelo iFood - Avisa o entregador que o pedido já está pronto
  // Esse status gera um evento novo no polling. (a partir da v2)
  // aStatus := spPronto;

  // Saiu para entrega
  // aStatus := spEntregando;

  // No gestor de pedidos a descrição desse status aparece como: "Entregador no Cliente"
  // aStatus := spEntregue;

  // Não cancela o pedido.
  // Apenas informa a central do iFood que o pedido não foi integrado ao PDV

  if aStatus = spRejeitado then
  begin
    // aStatus := spRejeitado;
    repeat
      aMotivo := motivo;
      if aMotivo = '' then
        aMotivo := 'a';

    until aMotivo <> '';
    if aMotivo = 'a' then
      exit;
  end;

  { Solicita o cancelamento pro iFood.
    Esse endpoint gera um evento CANCELLATION_REQUESTED.
    No polling, um evento será retornado em cima do mesmo reference com um
    evento de CANCELLED em caso de sucesso ou
    CANCELLATION_REQUEST_FAILED em caso de falha no cancelamento.

    spCancelar        = CANCELLATION_REQUESTED
    spCancelado       = CANCELLED
    spFalhaAoCancelar = CANCELLATION_REQUEST_FAILED

    Outro ponto importante, se ao solicitar o cancelamento, o mesmo for aceito
    O método PedidoAlterarStatus retornará True, caso contrário, retornará False.
    Ou seja, o próprio método fica aguardando o retorno do iFood. }

  if aStatus = spCancelar then
  begin
    // aStatus := spCancelar;
    repeat
      aMotivo := motivo;
      if aMotivo = '' then
        aMotivo := 'a';

    until aMotivo <> '';
    if aMotivo = 'a' then
      exit;

  {   TiFoodCancelCode = (
  crWrongAdress                  = 401,
  crWrongOrder                   = 402,
  crOrderTakingTooLong           = 403,
  crForgotVoucher                = 404,
  crWrongPayment                 = 405,
  crDidNotMeanToOrder            = 406,
  crWillNotBeInPlace             = 407,
  crChangedMind                  = 408,
  crOther                        = 409,
  crOrderWasNotDelivered         = 410,
  crRestauranteInternalIssue     = 501,
  crDuplicatedOrder              = 502,
  crItemNotAvailable             = 503,
  crRestaurantWithoutDeliveryMan = 504,
  crMenuOutOfDate                = 505,
  crOutOfDeliveryRange           = 506,
  crFake                         = 507,
  crOutOfDeliveryTime            = 508,
  crRestauranteInternalIssue2    = 509,
  crRiskArea                     = 511,
  crRestauranteOpenLater         = 512,
  crNotConfirmed                 = 902);}

    { Código do cancelamento }
    repeat
      // colocar opcao para escolher martelando nao confirmado.
      aCodigoCancel := '902';

      if aCodigoCancel = '' then
        aCodigoCancel := 'a';

    until (aCodigoCancel <> '');
    if aCodigoCancel = 'a' then
      exit
    else
      crCodeCancel := IntToCancelCodeNome(StrToIntDef(aCodigoCancel, 0));
  end;

  { O cliente pode solicitar o cancelamento do pedido. Com isso cabe o restaurante aceitar esse cancelamento ou não.
    Quando o cliente solicita o cancelamento, virá um novo registro no polling com um dos status abaixo:

    spCancelar                     = CANCELLATION_REQUESTED ou
    spClienteCancelamentoSolicitou = CONSUMER_CANCELLATION_REQUESTED

    Um detalhe importante: Esse status só será retornado na versão 3.0 do polling. E por padrão nossa classe usa a versão 2.0
    O motivo disso é que a versão 3.0 mantem o histórico no polling. Exemplo: Quando você altera o status do pedido de X para Y.
    O Polling mantem os dois registros, no caso o X e o Y. (na versão 2.0 o polling X é apagado automaticamente, ficando apenas o Y).


    Caso queira utilizar a versão 3.0 do polling. Altere a função GetVersao dentro de iFoodManager.
    Como pode ser visto nessa print https://prnt.sc/q6vxp0.

    Além disso cada vez que processar um evento novo no polling deverá chamar o ACK já que o mesmo não é automático }

  // aStatus := spClienteCancelamentoAceito;

  // aStatus := spClienteCancelamentoNegado;

  // exit;
  // A confirmação do pedido é feita automaticamente pelo iFood.
  // 2 horas após o pedido receber o status Confirmado (pode levar mais tempo)

  if MyiFood.PedidoAlterarStatus(pPedido, aStatus, aMotivo, crCodeCancel) = False
  then
    pgMenu.ActivePage := tbRetorno
  else
    ckbMonitorarClick(Self);

  mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
    MyiFood.RetornoUltReq.Retorno;

end;

procedure TfrmMenu.Botoes;
begin

  // PLACED
  // INTEGRATED
  // CONFIRMED
  // DISPATCHED
  // DELIVERED
  // CANCELLED
  // CONCLUDED

  if cdsPolling.FieldByName('code').AsString = 'PLACED' then
  begin
    btnNegar.Enabled := True;
    BtnIntegrar.Enabled := True;
    btnEmPreparo.Enabled := False;
    btnSaiu.Enabled := False;
    btnFim.Enabled := False;
  end;

  if cdsPolling.FieldByName('code').AsString = 'INTEGRATED' then
  begin
    btnNegar.Enabled := False;
    BtnIntegrar.Enabled := False;
    btnEmPreparo.Enabled := True;
    btnSaiu.Enabled := False;
    btnFim.Enabled := False;
  end;

  if cdsPolling.FieldByName('code').AsString = 'CONFIRMED' then
  begin
    btnNegar.Enabled := False;
    BtnIntegrar.Enabled := False;
    btnEmPreparo.Enabled := FALSE;
    btnSaiu.Enabled := TRUE;
    btnFim.Enabled := False;
  end;


  if cdsPolling.FieldByName('code').AsString = 'DISPATCHED' then
  begin
    btnNegar.Enabled := False;
    BtnIntegrar.Enabled := False;
    btnEmPreparo.Enabled := False;
    btnSaiu.Enabled := FALSE;
    btnFim.Enabled := TRUE;
  end;

  if (cdsPolling.FieldByName('code').AsString = 'CONCLUDED') or
    (cdsPolling.FieldByName('code').AsString = 'DELIVERED') then
  begin
    btnNegar.Enabled := False;
    BtnIntegrar.Enabled := False;
    btnEmPreparo.Enabled := False;
    btnSaiu.Enabled := False;
    btnFim.Enabled := False;
  end;

end;

procedure TfrmMenu.btnEmPreparoClick(Sender: TObject);
begin
  AlteraStatus(spConfirmado, cdsPollingcorrelationId.AsString, '');
  btnPedidoVoltarClick(self);
end;

procedure TfrmMenu.btnEventoDetalharPedidoClick(Sender: TObject);
var
  Pedido: TiFoodPedido;
  x, i: Integer;
  vDesc: Double;
begin
  if cdsPolling.IsEmpty then
    exit;

  if cdsPolling.RecordCount > 0 then
  begin
    Pedido := MyiFood.PedidoDetalhar(cdsPolling.FieldByName('correlationId')
      .AsString);
    mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
      MyiFood.RetornoUltReq.Retorno;

    if Pedido = nil then
    begin
      pgMenu.ActivePage := tbRetorno;
      exit;
    end;

    tbPedido.TabVisible := True;
    pgMenu.ActivePage := tbPedido;
    tbFila.TabVisible := False;
    rgPedidoAlterarStatus.Caption := 'Status atual: ' + cdsPolling.FieldByName
      ('code').AsString;

    Botoes;

{$REGION 'Exemplo de como adicionar mais de um pedido dentro do objeto'}
    { Nesse exemplo o pedido que estamos lendo será temporário. Porem você adicionar vários pedidos

      var
      ListaPedidos: TiFoodPedidos;
      Pedido: TiFoodPedido;
      begin
      Pedido := MyiFood.PedidoDetalhar(cdsPolling.FieldByName('correlationid').AsString);
      ListaPedidos.Add(Pedido);
      end;

      Pra ler os pedidos
      ListaPedidos.Items[x].id... }
{$ENDREGION}
    try
      with Pedido, MyiFood, mPedido.Lines do
      begin
        lblPedido.Caption := '#' + shortreference;
        if edtMerchantId.Text = '' then
          edtMerchantId.Text := merchant.shortId;
        Clear;
        Add('== PEDIDO: ' + reference + ' ==');
        Add('Numero:        ' + Id);
        Add('Numero Entrega:   ' + orderId);
        // iFood ainda não está retornando
        Add('createdAt: ' + DateTimeToStr(createdAt));
        Add('scheduled: ' + scheduled.ToString);
        Add('');
        Add('== DADOS DO RESTAURANTE ==');
        Add('id: ' + merchant.Id);
        Add('shortId: ' + merchant.shortId);
        Add('name: ' + merchant.Name);
        Add('  == ENDEREÇO ==');
        Add('  formattedAddress: ' + merchant.address.formattedAddress);
        Add('  country: ' + merchant.address.country);
        Add('  state: ' + merchant.address.state);
        Add('  city: ' + merchant.address.city);
        Add('  neighborhood: ' + merchant.address.neighborhood);
        Add('  streetName: ' + merchant.address.streetName);
        Add('  streetNumber: ' + merchant.address.streetNumber);
        Add('  postalCode: ' + merchant.address.postalCode);
        Add('');
        Add('== DADOS DE PAGAMENTO ==');
        for x := 0 to CountPayments - 1 do
        begin
          { Função que busca a imagem da forma de pagamento online }
          PedidoPagamentoImagem(payments[x].code, imgPgto.Picture);
          if CountPayments > 1 then
          begin
            if x > 0 then
              Add('');
            Add('num: ' + IntToStr(x + 1));
          end;
          Add('name: ' + FormaPagamentoToStrDesc(payments[x].Name));
          Add('code: ' + FormaPagamentoToStrAbv(payments[x].code));
          Add('value: ' + CurrToStrF(payments[x].value, ffCurrency, 2));
          if payments[x].prepaid then
            Add('prepaid: true')
          else
            Add('prepaid: false');
          Add('transaction: ' + payments[x].transaction);
          Add('changeFor: ' + CurrToStrF(payments[x].changeFor, ffCurrency, 2));
          Add('issuer: ' + payments[x].issuer);
          Add('authorizationCode: ' + payments[x].authorizationCode);
          Add('collector: ' + payments[x].collector);
          Add('externalCode: ' + payments[x].ExternalCode);
        end;
        Add('');
        Add('== DADOS DO CLIENTE ==');
        Add('id: ' + customer.Id);
        Add('uuid: ' + customer.uuid);
        Add('name: ' + customer.Name);
        Add('cpf/cnpj: ' + customer.taxPayerIdentificationNumber);
{$REGION 'Motivo do email e phone não retornar/vir em branco'}
        { https://developer.ifood.com.br/docs/mudan%C3%A7a-sobre-dados-sensiveis }
{$ENDREGION}
        Add('phone: ' + customer.phone);
        Add('email: ' + customer.email);
        Add('ordersCountOnRestaurant: ' +
          IntToStr(customer.ordersCountOnRestaurant));
        Add('');
        Add('== ENDEREÇO DE ENTREGA ==');
        Add('formattedAddress: ' + deliveryAddress.formattedAddress);
        Add('country: ' + deliveryAddress.country);
        Add('state: ' + deliveryAddress.state);
        Add('city: ' + deliveryAddress.city);
        Add('neighborhood: ' + deliveryAddress.neighborhood);
        Add('streetName: ' + deliveryAddress.streetName);
        Add('streetNumber: ' + deliveryAddress.streetNumber);
        Add('postalCode: ' + deliveryAddress.postalCode);
        Add('reference: ' + deliveryAddress.reference);
        Add('complement: ' + deliveryAddress.complement);
        Add('  == CORDENADAS ==');
        Add('  latitude:  ' + deliveryAddress.coordinates.latitude.ToString);
        Add('  longitude: ' + deliveryAddress.coordinates.longitude.ToString);
        Add('');

{$REGION 'Explicando o deliveryMethod'}
        { Disponível a partir da v3
          https://developer.ifood.com.br/v1.0/reference#orders-v3 }
{$ENDREGION}
        Add('== DADOS DA ENTREGA ==');
        Add('  id: ' + IdDeliveryToStrNome(deliveryMethod.Id));
        Add('  value: ' + CurrToStrF(deliveryMethod.value, ffCurrency, 2));
        Add('  minTime: ' + IntToStr(deliveryMethod.minTime));
        Add('  maxTime: ' + IntToStr(deliveryMethod.maxTime));
        Add('  mode: ' + TypePedidoToStrNome(deliveryMethod.mode));
        Add('  deliveredBy: ' + DeliveredByToStrNome
          (deliveryMethod.deliveredBy));
        Add('');
        Add('== MERCADORIAS ==');
        for x := 0 to CountItems - 1 do
        begin
          if CountItems > 1 then
          begin
            if x > 0 then
              Add('');
            Add('num: ' + IntToStr(x + 1));
          end;
          Add('name: ' + Items[x].Name);
          Add('quantity: ' + FloatToStr(Items[x].quantity));
          Add('price: ' + CurrToStrF(Items[x].Price, ffCurrency, 2));
          Add('subItemsPrice: ' + CurrToStrF(Items[x].subItemsPrice,
            ffCurrency, 2));
          Add('totalPrice: ' + CurrToStrF(Items[x].totalPrice, ffCurrency, 2));
          Add('discount: ' + CurrToStrF(Items[x].discount, ffCurrency, 2));
          Add('addition: ' + CurrToStrF(Items[x].addition, ffCurrency, 2));
          Add('externalCode: ' + Items[x].ExternalCode);
          Add('externalId: ' + Items[x].externalId);
          Add('observations: ' + Items[x].observations);
          if Items[x].CountSubItems > 0 then
          begin
            Add('Possui subitens: Sim');
            Add('  == SUBITENS ==');
            for i := 0 to Items[x].CountSubItems - 1 do
            begin
              if Items[x].CountSubItems > 1 then
              begin
                if x > 0 then
                  Add('');
                Add('  num: ' + IntToStr(i + 1));
              end;
              Add('  name: ' + Items[x].subItems[i].Name);
              Add('  quantity: ' + FloatToStr(Items[x].subItems[i].quantity));
              Add('  totalPrice: ' + CurrToStrF(Items[x].subItems[i].totalPrice,
                ffCurrency, 2));
              Add('  discount: ' + CurrToStrF(Items[x].subItems[i].discount,
                ffCurrency, 2));
              Add('  addition: ' + CurrToStrF(Items[x].subItems[i].addition,
                ffCurrency, 2));
              Add('  externalCode: ' + Items[x].subItems[i].ExternalCode);
            end;
          end
          else
            Add('Possui subitens: Não');
        end;
        Add('');
        Add('== LOCALIZADOR ==');
        Add('id: ' + localizer.Id);
        vDesc := 0;
        if CountBenefits > 0 then
        begin
          Add('');
          Add('== DADOS DE BENEFICIOS ==');
          for x := 0 to CountBenefits - 1 do
          begin
            vDesc := vDesc + benefits[x].value;
            if CountBenefits > 1 then
            begin
              if x > 0 then
                Add('');
              Add('num: ' + IntToStr(x + 1));
            end;
            Add('typeBenefif: ' + TypeBenefitsToStrNome
              (benefits[x].typeBenefif));
            // iFood ainda não está retornando
            Add('value: ' + CurrToStrF(benefits[x].value, ffCurrency, 2));
            Add('  == ENVOLVIDOS NO BENEFICIO ==');
            Add('  iFood: ' + CurrToStrF(benefits[x].sponsorshipValues.iFood,
              ffCurrency, 2));
            Add('  Merchant: ' +
              CurrToStrF(benefits[x].sponsorshipValues.merchant,
              ffCurrency, 2));
            Add('target: ' + TargetBenefitsToStrNome(benefits[x].target));
            Add('targetId: ' + benefits[x].targetId);
          end;
        end;
        Add('');
        Add('subtotal: ' + CurrToStrF(subtotal, ffCurrency, 2));
        // Total dos produtos
        Add('deliveryFee: ' + CurrToStrF(deliveryFee, ffCurrency, 2));
        // Frete
        Add('Total desc.: ' + CurrToStrF(vDesc, ffCurrency, 2));
        // Total Desconto/Voucher
        Add('totalPrice: ' + CurrToStrF(totalPrice, ffCurrency, 2));
        // SubTotal + Frete (desconto não é considerado)
        Add('totalPrice c/desc: ' + CurrToStrF(totalPrice - vDesc, ffCurrency,
          2)); // SubTotal + Frete - Desconto/Voucher
        Add('deliveryDateTime: ' + DateTimeToStr(deliveryDateTime));
        Add('preparationStartDateTime: ' +
          DateTimeToStr(preparationStartDateTime));
        Add('preparationTimeInSeconds: ' + IntToStr(preparationTimeInSeconds));
        Add('takeOutDateTime: ' + DateTimeToStr(takeOutDateTime));
        Add('takeOutTimeInSeconds: ' + IntToStr(takeOutTimeInSeconds));
        Add('isTest: ' + isTest.ToString);
      end;
    finally
      Pedido.Free;
    end;
  end;
end;

procedure TfrmMenu.btnEventoLimparClick(Sender: TObject);
var
  aStringList: TStringlist;
begin
  if cdsPolling.IsEmpty then
    exit;
  if cdsPolling.RecordCount > 0 then
  begin
    if ckbMonitorar.Checked then
      tPolling.Enabled := False;

    if MessageDlg
      ('Você tem certeza que deseja limpar a fila de eventos listada?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      aStringList := TStringlist.Create;
      try
        // Transforma uma coluna do dataset em um stringlist
        DataSetToStringList(cdsPolling, 'id', aStringList);

        // Envia o evento de ACK passando todos os Id's que estão no dataset atual
        if MyiFood.PedidoEventoAcknowledgment(aStringList) = False then
          pgMenu.ActivePage := tbRetorno
        else
        begin
          // Deleta do dataset os dados que já estão preenchidos
          cdsPolling.Close;
          cdsPolling.CreateDataSet;
        end;
        // Coloca o retorno do envio no memo
        mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
          MyiFood.RetornoUltReq.Retorno;
      finally
        aStringList.Free;
      end;
    end;
    if ckbMonitorar.Checked then
      ckbMonitorarClick(Self);
  end;
end;

procedure TfrmMenu.BtnIntegrarClick(Sender: TObject);
var
  Pedido: TiFoodPedido;
begin

  if cdsPollingcode.AsString = 'PLACED' then
  begin
    AlteraStatus(spIntegrado, cdsPollingcorrelationId.AsString, '');
    btnPedidoVoltarClick(self);

    if cdsPolling.RecordCount > 0 then
    begin
      Pedido := MyiFood.PedidoDetalhar(cdsPolling.FieldByName('correlationId')
        .AsString);
      BotDao.SalvarPedidoiFood(Pedido);
    end;

  end;

end;

procedure TfrmMenu.btnConfigObterAutorizacaoClick(Sender: TObject);
begin
  mToken.Lines.Text := '';
  ckbMonitorar.Checked := False;
  tPolling.Enabled := False;
  pgMenu.Visible := False;
  edtMerchantId.Visible := False;
  lblConfigMerchantId.Visible := False;
  StatusBar1.Panels[0].Text := '';

  if (Length(Trim(edtClientID.Text)) = 0) or
    (Length(Trim(edtClientSecret.Text)) = 0) or
    (Length(Trim(edtUsuario.Text)) = 0) or (Length(Trim(edtSenha.Text)) = 0)
  then
    exit;

  // Destroi o objeto para criar um novo
  if MyiFood <> nil then
    FreeAndNil(MyiFood);

  if MyiFood = nil then
  begin
    MyiFood := TiFoodManager.Create(mToken.Lines.Text, edtClientID.Text,
      edtClientSecret.Text, edtUsuario.Text, edtSenha.Text,
      edtUFFusoHorario.Text);

    if MyiFood.Configuracoes.Credenciais.Token.value <> '' then
    begin
      mToken.Lines.Text := MyiFood.Configuracoes.Credenciais.Token.value;
      StatusBar1.Panels[0].Text := 'Permissões do ClientID: ' +
        MyiFood.Configuracoes.Credenciais.Token.Permissions;
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
      pgMenu.Visible := True;
      lblConfigMerchantId.Visible := True;
      edtMerchantId.Visible := True;
      pgMenu.ActivePage := tbFila;
    end
    else
      ShowMessage(IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno);
  end;
end;

procedure TfrmMenu.btnPedidoVoltarClick(Sender: TObject);
begin
  tbFila.TabVisible := True;
  pgMenu.ActivePage := tbFila;
  tbPedido.TabVisible := False;
end;

procedure TfrmMenu.btnRestauranteAbrirClick(Sender: TObject);
var
  sId, sIdUnavailability: string;
begin
  if not(InputQuery('Fechar restaurante', 'Id do restaurante (Id Longa)', sId))
  then
    exit;

  if not(InputQuery('Fechar restaurante', 'Id Unavailability',
    sIdUnavailability)) then
    exit;

  if MyiFood.RestauranteAbrir(sId, sIdUnavailability) then
    mLoja.Lines.Text := 'O restaurante foi aberto com sucesso.'
  else
    mLoja.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
      MyiFood.RetornoUltReq.Retorno;
end;

procedure TfrmMenu.btnRestauranteFecharClick(Sender: TObject);
var
  sId, sMotivo, sMinutos: string;
begin
  if not(InputQuery('Fechar restaurante', 'Id do restaurante (Id Longa)', sId))
  then
    exit;

  if not(InputQuery('Fechar restaurante', 'Motivo', sMotivo)) then
    exit;

  if not(InputQuery('Fechar restaurante', 'Minutos', sMinutos)) then
    exit;

  if MyiFood.RestauranteFechar(sId, sMotivo, StrToIntDef(sMinutos, 15)) then
  begin
    mLoja.Lines.Text := 'O restaurante foi fechado com sucesso.';
    mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
      MyiFood.RetornoUltReq.Retorno;
  end
  else
    mLoja.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
      MyiFood.RetornoUltReq.Retorno;
end;

procedure TfrmMenu.Button1Click(Sender: TObject);
var
  ExternalCodeItem, ExternalCodeCategory, Order: string;
  sfStatus: TiFoodStatus;
  ok: Boolean;

  sResponse, sql, CAMPOESTOQUE: string;
  query: TFDQuery;

begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create
        ('Falta informar o código do restaurante no campo MerchantId');

    mCardapio.Lines.Clear;

    query := TFDQuery.Create(Self);
    query.connection := FrmServidor.Up;

    CAMPOESTOQUE := '';
    if FrmServidor.ESTOQUE = 'CONTABIL' then
      CAMPOESTOQUE := ' , PE.prde_estoque_nf AS PRD_ESTOQUE_ATUAL '
    ELSE
      CAMPOESTOQUE := ' , PE.prde_estoque AS PRD_ESTOQUE_ATUAL ';

    sql := ' SELECT EMP_CNPJ, PRD_EMPRESA, PRD_STATUS, PRD_ID, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_UN_VENDA, PRD_PRECO_VENDA, REPLACE( PRD_OBSERVACAO, ASCII_CHAR(13) || ASCII_CHAR(10), '''') as PRD_OBSERVACAO '
      + CAMPOESTOQUE;
    sql := sql +
      ' FROM TB_PRODUTO inner join TB_EMPRESA on TB_EMPRESA.emp_id = PRD_EMPRESA LEFT JOIN tb_produto_estoque PE ON PE.prde_empresa = PRD_EMPRESA AND PE.prde_produto = PRD_ID and pe.prde_local = '
      + FrmServidor.LOCALESTOQUE;
    sql := sql + ' WHERE PRD_EXPORTAR = ''S'' AND PRD_EMPRESA =  ' +
      FrmServidor.empresa;

    query.sql.Text := sql;

    query.open;

    query.First;

    while not query.Eof do
    begin

      ExternalCodeItem := query.FieldByName('PRD_ID').AsString;
      ExternalCodeCategory := query.FieldByName('PRD_GRUPO').AsString;
      Order := IntToStr(query.RecNo);
      if MyiFood.CardapioCategoriaLinkarItem(edtMerchantId.Text,
        ExternalCodeCategory, ExternalCodeItem, strtoint(Order)) then
        mCardapio.Lines.Add('Item ' + ExternalCodeItem +
          ' vinculado a categoria ' + ExternalCodeCategory + 'com sucesso')
      else
        raise Exception.Create(MyiFood.GetRetorno);

      query.next;
    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;
    end;
  end;

  query.Close;
  FreeAndNil(query);

end;

procedure TfrmMenu.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  FreeAndNil(MyiFood);
end;

procedure TfrmMenu.FormShow(Sender: TObject);
begin
  tbPedido.TabVisible := False;
  pgMenu.Visible := False;
end;

procedure TfrmMenu.tPollingTimer(Sender: TObject);
var
  aPolling: TPollings;
  x: Integer;
begin
  if ckbMonitorar.Checked then
  begin
    tPolling.Enabled := False;

{$REGION 'Exemplo Polling via dataset - Disponvível apenas a partir do Delphi XE7'}
    { Exemplo Polling via dataset - Disponvível apenas a partir do Delphi XE7
      if MyiFood.PedidoEventoPolling(cdsPolling) then
      begin
      grdEvento.Columns.ClearAndResetID;
      grdEvento.Columns.RebuildColumns;
      end; }
{$ENDREGION}
    { Polling via objeto TPolling - Disponível em qualquer versão do Delphi }
    aPolling := MyiFood.PedidoEventoPolling;
    try
      { Alimenta um dataset com os registros retornados no objeto aPolling.
        Não é necessário transportar os dados do objeto para um dataset. Aqui é
        feito dessa forma apenas para manter compatibilidade com a função citada no exemplo acima. }
      cdsPolling.Close;
      cdsPolling.CreateDataSet;
      for x := 0 to aPolling.Count - 1 do
      begin
        cdsPolling.Insert;
        cdsPollingid.AsString := aPolling.Items[x].Id;
        cdsPollingcode.AsString := StatusPedidoToStrNome
          (aPolling.Items[x].code);
        cdsPollingcorrelationId.AsString := aPolling.Items[x].correlationId;
        cdsPollingcreatedAt.AsDateTime := aPolling.Items[x].createdAt;

        // Como estou colocando em um dataset, não é possível transportar "detail" por tanto gera um Json do detail
        cdsPollingmetaData.AsString := aPolling.Items[x].metaData.ToJsonString;
        cdsPolling.Post;
      end;

      // JSON de retorno do Polling
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo) + ' - ' +
        MyiFood.RetornoUltReq.Retorno;

      // Caso o Token atual expirou, o mesmo foi renovado automaticamente. Com isso apenas atualiza o Memo
      mToken.Lines.Text := MyiFood.Configuracoes.Credenciais.Token.value;

    finally
      if aPolling <> nil then
        aPolling.Free;
      tPolling.Interval := 30000;
      // Deve ser rodado a cada 30 segundos. Menos que isso pode ser bloqueado pelo iFood
      tPolling.Enabled := True;
    end;
  end;
end;

end.
