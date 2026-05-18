CLASS zcustom_entryport_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_rap_query_provider.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCUSTOM_ENTRYPORT_CLASS IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

    IF io_request->is_data_requested( ).

      DATA: lt_response TYPE TABLE OF ZCUSTOM_entryport_F4_2.
      DATA:lt_current_output TYPE TABLE OF ZCUSTOM_entryport_F4_2.
      DATA:wa1 TYPE ZCUSTOM_entryport_F4_2.
      DATA(lv_top)           = io_request->get_paging( )->get_page_size( ).
      DATA(lv_skip)          = io_request->get_paging( )->get_offset( ).
      DATA(lt_clause)        = io_request->get_filter( )->get_as_sql_string( ).
      DATA(lt_fields)        = io_request->get_requested_elements( ).
      DATA(lt_sort)          = io_request->get_sort_elements( ).


      TRY.
          DATA(lt_filter_cond) = io_request->get_filter( )->get_as_ranges( ).
        CATCH cx_rap_query_filter_no_range INTO DATA(lx_no_sel_option).
      ENDTRY.

      DATA(freight)  =  VALUE #( lt_filter_cond[ name   =  'FREIGHT'  ]-range OPTIONAL ).
      DATA(insurance)  =  VALUE #( lt_filter_cond[ name   =  'INSURANCE'  ]-range OPTIONAL ).
      DATA(shipment)  =  VALUE #( lt_filter_cond[ name   =  'SHIPMENT'  ]-range OPTIONAL ).
      DATA(portofentry)  =  VALUE #( lt_filter_cond[ name   =  'PORTOFENTRY'  ]-range OPTIONAL ).
      DATA(finaldes)  =  VALUE #( lt_filter_cond[ name   =  'FINALDES'  ]-range OPTIONAL ).

****Data retrival and business logics goes here*****

      SELECT portofentry  FROM zdescription_tmg
          WHERE Portofentry IN @portofentry
          INTO TABLE @DATA(tab)  .
DELETE tab WHERE portofentry IS INITIAL.


      LOOP AT tab INTO DATA(wa_tab) .
        MOVE-CORRESPONDING wa_tab TO wa1.

        wa1-portofentry =  wa_tab-Portofentry.

        APPEND wa1 TO lt_response.
        CLEAR : wa_tab,wa1.

      ENDLOOP.

      TRY.
*"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
*
*
*"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
**_Paging implementation
          IF lv_top < 0  .
            lv_top = lv_top * -1 .
          ENDIF.
          DATA(lv_start) = lv_skip + 1.
          DATA(lv_end)   = lv_top + lv_skip.
          APPEND LINES OF lt_response FROM lv_start TO lv_end TO lt_current_output.

          io_response->set_total_number_of_records( lines( lt_current_output ) ).
          io_response->set_data( lt_current_output ).

        CATCH cx_root INTO DATA(lv_exception).
          DATA(lv_exception_message) = cl_message_helper=>get_latest_t100_exception( lv_exception )->if_message~get_longtext( ).
      ENDTRY.

    ENDIF.

  ENDMETHOD.
ENDCLASS.
