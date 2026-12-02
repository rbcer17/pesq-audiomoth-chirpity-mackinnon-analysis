library(iNEXT)
library(ggplot2)

#calcular riqueza estimada e diversidade de especies entre os habitats
#
# importar a planilha excluindo a primeira coluna com nome das especies
macki=as.data.frame(ponte_corujao_ate_60_dias)
# fazer a analise de rarefação e imprimir os resultados
iNEXT(macki, q=0, datatype="abundance")
#dadograftot = iNEXT(macki, q=0, datatype="abundance", endpoint=5000)
#ggiNEXT(dadograftot, type=1, se=TRUE, facet.var="None", color.var="Both", grey=FALSE)
#
#fazer o grafico da analise de rarefação
dadograftot = iNEXT(macki, q=0, datatype="abundance")
ggiNEXT(dadograftot, type=1, se=TRUE, facet.var="None", color.var="Both", grey=FALSE)
#
# só se quiser fazer contagens
countborda = table(macki$bord30)
print(countborda)
countreserv = table(macki$reserv30)
print(countreserv)
