[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared dev_orders_test = let
  Source = Lakehouse.Contents([HierarchicalNavigation = null]),
  #"Navigation 1" = Source{[workspaceId = "dc6b78ac-408d-45ac-abb2-fdc974b45e7c"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[lakehouseId = "ecdb4a0f-4ae8-42d3-9786-a3af91a08ed6"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Id = "dev_orders_test", ItemKind = "Table"]}[Data]
in
  #"Navigation 3";
