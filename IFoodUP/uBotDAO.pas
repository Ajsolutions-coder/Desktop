unit uBotDAO;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Datasnap.DBClient,
  Data.DBXInterBase, Data.SqlExpr, Data.FMTBcd, Datasnap.Provider,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.Comp.UI, uBotConversa,
  FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.Comp.ScriptCommands,
  FireDAC.Stan.Util, FireDAC.Comp.Script,
  iFoodManager, {Controle de envio e retorno das requisições do iFood}
  iFood.Types, {Tipos padrões que foram criados para usar os End-Point's}
  iFood.Utils, {Lista de funções uteis que podem ser utilizadas}
  iFood.Polling, {Guarda informações retornadas do polling}
  iFood.Pedidos, {Guarda informações retornadas do pedido}
  iFood.Restaurante;

type
  TBotDAO = class(TDataModule)
    CN: TFDConnection;
    qry_verificaListaNegra: TFDQuery;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    qry_registrarCardapio: TFDQuery;
    qry_mostrarCardapio: TFDQuery;
    qry_registrarEndereco: TFDQuery;
    qry_mostrarEndereco: TFDQuery;
    qry_pizza: TFDQuery;
    qry_bebida: TFDQuery;
    ds_bebida: TDataSource;
    ds_pizza: TDataSource;
    qry_listaMenuPizza: TFDQuery;
    qry_listaOpcoesPizza: TFDQuery;
    qry_insereItemPedido: TFDQuery;
    qry_consultaPedido: TFDQuery;
    qry_novoPedido: TFDQuery;
    qry_removerItemPedido: TFDQuery;
    qry_atualizaPedido: TFDQuery;
    qry_somatorioPizzaGrande: TFDQuery;
    qry_somatorioPizzaMedia: TFDQuery;
    qry_retornaValor: TFDQuery;
    qry_retornaCamposItemPedido: TFDQuery;
    qry_atualizaCamposItemPedido: TFDQuery;
    qry_listaOpcoesBebidas: TFDQuery;
    qry_listaMenuBebida: TFDQuery;
    qry_blackList: TFDQuery;
    ds_blackList: TDataSource;
    qry_pedidos: TFDQuery;
    ds_pedidos: TDataSource;
    qry_itemPedido: TFDQuery;
    ds_itemPedido: TDataSource;
    qry_pedidosPEDIDO_ID: TIntegerField;
    qry_pedidosPEDIDO_CLIENTE_FONE: TStringField;
    qry_pedidosPEDIDO_STATUS: TStringField;
    qry_pedidosPEDIDO_FORMA_PGT: TStringField;
    qry_pedidosPEDIDO_VALOR_TOTAL: TSingleField;
    qry_pedidosPEDIDO_DATA: TSQLTimeStampField;
    qry_pedidosPEDIDO_OBS: TStringField;
    qry_pedidosPEDIDO_LOCALENTREGA: TStringField;
    qry_itemPedidoPEDIDO_ID: TIntegerField;
    qry_itemPedidoPEDIDO_CLIENTE_FONE: TStringField;
    qry_itemPedidoPEDIDO_STATUS: TStringField;
    qry_itemPedidoPEDIDO_FORMA_PGT: TStringField;
    qry_itemPedidoPEDIDO_VALOR_TOTAL: TSingleField;
    qry_itemPedidoPEDIDO_DATA: TSQLTimeStampField;
    qry_itemPedidoPEDIDO_OBS: TStringField;
    qry_itemPedidoPEDIDO_LOCALENTREGA: TStringField;
    qry_blackListLISTANEGRA_ID: TIntegerField;
    qry_blackListLISTANEGRA_FONE: TStringField;
    qry_grupos: TFDQuery;
    qry_gruposPGRU_EMPRESA: TIntegerField;
    qry_gruposPGRU_ID: TIntegerField;
    qry_gruposPGRU_DESCRICAO: TStringField;
    qry_gruposPGRU_EXIBIR_TOUCH: TStringField;
    qry_gruposPGRU_ORDEM_TOUCH: TIntegerField;
    qry_gruposPGRU_IMAGEM: TBlobField;
    qry_produtos: TFDQuery;
    qry_produtosPRD_ID: TIntegerField;
    qry_produtosPRD_DESCRICAO: TStringField;
    qry_produtosPRD_PRECO_VENDA: TFMTBCDField;
    qry_empresa: TFDQuery;
    qry_empresaEMP_ID: TIntegerField;
    qry_empresaEMP_FANTASIA: TStringField;
    qry_empresaEMP_RAZAO_SOCIAL: TStringField;
    qry_empresaEMP_CNPJ: TStringField;
    qry_empresaEMP_ENDERECO: TStringField;
    qry_empresaEMP_COMPLEMENTO: TStringField;
    qry_empresaEMP_NUMERO: TStringField;
    qry_empresaEMP_BAIRRO: TStringField;
    qry_empresaEMP_CEP: TStringField;
    qry_empresaEMP_TELEFONE: TStringField;
    qry_empresaEMP_CELULAR: TStringField;
    qry_empresaEMP_EMAIL: TStringField;
    qry_empresaEMP_OBSERVACAO: TStringField;
    qry_empresaCID_NOME: TStringField;
    qry_empresaEST_SIGLA: TStringField;
    qry_pedidosPEDIDO_NOME_CLIENTE: TStringField;
    qry_pizzaPIZZA_ID: TIntegerField;
    qry_pizzaPIZZA_ID_MENU: TIntegerField;
    qry_pizzaPIZZA_DESCRICAO: TStringField;
    qry_pizzaPIZZA_VALORGRANDE: TSingleField;
    qry_pizzaPIZZA_VALORMEDIA: TSingleField;
    qry_pizzaSTATUS: TStringField;
    qry_bebidaBEBIDA_ID: TIntegerField;
    qry_bebidaBEBIDA_ID_MENU: TIntegerField;
    qry_bebidaBEBIDA_DESCRICAO: TStringField;
    qry_bebidaBEBIDA_VALOR: TSingleField;
    qry_bebidaSTATUS: TStringField;
    TB_PEDIDO_VENDA_ITEM: TFDQuery;
    TB_PEDIDO_VENDA: TFDQuery;
    QryDados: TFDQuery;
    TB_SEQUENCIAL: TFDQuery;
    TB_SEQUENCIALSEQ_EMPRESA: TIntegerField;
    TB_SEQUENCIALSEQ_TABELA: TStringField;
    TB_SEQUENCIALSEQ_SEQUENCIAL: TIntegerField;
    qryDados2: TFDQuery;
    TB_PESSOA: TFDQuery;
    TB_CLIENTE: TFDQuery;
    TR: TFDTransaction;
    CreateScript: TFDScript;
    QRY_TAXA: TFDQuery;
    TB_PEDIDO_VENDA_ITEM_COMP: TFDQuery;
    TB_COMPLEMENTO: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    procedure AtualizarItemImpresso(pPedido, pItem: Integer);
    procedure ImprimirItensPedido(pPedido: Integer);
    procedure RatearTxServicoPedidoItem(pPedido: Integer; pValor: Currency);
    procedure CorrigeRateio(pPedido: Integer);
    function waPedidoWeb(PedidoVenda, idpessoa, empresa: Integer;
      situacao: string): String;
    function GetStrNumber(const S: string): string;
    procedure ImprimirPedido(pPedido: Integer);

    { Private declarations }
  public
    { Public declarations }
    procedure SalvarPedidoiFood(Pedido: TiFoodPedido);
    function verificaListaNegra(Telefone: String): Boolean;
    procedure RegistrarCardapio(vFileStream: TMemoryStream);
    procedure RegistrarEndereco(vFileStream: TMemoryStream);
    function MostrarCardapio: TMemoryStream;
    function MostrarEndereco: TMemoryStream;
    function ListaMenuPizza: String;
    function ListaMenuBebida: String;
    function ListaOpcoesPizza: TStringList;
    function ListaOpcoesBebidas: TStringList;
    procedure InsereItemPedido(vItem: Integer; vIDPedido: Integer;
      vIDItem: Integer; vValorItem: Currency; vTipoItem: string = '';
      vDoisSabores: string = ''; ObsItem: string = '');
    function revisarPedido(vIDPedido: Integer; vData: TDate;
      vIDCliente: string): string;
    function ConsultaPedido(vData: TDate; vIDCliente: string): Integer;
    function novoPedido(vData: TDate; vIDCliente: string;
      vNomeCliente: string): Integer;
    function preparaRemocaoItemPedido(vIDPedidoRemove: Integer; vData: TDate;
      vIDCliente: string): TStringList;
    procedure confirmaRemocaoItemPedido(vIDItem: string);
    function listaItensParaRemocaoPedido(vIDPedidoListaRemocaoItem: Integer;
      vData: TDate; vIDCliente: string): string;
    procedure atualizaPedido(vIDPedido: Integer; vEndereco: string;
      vFormaPGT: string; vOBSPedido: string; vIDContato: string; vData: TDate);
    function verificaValorPizza(vTipoItemValor: string; vIDItemValor: Integer;
      vValorItem: Currency): Currency;
    function verificaValorBebida(vTipoItemValor: string; vIDItemValor: Integer;
      vValorItem: Currency): Currency;
    procedure AtualizaCamposItemPedido(vIDSabores: Integer; vData: TDate;
      vIDCliente: string; vItemMaiorValor: Currency; vTipoItem: string);
    procedure CancelaItemDUO(vItemPedido_idSabores: Integer);
    function verificaStatusPedido(vIDPedido: Integer): Boolean;
    function ListaMenuPizzaDivide: String;
    procedure SalvarPedidoUP(id: Integer);
    procedure SalvarPedidoWeb;
  end;

var
  BotDAO: TBotDAO;

implementation

uses
  Vcl.Forms, uTInject.Emoticons, Vcl.Imaging.jpeg, Vcl.ExtCtrls,
  System.NetEncoding, u_principal, Vcl.StdCtrls, Vcl.Dialogs, FrmPrincipalDS,
  UDMGeradorRelatorios, UDMBase, UClassGlobal, UGeradorRelatorio;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TBotDAO.AtualizaCamposItemPedido(vIDSabores: Integer; vData: TDate;
  vIDCliente: string; vItemMaiorValor: Currency; vTipoItem: string);
var
  nomeDUO: string;
begin
  if vTipoItem <> 'Bebida' then
  begin
    with qry_retornaCamposItemPedido do
    begin
      close;
      sql.clear;
      sql.add('SELECT * FROM tbl_pedido as A_P INNER JOIN tbl_itemPedido as A_IP ON A_P.pedido_id = A_IP.itemPedido_pedido_id '
        + ' INNER JOIN tbl_pizza AS A_PI ON A_IP.itemPedido_item_id = A_PI.pizza_id_menu WHERE  '
        + ' A_IP.itemPedido_idSabores = :itemPedido_idSabores AND A_P.pedido_cliente_fone = :pedido_cliente_fone AND   '
        + ' A_P.pedido_data = :pedido_data AND PEDIDO_STATUS <> ''F'' AND itemPedido_doisSabores = ''MEIO À MEIO'' ');
      params.paramByName('itemPedido_idSabores').value := vIDSabores;
      params.paramByName('pedido_cliente_fone').value := vIDCliente;
      params.paramByName('pedido_data').asDate := vData;

      open;
      first;
      while not eof do
      begin
        nomeDUO := qry_retornaCamposItemPedido.fieldByName('pizza_descricao')
          .value + ' + ' + nomeDUO;
        next;
      end;
    end;

    if qry_retornaCamposItemPedido.IsEmpty = false then
    begin
      with qry_atualizaCamposItemPedido do
      begin
        close;
        sql.clear;
        sql.add('UPDATE tbl_itemPedido SET itemPedido_concatenado = :itemPedido_concatenado, '
          + ' itemPedido_maiorValor = :itemPedido_maiorValor WHERE itemPedido_pedido_id = :itemPedido_pedido_id AND itemPedido_idSabores = :itemPedido_idSabores AND itemPedido_doisSabores = ''MEIO À MEIO'' ');
        params.paramByName('itemPedido_pedido_id').value :=
          qry_retornaCamposItemPedido.fieldByName('pedido_id').value;
        params.paramByName('itemPedido_concatenado').value :=
          copy(nomeDUO, 0, length(nomeDUO) - 2);
        params.paramByName('itemPedido_maiorValor').value := vItemMaiorValor;
        params.paramByName('itemPedido_idSabores').value := vIDSabores;
        TR.StartTransaction;
        execSQL;
        TR.Commit;
        CN.Commit;

      end;

      QryDados.close;
      QryDados.sql.clear;
      QryDados.sql.add
        ('DELETE FROM tbl_itemPedido WHERE itemPedido_pedido_id = ' +
        qry_retornaCamposItemPedido.fieldByName('pedido_id').asstring +
        ' and ITEMPEDIDO_DOISSABORES <> '''' and ITEMPEDIDO_OBS = '''' and ITEMPEDIDO_IDSABORES = '
        + IntToStr(vIDSabores));
      TR.StartTransaction;
      QryDados.execSQL;
      TR.Commit;
      CN.Commit;
    end;
  end;
end;

procedure TBotDAO.atualizaPedido(vIDPedido: Integer; vEndereco: string;
  vFormaPGT: string; vOBSPedido: string; vIDContato: string; vData: TDate);
var
  totalItensPizza, totalItensBebidas, totalItemPedido: Currency;
begin
  totalItensPizza := 0;
  totalItensBebidas := 0;
  totalItemPedido := 0;

  with qry_somatorioPizzaGrande do
  begin
    close;
    sql.clear;
    sql.add('SELECT A_IP.itemPedido_idSabores, A_IP.itemPedido_maiorValor FROM tbl_pedido as A_P  '
      + ' INNER JOIN tbl_itemPedido as A_IP ON A_P.pedido_id = A_IP.itemPedido_pedido_id              '
      + ' WHERE A_P.pedido_id = :pedido_id AND A_P.pedido_cliente_fone = :pedido_cliente_fone AND     '
      + ' A_P.pedido_data = :pedido_data GROUP BY A_IP.itemPedido_idSabores, A_IP.itemPedido_maiorValor ORDER BY A_IP.itemPedido_idSabores ASC');
    params.paramByName('pedido_id').value := vIDPedido;
    params.paramByName('pedido_cliente_fone').value := vIDContato;
    params.paramByName('pedido_data').asDate := vData;
    open;
    first;
    while not eof do
    begin
      totalItemPedido := totalItemPedido +
        fieldByName('itemPedido_maiorValor').value;
      next;
    end;
  end;

  // Grava pedido
  with qry_atualizaPedido do
  begin
    close;
    sql.clear;
    sql.add('UPDATE tbl_pedido SET                ' +
      ' pedido_localEntrega = :pedido_localEntrega, ' +
      ' pedido_forma_pgt    = :pedido_forma_pgt,    ' +
      ' pedido_valor_total  = :pedido_valor_total,  ' +
      ' pedido_obs          = :pedido_obs,          ' +
      ' pedido_status       = :pedido_status        ' +
      ' WHERE pedido_id = :pedido_id');

    params.paramByName('pedido_localEntrega').value := vEndereco;
    params.paramByName('pedido_forma_pgt').value := vFormaPGT;
    params.paramByName('pedido_valor_total').value := totalItemPedido;
    params.paramByName('pedido_obs').value := vOBSPedido;
    params.paramByName('pedido_id').value := vIDPedido;
    params.paramByName('pedido_status').value := 'F';
    // Pedido foi finalizado pelo cliente
    TR.StartTransaction;
    execSQL;
    TR.Commit;
    CN.Commit;
    // grava base dados UP
  end;

  BotDAO.SalvarPedidoUP(vIDPedido);

end;

procedure TBotDAO.CancelaItemDUO(vItemPedido_idSabores: Integer);
begin
  with qry_removerItemPedido do
  begin
    close;
    sql.clear;
    sql.add('DELETE FROM tbl_itemPedido WHERE itemPedido_idSabores = :itemPedido_idSabores');
    params.paramByName('itemPedido_idSabores').value := vItemPedido_idSabores;
    TR.StartTransaction;
    execSQL;
    TR.Commit;
    CN.Commit;
  end;
end;

procedure TBotDAO.confirmaRemocaoItemPedido(vIDItem: string);
begin
  with qry_removerItemPedido do
  begin
    close;
    sql.clear;
    sql.add('DELETE FROM tbl_itemPedido WHERE itemPedido_idSabores = :itemPedido_id');
    params.paramByName('itemPedido_id').value := vIDItem.ToInteger;
    TR.StartTransaction;
    execSQL;
    TR.Commit;
    CN.Commit;
  end;
end;

function TBotDAO.ConsultaPedido(vData: TDate; vIDCliente: string): Integer;
begin
  with qry_consultaPedido do
  begin
    close;
    sql.clear;
    sql.add('SELECT * FROM tbl_pedido WHERE pedido_cliente_fone = :pedido_cliente_fone AND pedido_data = :pedido_data AND pedido_status <> ''F'' ');
    params.paramByName('pedido_cliente_fone').value := vIDCliente;
    params.paramByName('pedido_data').asDate := vData;
    open;
  end;

  if (qry_consultaPedido.RecordCount > 0) then
    if qry_consultaPedido.fieldByName('pedido_id').isnull then
      result := 1
    else
      result := qry_consultaPedido.fieldByName('pedido_id').value;
end;

procedure TBotDAO.DataModuleCreate(Sender: TObject);
begin
  try

    CN.Connected := false;
    CN.params.clear;
    CN.params.add('CharacterSet=WIN1252');
    CN.params.add('Port=' + FrmServidor.Edit4.Text);

    if FrmServidor.Edit1.Text = '' then
      CN.params.Database := FrmServidor.edtDBUP.Text
    else
      CN.params.Database := FrmServidor.Edit1.Text + ':' +
        FrmServidor.edtDBUP.Text;

    CN.params.UserName := FrmServidor.Edit5.Text;
    CN.params.Password := FrmServidor.Edit6.Text;
    CN.params.DriverID := 'FB';
    CN.Connected := true;

    with qry_bebida do
    begin
      close;
      sql.clear;
      sql.add('SELECT * FROM tbl_bebida');
      open;
    end;

    with qry_pizza do
    begin
      close;
      sql.clear;
      sql.add('SELECT * FROM tbl_pizza');
      open;
    end;

  except
    on e: exception do
    begin
      if CreateScript.ExecuteAll then
        showMessage(' Base de dados atualizada com sucesso...')
      else
        showMessage('Instale o Firebird ou configure corretamente. ' +
          e.Message);
    end;

  end;
end;

procedure TBotDAO.InsereItemPedido(vItem: Integer; vIDPedido: Integer;
  vIDItem: Integer; vValorItem: Currency; vTipoItem: string = '';
  vDoisSabores: string = ''; ObsItem: string = '');
var
  id, id_produto: Integer;
  valorcomplementos: real;
  complementos: string;
begin
  valorcomplementos := 0;
  complementos := '';
  with qry_insereItemPedido do
  begin
    close;
    sql.clear;
    sql.add('SELECT coalesce(MAX(itempedido_id), 1) + 1 as pedido_id FROM tbl_itemPedido');
    open;
    id := fieldByName('pedido_id').value;
    close;

    if vTipoItem = 'Bebida' then
    begin
      close;
      sql.clear;
      sql.add('select b.bebida_id from tbl_bebida b where b.bebida_id_menu = ' +
        IntToStr(vItem));
      open;
      id_produto := fieldByName('bebida_id').value;
    end
    else
    begin
      close;
      sql.clear;
      sql.add('select b.pizza_id from tbl_pizza b where b.pizza_id_menu = ' +
        IntToStr(vItem));
      open;
      id_produto := fieldByName('pizza_id').value;
    end;

    try
      BotDAO.QryDados.close;
      BotDAO.QryDados.sql.Text := 'select * ';
      BotDAO.QryDados.sql.add
        ('  from TB_PROD_COMPLEMENTO inner join tb_complemento on tb_complemento.com_id ');
      BotDAO.QryDados.sql.add
        ('   = TB_PROD_COMPLEMENTO.pco_complemento inner join tb_produto on             ');
      BotDAO.QryDados.sql.add
        ('    tb_produto.prd_id = TB_PROD_COMPLEMENTO.pco_produto                      ');
      BotDAO.QryDados.sql.add('    where tb_produto.PRD_ID = ' +
        IntToStr(id_produto) +
        ' and tb_complemento.COM_STATUS = ''A'' and tb_complemento.COM_id in (');
      BotDAO.QryDados.sql.add(ObsItem + ')');
      BotDAO.QryDados.open;

      // ShowMessage(BotDAO.QryDados.SQL.Text);

      if not BotDAO.QryDados.IsEmpty then
      begin

        while not BotDAO.QryDados.eof do
        begin
          if BotDAO.QryDados.fieldByName('COM_TIPO').value = 'A' then
          begin
            valorcomplementos := valorcomplementos + BotDAO.QryDados.fieldByName
              ('COM_VALOR').value;

            if complementos = '' then
              complementos := '+ ' + BotDAO.QryDados.fieldByName
                ('COM_DESCRICAO').asstring
            else
              complementos := complementos + ' + ' + BotDAO.QryDados.fieldByName
                ('COM_DESCRICAO').asstring;
          end
          else if BotDAO.QryDados.fieldByName('COM_TIPO').value = 'R' then
          begin
            valorcomplementos := valorcomplementos - BotDAO.QryDados.fieldByName
              ('COM_VALOR').value;

            if complementos = '' then
              complementos := '- ' + BotDAO.QryDados.fieldByName
                ('COM_DESCRICAO').asstring
            else
              complementos := complementos + ' - ' + BotDAO.QryDados.fieldByName
                ('COM_DESCRICAO').asstring;
          end;

          BotDAO.QryDados.next;
        end;

        close;
        sql.clear;
        sql.add('INSERT INTO tbl_itemPedido ' +
          '(  ITEMPEDIDO_ID, itemPedido_pedido_id,   itemPedido_item_id,  itemPedido_item_tipo,  itemPedido_doisSabores,  itemPedido_idSabores,  itemPedido_maiorValor, ITEMPEDIDO_ID_UP, ITEMPEDIDO_ACRES, ITEMPEDIDO_OBS) VALUES '
          + '( ' + IntToStr(id) +
          ', :itemPedido_pedido_id,  :itemPedido_item_id, :itemPedido_item_tipo, :itemPedido_doisSabores, :itemPedido_idSabores, :itemPedido_maiorValor, :idup, :ITEMPEDIDO_ACRES, :ITEMPEDIDO_OBS)');
        params.paramByName('itemPedido_pedido_id').value := vIDPedido;
        params.paramByName('itemPedido_item_id').value := vItem;
        params.paramByName('itemPedido_item_tipo').value := vTipoItem;
        params.paramByName('itemPedido_doisSabores').value := vDoisSabores;
        params.paramByName('itemPedido_idSabores').value := vIDItem;
        params.paramByName('itemPedido_maiorValor').value := vValorItem +
          valorcomplementos;
        params.paramByName('idup').value := id_produto;
        params.paramByName('ITEMPEDIDO_ACRES').value := ObsItem;
        params.paramByName('ITEMPEDIDO_OBS').value := complementos;
        // qry_retornaValor.FieldByName(myField).Value;
        TR.StartTransaction;
        execSQL;
        TR.Commit;
        CN.Commit;
      end
      else
      begin
        close;
        sql.clear;
        sql.add('INSERT INTO tbl_itemPedido ' +
          '(  ITEMPEDIDO_ID, itemPedido_pedido_id,   itemPedido_item_id,  itemPedido_item_tipo,  itemPedido_doisSabores,  itemPedido_idSabores,  itemPedido_maiorValor, ITEMPEDIDO_ID_UP, ITEMPEDIDO_OBS) VALUES '
          + '( ' + IntToStr(id) +
          ', :itemPedido_pedido_id,  :itemPedido_item_id, :itemPedido_item_tipo, :itemPedido_doisSabores, :itemPedido_idSabores, :itemPedido_maiorValor, :idup, :ITEMPEDIDO_OBS)');
        params.paramByName('itemPedido_pedido_id').value := vIDPedido;
        params.paramByName('itemPedido_item_id').value := vItem;
        params.paramByName('itemPedido_item_tipo').value := vTipoItem;
        params.paramByName('itemPedido_doisSabores').value := vDoisSabores;
        params.paramByName('itemPedido_idSabores').value := vIDItem;
        params.paramByName('itemPedido_maiorValor').value := vValorItem;
        params.paramByName('idup').value := id_produto;
        params.paramByName('ITEMPEDIDO_OBS').value := ObsItem;

        // qry_retornaValor.FieldByName(myField).Value;
        TR.StartTransaction;
        execSQL;
        TR.Commit;
      end;

    except
      close;
      sql.clear;
      sql.add('INSERT INTO tbl_itemPedido ' +
        '(  ITEMPEDIDO_ID, itemPedido_pedido_id,   itemPedido_item_id,  itemPedido_item_tipo,  itemPedido_doisSabores,  itemPedido_idSabores,  itemPedido_maiorValor, ITEMPEDIDO_ID_UP, ITEMPEDIDO_OBS) VALUES '
        + '( ' + IntToStr(id) +
        ', :itemPedido_pedido_id,  :itemPedido_item_id, :itemPedido_item_tipo, :itemPedido_doisSabores, :itemPedido_idSabores, :itemPedido_maiorValor, :idup, :ITEMPEDIDO_OBS)');
      params.paramByName('itemPedido_pedido_id').value := vIDPedido;
      params.paramByName('itemPedido_item_id').value := vItem;
      params.paramByName('itemPedido_item_tipo').value := vTipoItem;
      params.paramByName('itemPedido_doisSabores').value := vDoisSabores;
      params.paramByName('itemPedido_idSabores').value := vIDItem;
      params.paramByName('itemPedido_maiorValor').value := vValorItem;
      params.paramByName('idup').value := id_produto;
      params.paramByName('ITEMPEDIDO_OBS').value := ObsItem;

      // qry_retornaValor.FieldByName(myField).Value;
      TR.StartTransaction;
      execSQL;
      TR.Commit;
      CN.Commit;
    end;

  end;
end;

function TBotDAO.listaItensParaRemocaoPedido(vIDPedidoListaRemocaoItem: Integer;
  vData: TDate; vIDCliente: string): string;
var
  valorTotal, valortaxa: Currency;
  qry_revisarPedido: TFDQuery;
  qry_revisarPedidoDUO: TFDQuery;
  QRY_TAXA: TFDQuery;
begin

  qry_revisarPedido := TFDQuery.Create(self);
  qry_revisarPedidoDUO := TFDQuery.Create(self);
  qry_revisarPedido.Connection := CN;
  qry_revisarPedidoDUO.Connection := CN;

  QRY_TAXA := TFDQuery.Create(self);
  QRY_TAXA.Connection := CN;

  // Revisando pedidos simples
  with qry_revisarPedido do
  begin
    close;
    sql.clear;
    sql.add('SELECT * FROM tbl_pedido as A_P INNER JOIN tbl_itemPedido as A_IP ON A_P.pedido_id = A_IP.itemPedido_pedido_id  '
      + ' INNER JOIN tbl_pizza AS A_PI ON A_IP.itemPedido_item_id = A_PI.pizza_id_menu '
      + ' WHERE A_P.pedido_id = :pedido_id AND A_P.pedido_cliente_fone = :pedido_cliente_fone AND A_P.pedido_data = :pedido_data '
      + ' AND A_IP.itemPedido_concatenado is null ORDER BY itemPedido_idSabores ASC');
    params.paramByName('pedido_id').value := vIDPedidoListaRemocaoItem;
    params.paramByName('pedido_cliente_fone').value := vIDCliente;
    params.paramByName('pedido_data').asDate := vData;
    open;

    if IsEmpty = false then
    begin
      first;
      while not eof do
      begin
        result := result + 'CÓDIGO: ' + '*' +
          fieldByName('itemPedido_idSabores').asstring + '*' + ' ' +
          fieldByName('pizza_descricao').asstring;

        if fieldByName('itemPedido_item_tipo').value = 'Grande' then
        begin
          result := result + ' ' + formatFloat('R$ #,##0.00',
            fieldByName('ITEMPEDIDO_MAIORVALOR').value) + '\n\n';
          valorTotal := valorTotal + fieldByName('ITEMPEDIDO_MAIORVALOR').value;
        end
        else
        begin
          result := result + ' ' + formatFloat('R$ #,##0.00',
            fieldByName('ITEMPEDIDO_MAIORVALOR').value) + '\n\n';
          valorTotal := valorTotal + fieldByName('ITEMPEDIDO_MAIORVALOR').value;
        end;

        next;
      end;
    end;
    close;
    free;
  end;

  // Revisando pedidos meio à meio
  with qry_revisarPedidoDUO do
  begin
    close;
    sql.clear;
    sql.add('SELECT itemPedido_idSabores, itemPedido_doisSabores, itemPedido_concatenado, itemPedido_maiorValor FROM tbl_pedido as A_P '
      + ' INNER JOIN tbl_itemPedido as A_IP ON A_P.pedido_id = A_IP.itemPedido_pedido_id WHERE A_P.pedido_id = :pedido_id                  '
      + ' AND A_P.pedido_cliente_fone = :pedido_cliente_fone AND A_P.pedido_data = :pedido_data AND itemPedido_doisSabores <> ''''         '
      + ' GROUP BY itemPedido_idSabores, itemPedido_doisSabores, itemPedido_concatenado, itemPedido_maiorValor');
    params.paramByName('pedido_id').value := vIDPedidoListaRemocaoItem;
    params.paramByName('pedido_cliente_fone').value := vIDCliente;
    params.paramByName('pedido_data').asDate := vData;
    open;

    if IsEmpty = false then
    begin
      first;
      while not eof do
      begin
        result := result + '*' + fieldByName('itemPedido_idSabores').asstring +
          '*' + ' ' + fieldByName('itemPedido_concatenado').asstring + ' - ' +
          formatFloat('R$ #,##0.00', fieldByName('itemPedido_maiorValor')
          .value) + '\n\n';

        valorTotal := valorTotal + fieldByName('itemPedido_maiorValor').value;

        next;
      end;
    end;
    close;
    free;
  end;

  QRY_TAXA.close;
  QRY_TAXA.sql.clear;
  QRY_TAXA.sql.add('SELECT * FROM TB_MESA_CONF');
  QRY_TAXA.open;

  valortaxa := 0;

  if QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring = 'P' then
    if QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0 then
    BEGIN
      valortaxa := valorTotal * QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO')
        .value / 100;

      result := result + '\n' + TInjectEmoticons.Dinheiro +
        formatFloat(' *SUB TOTAL* R$ #,##0.00', valorTotal);

      if true then

        result := result + '\n' + TInjectEmoticons.Dinheiro +
          formatFloat(' *TAXA ENTREGA* R$ #,##0.00', valortaxa);

    END;

  if QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring = 'V' then
    if QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0 then
    BEGIN
      valortaxa := QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value;

      result := result + '\n' + TInjectEmoticons.Dinheiro +
        formatFloat(' *SUB TOTAL* R$ #,##0.00', valorTotal);

      result := result + '\n' + TInjectEmoticons.Dinheiro +
        formatFloat(' *TAXA ENTREGA* R$ #,##0.00', valortaxa);
    END;

  result := result + '\n' + TInjectEmoticons.Dinheiro +
    formatFloat(' *TOTAL* R$ #,##0.00', valorTotal + valortaxa);

  qry_empresa.close;
  qry_empresa.open;
  if (valortaxa = 0) and (qry_empresaEMP_RAZAO_SOCIAL.asstring = 'ZE PILEQUE')
  then
  begin
    result := result + '\n *Taxa de Entrega*: ' + TInjectEmoticons.Dinheiro +
      '*R$3,00* DENTRO DO BURITIS, *R$5,00* BAIRROS VIZINHOS E *R$10,00* OUTROS BAIRROS';
  end;

end;

procedure TBotDAO.RegistrarCardapio(vFileStream: TMemoryStream);
begin
  with qry_registrarCardapio do
  begin
    close;
    qry_registrarCardapio.sql.Text := 'select * from tbl_cardapio ';
    open;

    if RecordCount > 0 then
    begin
      sql.clear;
      sql.add('UPDATE tbl_cardapio SET cardapio_imagem = :file WHERE cardapio_id = 1');

      params.paramByName('file').LoadFromStream(vFileStream, ftBlob);

      TR.StartTransaction;
      execSQL;
      TR.Commit;
      CN.Commit;
    end
    else
    begin
      sql.clear;
      sql.add('INSERT INTO TBL_CARDAPIO (CARDAPIO_ID, CARDAPIO_IMAGEM) VALUES (1,:file)');
      params.paramByName('file').LoadFromStream(vFileStream, ftBlob);
      TR.StartTransaction;
      execSQL;
      TR.Commit;
      CN.Commit;
    end;
  end;
end;

procedure TBotDAO.RegistrarEndereco(vFileStream: TMemoryStream);
begin
  with qry_registrarEndereco do
  begin
    close;
    sql.clear;
    sql.add('UPDATE tbl_endereco SET endereco_imagem = :file WHERE endereco_id = 1');
    params.paramByName('file').LoadFromStream(vFileStream, ftBlob);
    TR.StartTransaction;
    execSQL;
    TR.Commit;
    CN.Commit;
  end;
end;

function TBotDAO.preparaRemocaoItemPedido(vIDPedidoRemove: Integer;
  vData: TDate; vIDCliente: string): TStringList;
var
  AItem: TStringList;
  qry_revisarPedido: TFDQuery;
begin
  AItem := TStringList.Create;
  qry_revisarPedido := TFDQuery.Create(self);
  qry_revisarPedido.Connection := CN;

  with qry_revisarPedido do
  begin
    close;
    sql.clear;
    sql.add('SELECT A_IP.itemPedido_idSabores FROM tbl_pedido as A_P INNER JOIN tbl_itemPedido as A_IP ON A_P.pedido_id = A_IP.itemPedido_pedido_id '
      + ' WHERE A_P.pedido_id = :pedido_id AND A_P.pedido_cliente_fone = :pedido_cliente_fone AND A_P.pedido_data = :pedido_data                        '
      + ' GROUP BY A_IP.itemPedido_idSabores ORDER BY A_IP.itemPedido_idSabores ASC');
    params.paramByName('pedido_id').value := vIDPedidoRemove;
    params.paramByName('pedido_cliente_fone').value := vIDCliente;
    params.paramByName('pedido_data').asDate := vData;
    open;
  end;

  qry_revisarPedido.first;

  if qry_revisarPedido.IsEmpty = false then
  begin
    while not qry_revisarPedido.eof do
    begin
      AItem.add(qry_revisarPedido.fieldByName('itemPedido_idSabores').asstring);
      qry_revisarPedido.next;
    end;
    result := AItem;
  end;
end;

function TBotDAO.revisarPedido(vIDPedido: Integer; vData: TDate;
  vIDCliente: string): string;
var
  valorTotal, valortaxa, acrescimos, retiradas: Currency;
  qry_revisarPedido: TFDQuery;
  qry_revisarPedidoBebida: TFDQuery;
  qry_revisarPedidoDUO: TFDQuery;
  QRY_TAXA: TFDQuery;
begin
  valorTotal := 0;

  // Criando as querys
  qry_revisarPedido := TFDQuery.Create(self);
  qry_revisarPedidoBebida := TFDQuery.Create(self);
  qry_revisarPedidoDUO := TFDQuery.Create(self);
  qry_revisarPedido.Connection := CN;
  qry_revisarPedidoBebida.Connection := CN;
  qry_revisarPedidoDUO.Connection := CN;

  QRY_TAXA := TFDQuery.Create(self);
  QRY_TAXA.Connection := CN;

  // Revisando pedidos simples
  // Pizzas
  with qry_revisarPedido do
  begin
    close;
    sql.clear;
    sql.add('SELECT * FROM tbl_pedido as A_P INNER JOIN tbl_itemPedido as A_IP ON A_P.pedido_id = A_IP.itemPedido_pedido_id     '
      + ' INNER JOIN tbl_pizza AS A_PI ON A_IP.itemPedido_item_id = A_PI.pizza_id_menu WHERE                                        '
      + ' (A_P.pedido_id = :pedido_id AND A_IP.itemPedido_item_tipo = ''Grande'' AND itemPedido_doisSabores <> ''MEIO À MEIO'') OR  '
      + ' (A_P.pedido_id = :pedido_id AND A_IP.itemPedido_item_tipo = ''Média'' AND  itemPedido_doisSabores <> ''MEIO À MEIO'')     '
      + ' ORDER BY A_IP.itemPedido_idSabores ASC');
    params.paramByName('pedido_id').value := vIDPedido;
    open;

    if IsEmpty = false then
    begin
      first;
      while not eof do
      begin
        result := result + ' *' + fieldByName('itemPedido_idSabores').asstring +
          '* ' + fieldByName('pizza_descricao').asstring;

        if fieldByName('itemPedido_item_tipo').value = 'Grande' then
        begin
          result := result + ' - ' + formatFloat('R$ #,##0.00',
            fieldByName('ITEMPEDIDO_MAIORVALOR').value) + '\n';
          valorTotal := valorTotal + fieldByName('ITEMPEDIDO_MAIORVALOR').value;
        end
        else
        begin
          result := result + ' - ' + formatFloat('R$ #,##0.00',
            fieldByName('ITEMPEDIDO_MAIORVALOR').value) + '\n';
          valorTotal := valorTotal + fieldByName('ITEMPEDIDO_MAIORVALOR').value;
        end;

        if (fieldByName('ITEMPEDIDO_OBS').asstring <> '') and
          (uppercase((trim(fieldByName('ITEMPEDIDO_OBS').asstring))) <> 'OK')
        then
          result := result + ' (' + fieldByName('ITEMPEDIDO_OBS').value + ')';

        result := result + '\n\n';
        qry_revisarPedido.next;
      end;
    end;
    close;
    free;
  end;

  // Revisando pedidos simples
  // Bebidas
  with qry_revisarPedidoBebida do
  begin
    close;
    sql.clear;
    sql.add('SELECT * FROM tbl_pedido as A_P INNER JOIN tbl_itemPedido as A_IP ON A_P.pedido_id = A_IP.itemPedido_pedido_id '
      + ' INNER JOIN tbl_bebida AS A_B ON A_IP.itemPedido_item_id = A_B.bebida_id_menu                                          '
      + ' WHERE A_P.pedido_id = :pedido_id AND A_P.pedido_cliente_fone = :pedido_cliente_fone AND                               '
      + ' A_P.pedido_data = :pedido_data AND A_IP.itemPedido_item_tipo = ''Bebida''     '
      + ' ORDER BY A_IP.itemPedido_idSabores ASC');
    params.paramByName('pedido_id').value := vIDPedido;
    params.paramByName('pedido_cliente_fone').value := vIDCliente;
    params.paramByName('pedido_data').asDate := vData;
    open;
    // ShowMessage(sql.Text);

    if IsEmpty = false then
    begin
      first;
      while not eof do
      begin
        result := result + ' *' + fieldByName('itemPedido_idSabores').asstring +
          '* ' + ' ' + fieldByName('bebida_descricao').asstring + ' - ' +
          formatFloat('R$ #,##0.00', fieldByName('bebida_valor').value)
          + '\n\n';
        valorTotal := valorTotal + fieldByName('bebida_valor').value;

        next;
      end;
    end;
    close;
    free;
  end;

  // Revisando pedidos DUO(meio à meio)
  with qry_revisarPedidoDUO do
  begin
    close;
    sql.clear;
    sql.add('SELECT itemPedido_idSabores, itemPedido_doisSabores, itemPedido_concatenado, itemPedido_maiorValor FROM tbl_pedido as A_P '
      + ' INNER JOIN tbl_itemPedido as A_IP ON A_P.pedido_id = A_IP.itemPedido_pedido_id WHERE A_P.pedido_id = :pedido_id                  '
      + ' AND A_P.pedido_cliente_fone = :pedido_cliente_fone AND A_P.pedido_data = :pedido_data AND itemPedido_doisSabores <> ''''         '
      + ' GROUP BY itemPedido_idSabores, itemPedido_doisSabores, itemPedido_concatenado, itemPedido_maiorValor ORDER BY itemPedido_idSabores ASC');
    params.paramByName('pedido_id').value := vIDPedido;
    params.paramByName('pedido_cliente_fone').value := vIDCliente;
    params.paramByName('pedido_data').asDate := vData;
    open;

    first;
    if IsEmpty = false then
    begin
      while not eof do
      begin
        result := result + ' *' + fieldByName('itemPedido_idSabores').asstring +
          '* ' + ' ' + fieldByName('itemPedido_concatenado').asstring + ' - ' +
          formatFloat('R$ #,##0.00', fieldByName('itemPedido_maiorValor')
          .value) + '\n\n';

        valorTotal := valorTotal + fieldByName('itemPedido_maiorValor').value;

        next;
      end;
    end;
    close;
    free;
  end;

  QRY_TAXA.close;
  QRY_TAXA.sql.clear;
  QRY_TAXA.sql.add('SELECT * FROM TB_MESA_CONF');
  QRY_TAXA.open;

  valortaxa := 0;

  if QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring = 'P' then
    if QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0 then
    BEGIN
      valortaxa := valorTotal * QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO')
        .value / 100;

      result := result + '\n' + TInjectEmoticons.Dinheiro +
        formatFloat(' *SUB TOTAL* R$ #,##0.00', valorTotal);

      result := result + '\n' + TInjectEmoticons.Dinheiro +
        formatFloat(' *TAXA ENTREGA* R$ #,##0.00', valortaxa);
    END;

  if QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring = 'V' then
    if QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0 then
    BEGIN
      valortaxa := QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value;

      result := result + '\n' + TInjectEmoticons.Dinheiro +
        formatFloat(' *SUB TOTAL* R$ #,##0.00', valorTotal);

      result := result + '\n' + TInjectEmoticons.Dinheiro +
        formatFloat(' *TAXA ENTREGA* R$ #,##0.00', valortaxa);
    END;

  result := result + '\n' + TInjectEmoticons.Dinheiro +
    formatFloat(' *TOTAL* R$ #,##0.00', valorTotal + valortaxa);

  qry_empresa.close;
  qry_empresa.open;
  if (valortaxa = 0) and (qry_empresaEMP_RAZAO_SOCIAL.asstring = 'ZE PILEQUE')
  then
  begin
    result := result + '\n *Taxa de Entrega*: ' + TInjectEmoticons.Dinheiro +
      '*R$3,00* DENTRO DO BURITIS, *R$5,00* BAIRROS VIZINHOS E *R$10,00* OUTROS BAIRROS';
  end;

end;

function TBotDAO.verificaListaNegra(Telefone: String): Boolean;
begin
  with qry_verificaListaNegra do
  begin
    close;
    sql.clear;
    sql.add('SELECT * FROM tbl_listaNegra WHERE listaNegra_fone = :cliente_fone');
    params.paramByName('cliente_fone').value := Telefone;
    open;
  end;

  result := qry_verificaListaNegra.RecordCount > 0;
end;

function TBotDAO.verificaStatusPedido(vIDPedido: Integer): Boolean;
var
  qry_status: TFDQuery;
  qry_removePedido: TFDQuery;
begin
  qry_status := TFDQuery.Create(self);
  qry_status.Connection := CN;

  with qry_status do
  begin
    close;
    sql.clear;
    sql.add('SELECT pedido_status FROM tbl_pedido WHERE pedido_id = :pedido_id');
    params.paramByName('pedido_id').value := vIDPedido;
    open;

    if IsEmpty = false then
    begin
      if fieldByName('pedido_status').value = 'N' then
      begin
        // Caso chegue ao limite do tempo com o pedido sem ser finalizado, excluo e mando mensagem
        qry_removePedido := TFDQuery.Create(self);
        qry_removePedido.Connection := CN;

        with qry_removePedido do
        begin
          close;
          sql.clear;
          sql.add('DELETE FROM tbl_itemPedido WHERE itemPedido_pedido_id = :itemPedido_pedido_id');
          params.paramByName('itemPedido_pedido_id').value := vIDPedido;

          TR.StartTransaction;
          execSQL;
          TR.Commit;
          CN.Commit;

          close;
          sql.clear;
          sql.add('DELETE FROM tbl_pedido WHERE pedido_id = :pedido_id');
          params.paramByName('pedido_id').value := vIDPedido;
          TR.StartTransaction;
          execSQL;
          TR.Commit;
          CN.Commit;

          close;
          free;
        end;
        result := true;
      end
      else
        result := false;
    end
    else
      result := false
  end;

  qry_status.close;
  qry_status.free;
end;

function TBotDAO.verificaValorPizza(vTipoItemValor: string;
  vIDItemValor: Integer; vValorItem: Currency): Currency;
const
  ASQL = 'SELECT %s FROM tbl_pizza WHERE pizza_id_menu = :pizza_id_menu';
var
  myField: string;
begin
  // Aqui retorno o valor do primeiro sabor, para
  // depois, antes de inserir o segundo valor, comparar qual o sabor de maior valor.
  vTipoItemValor := 'Grande';

  if vTipoItemValor = 'Grande' then
    myField := 'pizza_valorGrande'
  else
    myField := 'pizza_valorMedia';

  with qry_retornaValor do
  begin
    close;
    sql.clear;
    sql.Text := format(ASQL, [myField]);
    params.paramByName('pizza_id_menu').value := vIDItemValor;
    open
  end;

  if vValorItem < qry_retornaValor.fieldByName(myField).value then
    result := result + qry_retornaValor.fieldByName(myField).value
  else
    result := result + vValorItem;
end;

function TBotDAO.verificaValorBebida(vTipoItemValor: string;
  vIDItemValor: Integer; vValorItem: Currency): Currency;
const
  ASQL = 'SELECT %s FROM tbl_bebida WHERE bebida_id_menu = :bebida_id_menu';
var
  myField: string;
begin

  myField := 'bebida_valor';

  with qry_retornaValor do
  begin
    close;
    sql.clear;
    sql.Text := format(ASQL, [myField]);
    params.paramByName('bebida_id_menu').value := vIDItemValor;
    open
  end;
  if qry_retornaValor.IsEmpty = false then
    result := qry_retornaValor.fieldByName(myField).value
  else
    result := 0;

end;

function TBotDAO.ListaMenuBebida: String;
begin
  with qry_listaMenuBebida do
  begin
    close;
    sql.clear;
    sql.add('SELECT * FROM tbl_bebida ORDER BY bebida_id_menu');
    open;
  end;

  qry_listaMenuBebida.first;
  while not qry_listaMenuBebida.eof do
  begin
    result := result + TInjectEmoticons.SetaDireita + ' *' +
      qry_listaMenuBebida.fieldByName('bebida_id_menu').asstring + '*' + ' - ' +
      qry_listaMenuBebida.fieldByName('bebida_descricao').asstring + ' *' +
      formatFloat('R$ 0.00', qry_listaMenuBebida.fieldByName('bebida_valor')
      .value) + '* \n';
    qry_listaMenuBebida.next;
  end;
  result := result;
end;

function TBotDAO.ListaMenuPizza: String;
begin
  with qry_listaMenuPizza do
  begin
    close;
    sql.clear;
    sql.add('SELECT * FROM tbl_pizza WHERE STATUS <> ''I'' ORDER BY pizza_id_menu');
    open;
  end;

  qry_listaMenuPizza.first;
  while not qry_listaMenuPizza.eof do
  begin
    result := result + TInjectEmoticons.SetaDireita + ' *' +
      qry_listaMenuPizza.fieldByName('pizza_id_menu').asstring + '*' + ' - ' +
      qry_listaMenuPizza.fieldByName('pizza_descricao').asstring + ' *' +
      formatFloat('R$ 0.00', qry_listaMenuPizza.fieldByName('PIZZA_VALORGRANDE')
      .value) + '* \n';
    qry_listaMenuPizza.next;
  end;
  result := result;
end;

function TBotDAO.ListaMenuPizzaDivide: String;
begin
  with qry_listaMenuPizza do
  begin
    close;
    sql.clear;
    sql.add('SELECT * FROM tbl_pizza where status = ''T''  ORDER BY pizza_id_menu');
    open;
  end;

  qry_listaMenuPizza.first;
  while not qry_listaMenuPizza.eof do
  begin
    result := result + '*' + qry_listaMenuPizza.fieldByName('pizza_id_menu')
      .asstring + '*' + ' - ' + qry_listaMenuPizza.fieldByName
      ('pizza_descricao').asstring + '*' + formatFloat('R$ 0.00',
      qry_listaMenuPizza.fieldByName('PIZZA_VALORGRANDE').value) + '*\n';
    qry_listaMenuPizza.next;
  end;
  result := result;
end;

function TBotDAO.ListaOpcoesBebidas: TStringList;
var
  AItem: TStringList;
begin
  AItem := TStringList.Create;
  with qry_listaOpcoesBebidas do
  begin
    close;
    sql.clear;
    sql.add('SELECT bebida_id_menu FROM tbl_bebida ORDER BY bebida_id_menu');
    open;
  end;

  qry_listaOpcoesBebidas.first;
  while not qry_listaOpcoesBebidas.eof do
  begin
    AItem.add(qry_listaOpcoesBebidas.fieldByName('bebida_id_menu').asstring);
    qry_listaOpcoesBebidas.next;
  end;
  result := AItem;
end;

function TBotDAO.ListaOpcoesPizza: TStringList;
var
  AItem: TStringList;
begin
  AItem := TStringList.Create;
  with qry_listaOpcoesPizza do
  begin
    close;
    sql.clear;
    sql.add('SELECT pizza_id_menu FROM tbl_pizza ORDER BY pizza_id_menu');
    open;
  end;

  qry_listaOpcoesPizza.first;
  while not qry_listaOpcoesPizza.eof do
  begin
    AItem.add(qry_listaOpcoesPizza.fieldByName('pizza_id_menu').asstring);
    qry_listaOpcoesPizza.next;
  end;
  result := AItem;
end;

function TBotDAO.MostrarCardapio: TMemoryStream;
var
  vStream: TMemoryStream;
  LInput: TMemoryStream;

  LOutput: TMemoryStream;
  tempImg: TImage;
begin
  tempImg := TImage.Create(self);
  with qry_mostrarCardapio do
  begin
    close;
    sql.clear;
    sql.add('SELECT cardapio_imagem FROM tbl_cardapio WHERE cardapio_id = 1');
    open;
  end;

  vStream := TMemoryStream.Create;
  TBlobField(qry_mostrarCardapio.fieldByName('cardapio_imagem'))
    .SaveToStream(vStream);
  vStream.Position := 0;
  result := vStream;
end;

function TBotDAO.MostrarEndereco: TMemoryStream;
var
  vStream: TMemoryStream;
  tempImg: TImage;
begin
  tempImg := TImage.Create(self);
  with qry_mostrarEndereco do
  begin
    close;
    sql.clear;
    sql.add('SELECT endereco_imagem FROM tbl_endereco WHERE endereco_id = 1');
    open;
  end;

  vStream := TMemoryStream.Create;
  TBlobField(qry_mostrarEndereco.fieldByName('endereco_imagem'))
    .SaveToStream(vStream);
  vStream.Position := 0;
  result := vStream;
end;

function TBotDAO.novoPedido(vData: TDate; vIDCliente: string;
  vNomeCliente: string): Integer;
var
  Pedido: Integer;

begin
  with qry_novoPedido do
  begin
    close;
    sql.clear;
    sql.add('SELECT coalesce(MAX(pedido_id), 1) + 1 as pedido_id FROM tbl_pedido');
    open;
    Pedido := qry_novoPedido.fieldByName('pedido_id').value;

    close;
    sql.clear;
    sql.add('INSERT INTO tbl_pedido' +
      ' ( pedido_id, pedido_cliente_fone, pedido_status, pedido_data, pedido_nome_cliente, pedido_datahora) VALUES'
      + ' (:pedido_id,:pedido_cliente_fone,:pedido_status,:pedido_data, :pedido_nome_cliente, current_timestamp) ');
    params.paramByName('pedido_id').value := Pedido;
    params.paramByName('pedido_cliente_fone').value := vIDCliente;
    params.paramByName('pedido_status').value := 'N'; // novo pedido
    params.paramByName('pedido_data').asDatetIME := vData;
    params.paramByName('pedido_nome_cliente').asstring := vNomeCliente;
    TR.StartTransaction;
    execSQL;
    TR.Commit;
    CN.Commit;
  end;
  result := Pedido;
end;

procedure TBotDAO.SalvarPedidoUP(id: Integer);
var
  sequenciapedido: Integer;
  itens, UN_PRINCIPAL: string;
  Telefone: string;
  valortaxa, valorTotal, taxa, totalservico, acrescimos, descontos: real;
begin

  BotDAO.TR.StartTransaction;

  try

    BotDAO.TB_PEDIDO_VENDA.open;
    BotDAO.TB_PEDIDO_VENDA_ITEM.open;

    BotDAO.TB_SEQUENCIAL.close;
    BotDAO.TB_SEQUENCIAL.sql.Text :=
      'SELECT * FROM TB_SEQUENCIAL WHERE SEQ_TABELA = ' +
      quotedstr('TB_PEDIDO_VENDA');
    BotDAO.TB_SEQUENCIAL.open;

    if BotDAO.TB_SEQUENCIAL.IsEmpty then
    BEGIN
      BotDAO.TB_SEQUENCIAL.Insert;
      BotDAO.TB_SEQUENCIALSEQ_EMPRESA.value := strtoint(FrmServidor.empresa);
      BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value := 1;
      BotDAO.TB_SEQUENCIALSEQ_TABELA.value := 'TB_PEDIDO_VENDA';
      BotDAO.TB_SEQUENCIAL.POST;
    END
    ELSE
    BEGIN
      BotDAO.TB_SEQUENCIAL.EDIT;
      BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value :=
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value + 1;
      BotDAO.TB_SEQUENCIAL.POST;
    END;

    sequenciapedido := BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;

    BotDAO.QryDados.close;
    BotDAO.QryDados.sql.Text := 'select * from TBL_PEDIDO where PEDIDO_ID = ' +
      IntToStr(id);
    BotDAO.QryDados.open;

    BotDAO.TB_PEDIDO_VENDA.Insert;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_EMPRESA').value :=
      strtoint(FrmServidor.empresa);

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ID').value := sequenciapedido;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_EMISSAO').asDatetIME :=
      BotDAO.QryDados.fieldByName('PEDIDO_DATA').asDatetIME;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_ENTREGA').asDatetIME :=
      BotDAO.QryDados.fieldByName('PEDIDO_DATA').asDatetIME;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring :=
      BotDAO.QryDados.fieldByName('PEDIDO_OBS').asstring + ' FORMA PAGAMENTO: '
      + '*' + BotDAO.QryDados.fieldByName('PEDIDO_FORMA_PGT').asstring + '*';

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DELIVERY').asstring := 'S';
    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_STATUS_DELIVERY').asstring := 'A';

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_LANCAMENTO').asDatetIME := Now;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('pev_dt_hr_atedimento')
      .asDatetIME := Now;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_USUARIO').asstring := '1';

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_SUB_TOTAL').value :=
      BotDAO.QryDados.fieldByName('PEDIDO_VALOR_TOTAL').asfloat;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').asfloat :=
      BotDAO.QryDados.fieldByName('PEDIDO_VALOR_TOTAL').asfloat;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_NOTA').value := 0;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_PARCELADO').value := 0;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_RECEBIDO').value := 0;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_RECEBER').asfloat :=
      BotDAO.QryDados.fieldByName('PEDIDO_VALOR_TOTAL').asfloat;

    valorTotal := BotDAO.QryDados.fieldByName('PEDIDO_VALOR_TOTAL').asfloat;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_DESCONTO').value := 0;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_ACRESCIMO').value := 0;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_STATUS').value := 'A';

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_TELA').value := 'A';

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMISSAO').value := 0;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_COD_PED_CLIENTE').asstring :=
      BotDAO.QryDados.fieldByName('PEDIDO_ID').asstring;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_PEDIDO_TABLET').asstring :=
      BotDAO.QryDados.fieldByName('PEDIDO_ID').asstring;

    BotDAO.qryDados2.close;
    BotDAO.qryDados2.sql.Text := 'SELECT * FROM TB_PEDIDO_VENDA_CONFIG';
    BotDAO.qryDados2.open;

    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring :=
      BotDAO.qryDados2.fieldByName('PVC_NAT_OP_PDV').asstring;

    if BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring <> ''
    then
    begin
      BotDAO.qryDados2.close;
      BotDAO.qryDados2.sql.Text :=
        'SELECT * FROM TB_NATUREZA_OPERACAO WHERE NOP_ID = ' +
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring;
      BotDAO.qryDados2.open;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_GERA_FINANCEIRO').asstring :=
        BotDAO.qryDados2.fieldByName('NOP_GERA_FINANCEIRO').asstring;
    end;

    Telefone := FrmScravUP.GetStrNumber
      (BotDAO.QryDados.fieldByName('PEDIDO_CLIENTE_FONE').asstring);

    Telefone := trim(copy(Telefone, 3, 15));

    BotDAO.qryDados2.close;
    BotDAO.qryDados2.sql.Text :=
      'SELECT * FROM TB_PESSOA WHERE PES_CLIENTE = ''S'' and PES_CELULAR = ' +
      quotedstr(Telefone);
    BotDAO.qryDados2.open;

    BotDAO.TB_PESSOA.open;

    if BotDAO.qryDados2.IsEmpty then
    begin
      // inserir cliente na base

      BotDAO.TB_SEQUENCIAL.close;
      BotDAO.TB_SEQUENCIAL.sql.Text :=
        'SELECT * FROM TB_SEQUENCIAL WHERE SEQ_TABELA = ' +
        quotedstr('TB_PESSOA');
      BotDAO.TB_SEQUENCIAL.open;

      if BotDAO.TB_SEQUENCIAL.IsEmpty then
      BEGIN
        BotDAO.TB_SEQUENCIAL.Insert;
        BotDAO.TB_SEQUENCIALSEQ_EMPRESA.value := strtoint(FrmServidor.empresa);
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value := 1;
        BotDAO.TB_SEQUENCIALSEQ_TABELA.value := 'TB_PESSOA';
        BotDAO.TB_SEQUENCIAL.POST;
      END
      ELSE
      BEGIN
        BotDAO.TB_SEQUENCIAL.EDIT;
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value :=
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value + 1;
        BotDAO.TB_SEQUENCIAL.POST;
      END;

      BotDAO.TB_PESSOA.Insert;
      BotDAO.TB_PESSOA.fieldByName('PES_ID').value :=
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;
      BotDAO.TB_PESSOA.fieldByName('PES_RSOCIAL_NOME').value :=
        BotDAO.QryDados.fieldByName('PEDIDO_NOME_CLIENTE').asstring;
      BotDAO.TB_PESSOA.fieldByName('PES_FANTASIA_APELIDO').value :=
        BotDAO.QryDados.fieldByName('PEDIDO_NOME_CLIENTE').asstring;
      BotDAO.TB_PESSOA.fieldByName('PES_ENDERECO').value :=
        BotDAO.QryDados.fieldByName('PEDIDO_LOCALENTREGA').asstring;

      BotDAO.TB_PESSOA.fieldByName('PES_BAIRRO').value := '';

      BotDAO.TB_PESSOA.fieldByName('PES_NUMERO').asstring := '';

      BotDAO.TB_PESSOA.fieldByName('PES_CELULAR').value := Telefone;

      BotDAO.TB_PESSOA.fieldByName('PES_CLIENTE').value := 'S';

      BotDAO.TB_PESSOA.fieldByName('PES_SELECIONADO').value := 'N';

      BotDAO.TB_PESSOA.fieldByName('PES_TIPO_PESSOA').value := 'C';
      BotDAO.TB_PESSOA.fieldByName('PES_STATUS').value := 'A';
      BotDAO.TB_PESSOA.fieldByName('PES_DT_CADASTRO').asDatetIME := Now;

      BotDAO.TB_PESSOA.POST;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_CLIENTE').value :=
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;

      BotDAO.TB_CLIENTE.open;
      BotDAO.TB_CLIENTE.Insert;
      BotDAO.TB_CLIENTE.fieldByName('CLI_PESSOA').value :=
        BotDAO.TB_PESSOA.fieldByName('PES_ID').value;
      BotDAO.TB_CLIENTE.fieldByName('CLI_EMPRESA').value :=
        strtoint(FrmServidor.empresa);
      BotDAO.TB_CLIENTE.POST;

      BotDAO.TB_SEQUENCIAL.close;

    end
    else
    begin
      BotDAO.TB_PESSOA.locate('PES_ID', BotDAO.qryDados2.fieldByName('PES_ID')
        .asstring, []);
      BotDAO.TB_PESSOA.EDIT;
      BotDAO.TB_PESSOA.fieldByName('PES_ENDERECO').value :=
        BotDAO.QryDados.fieldByName('PEDIDO_LOCALENTREGA').asstring;
      BotDAO.TB_PESSOA.POST;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_CLIENTE').value :=
        BotDAO.qryDados2.fieldByName('PES_ID').value;
    end;

    BotDAO.TB_CLIENTE.close;
    BotDAO.TB_PESSOA.close;

    BotDAO.QryDados.close;

    BotDAO.TB_PEDIDO_VENDA.POST;

    // inserindo itens

    BotDAO.QryDados.close;
    BotDAO.QryDados.sql.Text :=
      'select * from TBL_ITEMPEDIDO where ITEMPEDIDO_PEDIDO_ID = ' +
      IntToStr(id);
    BotDAO.QryDados.open;

    BotDAO.TB_PEDIDO_VENDA.EDIT;
    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_QTDE_ITENS').Asinteger :=
      BotDAO.QryDados.RecordCount;
    BotDAO.TB_PEDIDO_VENDA.POST;

    BotDAO.QryDados.first;
    while not BotDAO.QryDados.eof do
    begin

      BotDAO.TB_PEDIDO_VENDA_ITEM.Insert;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_EMPRESA').value :=
        strtoint(FrmServidor.empresa);

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PEDIDO_VENDA').value :=
        sequenciapedido;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').value :=
        BotDAO.QryDados.RecNo;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PRODUTO').value :=
        BotDAO.QryDados.fieldByName('ITEMPEDIDO_ID_UP').value;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QUANTIDADE').asfloat := 1;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SELECIONADO').value := 'S';

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_IMPRESSO').value := 'N';

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_UNITARIO').asfloat :=
        BotDAO.QryDados.fieldByName('ITEMPEDIDO_MAIORVALOR').asfloat;

      BotDAO.qryDados2.close;
      BotDAO.qryDados2.sql.Text := 'SELECT * FROM TB_PRODUTO WHERE PRD_ID = ' +
        BotDAO.QryDados.fieldByName('ITEMPEDIDO_ID_UP').asstring;
      BotDAO.qryDados2.open;

      UN_PRINCIPAL := BotDAO.qryDados2.fieldByName('PRD_UN_VENDA').asstring;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_TIPO_PRODUTO').value :=
        BotDAO.qryDados2.fieldByName('PRD_TIPO_PRODUTO').asstring;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_FATOR_CONVERSAO')
        .value := 'M';

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QTDE_CONVERSAO').value := 1;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QTDE_ESTOQUE').value := 1;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QUANTIDADE_NF')
        .asfloat := 1;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VOLUME_ITEM').value := 1;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_UN_VENDA').value :=
        UN_PRINCIPAL;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_DESCONTO').value := 0;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_TOTAL').value :=
        BotDAO.QryDados.fieldByName('ITEMPEDIDO_MAIORVALOR').asfloat;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_ACRESCIMO')
        .value := 0;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value :=
        BotDAO.QryDados.fieldByName('ITEMPEDIDO_MAIORVALOR').asfloat;

      if BotDAO.QryDados.fieldByName('ITEMPEDIDO_DOISSABORES').asstring <> ''
      then
        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCRICAO').asstring :=
          BotDAO.QryDados.fieldByName('ITEMPEDIDO_CONCATENADO').asstring
      else
        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCRICAO').value :=
          BotDAO.qryDados2.fieldByName('PRD_DESCRICAO').value;

      BotDAO.qryDados2.close;

      if uppercase(BotDAO.QryDados.fieldByName('ITEMPEDIDO_OBS').asstring) <> 'OK'
      then
        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_OBSERVACAO').value :=
          BotDAO.QryDados.fieldByName('ITEMPEDIDO_OBS').asstring;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCONTO').value := 0;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_ACRESCIMO').value := 0;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DT_LANCAMENTO')
        .asDatetIME := Now;

      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_STATUS_VALOR').value := 'N';

      BotDAO.TB_PEDIDO_VENDA_ITEM.POST;
      acrescimos := 0;
      descontos := 0;

      if BotDAO.QryDados.fieldByName('ITEMPEDIDO_ACRES').asstring <> '' then
      begin

        BotDAO.TB_COMPLEMENTO.close;
        BotDAO.TB_COMPLEMENTO.sql.Text :=
          'select * from tb_complemento where COM_ID in (' +
          trim(BotDAO.QryDados.fieldByName('ITEMPEDIDO_ACRES').asstring) + ')';
        BotDAO.TB_COMPLEMENTO.open;

        if not BotDAO.TB_COMPLEMENTO.IsEmpty then
        begin
          TB_PEDIDO_VENDA_ITEM_COMP.open;
          while not BotDAO.TB_COMPLEMENTO.eof do
          begin

            TB_PEDIDO_VENDA_ITEM_COMP.Insert;
            TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_EMPRESA').value :=
              strtoint(FrmServidor.empresa);

            TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_PEDIDO_VENDA').value :=
              BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName
              ('PEVI_PEDIDO_VENDA').value;

            TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_ITEM').value :=
              BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').value;

            TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_COMPLEMENTO').value :=
              BotDAO.TB_COMPLEMENTO.fieldByName('COM_ID').value;

            TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').value :=
              BotDAO.TB_COMPLEMENTO.fieldByName('COM_TIPO').value;

            TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_VALOR').value :=
              BotDAO.TB_COMPLEMENTO.fieldByName('COM_VALOR').value;

            if BotDAO.TB_COMPLEMENTO.fieldByName('COM_TIPO').asstring = 'A' then
              acrescimos := acrescimos + BotDAO.TB_COMPLEMENTO.fieldByName
                ('COM_VALOR').value;

            if BotDAO.TB_COMPLEMENTO.fieldByName('COM_TIPO').asstring = 'R' then
              descontos := descontos + BotDAO.TB_COMPLEMENTO.fieldByName
                ('COM_VALOR').value;

            TB_PEDIDO_VENDA_ITEM_COMP.POST;

            BotDAO.TB_COMPLEMENTO.next;

          end;
          BotDAO.TB_COMPLEMENTO.close;
          TB_PEDIDO_VENDA_ITEM_COMP.close;

          BotDAO.TB_PEDIDO_VENDA_ITEM.EDIT;

          BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_UNITARIO').asfloat
            := BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value -
            acrescimos + descontos;

          BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value :=
            BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value -
            acrescimos + descontos;

          BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_ADD').value
            := acrescimos;
          BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_RET').value
            := descontos;
          BotDAO.TB_PEDIDO_VENDA_ITEM.POST;

        end;

      end;
      BotDAO.QryDados.next;
    end;

    QRY_TAXA.close;
    QRY_TAXA.sql.clear;
    QRY_TAXA.sql.add('SELECT * FROM TB_MESA_CONF');
    QRY_TAXA.open;

    if (QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring <> '') and
      (QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0) and
      (QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').asstring <> '') then
    begin
      valortaxa := 0;

      if QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring = 'P' then
        if QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0 then
        BEGIN
          valortaxa := valorTotal * QRY_TAXA.fieldByName
            ('MSC_VALOR_ATENDIMENTO').value / 100;

          BotDAO.TB_PEDIDO_VENDA.EDIT;
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value :=
            QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value;
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV')
            .value := 'P';
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value :=
            valortaxa;

          // BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value :=
          // BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value +
          // BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value;

          BotDAO.TB_PEDIDO_VENDA.POST;
        END;

      if QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring = 'V' then
        if QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0 then
        BEGIN
          valortaxa := QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value;

          BotDAO.TB_PEDIDO_VENDA.EDIT;
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value :=
            valortaxa;
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV')
            .value := 'V';

          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value :=
            valortaxa;

          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value :=
            BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value +
            BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value;

          BotDAO.TB_PEDIDO_VENDA.POST;

        END;

      if BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV').value = 'P'
      then
        taxa := BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value
      else
      begin
        totalservico := BotDAO.TB_PEDIDO_VENDA.fieldByName
          ('PEV_TOTAL_TX_SERV').asfloat;
        taxa := totalservico * 100 /
          (BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value -
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value);
      end;

      RatearTxServicoPedidoItem(sequenciapedido, taxa);

      CorrigeRateio(sequenciapedido);

      // BotDAO.TR.CommitRetaining;

    end;

    // Imprimir Fichas ...

    TGlobal.GetInstance.CarregarParametrosSistema(1, 1);
    ImprimirItensPedido(sequenciapedido);

    BotDAO.TR.CommitRetaining;

  except
    begin
      BotDAO.TR.Rollback;
    end;
  end;

end;

procedure TBotDAO.SalvarPedidoWeb;
var
  sequenciapedido: Integer;
  itens, UN_PRINCIPAL, total_string, quantidade_string: string;
  Telefone: string;
  valortaxa, valorTotal, taxa, totalservico, acrescimos, descontos: real;

begin

  try

    FrmServidor.Pedido.first;
    while not FrmServidor.Pedido.eof do
    begin
      TR.StartTransaction;
      FrmServidor.LogWeb.lines.add('Incluindo Pedido n.: ' +
        FrmServidor.PedidoPEV_ID.asstring);
      FrmServidor.JPedido.Filtered := false;
      FrmServidor.JPedido.Filter := '[PEV_ID] = ' +
        FrmServidor.PedidoPEV_ID.asstring;
      FrmServidor.JPedido.Filtered := true;

      BotDAO.TB_PEDIDO_VENDA.open;
      BotDAO.TB_PEDIDO_VENDA_ITEM.open;

      BotDAO.TB_SEQUENCIAL.close;
      BotDAO.TB_SEQUENCIAL.sql.Text :=
        'SELECT * FROM TB_SEQUENCIAL WHERE SEQ_TABELA = ' +
        quotedstr('TB_PEDIDO_VENDA');
      BotDAO.TB_SEQUENCIAL.open;

      if BotDAO.TB_SEQUENCIAL.IsEmpty then
      BEGIN
        BotDAO.TB_SEQUENCIAL.Insert;
        BotDAO.TB_SEQUENCIALSEQ_EMPRESA.value := strtoint(FrmServidor.empresa);
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value := 1;
        BotDAO.TB_SEQUENCIALSEQ_TABELA.value := 'TB_PEDIDO_VENDA';
        BotDAO.TB_SEQUENCIAL.POST;
      END
      ELSE
      BEGIN
        BotDAO.TB_SEQUENCIAL.EDIT;
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value :=
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value + 1;
        BotDAO.TB_SEQUENCIAL.POST;
      END;

      sequenciapedido := BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;

      BotDAO.TB_PEDIDO_VENDA.Insert;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_EMPRESA').value :=
        strtoint(FrmServidor.empresa);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ID').value := sequenciapedido;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_EMISSAO').asDatetIME :=
        FrmServidor.JPedido.fieldByName('PEV_DT_LANCAMENTO').asDatetIME;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_ENTREGA').asDatetIME :=
        FrmServidor.JPedido.fieldByName('PEV_DT_LANCAMENTO').asDatetIME;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring :=
        FrmServidor.JPedido.fieldByName('PEV_OBSERVACAO').asstring;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DELIVERY').asstring := 'S';
      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_STATUS_DELIVERY').asstring := 'A';
      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_STATUS').asstring := 'A';

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_LANCAMENTO').asDatetIME := Now;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('pev_dt_hr_atedimento')
        .asDatetIME := Now;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_USUARIO').asstring := '1';

      if FrmServidor.JPedido.fieldByName('PEV_VALOR_DESP_FRETE').asstring <> ''
      then
      begin
        total_string := FrmServidor.JPedido.fieldByName
          ('PEV_VALOR_DESP_FRETE').asstring;
        total_string := stringreplace(total_string, '.', ',', []);

        // BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_DESP_FRETE').value :=
        // strtofloat(total_string);

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV').value := 'V';
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value :=
          strtofloat(total_string);
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value :=
          strtofloat(total_string);

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_DESP_FRETE').value :=
          strtofloat(total_string);

      end;

      total_string := FrmServidor.JPedido.fieldByName
        ('PEV_VALOR_TOTAL').asstring;
      total_string := stringreplace(total_string, '.', ',', []);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').asfloat :=
        strtofloat(total_string);

      total_string := FrmServidor.JPedido.fieldByName('PEV_SUB_TOTAL').asstring;
      total_string := stringreplace(total_string, '.', ',', []);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_SUB_TOTAL').value :=
        strtofloat(total_string);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_NOTA').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_PARCELADO')
        .value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_RECEBIDO').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_RECEBER').asfloat :=
        strtofloat(total_string);

      valorTotal := strtofloat(total_string);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_DESCONTO').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_ACRESCIMO').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_STATUS').value := 'A';

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_TELA').value := 'A';

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMISSAO').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_COD_PED_CLIENTE').asstring :=
        FrmServidor.JPedido.fieldByName('PEV_ID').asstring;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_PEDIDO_TABLET').asstring :=
        FrmServidor.JPedido.fieldByName('PEV_ID').asstring;

      total_string := FrmServidor.JPedido.fieldByName
        ('PEV_VALOR_COMPL_ADD').asstring;
      total_string := stringreplace(total_string, '.', ',', []);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMPL_ADD').asfloat :=
        strtofloat(total_string);

      total_string := FrmServidor.JPedido.fieldByName
        ('PEV_VALOR_COMPL_RET').asstring;
      total_string := stringreplace(total_string, '.', ',', []);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMPL_RET').asfloat :=
        strtofloat(total_string);

      total_string := FrmServidor.JPedido.fieldByName('PEV_TROCO_APP').asstring;
      total_string := stringreplace(total_string, '.', ',', []);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TROCO_APP').asfloat :=
        strtofloat(total_string);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_FORMA_PAGTO_APP').asstring :=
        FrmServidor.JPedido.fieldByName('PEV_FORMA_PAGTO_APP').asstring;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_PAGTO_APP').asstring :=
        FrmServidor.JPedido.fieldByName('PEV_TIPO_PAGTO_APP').asstring;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ENDERECO_APP').asstring :=
        FrmServidor.JPedido.fieldByName('PEV_ENDERECO_APP').asstring;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_ENTREGA').asstring :=
        FrmServidor.JPedido.fieldByName('PEV_TIPO_ENTREGA').asstring;

      BotDAO.qryDados2.close;
      BotDAO.qryDados2.sql.Text := 'SELECT * FROM TB_PEDIDO_VENDA_CONFIG';
      BotDAO.qryDados2.open;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring :=
        BotDAO.qryDados2.fieldByName('PVC_NAT_OP_PDV').asstring;

      if BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring <> ''
      then
      begin
        BotDAO.qryDados2.close;
        BotDAO.qryDados2.sql.Text :=
          'SELECT * FROM TB_NATUREZA_OPERACAO WHERE NOP_ID = ' +
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring;
        BotDAO.qryDados2.open;

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_GERA_FINANCEIRO').asstring :=
          BotDAO.qryDados2.fieldByName('NOP_GERA_FINANCEIRO').asstring;

        if BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_GERA_FINANCEIRO').asstring = 'S'
        then
        begin
          // gerar o financeiro que vem da loja virtual

        end;

      end;

      Telefone := FrmScravUP.GetStrNumber
        (FrmServidor.JPedido.fieldByName('USU_TELEFONE').asstring);

      BotDAO.qryDados2.close;
      if trim(Telefone) = '' then
        BotDAO.qryDados2.sql.Text := 'SELECT * FROM TB_PESSOA WHERE PES_ID < 0 '
      else
        BotDAO.qryDados2.sql.Text :=
          'SELECT * FROM TB_PESSOA WHERE PES_CLIENTE = ''S'' and PES_CELULAR = '
          + quotedstr(Telefone);
      BotDAO.qryDados2.open;

      BotDAO.TB_PESSOA.open;

      if BotDAO.qryDados2.IsEmpty then
      begin
        // inserir cliente na base

        BotDAO.TB_SEQUENCIAL.close;
        BotDAO.TB_SEQUENCIAL.sql.Text :=
          'SELECT * FROM TB_SEQUENCIAL WHERE SEQ_TABELA = ' +
          quotedstr('TB_PESSOA');
        BotDAO.TB_SEQUENCIAL.open;

        if BotDAO.TB_SEQUENCIAL.IsEmpty then
        BEGIN
          BotDAO.TB_SEQUENCIAL.Insert;
          BotDAO.TB_SEQUENCIALSEQ_EMPRESA.value :=
            strtoint(FrmServidor.empresa);
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value := 1;
          BotDAO.TB_SEQUENCIALSEQ_TABELA.value := 'TB_PESSOA';
          BotDAO.TB_SEQUENCIAL.POST;
        END
        ELSE
        BEGIN
          BotDAO.TB_SEQUENCIAL.EDIT;
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value :=
            BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value + 1;
          BotDAO.TB_SEQUENCIAL.POST;
        END;

        BotDAO.TB_PESSOA.Insert;
        BotDAO.TB_PESSOA.fieldByName('PES_ID').value :=
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;
        BotDAO.TB_PESSOA.fieldByName('PES_RSOCIAL_NOME').value :=
          FrmServidor.JPedido.fieldByName('USU_NOME').asstring;
        BotDAO.TB_PESSOA.fieldByName('PES_FANTASIA_APELIDO').value :=
          FrmServidor.JPedido.fieldByName('USU_NOME').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_ENDERECO').value :=
          FrmServidor.JPedido.fieldByName('END_LOGRADOURO').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_BAIRRO').value :=
          FrmServidor.JPedido.fieldByName('END_BAIRRO').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_NUMERO').asstring :=
          FrmServidor.JPedido.fieldByName('END_NUMERO').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_COMPLEMENTO').asstring :=
          FrmServidor.JPedido.fieldByName('END_COMPLEMENTO').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_REFERENCIA').asstring :=
          FrmServidor.JPedido.fieldByName('END_REFERENCIA').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_CEP').asstring :=
          FrmServidor.JPedido.fieldByName('END_CEP').asstring;

        if trim(Telefone) <> '' then
          BotDAO.TB_PESSOA.fieldByName('PES_CELULAR').value := Telefone;

        BotDAO.TB_PESSOA.fieldByName('PES_CLIENTE').value := 'S';

        BotDAO.TB_PESSOA.fieldByName('PES_SELECIONADO').value := 'N';

        BotDAO.TB_PESSOA.fieldByName('PES_TIPO_PESSOA').value := 'C';
        BotDAO.TB_PESSOA.fieldByName('PES_STATUS').value := 'A';
        BotDAO.TB_PESSOA.fieldByName('PES_DT_CADASTRO').asDatetIME := Now;

        BotDAO.TB_PESSOA.POST;

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_CLIENTE').value :=
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;

        BotDAO.TB_CLIENTE.open;
        BotDAO.TB_CLIENTE.Insert;
        BotDAO.TB_CLIENTE.fieldByName('CLI_PESSOA').value :=
          BotDAO.TB_PESSOA.fieldByName('PES_ID').value;
        BotDAO.TB_CLIENTE.fieldByName('CLI_EMPRESA').value :=
          strtoint(FrmServidor.empresa);
        BotDAO.TB_CLIENTE.POST;

        BotDAO.TB_SEQUENCIAL.close;

      end
      else
      begin
        BotDAO.TB_PESSOA.locate('PES_ID', BotDAO.qryDados2.fieldByName('PES_ID')
          .asstring, []);
        BotDAO.TB_PESSOA.EDIT;

        BotDAO.TB_PESSOA.fieldByName('PES_ENDERECO').value :=
          FrmServidor.JPedido.fieldByName('END_LOGRADOURO').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_BAIRRO').value :=
          FrmServidor.JPedido.fieldByName('END_BAIRRO').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_NUMERO').asstring :=
          FrmServidor.JPedido.fieldByName('END_NUMERO').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_COMPLEMENTO').asstring :=
          FrmServidor.JPedido.fieldByName('END_COMPLEMENTO').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_REFERENCIA').asstring :=
          FrmServidor.JPedido.fieldByName('END_REFERENCIA').asstring;

        BotDAO.TB_PESSOA.fieldByName('PES_CEP').asstring :=
          FrmServidor.JPedido.fieldByName('END_CEP').asstring;

        BotDAO.TB_PESSOA.POST;

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_CLIENTE').value :=
          BotDAO.qryDados2.fieldByName('PES_ID').value;

      end;

      BotDAO.TB_CLIENTE.close;
      BotDAO.TB_PESSOA.close;

      BotDAO.QryDados.close;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_QTDE_ITENS').Asinteger :=
        FrmServidor.JPedido.RecordCount;

      BotDAO.TB_PEDIDO_VENDA.POST;

      FrmServidor.JPedido.first;
      while not FrmServidor.JPedido.eof do
      begin
        // inserindo itens

        BotDAO.TB_PEDIDO_VENDA_ITEM.Insert;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_EMPRESA').value :=
          strtoint(FrmServidor.empresa);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PEDIDO_VENDA').value :=
          sequenciapedido;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').value :=
          FrmServidor.JPedido.fieldByName('PEVI_SEQUENCIA').Asinteger;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PRODUTO').value :=
          FrmServidor.JPedido.fieldByName('PEVI_PRODUTO').value;

        if FrmServidor.JPedido.fieldByName('PEVI_MODO_PREPARO').asstring > ''
        then
          BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_MODO_PREPARO').value :=
            FrmServidor.JPedido.fieldByName('PEVI_MODO_PREPARO').value;

        quantidade_string := FrmServidor.JPedido.fieldByName
          ('PEVI_QUANTIDADE').asstring;
        quantidade_string := stringreplace(quantidade_string, '.', ',', []);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QUANTIDADE').asfloat :=
          strtofloat(quantidade_string);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SELECIONADO')
          .value := 'S';

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_IMPRESSO').value := 'N';

        total_string := FrmServidor.JPedido.fieldByName
          ('PEVI_VALOR_UNITARIO').asstring;
        total_string := stringreplace(total_string, '.', ',', []);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_UNITARIO').asfloat
          := strtofloat(total_string);

        BotDAO.qryDados2.close;
        BotDAO.qryDados2.sql.Text := 'SELECT * FROM TB_PRODUTO WHERE PRD_ID = '
          + FrmServidor.JPedido.fieldByName('PEVI_PRODUTO').asstring;
        BotDAO.qryDados2.open;

        UN_PRINCIPAL := BotDAO.qryDados2.fieldByName('PRD_UN_VENDA').asstring;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_TIPO_PRODUTO').value :=
          BotDAO.qryDados2.fieldByName('PRD_TIPO_PRODUTO').asstring;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_FATOR_CONVERSAO')
          .value := 'M';

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QTDE_CONVERSAO')
          .value := 1;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QTDE_ESTOQUE').value :=
          strtofloat(quantidade_string);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QUANTIDADE_NF').asfloat :=
          strtofloat(quantidade_string);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VOLUME_ITEM').value :=
          strtofloat(quantidade_string);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_UN_VENDA').value :=
          UN_PRINCIPAL;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_DESCONTO')
          .value := 0;

        total_string := FrmServidor.JPedido.fieldByName
          ('PEVI_VALOR_TOTAL').asstring;
        total_string := stringreplace(total_string, '.', ',', []);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_TOTAL').value :=
          strtofloat(total_string);

        total_string := FrmServidor.JPedido.fieldByName
          ('PEVI_VALOR_COMPL_ADD').asstring;
        total_string := stringreplace(total_string, '.', ',', []);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_ADD').value :=
          strtofloat(total_string);

        total_string := FrmServidor.JPedido.fieldByName
          ('PEVI_VALOR_COMPL_RET').asstring;
        total_string := stringreplace(total_string, '.', ',', []);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_RET').value :=
          strtofloat(total_string);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_ACRESCIMO')
          .value := 0;

        total_string := FrmServidor.JPedido.fieldByName
          ('PEVI_SUB_TOTAL').asstring;
        total_string := stringreplace(total_string, '.', ',', []);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value :=
          strtofloat(total_string);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCRICAO').value :=
          BotDAO.qryDados2.fieldByName('PRD_DESCRICAO').value;

        BotDAO.qryDados2.close;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_OBSERVACAO').value :=
          FrmServidor.JPedido.fieldByName('PEVI_OBSERVACAO').asstring;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCONTO').value := 0;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_ACRESCIMO').value := 0;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DT_LANCAMENTO')
          .asDatetIME := Now;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_STATUS_VALOR')
          .value := 'N';

        BotDAO.TB_PEDIDO_VENDA_ITEM.POST;

        FrmServidor.JComp.Filtered := false;
        FrmServidor.JComp.Filter := '[PEVC_PEDIDO_VENDA] = ' +
          FrmServidor.JPedido.fieldByName('PEV_ID').asstring +
          ' AND [PEVC_ITEM] = ' + FrmServidor.JPedido.fieldByName
          ('PEVI_SEQUENCIA').asstring;
        FrmServidor.JComp.Filtered := true;

        acrescimos := 0;
        descontos := 0;

        // complemento
        if FrmServidor.JComp.RecordCount > 0 then
          if FrmServidor.JComp.fieldByName('PEVC_ITEM').asstring <> '' then
          begin

            TB_PEDIDO_VENDA_ITEM_COMP.open;
            FrmServidor.JComp.first;
            while not FrmServidor.JComp.eof do
            begin

              TB_PEDIDO_VENDA_ITEM_COMP.Insert;
              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_EMPRESA').value :=
                strtoint(FrmServidor.empresa);

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_PEDIDO_VENDA').value
                := BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName
                ('PEVI_PEDIDO_VENDA').value;

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_ITEM').value :=
                BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').value;

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_COMPLEMENTO').value :=
                FrmServidor.JComp.fieldByName('PEVC_COMPLEMENTO').value;

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').value :=
                FrmServidor.JComp.fieldByName('PEVC_TIPO').value;

              total_string := FrmServidor.JComp.fieldByName
                ('PEVC_VALOR').asstring;
              total_string := stringreplace(total_string, '.', ',', []);

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_VALOR').value :=
                strtofloat(total_string);

              { if TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').asstring = 'A'
                then
                acrescimos := acrescimos + TB_PEDIDO_VENDA_ITEM_COMP.fieldByName
                ('PEVC_VALOR').value;

                if TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').asstring = 'R'
                then
                descontos := descontos + TB_PEDIDO_VENDA_ITEM_COMP.fieldByName
                ('PEVC_VALOR').value;
              }

              TB_PEDIDO_VENDA_ITEM_COMP.POST;

              FrmServidor.JComp.next;
            end;

            TB_PEDIDO_VENDA_ITEM_COMP.close;
            { BotDAO.TB_PEDIDO_VENDA_ITEM.EDIT;

              BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_UNITARIO').asfloat
              := BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value -
              acrescimos + descontos;

              BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value :=
              BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value -
              acrescimos + descontos;

              BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_ADD').value
              := acrescimos;
              BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_RET').value
              := descontos;
              BotDAO.TB_PEDIDO_VENDA_ITEM.POST; }

          end;

        FrmServidor.JPedido.next;

      end;

      { QRY_TAXA.close;
        QRY_TAXA.sql.clear;
        QRY_TAXA.sql.add('SELECT * FROM TB_MESA_CONF');
        QRY_TAXA.open;

        if (QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring <> '') and
        (QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0) and
        (QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').asstring <> '') then
        begin
        valortaxa := 0;

        if QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring = 'P' then
        if QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0 then
        BEGIN
        valortaxa := valorTotal * QRY_TAXA.fieldByName
        ('MSC_VALOR_ATENDIMENTO').value / 100;

        BotDAO.TB_PEDIDO_VENDA.EDIT;
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value :=
        QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value;
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV')
        .value := 'P';
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value :=
        valortaxa;

        // BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value :=
        // BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value +
        // BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value;

        BotDAO.TB_PEDIDO_VENDA.POST;
        END;

        if QRY_TAXA.fieldByName('MSC_TIPO_ATENDIMENTO').asstring = 'V' then
        if QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value > 0 then
        BEGIN
        valortaxa := QRY_TAXA.fieldByName('MSC_VALOR_ATENDIMENTO').value;

        BotDAO.TB_PEDIDO_VENDA.EDIT;
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value :=
        valortaxa;
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV')
        .value := 'V';

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value :=
        valortaxa;

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value :=
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value +
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value;

        BotDAO.TB_PEDIDO_VENDA.POST;

        END;

        if BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV').value = 'P'
        then
        taxa := BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value
        else
        begin
        totalservico := BotDAO.TB_PEDIDO_VENDA.fieldByName
        ('PEV_TOTAL_TX_SERV').asfloat;
        taxa := totalservico * 100 /
        (BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').value -
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value);
        end;

        RatearTxServicoPedidoItem(sequenciapedido, taxa);

        CorrigeRateio(sequenciapedido);

        // BotDAO.TR.CommitRetaining;

        end; }


      // Imprimir Fichas ...

      TR.Commit;

      TGlobal.GetInstance.CarregarParametrosSistema(1, 1);
      ImprimirItensPedido(sequenciapedido);

      waPedidoWeb(BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ID').value,
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_CLIENTE').value,
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_EMPRESA').Asinteger, '');

      // se tiver relatorio configurado imprimir
      if (FrmServidor.CheckBox5.Checked) and
        (FrmServidor.edt_relatorio.Text <> '') then
        ImprimirPedido(BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ID').value);

      FrmServidor.Pedido.next;

    end;

    BotDAO.TB_SEQUENCIAL.close;

  except
    on e: exception do
    begin
      FrmServidor.LogWeb.lines.add('Erro na recepção: '#13#10 + e.Message);
      TR.Rollback;
    end;
  end;

end;

procedure TBotDAO.SalvarPedidoiFood(Pedido: TiFoodPedido);
var
  sequenciapedido, x, i: Integer;
  itens, UN_PRINCIPAL, total_string, quantidade_string: string;
  Telefone: string;
  valortaxa, valorTotal, taxa, totalservico, acrescimos, descontos: real;
  vdesc: double;

begin

  try
    with Pedido do
    begin

      TR.StartTransaction;
      FrmServidor.LogWeb.lines.add('Incluindo Pedido n.: ' +
        FrmServidor.PedidoPEV_ID.asstring);

      BotDAO.TB_PEDIDO_VENDA.open;
      BotDAO.TB_PEDIDO_VENDA_ITEM.open;

      BotDAO.TB_SEQUENCIAL.close;
      BotDAO.TB_SEQUENCIAL.sql.Text :=
        'SELECT * FROM TB_SEQUENCIAL WHERE SEQ_TABELA = ' +
        quotedstr('TB_PEDIDO_VENDA');
      BotDAO.TB_SEQUENCIAL.open;

      if BotDAO.TB_SEQUENCIAL.IsEmpty then
      BEGIN
        BotDAO.TB_SEQUENCIAL.Insert;
        BotDAO.TB_SEQUENCIALSEQ_EMPRESA.value := strtoint(FrmServidor.empresa);
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value := 1;
        BotDAO.TB_SEQUENCIALSEQ_TABELA.value := 'TB_PEDIDO_VENDA';
        BotDAO.TB_SEQUENCIAL.POST;
      END
      ELSE
      BEGIN
        BotDAO.TB_SEQUENCIAL.EDIT;
        BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value :=
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value + 1;
        BotDAO.TB_SEQUENCIAL.POST;
      END;

      sequenciapedido := BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;

      BotDAO.TB_PEDIDO_VENDA.Insert;

      // lblPedido.Caption := '#' + shortreference;

      // if edtMerchantId.Text = '' then
      // edtMerchantId.Text := merchant.shortId;

      // clear;

      { add('== PEDIDO: ' + reference + ' ==');
        add('Numero:        ' + id);
        add('Numero Entrega:   ' + orderId);
        // iFood ainda não está retornando
        add('createdAt: ' + DateTimeToStr(createdAt));
        add('scheduled: ' + scheduled.ToString);
        add('');
        add('== DADOS DO RESTAURANTE ==');
        add('id: ' + merchant.id);
        add('shortId: ' + merchant.shortId);
        add('name: ' + merchant.Name);
        add('  == ENDEREÇO ==');
        add('  formattedAddress: ' + merchant.address.formattedAddress);
        add('  country: ' + merchant.address.country);
        add('  state: ' + merchant.address.state);
        add('  city: ' + merchant.address.city);
        add('  neighborhood: ' + merchant.address.neighborhood);
        add('  streetName: ' + merchant.address.streetName);
        add('  streetNumber: ' + merchant.address.streetNumber);
        add('  postalCode: ' + merchant.address.postalCode);
        add('');
        add('== DADOS DE PAGAMENTO ==');
        for x := 0 to CountPayments - 1 do
        begin
        { Função que busca a imagem da forma de pagamento online }
      { PedidoPagamentoImagem(payments[x].code, imgPgto.Picture);
        if CountPayments > 1 then
        begin
        if x > 0 then
        add('');
        add('num: ' + IntToStr(x + 1));
        end;
        add('name: ' + FormaPagamentoToStrDesc(payments[x].Name));
        add('code: ' + FormaPagamentoToStrAbv(payments[x].code));
        add('value: ' + CurrToStrF(payments[x].value, ffCurrency, 2));
        if payments[x].prepaid then
        add('prepaid: true')
        else
        add('prepaid: false');
        add('transaction: ' + payments[x].transaction);
        add('changeFor: ' + CurrToStrF(payments[x].changeFor, ffCurrency, 2));
        add('issuer: ' + payments[x].issuer);
        add('authorizationCode: ' + payments[x].authorizationCode);
        add('collector: ' + payments[x].collector);
        add('externalCode: ' + payments[x].ExternalCode);
        end;
        add('');

        add('');
        add('subtotal: ' + CurrToStrF(subtotal, ffCurrency, 2));
        // Total dos produtos
        add('deliveryFee: ' + CurrToStrF(deliveryFee, ffCurrency, 2));
        // Frete
        add('Total desc.: ' + CurrToStrF(vDesc, ffCurrency, 2));
        // Total Desconto/Voucher
        add('totalPrice: ' + CurrToStrF(totalPrice, ffCurrency, 2));
        // SubTotal + Frete (desconto não é considerado)
        add('totalPrice c/desc: ' + CurrToStrF(totalPrice - vDesc, ffCurrency, 2)
        ); // SubTotal + Frete - Desconto/Voucher
        add('deliveryDateTime: ' + DateTimeToStr(deliveryDateTime));
        add('preparationStartDateTime: ' +
        DateTimeToStr(preparationStartDateTime));
        add('preparationTimeInSeconds: ' + IntToStr(preparationTimeInSeconds));
        add('takeOutDateTime: ' + DateTimeToStr(takeOutDateTime));
        add('takeOutTimeInSeconds: ' + IntToStr(takeOutTimeInSeconds));
        add('isTest: ' + isTest.ToString); }

      vdesc := 0;

      if CountBenefits > 0 then
      begin
        // add('');
        // add('== DADOS DE BENEFICIOS ==');
        for x := 0 to CountBenefits - 1 do
        begin
          vdesc := vdesc + benefits[x].value;
        end;

      end;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_EMPRESA').value :=
        strtoint(FrmServidor.empresa);

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ID').value := sequenciapedido;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_EMISSAO').asDatetIME :=
        createdAt;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_ENTREGA').asDatetIME :=
        createdAt;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring := '';

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DELIVERY').asstring := 'S';
      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_STATUS_DELIVERY').asstring := 'A';
      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_STATUS').asstring := 'A';

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_DT_LANCAMENTO').asDatetIME := Now;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('pev_dt_hr_atedimento')
        .asDatetIME := Now;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_USUARIO').asstring := '1';

      if deliveryFee > 0 then
      begin
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_VALOR_SERV').value := 'V';
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TX_SERV').value :=
          deliveryFee;
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value :=
          deliveryFee;
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_DESP_FRETE').value :=
          deliveryFee;
      end;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL').asfloat :=
        totalPrice - vdesc;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_SUB_TOTAL').value := totalPrice;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_NOTA').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_PARCELADO')
        .value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_RECEBIDO').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_TOTAL_RECEBER').asfloat :=
        totalPrice - vdesc;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_DESCONTO').value := vdesc;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_ACRESCIMO').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_STATUS').value := 'A';

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_TELA').value := 'A';

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMISSAO').value := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_COD_PED_CLIENTE').asstring :=
        shortreference;

      // BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_PEDIDO_TABLET').asstring :=
      // shortreference;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMPL_ADD').asfloat := 0;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_VALOR_COMPL_RET').asfloat := 0;

      for x := 0 to CountPayments - 1 do
      begin
        { Add('name: ' + FormaPagamentoToStrDesc(payments[x].Name));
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
          Add('externalCode: ' + payments[x].ExternalCode); }

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_FORMA_PAGTO_APP').asstring :=
          payments[x].ExternalCode;
        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_PAGTO_APP').asstring := '';

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TROCO_APP').asfloat :=
          payments[x].changeFor;

        if BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring = ''
        then
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring :=
            'PAGAMENTO: ' + FormaPagamentoToStrDesc(payments[x].Name) + ' ' +
            CurrToStrF(payments[x].value, ffCurrency, 2)
        ELSE
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring :=
            BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_OBSERVACAO').asstring +
            ' / ' + FormaPagamentoToStrDesc(payments[x].Name) + ' ' +
            CurrToStrF(payments[x].value, ffCurrency, 2);

      end;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ENDERECO_APP').asstring :=
        merchant.address.formattedAddress;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TIPO_ENTREGA').asstring := '';

      BotDAO.qryDados2.close;
      BotDAO.qryDados2.sql.Text := 'SELECT * FROM TB_PEDIDO_VENDA_CONFIG';
      BotDAO.qryDados2.open;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring :=
        BotDAO.qryDados2.fieldByName('PVC_NAT_OP_PDV').asstring;

      if BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring <> ''
      then
      begin
        BotDAO.qryDados2.close;
        BotDAO.qryDados2.sql.Text :=
          'SELECT * FROM TB_NATUREZA_OPERACAO WHERE NOP_ID = ' +
          BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_NATUREZA_OPERACAO').asstring;
        BotDAO.qryDados2.open;

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_GERA_FINANCEIRO').asstring :=
          BotDAO.qryDados2.fieldByName('NOP_GERA_FINANCEIRO').asstring;

        if BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_GERA_FINANCEIRO').asstring = 'S'
        then
        begin
          // gerar o financeiro que vem da loja virtual

        end;

      end;

      Telefone := customer.phone;

      BotDAO.qryDados2.close;
      if trim(Telefone) = '' then
        BotDAO.qryDados2.sql.Text := 'SELECT * FROM TB_PESSOA WHERE PES_ID < 0 '
      else
        BotDAO.qryDados2.sql.Text :=
          'SELECT * FROM TB_PESSOA WHERE PES_CLIENTE = ''S'' and PES_CELULAR = '
          + quotedstr(Telefone);
      BotDAO.qryDados2.open;

      BotDAO.TB_PESSOA.open;

      if BotDAO.qryDados2.IsEmpty then
      begin
        // inserir cliente na base
        { add('== DADOS DO CLIENTE ==');
          add('id: ' + customer.id);
          add('uuid: ' + customer.uuid);
          add('name: ' + customer.Name);
          add('cpf/cnpj: ' + customer.taxPayerIdentificationNumber);
          {$REGION 'Motivo do email e phone não retornar/vir em branco' }
        { https://developer.ifood.com.br/docs/mudan%C3%A7a-sobre-dados-sensiveis }
        { {$ENDREGION }
        { add('phone: ' + customer.phone);
          add('email: ' + customer.email);
          add('ordersCountOnRestaurant: ' +
          IntToStr(customer.ordersCountOnRestaurant));
          { add('');
          add('== ENDEREÇO DE ENTREGA ==');
          add('formattedAddress: ' + deliveryAddress.formattedAddress);
          add('country: ' + deliveryAddress.country);
          add('state: ' + deliveryAddress.state);
          add('city: ' + deliveryAddress.city);
          add('neighborhood: ' + deliveryAddress.neighborhood);
          add('streetName: ' + deliveryAddress.streetName);
          add('streetNumber: ' + deliveryAddress.streetNumber);
          add('postalCode: ' + deliveryAddress.postalCode);
          add('reference: ' + deliveryAddress.reference);
          add('complement: ' + deliveryAddress.complement);
          add('  == CORDENADAS ==');
          add('  latitude:  ' + deliveryAddress.coordinates.latitude.ToString);
          add('  longitude: ' + deliveryAddress.coordinates.longitude.ToString);
          add(''); }

        { add('== DADOS DA ENTREGA ==');
          add('  id: ' + IdDeliveryToStrNome(deliveryMethod.id));
          add('  value: ' + CurrToStrF(deliveryMethod.value, ffCurrency, 2));
          add('  minTime: ' + IntToStr(deliveryMethod.minTime));
          add('  maxTime: ' + IntToStr(deliveryMethod.maxTime));
          add('  mode: ' + TypePedidoToStrNome(deliveryMethod.mode));
          add('  deliveredBy: ' + DeliveredByToStrNome(deliveryMethod.deliveredBy));
          add(''); }

        BotDAO.TB_SEQUENCIAL.close;
        BotDAO.TB_SEQUENCIAL.sql.Text :=
          'SELECT * FROM TB_SEQUENCIAL WHERE SEQ_TABELA = ' +
          quotedstr('TB_PESSOA');
        BotDAO.TB_SEQUENCIAL.open;

        if BotDAO.TB_SEQUENCIAL.IsEmpty then
        BEGIN
          BotDAO.TB_SEQUENCIAL.Insert;
          BotDAO.TB_SEQUENCIALSEQ_EMPRESA.value :=
            strtoint(FrmServidor.empresa);
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value := 1;
          BotDAO.TB_SEQUENCIALSEQ_TABELA.value := 'TB_PESSOA';
          BotDAO.TB_SEQUENCIAL.POST;
        END
        ELSE
        BEGIN
          BotDAO.TB_SEQUENCIAL.EDIT;
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value :=
            BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value + 1;
          BotDAO.TB_SEQUENCIAL.POST;
        END;

        BotDAO.TB_PESSOA.Insert;
        BotDAO.TB_PESSOA.fieldByName('PES_ID').value :=
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;
        BotDAO.TB_PESSOA.fieldByName('PES_RSOCIAL_NOME').value := customer.Name;
        BotDAO.TB_PESSOA.fieldByName('PES_FANTASIA_APELIDO').value :=
          customer.Name;

        BotDAO.TB_PESSOA.fieldByName('PES_ENDERECO').value :=
          deliveryAddress.streetName;

        BotDAO.TB_PESSOA.fieldByName('PES_BAIRRO').value :=
          deliveryAddress.neighborhood;

        BotDAO.TB_PESSOA.fieldByName('PES_NUMERO').asstring :=
          deliveryAddress.streetNumber;

        BotDAO.TB_PESSOA.fieldByName('PES_COMPLEMENTO').asstring :=
          deliveryAddress.complement;

        BotDAO.TB_PESSOA.fieldByName('PES_REFERENCIA').asstring :=
          deliveryAddress.reference;

        BotDAO.TB_PESSOA.fieldByName('PES_CEP').asstring :=
          deliveryAddress.postalCode;

        BotDAO.TB_PESSOA.fieldByName('PES_EMAIL').value := customer.email;

        if trim(Telefone) <> '' then
          BotDAO.TB_PESSOA.fieldByName('PES_CELULAR').value := Telefone;

        BotDAO.TB_PESSOA.fieldByName('PES_CLIENTE').value := 'S';

        BotDAO.TB_PESSOA.fieldByName('PES_SELECIONADO').value := 'N';

        BotDAO.TB_PESSOA.fieldByName('PES_TIPO_PESSOA').value := 'C';
        BotDAO.TB_PESSOA.fieldByName('PES_STATUS').value := 'A';
        BotDAO.TB_PESSOA.fieldByName('PES_DT_CADASTRO').asDatetIME := Now;

        BotDAO.TB_PESSOA.POST;

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_CLIENTE').value :=
          BotDAO.TB_SEQUENCIALSEQ_SEQUENCIAL.value;

        BotDAO.TB_CLIENTE.open;
        BotDAO.TB_CLIENTE.Insert;
        BotDAO.TB_CLIENTE.fieldByName('CLI_PESSOA').value :=
          BotDAO.TB_PESSOA.fieldByName('PES_ID').value;
        BotDAO.TB_CLIENTE.fieldByName('CLI_EMPRESA').value :=
          strtoint(FrmServidor.empresa);
        BotDAO.TB_CLIENTE.POST;

        BotDAO.TB_SEQUENCIAL.close;

      end
      else
      begin
        BotDAO.TB_PESSOA.locate('PES_ID', BotDAO.qryDados2.fieldByName('PES_ID')
          .asstring, []);
        BotDAO.TB_PESSOA.EDIT;

        BotDAO.TB_PESSOA.fieldByName('PES_ENDERECO').value :=
          deliveryAddress.streetName;

        BotDAO.TB_PESSOA.fieldByName('PES_BAIRRO').value :=
          deliveryAddress.neighborhood;

        BotDAO.TB_PESSOA.fieldByName('PES_NUMERO').asstring :=
          deliveryAddress.streetNumber;

        BotDAO.TB_PESSOA.fieldByName('PES_COMPLEMENTO').asstring :=
          deliveryAddress.complement;

        BotDAO.TB_PESSOA.fieldByName('PES_REFERENCIA').asstring :=
          deliveryAddress.reference;

        BotDAO.TB_PESSOA.fieldByName('PES_CEP').asstring :=
          deliveryAddress.postalCode;

        BotDAO.TB_PESSOA.fieldByName('PES_EMAIL').value := customer.email;

        BotDAO.TB_PESSOA.POST;

        BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_CLIENTE').value :=
          BotDAO.qryDados2.fieldByName('PES_ID').value;

      end;

      BotDAO.TB_CLIENTE.close;
      BotDAO.TB_PESSOA.close;

      BotDAO.QryDados.close;

      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_QTDE_ITENS').Asinteger :=
        CountItems;

      BotDAO.TB_PEDIDO_VENDA.POST;


      // add('== MERCADORIAS ==');

      for x := 0 to CountItems - 1 do
      begin

        { add('name: ' + Items[x].Name);
          add('quantity: ' + FloatToStr(Items[x].quantity));
          add('price: ' + CurrToStrF(Items[x].Price, ffCurrency, 2));
          add('subItemsPrice: ' + CurrToStrF(Items[x].subItemsPrice,
          ffCurrency, 2));
          add('totalPrice: ' + CurrToStrF(Items[x].totalPrice, ffCurrency, 2));
          add('discount: ' + CurrToStrF(Items[x].discount, ffCurrency, 2));
          add('addition: ' + CurrToStrF(Items[x].addition, ffCurrency, 2));
          add('externalCode: ' + Items[x].ExternalCode);
          add('externalId: ' + Items[x].externalId);
          add('observations: ' + Items[x].observations); }

        BotDAO.TB_PEDIDO_VENDA_ITEM.Insert;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_EMPRESA').value :=
          strtoint(FrmServidor.empresa);

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PEDIDO_VENDA').value :=
          sequenciapedido;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').value
          := x + 1;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_PRODUTO').value :=
          Items[x].ExternalCode;

        { if FrmServidor.JPedido.fieldByName('PEVI_MODO_PREPARO').asstring > ''
          then
          BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_MODO_PREPARO').value :=
          FrmServidor.JPedido.fieldByName('PEVI_MODO_PREPARO').value; }

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QUANTIDADE').asfloat :=
          Items[x].quantity;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SELECIONADO')
          .value := 'S';

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_IMPRESSO').value := 'N';

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_UNITARIO').asfloat
          := Items[x].Price;

        BotDAO.qryDados2.close;
        BotDAO.qryDados2.sql.Text := 'SELECT * FROM TB_PRODUTO WHERE PRD_ID = '
          + Items[x].ExternalCode;
        BotDAO.qryDados2.open;

        UN_PRINCIPAL := BotDAO.qryDados2.fieldByName('PRD_UN_VENDA').asstring;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_TIPO_PRODUTO').value :=
          BotDAO.qryDados2.fieldByName('PRD_TIPO_PRODUTO').asstring;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_FATOR_CONVERSAO')
          .value := 'M';

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QTDE_CONVERSAO')
          .value := 1;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QTDE_ESTOQUE').value :=
          Items[x].quantity;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_QUANTIDADE_NF').asfloat :=
          Items[x].quantity;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VOLUME_ITEM').value :=
          Items[x].quantity;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_UN_VENDA').value :=
          UN_PRINCIPAL;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_DESCONTO').value :=
          Items[x].discount;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_TOTAL').value :=
          Items[x].totalPrice;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_ADD').value :=
          Items[x].addition;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_COMPL_RET')
          .value := 0;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_ACRESCIMO')
          .value := 0;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SUB_TOTAL').value :=
          Items[x].totalPrice - Items[x].discount;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCRICAO').value :=
          BotDAO.qryDados2.fieldByName('PRD_DESCRICAO').value;

        BotDAO.qryDados2.close;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_OBSERVACAO').value :=
          Items[x].observations;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DESCONTO').value :=
          Items[x].discount;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_ACRESCIMO').value := 0;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_DT_LANCAMENTO')
          .asDatetIME := Now;

        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_STATUS_VALOR')
          .value := 'N';

        BotDAO.TB_PEDIDO_VENDA_ITEM.POST;

        // complementos (subitens)
        if Items[x].CountSubItems > 0 then
        begin
          TB_PEDIDO_VENDA_ITEM_COMP.open;

          for i := 0 to Items[x].CountSubItems - 1 do
          begin

            if copy(Items[x].subItems[i].ExternalCode, 1, 1) = 'M' then
            begin
              BotDAO.TB_PEDIDO_VENDA_ITEM.EDIT;
              BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_MODO_PREPARO').value
                := strtoint(copy(Items[x].subItems[i].ExternalCode, 2, 30));
              BotDAO.TB_PEDIDO_VENDA_ITEM.POST;
              // atualizar modo de preparo no produto vinculado

            end
            else
            begin

              { add('  name: ' + Items[x].subItems[i].Name);
                add('  quantity: ' + FloatToStr(Items[x].subItems[i].quantity));
                add('  totalPrice: ' + CurrToStrF(Items[x].subItems[i].totalPrice,
                ffCurrency, 2));
                add('  discount: ' + CurrToStrF(Items[x].subItems[i].discount,
                ffCurrency, 2));
                add('  addition: ' + CurrToStrF(Items[x].subItems[i].addition,
                ffCurrency, 2));
                add('  externalCode: ' + Items[x].subItems[i].ExternalCode); }

              TB_PEDIDO_VENDA_ITEM_COMP.Insert;
              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_EMPRESA').value :=
                strtoint(FrmServidor.empresa);

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_PEDIDO_VENDA').value
                := BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName
                ('PEVI_PEDIDO_VENDA').value;

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_ITEM').value :=
                BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_SEQUENCIA').value;

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_COMPLEMENTO').value :=
                strtoint(copy(Items[x].subItems[i].ExternalCode, 2, 30));

              if copy(Items[x].subItems[i].ExternalCode, 1, 1) = 'A' then
                TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').value := 'A';

              if copy(Items[x].subItems[i].ExternalCode, 1, 1) = 'R' then
                TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_TIPO').value := 'R';

              TB_PEDIDO_VENDA_ITEM_COMP.fieldByName('PEVC_VALOR').value :=
                Items[x].subItems[i].totalPrice;

              TB_PEDIDO_VENDA_ITEM_COMP.POST;

            end;

          end;

          TB_PEDIDO_VENDA_ITEM_COMP.close;
        end;

      end;

      RatearTxServicoPedidoItem(sequenciapedido, deliveryFee);
      CorrigeRateio(sequenciapedido);

    end;
  finally

    Pedido.free;
  end;

  // BotDAO.TR.CommitRetaining;

  // Imprimir Fichas ...

  TR.Commit;

  TGlobal.GetInstance.CarregarParametrosSistema(1, 1);
  ImprimirItensPedido(sequenciapedido);

  waPedidoWeb(BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ID').value,
    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_CLIENTE').value,
    BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_EMPRESA').Asinteger, '');

  // se tiver relatorio configurado imprimir
  if (FrmServidor.CheckBox5.Checked) and (FrmServidor.edt_relatorio.Text <> '')
  then
    ImprimirPedido(BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_ID').value);

end;

procedure TBotDAO.RatearTxServicoPedidoItem(pPedido: Integer; pValor: Currency);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try

    Qry.Connection := CN;
    Qry.transaction := TR;
    Qry.close;
    Qry.sql.clear;
    Qry.sql.add
      ('update TB_PEDIDO_VENDA_ITEM set                                                                                                                                                      ');
    Qry.sql.add
      (' pevi_valor_tx_servico = round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) - coalesce(pevi_valor_compl_ret, 0)                              ');
    Qry.sql.add
      ('                              + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_acresc_rateado, 0)) *  cast(:Acresc as numeric(15, 4)) / 100 ), 2)  ,   ');
    Qry.sql.add
      ('pevi_valor_total =    ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) - coalesce(pevi_valor_compl_ret, 0)                                       ');
    Qry.sql.add
      ('                        + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_acresc_rateado, 0)) +                                                ');
    Qry.sql.add
      ('                     round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) - coalesce(pevi_valor_compl_ret, 0)                                  ');
    Qry.sql.add
      ('                          + coalesce(pevi_valor_compl_add, 0) + coalesce(pevi_valor_acrescimo, 0) + coalesce(pevi_acresc_rateado, 0)) *  cast(:Acresc as numeric(15, 4)) / 100 ), 2))        ');
    Qry.sql.add
      ('where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                                             ');
    Qry.sql.add
      ('      (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                                                                                       ');
    Qry.paramByName('Acresc').AsCurrency := pValor;
    Qry.paramByName('PEVI_EMPRESA').Asinteger := strtoint(FrmServidor.empresa);
    Qry.paramByName('PEVI_PEDIDO_VENDA').Asinteger := pPedido;
    Qry.execSQL;
    Qry.close;
  finally
    FreeAndNil(Qry);
  end;
end;

procedure TBotDAO.CorrigeRateio(pPedido: Integer);
var
  Qry: TFDQuery;
  diferenca: real;
begin
  Qry := TFDQuery.Create(nil);

  Qry.Connection := CN;
  Qry.transaction := TR;
  Qry.close;
  Qry.sql.clear;
  Qry.sql.add
    ('select sum(PEVI_VALOR_TX_SERVICO) as total from tb_pedido_venda_item where PEVI_PEDIDO_VENDA = '
    + IntToStr(pPedido));
  Qry.open;
  if Qry.fieldByName('total').value <> BotDAO.TB_PEDIDO_VENDA.fieldByName
    ('PEV_TOTAL_TX_SERV').value then
  begin
    BotDAO.TB_PEDIDO_VENDA_ITEM.EDIT;
    diferenca := Qry.fieldByName('total').value -
      BotDAO.TB_PEDIDO_VENDA.fieldByName('PEV_TOTAL_TX_SERV').value;

    if diferenca > 0 then
      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_TX_SERVICO').value :=
        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_TX_SERVICO').value -
        diferenca

    else
      BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_TX_SERVICO').value :=
        BotDAO.TB_PEDIDO_VENDA_ITEM.fieldByName('PEVI_VALOR_TX_SERVICO').value +
        diferenca;

    BotDAO.TB_PEDIDO_VENDA_ITEM.POST;
  end;

end;

procedure TBotDAO.AtualizarItemImpresso(pPedido, pItem: Integer);
var
  QueryAlterarItens: TFDQuery;
begin
  QueryAlterarItens := TFDQuery.Create(nil);
  try
    QueryAlterarItens.Connection := CN;
    QueryAlterarItens.transaction := TR;
    // Exclui todos os itens
    QueryAlterarItens.close;
    QueryAlterarItens.sql.clear;
    QueryAlterarItens.sql.add
      (' update TB_PEDIDO_VENDA_ITEM set                       ');
    QueryAlterarItens.sql.add
      ('     PEVI_IMPRESSO = ''S''                              ');
    QueryAlterarItens.sql.add
      (' where (PEVI_EMPRESA = :PEVI_EMPRESA) and              ');
    QueryAlterarItens.sql.add
      ('       (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and    ');
    QueryAlterarItens.sql.add
      ('       (PEVI_SEQUENCIA = :PEVI_SEQUENCIA)              ');

    QueryAlterarItens.paramByName('PEVI_EMPRESA').Asinteger :=
      TGlobal.GetInstance.EmpId;
    QueryAlterarItens.paramByName('PEVI_PEDIDO_VENDA').Asinteger := pPedido;
    QueryAlterarItens.paramByName('PEVI_SEQUENCIA').Asinteger := pItem;
    QueryAlterarItens.execSQL;

    // if BotDAO.TR.Active then
    // BotDAO.TR.Commit;
    QueryAlterarItens.close;
  finally
    FreeAndNil(QueryAlterarItens);
  end;
end;

procedure TBotDAO.ImprimirItensPedido(pPedido: Integer);
var
  Query: TFDQuery;
  vControleSetor, vControleImpressao: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := CN;
    Query.transaction := TR;
    Query.close;
    Query.sql.clear;
    Query.sql.add
      ('  select                                                                                                                ');
    Query.sql.add
      ('        tb_pedido_venda_item.pevi_pedido_venda,                                                                         ');
    Query.sql.add
      ('        tb_pedido_venda_item.pevi_sequencia,                                                                            ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_setor,                                                                                 ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_arquivo,                                                                               ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_sequencia,                                                                             ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_impressora,                                                                            ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_impressora,                                                                            ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_preview,                                                                               ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_dialog,                                                                                ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_agrupar_itens,                                                                         ');
    Query.sql.add
      ('        tb_setor_impressoes.simp_nr_vias,                                                                               ');
    Query.sql.add
      ('        tb_impressora.imp_caminho                                                                                       ');
    Query.sql.add
      ('    from tb_pedido_venda_item                                                                                           ');
    Query.sql.add
      ('       left outer join tb_produto on (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                            ');
    Query.sql.add
      ('       left outer join tb_setor on (tb_produto.prd_setor = tb_setor.set_id)                                             ');
    Query.sql.add
      ('       left outer join tb_setor_impressoes on (tb_setor.set_id = tb_setor_impressoes.simp_setor)                        ');
    Query.sql.add
      ('       left outer join tb_impressora on (tb_setor_impressoes.simp_impressora = tb_impressora.imp_id                  )  ');
    Query.sql.add
      ('    where                                                                                                               ');
    Query.sql.add
      ('          (tb_pedido_venda_item.pevi_empresa = :empresa)                                                                ');
    Query.sql.add
      ('       and                                                                                                              ');
    Query.sql.add
      ('          (tb_pedido_venda_item.pevi_pedido_venda = :pedido)                                                            ');
    Query.sql.add
      ('       and                                                                                                              ');
    Query.sql.add
      ('           (tb_produto.prd_imprimir_restaurante = ''S'')                                                                ');
    Query.sql.add
      ('       and                                                                                                              ');
    Query.sql.add
      ('          (tb_setor_impressoes.simp_impressora > 0)                                                                     ');
    Query.sql.add
      ('       and  (coalesce(tb_pedido_venda_item.pevi_impresso, ''N'') <> ''S'')                                            ');

    Query.sql.add
      ('    order by tb_setor_impressoes.simp_setor, tb_setor_impressoes.simp_sequencia, tb_pedido_venda_item.pevi_sequencia ');

    Query.paramByName('empresa').Asinteger := TGlobal.GetInstance.EmpId;
    Query.paramByName('pedido').Asinteger := pPedido;
    Query.open;
    if not(Query.RecordCount > 0) then
      Exit;
    vControleSetor := 0;
    vControleImpressao := 0;

    while not(Query.eof) do
    begin
      if (Query.fieldByName('simp_agrupar_itens').asstring = 'S') then
      begin
        if ((vControleSetor <> Query.fieldByName('simp_setor').Asinteger) or
          (vControleImpressao <> Query.fieldByName('simp_sequencia').Asinteger))
        then
          UGeradorRelatorio.PrepararRelatorio(Query.fieldByName('simp_arquivo')
            .Asinteger, Query.fieldByName('pevi_pedido_venda').Asinteger,
            Query.fieldByName('simp_setor').Asinteger, true,
            (Query.fieldByName('simp_preview').asstring = 'S'),
            (Query.fieldByName('simp_dialog').asstring = 'S'), true,
            Query.fieldByName('imp_caminho').asstring,
            Query.fieldByName('simp_nr_vias').Asinteger);

        vControleSetor := Query.fieldByName('simp_setor').Asinteger;
        vControleImpressao := Query.fieldByName('simp_sequencia').Asinteger;

        // Att Item IMPRESSO = 'S'
        AtualizarItemImpresso(Query.fieldByName('pevi_pedido_venda').Asinteger,
          Query.fieldByName('pevi_sequencia').Asinteger);
      end
      else
      begin

        UGeradorRelatorio.PrepararRelatorio(Query.fieldByName('simp_arquivo')
          .Asinteger, Query.fieldByName('pevi_pedido_venda').Asinteger,
          Query.fieldByName('pevi_sequencia').Asinteger, true,
          (Query.fieldByName('simp_preview').asstring = 'S'),
          (Query.fieldByName('simp_dialog').asstring = 'S'), true,
          Query.fieldByName('imp_caminho').asstring,
          Query.fieldByName('simp_nr_vias').Asinteger);

        // Att Item IMPRESSO = 'S'
        AtualizarItemImpresso(Query.fieldByName('pevi_pedido_venda').Asinteger,
          Query.fieldByName('pevi_sequencia').Asinteger);

      end;
      Query.next;
    end;
  finally
    FreeAndNil(Query);
  end;

end;

procedure TBotDAO.ImprimirPedido(pPedido: Integer);
begin

  UGeradorRelatorio.PrepararRelatorio(strtoint(FrmServidor.edt_relatorio.Text),
    pPedido, 0, true, false, false, true, '', 1);

end;

function TBotDAO.waPedidoWeb(PedidoVenda: Integer; idpessoa: Integer;
  empresa: Integer; situacao: string): String;
var
  Query: TFDQuery;
  mensagem: TStringList;
  link, celular: string;
begin

  mensagem := TStringList.Create;
  Query := TFDQuery.Create(self);
  Query.Connection := CN;
  Query.transaction := TR;

  Query.sql.Text := 'select * from tb_empresa where emp_id = ' +
    IntToStr(empresa);
  Query.open;
  mensagem.add('*' + Query.fieldByName('EMP_FANTASIA').asstring + '*');
  mensagem.add('');

  Query.close;
  Query.sql.Text := 'select * from TB_MESA_CONF where MSC_EMPRESA = ' +
    IntToStr(empresa);
  Query.open;

  if FrmServidor.MSGENTREGUE = '' then
    mensagem.add('*Já recebemos seu pedido*!')
  ELSE
    mensagem.add(FrmServidor.MSGENTREGUE);

  mensagem.add('');

  Query.close;
  Query.sql.Text :=
    'select * from tb_pedido_venda inner join tb_pessoa ON pes_id = pev_cliente left join tb_cidade on CID_ID = PES_CIDADE where PEV_ID = '
    + IntToStr(PedidoVenda) + ' and pev_empresa = ' + IntToStr(empresa);
  Query.open;

  // mensagem.Add('PEDIDO: *' + Query.FieldByName('PEV_ID').AsString + '* - ' +
  // Query.FieldByName('PEV_DT_EMISSAO').AsString);

  mensagem.add('DATA DO PEDIDO: *' + Query.fieldByName('PEV_DT_EMISSAO')
    .asstring + '*');

  mensagem.add('');

  mensagem.add('Nome: *' + Query.fieldByName('PES_FANTASIA_APELIDO')
    .asstring + '*');

  mensagem.add('Endereco: ' + Query.fieldByName('PES_ENDERECO').asstring + ', '
    + Query.fieldByName('PES_NUMERO').asstring);
  mensagem.add('Bairro ' + Query.fieldByName('PES_BAIRRO').asstring);
  mensagem.add('Complemento: ' + Query.fieldByName('PES_COMPLEMENTO').asstring);
  mensagem.add('Cidade: ' + Query.fieldByName('CID_NOME').asstring);
  if Query.fieldByName('PES_REFERENCIA').asstring <> '' then
    mensagem.add('Referência: ' + Query.fieldByName('PES_REFERENCIA').asstring);

  if Query.fieldByName('PES_TELEFONE').asstring <> '' then
    mensagem.add('Telefone: ' + Query.fieldByName('PES_TELEFONE').asstring);

  if Query.fieldByName('PES_CELULAR').asstring <> '' then
    mensagem.add('Celular: ' + Query.fieldByName('PES_CELULAR').asstring);
  mensagem.add('');

  if Query.fieldByName('PEV_OBSERVACAO').asstring <> '' then
    mensagem.add('Obs: ' + Query.fieldByName('PEV_OBSERVACAO').asstring);

  mensagem.add('');

  mensagem.add('TOTAL DO PEDIDO: *' + formatFloat('0.00',
    Query.fieldByName('PEV_VALOR_TOTAL').value) + '*');
  mensagem.add('');

  mensagem.add('Produtos: ');

  Query.close;
  Query.sql.Text :=
    'select * from tb_pedido_venda_item where PEVI_PEDIDO_VENDA = ' +
    IntToStr(PedidoVenda) + ' and pevi_empresa = ' + IntToStr(empresa);
  Query.open;

  Query.first;

  while not Query.eof do
  begin
    mensagem.add('```' + Query.fieldByName('PEVI_QUANTIDADE').asstring + ' X ' +
      Query.fieldByName('PEVI_DESCRICAO').asstring + ' (' + formatFloat('0.00',
      Query.fieldByName('PEVI_VALOR_TOTAL').value) + ')```');
    Query.next;
  end;

  if FrmServidor.MSGOBS <> '' then
  begin
    mensagem.add('Observações: ' + FrmServidor.MSGOBS);
  end;

  Query.close;
  Query.sql.Text := 'select * from tb_pessoa  where PES_id = ' +
    IntToStr(idpessoa);
  Query.open;

  celular := trim(Query.fieldByName('PES_CELULAR').asstring);
  celular := GetStrNumber(celular);

  if celular <> '' then
  begin
    if FrmServidor.Panel1.Caption = 'OFFLINE' then
    begin
      result := 'Servidor WhatsUP desconectado!';
      Exit
    end;

    if not FrmScravUP.Inject1.Auth then
      result := 'Conecte no WhastUP Primeiro!'
    else
    begin
      try
        FrmScravUP.Inject1.send(celular, mensagem.Text);
        result := '0';
        mensagem.add('Celular enviado: ' + celular);

        if copy(celular, 3, 1) = '9' then
        begin
          celular := copy(celular, 1, 2) + copy(celular, 4, 8);

          FrmScravUP.Inject1.send(celular, mensagem.Text);
          result := '0';
          mensagem.add('Celular enviado: ' + celular);
        end;

      except
        FrmServidor.Log.lines.add('Celular inválido: ' +
          Query.fieldByName('PES_CELULAR').asstring);
      end;
    end;
  end
  else
  begin

    mensagem.add('Pessoa ' + Query.fieldByName('PES_ID').asstring + '-' +
      Query.fieldByName('PES_RSOCIAL_NOME').asstring +
      ' não tem celular cadastrado pra envio da Mensagem.');

    result := 'Pessoa ' + Query.fieldByName('PES_ID').asstring + '-' +
      Query.fieldByName('PES_RSOCIAL_NOME').asstring +
      ' não tem celular cadastrado pra envio da Mensagem.';
  end;

  FrmServidor.Log.lines.add(mensagem.Text);
  Query.Destroy;
  Query := nil;
  mensagem.Destroy;
  mensagem := nil;

end;

function TBotDAO.GetStrNumber(const S: string): string;
var
  vText: PChar;
begin
  vText := PChar(S);
  result := '';

  while (vText^ <> #0) do
  begin
{$IFDEF UNICODE}
    if CharInSet(vText^, ['0' .. '9']) then
{$ELSE}
    if vText^ in ['0' .. '9'] then
{$ENDIF}
      result := result + vText^;

    Inc(vText);
  end;
end;

end.
