unit UControllerPedidos;

interface
Uses   DB, uController,DBClient;
Type
{ Controller }
  TControllerPedidos = class(TController)
  public
  procedure gravarItensPedido(CDSItens:TClientDataSet);
  function retornaIdPedido:Integer;
  function retornaNumeroNovoPedido:String;


  end;
implementation
Uses URepositoryPedidos;
{ TControllerPedidos }

procedure TControllerPedidos.gravarItensPedido(CDSItens: TClientDataSet);
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Repository.gravarItensPedido(CDSItens);
   Repository.Destroy;
end;

function TControllerPedidos.retornaIdPedido: Integer;
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Result:=Repository.retornaIdPedido;
   Repository.Destroy;
end;

function TControllerPedidos.retornaNumeroNovoPedido: String;
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Result:=Repository.retornaNumeroNovoPedido;
   Repository.Destroy;

end;

end.
