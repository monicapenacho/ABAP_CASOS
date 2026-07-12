CLASS zcl_0026_customer_flight DEFINITION
  PUBLIC
  FINAL
  INHERITING FROM zcl_0026_flight
  CREATE PUBLIC.

  PUBLIC SECTION.

* Si la superclase tiene un constructor con parámetros,
* la subclase que define su propio constructor debe tener una firma compatible
* — mismos parámetros IMPORTING y misma excepción RAISING."
    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_plane_type    TYPE /dmo/plane_type_id
      RAISING
        zcx_c_abapd_no_connection.

  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA seats_max TYPE /dmo/plane_seats_max.

ENDCLASS.



CLASS zcl_0026_customer_flight IMPLEMENTATION.


  METHOD constructor.

    "No repetimos la logica del padre
    "La delegamos con super->constructor()
    super->constructor(
      i_carrier_id    = i_carrier_id
      i_connection_id = i_connection_id
      i_plane_type    = i_plane_type
    ).

    "Solo añadimos la logica NUEVA de la subclase
    " Lectura vista CDS
    SELECT SINGLE FROM zi_cabapd_passenger
      FIELDS maximumseats
      WHERE PlaneTypeId = @i_plane_type
      INTO @seats_max.

* WHERE PlaneTypeId "En una entidad de vista CDS,
* los campos se exponen con sus alias.
*Al acceder a la vista desde ABAP SQL,
*se usan los alias —
*no los nombres originales de los campos fuente."

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_c_abapd_no_connection.
    ENDIF.


  ENDMETHOD.



ENDCLASS.
