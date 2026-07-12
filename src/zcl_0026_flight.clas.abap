CLASS zcl_0026_flight DEFINITION
  PUBLIC
*  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    DATA:
      carrier_id    TYPE /dmo/carrier_id READ-ONLY,
      connection_id TYPE /dmo/connection_id READ-ONLY,
      airport_from  TYPE /dmo/airport_from_id READ-ONLY,
      airport_to    TYPE /dmo/airport_to_id READ-ONLY.

    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_plane_type    TYPE /dmo/plane_type_id
      RAISING
        zcx_c_abapd_no_connection.

  PROTECTED SECTION.

    DATA plane_type TYPE /dmo/plane_type_id.

  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_0026_flight IMPLEMENTATION.

  METHOD constructor.

    "1. Asignar atributos
    carrier_id    = i_carrier_id.
    connection_id = i_connection_id.
    plane_type    = i_plane_type.

    "2. Leer airport_from y airport_to desde /DMO/CONNECTION
    SELECT SINGLE FROM /dmo/connection
      FIELDS airport_from_id,
             airport_to_id
      WHERE carrier_id    = @carrier_id
        AND connection_id = @connection_id
      INTO ( @airport_from,
             @airport_to ).

    "3. Si no existe el registro, lanzar excepcion
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_c_abapd_no_connection.
    ENDIF.


  ENDMETHOD.


ENDCLASS.
