unit UDetalharPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore,
  dxSkinsDefaultPainters, cxButtons, Vcl.ExtCtrls, UDMIFood,
  iFood.Types, iFood.Polling, iFood.Restaurante, iFoodManager, iFood.Utils, iFood.Pedidos, DateUtils, UFrmPrincipal,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue,
  iFood.Entrega;

type
  TFrmDetalharPedido = class(TForm)
    mmoPedido: TMemo;
    pnlControles: TPanel;
    btnFechar: TcxButton;
    lblPedido: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
    procedure ExibirPedido;
    procedure ExibirEntrega;
  public
    { Public declarations }
  var
    Pedido: TiFoodPedido;
    Entrega: TiFoodEntrega;
    Display: String;
  end;

var
  FrmDetalharPedido: TFrmDetalharPedido;

implementation

{$R *.dfm}

uses UClassGlobal;

{ TFrmDetalharPedido }

procedure TFrmDetalharPedido.btnFecharClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmDetalharPedido.ExibirEntrega;
var
  vDesc: Double;
begin
  try
    with Entrega, DMIFOOD.MyiFood, mmoPedido.Lines do
    begin
      lblPedido.Caption := '#' + Display;
      Clear;
      Add('== COTAÇÃO ENTREGA PEDIDO: ' + Display + ' ==');
      Add('Id: ' + Id);
      if Assigned(quote) then
      begin
        Add(' Valor da entrega:        ' + CurrToStrF(quote.netValue , ffCurrency, 2));
      end;
      Add('Data Cotação: ' + DateTimeToStr(createdAt));
      Add('Expira em:        ' +  DateTimeToStr(expirationAt));
      Add('');
      Add('== DADOS ENTREGA ==');
      if Assigned(deliveryTime) then
      begin
        Add(' Tempo Mínimo:        ' + IntToStr(deliveryTime.min * 60) + ' min');
        Add(' Tempo Máximo:        ' + IntToStr(deliveryTime.max * 60) + ' min');
      end;
      Add(' Preparo:        ' + IntToStr(preparationTime) + ' min');
      Add(' Distância:        ' + IntToStr(distance) + 'm');
    end;
  finally
    Entrega.Free;
  end;
end;

procedure TFrmDetalharPedido.ExibirPedido;
var
  x, i: Integer;
  vDesc: Double;
begin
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
    with Pedido, DMIFOOD.MyiFood, mmoPedido.Lines do
    begin
      lblPedido.Caption := '#' + displayId;
//        if edtMerchantId.Text = '' then
//          edtMerchantId.Text := merchant.shortId;
      Clear;
      Add('== PEDIDO: ' + displayId + ' ==');
      Add('Tipo: ' + TypePedidoToStrDesc(orderType));
      Add('ID: ' + Id);
      Add('Data Pedido: ' + DateTimeToStr(createdAt));
      Add('Momento Entrega:        ' + TimingToStrDesc(orderTiming));
      if Assigned(schedule) then
      begin
        Add(' Início agendamento:        ' + FormatDateTime('DD/MM/YYYY hh:mm', schedule.deliveryDateTimeStart));
        Add(' Fim agendamento:        ' + FormatDateTime('DD/MM/YYYY hh:mm', schedule.deliveryDateTimeEnd));
      end;
      Add('');
      Add('== DADOS DO RESTAURANTE ==');
      Add('id: ' + merchant.Id);
      Add('Nome: ' + merchant.Name);

      Add('');
      Add('== DADOS DE PAGAMENTO ==');
      with payments do
      begin
        Add('Valor pago: ' + CurrToStrF(prepaid, ffCurrency, 2));
        Add('Valor pendente: ' + CurrToStrF(peding, ffCurrency, 2));
        for x := 0 to CountMethods - 1 do
        begin
          { Função que busca a imagem da forma de pagamento online }
