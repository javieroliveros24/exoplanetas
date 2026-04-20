for $planeta in doc("exoplanetas.xml")//planeta
where $planeta/temperatura >= 10 and $planeta/temperatura <= 35
return
  <article class="habitabilidad-oro">
    <h3>{data($planeta/nombre)}</h3>
    <p>Estado: Temperatura Óptima</p>
    <figure>
       <figcaption>Temperatura registrada: {data($planeta/temperatura)}°C</figcaption>
    </figure>
        <figcaption> Temperatura registrada: {data($planeta/temperatura)}ºC</figcaption>
    </figure>
 </article>