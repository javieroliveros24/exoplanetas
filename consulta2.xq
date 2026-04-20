for $planeta in doc("exoplaneta.xml")//planeta
where $planeta/atmosfera/componente = "Oxígeno"
order by $planeta/distancia_tierra ascending
return
  <ranking_item>
    <posicion>{position()}</posicion>
    <nombre>{data($planeta/nombre)}</nombre>
    <distancia>{data($planeta/distancia_tierra)} km</distancia>
  </ranking_item>