//          PedidoPagamentoImagem(methods[x].Name, imgPgto.Picture);
          if CountMethods > 1 then
          begin
            if x > 0 then
              Add('');
            Add('num: ' + IntToStr(x + 1));
          end;
          Add('Nome: ' + FormaPagamentoToStrDesc(methods[x].Name));
          Add('Código: ' + FormaPagamentoToStrAbv(methods[x].name));
          Add('Tipo Pagamento: ' + methods[x].atype + iif(methods[x].atype = 'ONLINE', ' (PAGO)', ' (RECEBER NA ENTREGA)'));
          if (assigned(methods[x].cash)) then
            Add('Troco para: ' + CurrToStrF(methods[x].cash.changeFor, ffCurrency, 2));
          if (assigned(methods[x].wallet)) then
            Add('Carteira: ' + methods[x].wallet.name);
          if (assigned(methods[x].card)) then
            Add('Bandeira: ' + methods[x].card.brand);
        end;
      end;
      Add('');
      Add('== DADOS DO CLIENTE ==');
      Add('id: ' + customer.Id);
      Add('Nome: ' + customer.Name);
      Add('cpf/cnpj: ' + customer.taxPayerIdentificationNumber);
      Add('Telefone: ' + customer.phone.number);
      Add('Id Localização: ' + customer.phone.localizer);
      Add('email: ' + customer.email);
      Add('Total de Pedidos na Loja: ' +
        IntToStr(customer.ordersCountOnMerchant));
      Add('');

      if (Pedido.orderType = tpDelivery) then
      begin
        Add('== DADOS DA ENTREGA ==');
        Add('  Modo: ' + delivery.mode);
        Add('  Responsável: ' + delivery.deliveredBy);
        Add('  Data hora entrega: ' + FormatDateTime('DD/MM/YYYY hh:mm', delivery.deliveryDateTime));
        Add('  Observação: ' + delivery.observations);
        Add('');
        Add('== ENDEREÇO DE ENTREGA ==');
        Add('Formato Endereço: ' + delivery.deliveryAddress.formattedAddress);
        Add('País: ' + delivery.deliveryAddress.country);
        Add('Estado: ' + delivery.deliveryAddress.state);
        Add('Cidade: ' + delivery.deliveryAddress.city);
        Add('Bairro: ' + delivery.deliveryAddress.neighborhood);
        Add('Endereço: ' + delivery.deliveryAddress.streetName);
        Add('Número: ' + delivery.deliveryAddress.streetNumber);
        Add('CEP: ' + delivery.deliveryAddress.postalCode);
        Add('Referência: ' + delivery.deliveryAddress.reference);
        Add('Complemento: ' + delivery.deliveryAddress.complement);
        Add('  == CORDENADAS ==');
        Add('  latitude:  ' + delivery.deliveryAddress.coordinates.latitude.ToString);
        Add('  longitude: ' + delivery.deliveryAddress.coordinates.longitude.ToString);
        Add('');
      end
      else
      if (Pedido.orderType = tpTakeout) then
      begin
        Add('== DADOS RETIRADA ==');
        Add('  Modo: ' + takeout.mode);
        Add('  Data hora retirada: ' + FormatDateTime('DD/MM/YYYY hh:mm', takeout.takeoutDateTime));
        Add('  Observação: ' + takeout.observations);
        Add('');
      end
      else
      if (Pedido.orderType = tpIndoor) then
      begin
        Add('== LOCAL RETIRADA ==');
        Add('  Modo: ' + indoor.mode);
        Add('  Mesa: ' + indoor.table);
        Add('  Data hora retirada: ' + FormatDateTime('DD/MM/YYYY hh:mm', indoor.deliveryDateTime));
        Add('  Observação: ' + indoor.observations);
        Add('');
      end;

      Add('== MERCADORIAS ==');
      for x := 0 to CountItems - 1 do
      begin
        if CountItems > 1 then
        begin
          if x > 0 then
            Add('');
          Add('num: ' + IntToStr(x + 1));
        end;
        Add('Index: ' + IntToStr(Items[x].iindex));
        Add('Descrição: ' + Items[x].Name);
        Add('Quantidade: ' + FloatToStr(Items[x].quantity));
        Add('Preço: ' + CurrToStrF(Items[x].unitPrice, ffCurrency, 2));
        Add('Valor Opcionais: ' + CurrToStrF(Items[x].optionsPrice,
          ffCurrency, 2));
        Add('Valor Total: ' + CurrToStrF(Items[x].totalPrice, ffCurrency, 2));
        Add('Desconto: ' + CurrToStrF(Items[x].discount, ffCurrency, 2));
        Add('Código Interno: ' + Items[x].ExternalCode);
