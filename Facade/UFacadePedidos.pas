unit UFacadePedidos;

interface
Uses DB,UFacade, DBClient;
type
  {Facade}
  TFacadePedidos = class (TFacade)
  public
   procedure gravarItensPedido(CDSItens:TClientDataSet);
   function retornaIdPedido:Integer;
   function retornaNumeroNovoPedido:String;
end;



implementation
Uses UControllerPedidos;
{ TFacadePedidos }

procedure TFacadePedidos.gravarItensPedido(CDSItens: TClientDataSet);
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Controller.gravarItensPedido(CDSItens);
  Controller.Destroy;

end;

function TFacadePedidos.retornaIdPedido: Integer;
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Result:=Controller.retornaIdPedido;
  Controller.Destroy;
end;

function TFacadePedidos.retornaNumeroNovoPedido: String;
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Result:=Controller.retornaNumeroNovoPedido;
  Controller.Destroy;

end;

end.
