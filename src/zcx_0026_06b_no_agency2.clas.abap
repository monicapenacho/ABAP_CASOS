CLASS zcx_0026_06b_no_agency2 DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.



*Declarar la constante del mensaje
    CONSTANTS:
      BEGIN OF zcx_0026_06b_no_agency2,
        msgid TYPE symsgid      VALUE 'ZC_0026_MENSAJE2',
        msgno TYPE symsgno      VALUE '002',
        attr1 TYPE scx_attrname VALUE 'AGENCY_ID', "el atributo agency_id de la excepción rellenará el marcador &1 del mensaje.
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF zcx_0026_06b_no_agency2 .
*Añadir el atributo para el número de agencia
    DATA agency_id TYPE /dmo/agency_id READ-ONLY.

*AUTOMATICO AL PONER SUPERCLASS

     INTERFACES if_t100_message .
    INTERFACES if_t100_dyn_msg .

    METHODS constructor
      IMPORTING
        !textid   LIKE if_t100_message=>t100key OPTIONAL
        !previous LIKE previous OPTIONAL
*constructor que reciba el número de agencia.
        agency_id TYPE /dmo/agency_id.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcx_0026_06b_no_agency2 IMPLEMENTATION.


  METHOD constructor ##ADT_SUPPRESS_GENERATION.
    super->constructor(
    previous = previous
    ).


    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = ZCX_0026_06B_NO_AGENCY2.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