//        Add('Id: ' + Items[x].externalId);
        Add('Observações: ' + Items[x].observations);
        if Items[x].CountOptions > 0 then
        begin
          Add('Possui opcionais: Sim');
          Add('  == Opcionais ==');
          for i := 0 to Items[x].CountOptions - 1 do
          begin
            if Items[x].CountOptions > 1 then
            begin
              if x > 0 then
                Add('');
              Add('  num: ' + IntToStr(i + 1));
            end;
            Add('  Descrição: ' + Items[x].options[i].Name);
            Add('  Quantidade: ' + FloatToStr(Items[x].options[i].quantity));
            Add('  Preço: ' + CurrToStrF(Items[x].options[i].price,
              ffCurrency, 2));
            Add('  Código Interno: ' + Items[x].options[i].ExternalCode);
          end;
        end
        else
          Add('Possui subitens: Não');
      end;
      Add('');
//        Add('== LOCALIZADOR ==');
//        Add('id: ' + localizer.Id);
      vDesc := 0;
      if CountBenefits > 0 then
      begin
        Add('');
        Add('== DADOS DE BENEFICIOS ==');
        for x := 0 to CountBenefits - 1 do
        begin
          if CountBenefits > 1 then
          begin
            if x > 0 then
              Add('');
            Add('num: ' + IntToStr(x + 1));
          end;
          Add('target: ' + TargetBenefitsToStrDesc(benefits[x].target));
          Add('targetId: ' + benefits[x].targetId);

          for I := 0 to benefits[x].CountSponsorshipValues - 1 do
          begin
            vDesc := vDesc + benefits[x].sponsorshipValues[I].value;
            Add('  == ENVOLVIDOS NO BENEFICIO ==');
            Add('  Nome: ' +
              benefits[x].sponsorshipValues[I].name);
            Add('  Valor: ' + CurrToStrF(benefits[x].sponsorshipValues[I].value,
              ffCurrency, 2));
          end;

        end;
      end;
      Add('');
      Add('== TOTAIS ==');
      Add('Subtotal: ' + CurrToStrF(total.subTotal, ffCurrency, 2));
//        Add('subtotal: ' + CurrToStrF(subtotal, ffCurrency, 2));
      // Total dos produtos
      Add('Taxa entrega: ' + CurrToStrF(total.deliveryFee, ffCurrency, 2));
      Add('Taxa de serviço : ' + CurrToStrF(total.additionalFees, ffCurrency, 2));
      // Frete
      Add('Total desc.: ' + CurrToStrF(vDesc, ffCurrency, 2));
      // Total Desconto/Voucher
      Add('Valor Total: ' + CurrToStrF(total.orderAmount, ffCurrency, 2));
      // SubTotal + Frete (desconto não é considerado)
      Add('Total c/desc: ' + CurrToStrF(total.orderAmount - vDesc, ffCurrency,
        2)); // SubTotal + Frete - Desconto/Voucher
      Add('Recomendação de início do preparo: ' +
        DateTimeToStr(preparationStartDateTime));
//      Add('Segundos para início: ' + IntToStr(preparationTimeInSeconds));
//      Add('takeOutDateTime: ' + DateTimeToStr(takeOutDateTime));
//      Add('takeOutTimeInSeconds: ' + IntToStr(takeOutTimeInSeconds));
      Add('Teste: ' + iif(isTest, 'SIM', 'NÃO'));
    end;


  finally
    Pedido.Free;
  end;
end;

procedure TFrmDetalharPedido.FormShow(Sender: TObject);
begin
  if (Assigned(Entrega)) then
    ExibirEntrega
  else
    ExibirPedido;
end;

end.

