CLASS zcl_0026_test_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_0026_test_class IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    TRY.
        "Probar clase padre
        DATA(flight) = NEW zcl_0026_flight(
          i_carrier_id    = 'LH'
          i_connection_id = '0400'
          i_plane_type    = 'A320-200'
        ).

        out->write( 'Vuelo creado correctamente' ).
        out->write( flight->carrier_id ).
        out->write( flight->connection_id ).
        out->write( flight->airport_from ).
        out->write( flight->airport_to ).

      CATCH zcx_c_abapd_no_connection.
        out->write( 'Error: conexion no encontrada' ).
    ENDTRY.

    out->write( '---' ).

    TRY.
        "Probar clase hija
        DATA(passenger) = NEW zcl_0026_customer_flight(
          i_carrier_id    = 'LH'
          i_connection_id = '0400'
          i_plane_type    = '737-800'
        ).

        out->write( 'Vuelo pasajeros creado correctamente' ).

      CATCH zcx_c_abapd_no_connection.
        out->write( 'Error: conexion no encontrada' ).
    ENDTRY.

    out->write( '---' ).

    "Probar con datos que NO existen
    TRY.
        DATA(bad_flight) = NEW zcl_0026_flight(
          i_carrier_id    = 'XX'
          i_connection_id = '9999'
          i_plane_type    = '747-400'
        ).

      CATCH zcx_c_abapd_no_connection.
        out->write( 'Excepcion capturada correctamente' ).
    ENDTRY.

  ENDMETHOD.
ENDCLASS.
