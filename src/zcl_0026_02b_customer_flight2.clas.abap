CLASS zcl_0026_02b_customer_flight2 DEFINITION
  PUBLIC
  INHERITING FROM zcl_0026_02b_flight2
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS constructor "CTRL+1 DESDE ZCL_HIJA NO SELECCIONAR NADA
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



CLASS zcl_0026_02b_customer_flight2 IMPLEMENTATION.

  METHOD constructor.

    super->constructor( i_carrier_id = i_carrier_id i_connection_id = i_connection_id i_plane_type = i_plane_type ).

    SELECT SINGLE FROM zi_cabapd_passenger
    FIELDS MaximumSeats
     WHERE PlaneTypeId = @i_plane_type
      INTO @seats_max.

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_c_abapd_no_connection.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
