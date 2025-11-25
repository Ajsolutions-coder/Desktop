unit UClassImportarXmlManual;

interface

uses
//  XMLDoc, XMLIntf, SysUtils;
   XMLDoc, XMLIntf, SysUtils, Vcl.StdCtrls;

type
 TItemNF = Class
  Protected
    FCodigo: string;

  Published
    property Codigo :string read FCodigo  write FCodigo;
  End;

  function Ler_Itens_NFe(const CaminhoXML: string): TArray<TItemNF>;


implementation

uses
  UDMNotaFiscalRecebida;

function Ler_Itens_NFe(const CaminhoXML: string): TArray<TItemNF>;
var
  XMLDoc: IXMLDocument;
  Node: IXMLNode;
  NodeItem: IXMLNode;
  ItensList: TArray<TItemNF>;
  I: Integer;
begin
  try
    // Carrega o XML
    XMLDoc := LoadXMLDocument(CaminhoXML);
    XMLDoc.Active := True;

    // Navega até os itens da nota (normalmente na tag <det>)
    Node := XMLDoc.DocumentElement.ChildNodes.FindNode('det');
    I := 0;

    while Assigned(Node) do
    begin
      // Garante que o array tem espaço suficiente
      SetLength(ItensList, I + 1);

      // Extrai informações do item
      NodeItem := Node.ChildNodes.FindNode('prod');
      if Assigned(NodeItem) then
      begin
        with ItensList[I] do
        begin
          Codigo := NodeItem.ChildNodes['cProd'].Text;

          DMNotaFiscalRecebida.fdmtbITENS_MANUAL.First;
            DMNotaFiscalRecebida.fdqryITENS_MANUALITEM_SEQ.AsInteger := i;
            DMNotaFiscalRecebida.fdqryITENS_MANUALITEM_COD_PROD.AsString := Codigo;
          DMNotaFiscalRecebida.fdmtbITENS_MANUAL.Post;
        end;
      end;

      Inc(I);
      Node := Node.NextSibling;
    end;

    Result := ItensList;
  except
    on E: Exception do
    begin
      Writeln('Erro ao processar XML: ', E.Message);
      Result := nil;
    end;
  end;
end;




end.

