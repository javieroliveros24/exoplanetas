let $nombre_buscado := "Marte"
for $p in doc("exoplaneta.xml")//planeta[nombre = $nombre_buscado]
return
  <ficha_navegacion>
    <cabecera>
      <navegacion_id>{generate-id($p)}</navegacion_id>
      <planeta_destino>{data($p/nombre)}</planeta_destino>
    </cabecera>
    <datos_tecnicos>
      <coordenadas>
        <latitud>{data($p/coordenadas/lat)}</latitud>
        <longitud>{data($p/coordenadas/long)}</longitud>
      </coordenadas>
      <geologia>Composición: {data($p/composicion)}</geologia>
    </datos_tecnicos>
  </ficha_navegacion>