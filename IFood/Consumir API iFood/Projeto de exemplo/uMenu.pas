unit uMenu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, DateUtils,
  StdCtrls, ComCtrls, ExtCtrls, Grids, Dialogs, DBGrids, UITypes,DBClient, DB,
  {iFood}
    iFoodManager,      {Controle de envio e retorno das requisições do iFood}
    iFood.Types,       {Tipos padrões que foram criados para usar os End-Point's}
    iFood.Utils,       {Lista de funções uteis que podem ser utilizadas}
    iFood.Polling,     {Guarda informações retornadas do polling}
    iFood.Pedidos,     {Guarda informações retornadas do pedido}
    iFood.Restaurante; {Guarda informações retornadas do restaurante}

type
  TfrmMenu = class(TForm)
    gbxConfig: TGroupBox;
    lblConfigClientId: TLabel;
    lblConfigClientSecret: TLabel;
    lblConfigUsuario: TLabel;
    lblConfigSenha: TLabel;
    edtClientID: TEdit;
    edtClientSecret: TEdit;
    edtUsuario: TEdit;
    edtSenha: TEdit;
    pgMenu: TPageControl;
    tbRetorno: TTabSheet;
    tbFila: TTabSheet;
    tbPedido: TTabSheet;
    mRetorno: TMemo;
    gbxEvento: TGroupBox;
    btnEventoLimpar: TButton;
    btnEventoDetalharPedido: TButton;
    gbxPedido: TGroupBox;
    pnConfig: TPanel;
    btnConfigObterAutorizacao: TButton;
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
    lblConfigFusoHorario: TLabel;
    edtUFFusoHorario: TEdit;
    gbxPedidoAlterarStatus: TGroupBox;
    rgPedidoAlterarStatus: TRadioGroup;
    btnPedidoAlterarStatus: TButton;
    edtMerchantId: TEdit;
    lblConfigMerchantId: TLabel;
    gbxCardapio: TGroupBox;
    mCardapio: TMemo;
    gbxCardapioCategoria: TGroupBox;
    btnCardapioCategoriaListar: TButton;
    btnCardapioCategoriaAdd: TButton;
    btnCardapioCategoriaLinkar: TButton;
    gbxCardapioItem: TGroupBox;
    btnCardapioItemListar: TButton;
    btnCardapioItemAdd: TButton;
    btnCardapioItemLinkar: TButton;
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
    procedure btnConfigObterAutorizacaoClick(Sender: TObject);
    procedure tPollingTimer(Sender: TObject);
    procedure btnEventoDetalharPedidoClick(Sender: TObject);
    procedure btnPedidoVoltarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ckbMonitorarClick(Sender: TObject);
    procedure btnPedidoAlterarStatusClick(Sender: TObject);
    procedure btnEventoLimparClick(Sender: TObject);
    procedure btnLojaAltStatusClick(Sender: TObject);
    procedure cdsPollingcreatedAtGetText(Sender: TField; var Text: string; DisplayText: Boolean);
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
  private
  public
    //Declaração da variável que será utilizada no projeto
    MyiFood: TiFoodManager;
  end;

var
  frmMenu: TfrmMenu;

implementation

{$R *.dfm}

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
      Add('name: '+name);
      Add('createdAt: '+DateTimeToStr(createdAt));
      Add('companyGroup: '+companyGroup);
      Add('locale: '+locale);
      Add('status: '+status);
      Add('timezone: '+timezone);
      Add('Id: '+Id);
      Add('currency: '+MoedatoToStrNome(currency));
      Add('Existem mais campos que podem ser visualizados...');
    end;
    MRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
  end
  else
    mLoja.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
end;

procedure TfrmMenu.btnCarcadpioCategoriaComplementoAddClick(Sender: TObject);
var
  Name, QuantMin, QuantMax, Sequence, ExternalCode, Status: string;
  sfStatus: TiFoodStatus;
  ok: boolean;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Categoria Complemento Adicionar', 'Name', Name)) then
      exit;

    if not(InputQuery('Categoria Complemento Adicionar', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('Categoria Complemento Adicionar', 'Status', Status)) then
      exit;

    if not(InputQuery('Categoria Complemento Adicionar', 'Sequence', Sequence)) then
      exit;

    {Mínimo 0}
    if not(InputQuery('Categoria Complemento Adicionar', 'QuantMin', QuantMin)) then
      exit;

    {Máximo 99}
    if not(InputQuery('Categoria Complemento Adicionar', 'QuantMax', QuantMax)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
    if not ok then
      raise Exception.Create('Status invalido, informe: AVAILABLE ou UNAVAILABLE');

    if MyiFood.CardapioCategoriaSubItemAdicionar(edtMerchantId.Text,
                                                  Name,
                                                  ExternalCode,
                                                  sfStatus,
                                                  StrToIntDef(Sequence, 1),
                                                  StrToIntDef(QuantMin, 1),
                                                  StrToIntDef(QuantMax, 1)) then
      mCardapio.Lines.Text := 'Categoria complemento adicionado com sucesso!'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCarcadpioCategoriaComplementoAlterarClick(
  Sender: TObject);
var
  Name, QuantMin, QuantMax, Sequence, ExternalCode, Status: string;
  sfStatus: TiFoodStatus;
  ok: boolean;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Categoria Complemento Adicionar', 'ExternalCode', ExternalCode)) then
      exit;


    if not(InputQuery('Categoria Complemento Alterar', 'Name', Name)) then
      exit;

    if not(InputQuery('Categoria Complemento Alterar', 'Status', Status)) then
      exit;

    if not(InputQuery('Categoria Complemento Alterar', 'Sequence', Sequence)) then
      exit;

    {Mínimo 0}
    if not(InputQuery('Categoria Complemento Alterar', 'QuantMin', QuantMin)) then
      exit;

    {Máximo 99}
    if not(InputQuery('Categoria Complemento Alterar', 'QuantMax', QuantMax)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
    if not ok then
      raise Exception.Create('Status invalido, informe: AVAILABLE ou UNAVAILABLE');

    if MyiFood.CardapioCategoriaSubItemAlterar(edtMerchantId.Text,
                                                  Name,
                                                  ExternalCode,
                                                  sfStatus,
                                                  StrToIntDef(Sequence, 1),
                                                  StrToIntDef(QuantMin, 1),
                                                  StrToIntDef(QuantMax, 1)) then
      mCardapio.Lines.Text := 'Categoria complemento alterada com sucesso!'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioCategoriaAddClick(Sender: TObject);
var
  Name, Description, ExternalCode, Order: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Categoria Adicionar', 'Name', Name)) then
      exit;

    if not(InputQuery('Categoria Adicionar', 'Description', Description)) then
      exit;

    if not(InputQuery('Categoria Adicionar', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('Categoria Adicionar', 'Order', Order)) then
      exit;

    {Ainda não é possível criar uma categoria usando o template "Pizza"}
    if MyiFood.CardapioCategoriaAdicionar(edtMerchantId.Text, Name, Description, ExternalCode, StrToIntDef(Order, 0), ctPizza) then
      mCardapio.Lines.Text := 'Categoria adicionada com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioCategoriaLinkarClick(Sender: TObject);
var
  Order, ExternalCodeCategory, ExternalCodeItem: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Categoria Linkar Item', 'Order', Order)) then
      exit;

    if not(InputQuery('Categoria Linkar Item', 'ExternalCodeCategory', ExternalCodeCategory)) then
      exit;

    if not(InputQuery('Categoria Linkar Item', 'ExternalCodeItem', ExternalCodeItem)) then
      exit;

    if MyiFood.CardapioCategoriaLinkarItem(edtMerchantId.Text, ExternalCodeCategory, ExternalCodeItem, StrToIntDef(Order, 1)) then
      mCardapio.Lines.Text := 'Categoria linkada com o item com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioCategoriaListarClick(Sender: TObject);
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if MyiFood.CardapioCategoriaListar(edtMerchantId.Text) then
      mCardapio.Lines.Text := MyiFood.GetRetorno
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemAddClick(Sender: TObject);
var
  Name, Description, ExternalCode, PathImage, PriceOriginal, Price, Status: string;
  sfStatus: TiFoodStatus;
  ok: boolean;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Item Adicionar', 'Name', Name)) then
      exit;

    if not(InputQuery('Item Adicionar', 'Description', Description)) then
      exit;

    if not(InputQuery('Item Adicionar', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('Item Adicionar', 'PathImage', PathImage)) then
      exit;

    if not(InputQuery('Item Adicionar', 'PriceOriginal', PriceOriginal)) then
      exit;

    if not(InputQuery('Item Adicionar', 'Price', Price)) then
      exit;

    if not(InputQuery('Item Adicionar', 'Status', Status)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
    if not ok then
      raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');

    if MyiFood.CardapioItemAdicionar(edtMerchantId.Text,
                                     Name,
                                     Description,
                                     ExternalCode,
                                     PathImage,
                                     StrToFloatDef(PriceOriginal, 1),
                                     StrToFloatDef(Price, 1),
                                     sfStatus,
                                     sfStatus) then
      mCardapio.Lines.Text := 'Item adicionado com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemAlterarClick(Sender: TObject);
var
  Name, Description, ExternalCode, PathImage, PriceOriginal, Price, Status: string;
  sfStatus: TiFoodStatus;
  ok: boolean;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Item Alterar', 'Name', Name)) then
      exit;

    if not(InputQuery('Item Alterar', 'Description', Description)) then
      exit;

    if not(InputQuery('Item Alterar', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('Item Alterar', 'PathImage', PathImage)) then
      exit;

    if not(InputQuery('Item Alterar', 'PriceOriginal', PriceOriginal)) then
      exit;

    if not(InputQuery('Item Alterar', 'Price', Price)) then
      exit;

    if not(InputQuery('Item Alterar', 'Status', Status)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
    if not ok then
      raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');

    if MyiFood.CardapioItemAlterar(edtMerchantId.Text,
                                     Name,
                                     Description,
                                     ExternalCode,
                                     PathImage,
                                     StrToFloatDef(PriceOriginal, 1),
                                     StrToFloatDef(Price, 1),
                                     sfStatus,
                                     sfStatus) then
      mCardapio.Lines.Text := 'Item alterado com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemAlterarPrecoClick(Sender: TObject);
var
  ExternalCode, Price: string;
  aStringList: TStringList;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Item Alterar Preço', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('Item Alterar Preço', 'Price', Price)) then
      exit;

    aStringList := TStringList.Create;
    try
      aStringList.Add(edtMerchantId.Text);
      if MyiFood.CardapioItemAlterarPreco(aStringList, ExternalCode,
        StrToFloatDef(Price, 0), IncMinute(now, 2)) then {Sempre incremente 2 minutos na data. Se colocar menos, pode dar erro.}
        mCardapio.Lines.Text := 'Preço do item alterado com sucesso!'
      else
        raise Exception.Create(MyiFood.GetRetorno);
    finally
      aStringList.Free;
    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemAlterarStatusClick(Sender: TObject);
var
  ExternalCode, Status: string;
  ok: boolean;
  sfStatus: TiFoodStatus;
begin
  try
    // Infelizmente se ficar mudando o status de um produto em um curto espaço de tempo o iFood dirá que deu certo. Porém na verdade não alterou
    // Recomenda-se esperar um intervalo de 10min entre cada alteração de status do produto

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Item Alterar Status', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('Item Alterar Status', 'Status', Status)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
    if not ok then
      raise Exception.Create('Status invalido, informe: AVAILABLE ou UNAVAILABLE');

    if MyiFood.CardapioItemAlterarStatus(edtMerchantId.Text, ExternalCode, sfStatus) then
      mCardapio.Lines.Text := 'Status alterado com sucesso.'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemImagemClick(Sender: TObject);
var
  ExternalCode, PathImage: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Item Alterar Imagem', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('Item Alterar Imagem', 'PathImage', PathImage)) then
      exit;

    if MyiFood.CardapioItemAlterarImagem(edtMerchantId.Text,
                                         ExternalCode,
                                         PathImage) then
      mCardapio.Lines.Text := 'Imagem adicionada/alterada com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemLinkarClick(Sender: TObject);
var
  QuantMin, QuantMax, Order, ExternalCodeCategoriaComplemento, ExternalCodeItem: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Item Linkar Cat. SubItem', 'ExternalCodeItem', ExternalCodeItem)) then
      exit;

    if not(InputQuery('Item Linkar Cat. SubItem', 'ExternalCodeCategoriaComplemento', ExternalCodeCategoriaComplemento)) then
      exit;

    if not(InputQuery('Item Linkar Cat. SubItem', 'Order', Order)) then
      exit;

    {Mínimo 0}
    if not(InputQuery('Item Linkar Cat. SubItem', 'QuantMin', QuantMin)) then
      exit;

    {Máximo 99}
    if not(InputQuery('Item Linkar Cat. SubItem', 'QuantMax', QuantMax)) then
      exit;

    if MyiFood.CardapioItemLinkarCategoriaSubItem(edtMerchantId.Text,
                                                  ExternalCodeItem,
                                                  ExternalCodeCategoriaComplemento,
                                                  StrToIntDef(Order, 1),
                                                  StrToIntDef(QuantMin, 1),
                                                  StrToIntDef(QuantMax, 1)) then
      mCardapio.Lines.Text := 'Item linkado com a categoria de SubItem com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioItemListarClick(Sender: TObject);
var
  CategoryId: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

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
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioSubItemAddClick(Sender: TObject);
var
  Name, Description, ExternalCode, Price, Status: string;
  sfStatus: TiFoodStatus;
  ok: boolean;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('SubItem Adicionar', 'Name', Name)) then
      exit;

    if not(InputQuery('SubItem Adicionar', 'Description', Description)) then
      exit;

    if not(InputQuery('SubItem Adicionar', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('SubItem Adicionar', 'Price', Price)) then
      exit;

    if not(InputQuery('SubItem Adicionar', 'Status', Status)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
    if not ok then
      raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');

    if MyiFood.CardapioSubItemAdicionar(edtMerchantId.Text,
                                        Name,
                                        Description,
                                        ExternalCode,
                                        StrToFloatDef(Price, 1),
                                        sfStatus,
                                        sfStatus) then
      mCardapio.Lines.Text := 'SubItem adicionado com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioSubItemAlterarClick(Sender: TObject);
var
  Name, Description, ExternalCode, PathImage, PriceOriginal, Price, Status: string;
  sfStatus: TiFoodStatus;
  ok: boolean;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Sub Item Alterar', 'Name', Name)) then
      exit;

    if not(InputQuery('Sub Item Alterar', 'Description', Description)) then
      exit;

    if not(InputQuery('Sub Item Alterar', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('Sub Item Alterar', 'PathImage', PathImage)) then
      exit;

    if not(InputQuery('Sub Item Alterar', 'PriceOriginal', PriceOriginal)) then
      exit;

    if not(InputQuery('Sub Item Alterar', 'Price', Price)) then
      exit;

    if not(InputQuery('Sub Item Alterar', 'Status', Status)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
    if not ok then
      raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');
    //Utiliza o mesmo End-point de alterar um Item base
    if MyiFood.CardapioItemAlterar(edtMerchantId.Text,
                                     Name,
                                     Description,
                                     ExternalCode,
                                     PathImage,
                                     StrToFloatDef(PriceOriginal, 1),
                                     StrToFloatDef(Price, 1),
                                     sfStatus,
                                     sfStatus) then
      mCardapio.Lines.Text := 'Sub Item alterado com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioSubItemAlterarPrecoClick(Sender: TObject);
var
  ExternalCode, Price: string;
  aStringList: TStringList;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('SubItem Alterar Preço', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('SubItem Alterar Preço', 'Price', Price)) then
      exit;

    aStringList := TStringList.Create;
    try
      aStringList.Add(edtMerchantId.Text);
      //Utiliza o mesmo End-point de alterar um Item base
      if MyiFood.CardapioItemAlterarPreco(aStringList, ExternalCode,
        StrToFloatDef(Price, 0), IncMinute(now, 2)) then {Sempre incremente 2 minutos na data. Se colocar menos, pode dar erro.}
        mCardapio.Lines.Text := 'Preço do item alterado com sucesso!'
      else
        raise Exception.Create(MyiFood.GetRetorno);
    finally
      aStringList.Free;
    end;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioSubItemAlterarStatusClick(Sender: TObject);
var
  ExternalCode, Status: string;
  ok: boolean;
  sfStatus: TiFoodStatus;
begin
  try
    // Infelizmente se ficar mudando o status de um produto em um curto espaço de tempo o iFood dirá que deu certo. Porém na verdade não alterou
    // Recomenda-se esperar um intervalo de 10min entre cada alteração de status do produto

    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('SubItem Alterar Status', 'ExternalCode', ExternalCode)) then
      exit;

    if not(InputQuery('SubItem Alterar Status', 'Status', Status)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
    if not ok then
      raise Exception.Create('Status: AVAILABLE ou UNAVAILABLE');

    //Utiliza o mesmo End-point de alterar um Item base
    if MyiFood.CardapioItemAlterarStatus(edtMerchantId.Text, ExternalCode, sfStatus) then
      mCardapio.Lines.Text := 'Status alterado com sucesso.'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioSubItemLinkarClick(Sender: TObject);
var
  Order, ExternalCodeCategoriaComplemento, ExternalCodeSubItem: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Categoria Complemento Linkar SubItem', 'ExternalCodeCategoriaComplemento', ExternalCodeCategoriaComplemento)) then
      exit;

    if not(InputQuery('Categoria Complemento Linkar SubItem', 'ExternalCodeSubItem', ExternalCodeSubItem)) then
      exit;

    if not(InputQuery('Categoria Complemento Linkar SubItem', 'Order', Order)) then
      exit;

    if MyiFood.CardapioCategoriaSubItemLinkarSubItem(edtMerchantId.Text,
                                                  ExternalCodeCategoriaComplemento,
                                                  ExternalCodeSubItem,
                                                  StrToIntDef(Order, 1)) then
      mCardapio.Lines.Text := 'Categoria Complemento linkado com Sub Item com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnCardapioSubItemListarClick(Sender: TObject);
var
  SkuId: string;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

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
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.btnLojaAltStatusClick(Sender: TObject);
var
  Status, Motivo: string;
  sfStatus: TiFoodStatus;
  ok: boolean;
begin
  try
    if Trim(edtMerchantId.Text) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Restaurante Alterar Status', 'Status', Status)) then
      exit;

    sfStatus := StrToStatusNome(ok, Status);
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

    if MyiFood.RestauranteAlterarStatus(edtMerchantId.Text, sfStatus, Motivo) then
      mLoja.Lines.Text := 'Status do restaurante alterado com sucesso'
    else
      raise Exception.Create(MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
    end;
  end;
end;

procedure TfrmMenu.cdsPollingcreatedAtGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
  {Muda o fuso horário dos eventos - Metodo apenas para a função PedidoEventoPolling (via dataset)
   Por PedidoEventoPolling (via TPollings) não precisa pois a data já vem correta)}
  //Text := DateTimeToStr(MudarTimeZone(TField(Sender).AsDateTime, MyiFood.Configuracoes.UFFusoHorario));


  Text := TField(Sender).AsString;
end;

procedure TfrmMenu.ckbMonitorarClick(Sender: TObject);
begin
  tPolling.Enabled := False;
  if ckbMonitorar.Checked then
  begin
    pgMenu.ActivePage := tbFila;
    tPolling.Interval := 2000;
    tPolling.Enabled  := True;
  end;
end;

procedure TfrmMenu.btnPedidoAlterarStatusClick(Sender: TObject);
var
  aStatus: TiFoodStatusPedido;
  aMotivo: string;
begin
  if cdsPolling.IsEmpty then
    exit;
  if cdsPolling.RecordCount > 0 then
  begin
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
      // Esse status não gera um evento novo no polling. (pelo menos por enquanto)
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

      {Solicita o cancelamento pro iFood.
      Esse endpoint gera um evento CANCELLATION_REQUESTED.
      No polling, um evento será retornado em cima do mesmo reference com um
      evento de CANCELLED em caso de sucesso ou
      CANCELLATION_REQUEST_FAILED em caso de falha no cancelamento.

      spCancelar        = CANCELLATION_REQUESTED
      spCancelado       = CANCELLED
      spFalhaAoCancelar = CANCELLATION_REQUEST_FAILED

      Outro ponto importante, se ao solicitar o cancelamento, o mesmo for aceito
      O método PedidoAlterarStatus retornará True, caso contrário, retornará False.
      Ou seja, o próprio método fica aguardando o retorno do iFood.}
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
        end;
    else
      exit;

      // A confirmação do pedido é feita automaticamente pelo iFood.
      // 2 horas após o pedido receber o status Confirmado (pode levar mais tempo)
    end;
    btnPedidoVoltarClick(self);
    if MyiFood.PedidoAlterarStatus(cdsPolling.FieldByName('correlationId').AsString, aStatus, aMotivo) = False then
      pgMenu.ActivePage := tbRetorno
    else
      ckbMonitorarClick(self);
    mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
  end;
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
    Pedido              := MyiFood.PedidoDetalhar(cdsPolling.FieldByName('correlationId').AsString);
    mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;

    if Pedido = nil then
    begin
      pgMenu.ActivePage := tbRetorno;
      exit;
    end;

    tbPedido.TabVisible           := True;
    pgMenu.ActivePage             := tbPedido;
    tbFila.TabVisible             := False;
    rgPedidoAlterarStatus.Caption := 'Status atual: ' + cdsPolling.FieldByName('code').AsString;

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
        lblPedido.Caption     := '#' + shortreference;
        if edtMerchantId.Text = '' then
          edtMerchantId.Text  := merchant.shortId;
        Clear;
        Add('== PEDIDO: ' + reference + ' ==');
        Add('id:        ' + id);
        Add('orderId:   ' + orderId); // iFood ainda não está retornando
        Add('createdAt: ' + DateTimeToStr(createdAt));
        Add('scheduled: '+scheduled.ToString);
        Add('type: ' + TypePedidoToStrNome(typePed));
        Add('');
        Add('== DADOS DO RESTAURANTE ==');
        Add('id: ' + merchant.id);
        Add('shortId: ' + merchant.shortId);
        Add('name: ' + merchant.name);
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
          {Função que busca a imagem da forma de pagamento online}
          PedidoPagamentoImagem(payments[x].code, imgPgto.Picture);
          if CountPayments > 1 then
          begin
            if x > 0 then
              Add('');
            Add('num: ' + IntToStr(x + 1));
          end;
          Add('name: ' + FormaPagamentoToStrDesc(payments[x].name));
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
          Add('externalCode: ' + payments[x].externalCode);
        end;
        Add('');
        Add('== DADOS DO CLIENTE ==');
        Add('id: ' + customer.id);
        Add('name: ' + customer.name);
        Add('cpf/cnpj: ' + customer.taxPayerIdentificationNumber);
        Add('phone: ' + customer.phone); //https://developer.ifood.com.br/reference#mudan%C3%A7a-sobre-dados-sensiveis
        Add('email: ' + customer.email); //https://developer.ifood.com.br/reference#mudan%C3%A7a-sobre-dados-sensiveis
        Add('ordersCountOnRestaurant: ' + IntToStr(customer.ordersCountOnRestaurant));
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
        Add('== MERCADORIAS ==');
        for x := 0 to CountItems - 1 do
        begin
          if CountItems > 1 then
          begin
            if x > 0 then
              Add('');
            Add('num: ' + IntToStr(x + 1));
          end;
          Add('name: ' + items[x].name);
          Add('quantity: ' + FloatToStr(items[x].quantity));
          Add('price: ' + CurrToStrF(items[x].price, ffCurrency, 2));
          Add('subItemsPrice: ' + CurrToStrF(items[x].subItemsPrice, ffCurrency, 2));
          Add('totalPrice: ' + CurrToStrF(items[x].totalPrice, ffCurrency, 2));
          Add('discount: ' + CurrToStrF(items[x].discount, ffCurrency, 2));
          Add('addition: ' + CurrToStrF(items[x].addition, ffCurrency, 2));
          Add('externalCode: ' + items[x].externalCode);
          Add('observations: ' + items[x].observations);
          if items[x].CountSubItems > 0 then
          begin
            Add('Possui subitens: Sim');
            Add('  == SUBITENS ==');

            for i := 0 to items[x].CountSubItems - 1 do
            begin
              if items[x].CountSubItems > 1 then
              begin
                if x > 0 then
                  Add('');
                Add('  num: ' + IntToStr(i + 1));
              end;
              Add('  name: ' + items[x].subItems[i].name);
              Add('  quantity: ' + FloatToStr(items[x].subItems[i].quantity));
              Add('  totalPrice: ' + CurrToStrF(items[x].subItems[i].totalPrice, ffCurrency, 2));
              Add('  discount: ' + CurrToStrF(items[x].subItems[i].discount, ffCurrency, 2));
              Add('  addition: ' + CurrToStrF(items[x].subItems[i].addition, ffCurrency, 2));
              Add('  externalCode: ' + items[x].subItems[i].externalCode);
            end;
          end
          else
            Add('Possui subitens: Não');
        end;
        Add('');
        Add('== LOCALIZADOR ==');
        Add('id: ' + localizer.id);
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
            Add('typeBenefif: ' + TypeBenefitsToStrNome(benefits[x].typeBenefif)); // iFood ainda não está retornando
            Add('value: ' + CurrToStrF(benefits[x].value, ffCurrency, 2));
            Add('  == ENVOLVIDOS NO BENEFICIO ==');
            Add('  iFood: ' + CurrToStrF(benefits[x].sponsorshipValues.iFood, ffCurrency, 2));
            Add('  Merchant: ' + CurrToStrF(benefits[x].sponsorshipValues.merchant, ffCurrency, 2));
            Add('target: ' + TargetBenefitsToStrNome(benefits[x].target));
          end;
        end;
        Add('');
        Add('subtotal: ' + CurrToStrF(subtotal, ffCurrency, 2));                    // Total dos produtos
        Add('deliveryFee: ' + CurrToStrF(deliveryFee, ffCurrency, 2));              // Frete
        Add('Total desc.: ' + CurrToStrF(vDesc, ffCurrency, 2));                    // Total Desconto/Voucher
        Add('totalPrice: ' + CurrToStrF(totalPrice, ffCurrency, 2));                // SubTotal + Frete (desconto não é considerado)
        Add('totalPrice c/desc: ' + CurrToStrF(totalPrice - vDesc, ffCurrency, 2)); // SubTotal + Frete - Desconto/Voucher
        Add('deliveryDateTime: ' + DateTimeToStr(deliveryDateTime));
        Add('preparationStartDateTime: ' +DateTimeToStr(preparationStartDateTime));
        Add('preparationTimeInSeconds: ' + IntToStr(preparationTimeInSeconds));
        Add('takeOutDateTime: ' + DateTimeToStr(takeOutDateTime));
        Add('takeOutTimeInSeconds: ' + IntToStr(takeOutTimeInSeconds));
        Add('isTest: ' + isTest.ToString);
      end;
    finally
      //Pedido.Free;
    end;
  end;
end;

procedure TfrmMenu.btnEventoLimparClick(Sender: TObject);
var
  aStringList: TStringList;
begin
  if cdsPolling.IsEmpty then
    exit;
  if cdsPolling.RecordCount > 0 then
  begin
    if ckbMonitorar.Checked then
      tPolling.Enabled := False;

    if MessageDlg('Você tem certeza que deseja limpar a fila de eventos listada?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      aStringList := TStringList.Create;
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
        mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
      finally
        aStringList.Free;
      end;
    end;
    if ckbMonitorar.Checked then
      ckbMonitorarClick(self);
  end;
end;

procedure TfrmMenu.btnConfigObterAutorizacaoClick(Sender: TObject);
begin
  mToken.Lines.Text           := '';
  ckbMonitorar.Checked        := False;
  tPolling.Enabled            := False;
  pgMenu.Visible              := False;
  edtMerchantId.Visible       := False;
  lblConfigMerchantId.Visible := False;
  StatusBar1.Panels[0].Text   := '';

  if (Length(Trim(edtClientID.Text)) = 0) or
     (Length(Trim(edtClientSecret.Text)) = 0) or
     (Length(Trim(edtUsuario.Text)) = 0) or
     (Length(Trim(edtSenha.Text)) = 0)
  then
    exit;

  // Destroi o objeto para criar um novo
  if MyiFood <> nil then
    FreeAndNil(MyiFood);

  if MyiFood = nil then
  begin
    MyiFood := TiFoodManager.Create(mToken.Lines.Text, edtClientID.Text, edtClientSecret.Text, edtUsuario.Text, edtSenha.Text, edtUFFusoHorario.Text);

    if MyiFood.Configuracoes.Credenciais.Token.Value <> '' then
    begin
      mToken.Lines.Text           := MyiFood.Configuracoes.Credenciais.Token.Value;
      StatusBar1.Panels[0].Text   := 'Permissões do ClientID: '+MyiFood.Configuracoes.Credenciais.Token.Permissions;
      mRetorno.Lines.Text         := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
      pgMenu.Visible              := True;
      lblConfigMerchantId.Visible := True;
      edtMerchantId.Visible       := True;
      pgMenu.ActivePage           := tbFila;
    end
    else
      ShowMessage(IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno);
  end;
end;

procedure TfrmMenu.btnPedidoVoltarClick(Sender: TObject);
begin
  tbFila.TabVisible   := True;
  pgMenu.ActivePage   := tbFila;
  tbPedido.TabVisible := False;
end;

procedure TfrmMenu.btnRestauranteAbrirClick(Sender: TObject);
var
sId, sIdUnavailability: string;
begin
  if not(InputQuery('Fechar restaurante', 'Id do restaurante (Id Longa)', sId)) then
    exit;

  if not(InputQuery('Fechar restaurante', 'Id Unavailability', sIdUnavailability)) then
    exit;

  if MyiFood.RestauranteAbrir(sId, sIdUnavailability) then
    mLoja.Lines.Text := 'O restaurante foi aberto com sucesso.'
  else
    mLoja.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
end;

procedure TfrmMenu.btnRestauranteFecharClick(Sender: TObject);
var
sId, sMotivo, sMinutos: string;
begin
  if not(InputQuery('Fechar restaurante', 'Id do restaurante (Id Longa)', sId)) then
    exit;

  if not(InputQuery('Fechar restaurante', 'Motivo', sMotivo)) then
    exit;

  if not(InputQuery('Fechar restaurante', 'Minutos', sMinutos)) then
    exit;

  if MyiFood.RestauranteFechar(sId, sMotivo, StrToIntDef(sMinutos, 15)) then
  begin
    mLoja.Lines.Text    := 'O restaurante foi fechado com sucesso.';
    mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
  end
  else
    mLoja.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;
end;

procedure TfrmMenu.FormShow(Sender: TObject);
begin
  tbPedido.TabVisible := False;
  pgMenu.Visible      := False;
end;

procedure TfrmMenu.tPollingTimer(Sender: TObject);
var
  aPolling: TPollings;
  x: Integer;
begin
  if ckbMonitorar.Checked then
  begin
    tPolling.Enabled := False;
    {Exemplo Polling via dataset - Disponvível apenas a partir do Delphi XE7
    if MyiFood.PedidoEventoPolling(cdsPolling) then
    begin
      grdEvento.Columns.ClearAndResetID;
      grdEvento.Columns.RebuildColumns;
    end;}


    {Polling via objeto TPolling - Disponível em qualquer versão do Delphi}
    aPolling := MyiFood.PedidoEventoPolling;
    try
      {Alimenta um dataset com os registros retornados no objeto aPolling.
      Não é necessário transportar os dados do objeto para um dataset. Aqui é
      feito dessa forma apenas para manter compatibilidade com a função citada no exemplo acima.}
      cdsPolling.Close;
      cdsPolling.CreateDataSet;
      for x := 0 to aPolling.Count - 1 do
      begin
        cdsPolling.Insert;
        cdsPollingid.AsString            := aPolling.Items[x].id;
        cdsPollingcode.AsString          := StatusPedidoToStrNome(aPolling.Items[x].code);
        cdsPollingcorrelationId.AsString := aPolling.Items[x].correlationId;
        cdsPollingcreatedAt.AsDateTime   := aPolling.Items[x].createdAt;

        //Como estou colocando em um dataset, não é possível transportar "detail" por tanto gera um Json do detail
        cdsPollingmetaData.AsString      := aPolling.Items[x].metaData.ToJsonString;
        cdsPolling.Post;
      end;

      //JSON de retorno do Polling
      mRetorno.Lines.Text := IntToStr(MyiFood.RetornoUltReq.Codigo)+' - '+MyiFood.RetornoUltReq.Retorno;

      //Caso o Token atual expirou, o mesmo foi renovado automaticamente. Com isso apenas atualiza o Memo
      mToken.Lines.Text := MyiFood.Configuracoes.Credenciais.Token.Value;

    finally
      if aPolling <> nil then
        aPolling.Free;
      tPolling.Interval := 30000; //Deve ser rodado a cada 30 segundos. Menos que isso pode ser bloqueado pelo iFood
      tPolling.Enabled  := True;
    end;
  end;
end;

end.
