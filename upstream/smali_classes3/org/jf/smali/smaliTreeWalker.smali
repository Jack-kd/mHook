.class public Lorg/jf/smali/smaliTreeWalker;
.super Lorg/antlr/runtime/tree/TreeParser;
.source "smaliTreeWalker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/smali/smaliTreeWalker$subannotation_return;,
        Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;,
        Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;,
        Lorg/jf/smali/smaliTreeWalker$instruction_return;,
        Lorg/jf/smali/smaliTreeWalker$register_range_return;,
        Lorg/jf/smali/smaliTreeWalker$register_list_return;,
        Lorg/jf/smali/smaliTreeWalker$registers_directive_return;,
        Lorg/jf/smali/smaliTreeWalker$field_reference_return;,
        Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;,
        Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;,
        Lorg/jf/smali/smaliTreeWalker$method_scope;,
        Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;,
        Lorg/jf/smali/smaliTreeWalker$class_spec_return;,
        Lorg/jf/smali/smaliTreeWalker$header_return;
    }
.end annotation


# static fields
.field public static final FOLLOW_ACCESS_SPEC_in_access_list265:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_ACCESS_SPEC_in_access_or_restriction_list326:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_ANNOTATION_VISIBILITY_in_annotation3996:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor3548:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_BOOL_LITERAL_in_bool_literal3912:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_BYTE_LITERAL_in_byte_literal3833:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CHAR_LITERAL_in_char_literal3878:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_array_descriptor3580:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_class_spec110:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_implements_spec154:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor3606:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor3635:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_subannotation4060:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_super_spec132:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference2005:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_DOUBLE_LITERAL_in_double_literal3863:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_FLOAT_LITERAL_in_float_literal3848:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_HIDDENAPI_RESTRICTION_in_access_or_restriction_list356:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t2316:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x2343:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n2368:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x2397:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT12x_in_insn_format12x2424:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc2457:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t2486:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2553:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2586:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string2616:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type2645:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih2674:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh2703:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s2732:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t2761:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b2790:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type2868:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22s_in_insn_format22s2903:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t2938:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x2973:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x3006:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t3043:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c3070:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT31i_in_insn_format31i3099:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t3128:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x3157:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3195:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_insn_format35c_method3224:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type3253:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3287:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method3316:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type3345:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method3374:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method3405:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l_type3436:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_INTEGER_LITERAL_in_integer_literal3788:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ACCESS_LIST_in_access_list247:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ACCESS_OR_RESTRICTION_LIST_in_access_or_restriction_list308:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ANNOTATIONS_in_annotations3962:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ANNOTATION_ELEMENT_in_annotation_element4019:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ANNOTATION_in_annotation3994:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ARRAY_ELEMENTS_in_array_elements905:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ARRAY_ELEMENT_SIZE_in_insn_array_data_directive3466:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CALL_SITE_EXTRA_ARGUMENTS_in_call_site_extra_arguments1868:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CALL_SITE_REFERENCE_in_call_site_reference1300:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CATCHALL_in_catchall_directive1588:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CATCHES_in_catches1540:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CATCH_in_catch_directive1558:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_CLASS_DEF_in_smali_file52:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_ARRAY_in_array_literal3934:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_ENUM_in_enum_literal4156:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_FIELD_in_field_literal4110:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_METHOD_HANDLE_in_method_handle_literal1391:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ENCODED_METHOD_in_method_literal4133:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_END_LOCAL_in_end_local1768:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_EPILOGUE_in_epilogue1823:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_FIELDS_in_fields405:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_FIELD_INITIAL_VALUE_in_field_initial_value515:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_FIELD_TYPE_in_field487:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_FIELD_in_field480:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_IMPLEMENTS_in_implements_spec152:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_LABEL_in_label_def1512:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_LINE_in_line1707:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_LOCALS_in_registers_directive1474:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_LOCAL_in_local1727:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_METHODS_in_methods446:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_METHOD_PROTOTYPE_in_method_prototype1207:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_METHOD_RETURN_TYPE_in_method_prototype1210:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_METHOD_in_method1058:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_ORDERED_METHOD_ITEMS_in_ordered_method_items1887:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PACKED_SWITCH_ELEMENTS_in_packed_switch_elements950:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PACKED_SWITCH_START_KEY_in_insn_packed_switch_directive3496:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PARAMETERS_in_parameters1617:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PARAMETER_in_parameter1636:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_PROLOGUE_in_prologue1807:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_REGISTERS_in_registers_directive1462:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_REGISTER_LIST_in_register_list1939:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_REGISTER_RANGE_in_register_range1973:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_RESTART_LOCAL_in_restart_local1788:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SOURCE_in_source1840:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SOURCE_in_source_spec213:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SPARSE_SWITCH_ELEMENTS_in_sparse_switch_elements994:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_ARRAY_DATA_in_insn_array_data_directive3463:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT10t_in_insn_format10t2314:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT10x_in_insn_format10x2341:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT11n_in_insn_format11n2366:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT11x_in_insn_format11x2395:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT12x_in_insn_format12x2422:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT20bc_in_insn_format20bc2455:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT20t_in_insn_format20t2484:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_FIELD_in_insn_format21c_field2511:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2548:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2581:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_STRING_in_insn_format21c_string2614:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21c_TYPE_in_insn_format21c_type2643:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21ih_in_insn_format21ih2672:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21lh_in_insn_format21lh2701:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21s_in_insn_format21s2730:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT21t_in_insn_format21t2759:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22b_in_insn_format22b2788:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22c_FIELD_in_insn_format22c_field2823:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22c_TYPE_in_insn_format22c_type2866:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22s_in_insn_format22s2901:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22t_in_insn_format22t2936:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT22x_in_insn_format22x2971:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT23x_in_insn_format23x3004:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT30t_in_insn_format30t3041:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT31c_in_insn_format31c3068:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT31i_in_insn_format31i3097:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT31t_in_insn_format31t3126:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT32x_in_insn_format32x3155:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3193:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT35c_METHOD_in_insn_format35c_method3222:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT35c_TYPE_in_insn_format35c_type3251:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3285:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT3rc_METHOD_in_insn_format3rc_method3314:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT3rc_TYPE_in_insn_format3rc_type3343:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT45cc_METHOD_in_insn_format45cc_method3372:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT4rcc_METHOD_in_insn_format4rcc_method3403:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_FORMAT51l_in_insn_format51l_type3434:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_PACKED_SWITCH_in_insn_packed_switch_directive3493:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_STATEMENT_SPARSE_SWITCH_in_insn_sparse_switch_directive3525:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SUBANNOTATION_in_subannotation4050:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_I_SUPER_in_super_spec130:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_LONG_LITERAL_in_long_literal3803:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_NULL_LITERAL_in_literal611:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_NULL_LITERAL_in_local1733:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_PRIMITIVE_TYPE_in_array_descriptor3552:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor3598:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_end_local1770:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format11n2370:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format11x2399:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format12x2428:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format12x2432:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_field2523:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_method_handle2556:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_method_type2589:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_string2618:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21c_type2647:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21ih2676:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21lh2705:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21s2734:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format21t2763:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22b2794:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22b2798:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22c_field2837:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22c_field2841:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22c_type2872:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22c_type2876:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22s2907:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22s2911:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22t2942:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22t2946:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22x2977:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format22x2981:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format23x3010:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format23x3014:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format23x3018:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format31c3072:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format31i3101:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format31t3130:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format32x3161:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format32x3165:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_insn_format51l_type3438:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_local1729:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_parameter1638:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_register_list1948:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_register_range1978:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_register_range1982:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_REGISTER_in_restart_local1790:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SHORT_LITERAL_in_short_literal3818:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_annotation_element4021:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_call_site_reference1304:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_field482:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_field_reference1434:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_label_def1514:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_label_ref1914:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_method_name_and_prototype1233:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_SIMPLE_NAME_in_method_reference1412:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_STRING_LITERAL_in_string_literal3893:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_VERIFICATION_ERROR_TYPE_in_verification_error_type2042:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_VOID_TYPE_in_type_descriptor3663:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_access_list_in_class_spec112:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_access_or_restriction_list_in_field484:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_access_or_restriction_list_in_method1074:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotation_element_in_subannotation4071:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotation_in_annotations3965:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotations_in_field494:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotations_in_method1183:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotations_in_parameter1643:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_annotations_in_smali_file60:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_array_descriptor_in_nonvoid_type_descriptor3614:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_array_descriptor_in_reference_type_descriptor3643:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_array_elements_in_insn_array_data_directive3471:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_array_literal_in_literal627:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_bool_literal_in_fixed_32bit_literal883:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_bool_literal_in_fixed_64bit_literal818:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_bool_literal_in_fixed_64bit_literal_number747:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_bool_literal_in_literal603:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_fixed_32bit_literal859:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_fixed_64bit_literal786:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_fixed_64bit_literal_number715:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_integral_literal3772:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_literal563:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_byte_literal_in_short_integral_literal3729:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_call_site_extra_arguments_in_call_site_reference1320:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_call_site_reference_in_insn_format35c_call_site3199:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_call_site_reference_in_insn_format3rc_call_site3291:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_catch_directive_in_catches1542:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_catchall_directive_in_catches1545:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_catches_in_method1166:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_fixed_32bit_literal875:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_fixed_64bit_literal810:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_fixed_64bit_literal_number739:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_literal587:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_char_literal_in_short_integral_literal3721:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_class_spec_in_header85:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_debug_directive_in_ordered_method_items1898:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_double_literal_in_fixed_64bit_literal802:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_double_literal_in_fixed_64bit_literal_number731:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_double_literal_in_literal579:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_end_local_in_debug_directive1672:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_enum_literal_in_literal659:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_epilogue_in_debug_directive1690:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_in_fields414:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_initial_value_in_field492:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_literal_in_literal643:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_enum_literal4158:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_field_literal4112:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_insn_format21c_field2525:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_insn_format22c_field2843:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_method_handle_reference1370:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_field_reference_in_verification_error_reference2015:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fields_in_smali_file58:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_32bit_literal_in_insn_format21ih2678:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_32bit_literal_in_insn_format31i3103:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive3498:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_32bit_literal_in_sparse_switch_elements1004:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_64bit_literal_in_insn_format21lh2707:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_64bit_literal_in_insn_format51l_type3440:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_fixed_64bit_literal_number_in_array_elements914:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_float_literal_in_fixed_32bit_literal867:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_float_literal_in_fixed_64bit_literal794:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_float_literal_in_fixed_64bit_literal_number723:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_float_literal_in_literal571:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_header_in_smali_file54:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_implements_list_in_header90:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_implements_spec_in_implements_list184:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_array_data_directive_in_instruction2278:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format10t_in_instruction2056:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format10x_in_instruction2062:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format11n_in_instruction2068:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format11x_in_instruction2074:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format12x_in_instruction2080:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format20bc_in_instruction2086:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format20t_in_instruction2092:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_field_in_instruction2098:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_method_handle_in_instruction2104:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_method_type_in_instruction2110:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_string_in_instruction2116:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21c_type_in_instruction2122:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21ih_in_instruction2128:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21lh_in_instruction2134:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21s_in_instruction2140:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format21t_in_instruction2146:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22b_in_instruction2152:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22c_field_in_instruction2158:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22c_type_in_instruction2164:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22s_in_instruction2170:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22t_in_instruction2176:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format22x_in_instruction2182:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format23x_in_instruction2188:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format30t_in_instruction2194:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format31c_in_instruction2200:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format31i_in_instruction2206:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format31t_in_instruction2212:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format32x_in_instruction2218:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format35c_call_site_in_instruction2224:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format35c_method_in_instruction2230:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format35c_type_in_instruction2236:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format3rc_call_site_in_instruction2242:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format3rc_method_in_instruction2248:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format3rc_type_in_instruction2254:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format45cc_method_in_instruction2260:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format4rcc_method_in_instruction2266:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_format51l_type_in_instruction2272:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_packed_switch_directive_in_instruction2284:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_insn_sparse_switch_directive_in_instruction2290:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_instruction_in_ordered_method_items1894:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_fixed_32bit_literal835:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_fixed_64bit_literal762:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_fixed_64bit_literal_number691:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_integral_literal3756:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_literal539:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integer_literal_in_short_integral_literal3701:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_integral_literal_in_line1709:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_def_in_ordered_method_items1890:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catch_directive1564:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catch_directive1568:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catch_directive1572:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catchall_directive1592:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catchall_directive1596:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_catchall_directive1600:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format10t2318:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format20t2488:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format21t2765:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format22t2948:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format30t3045:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_insn_format31t3132:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_packed_switch_elements959:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_label_ref_in_sparse_switch_elements1006:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_line_in_debug_directive1660:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_literal_in_annotation_element4023:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_literal_in_array_literal3937:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_literal_in_call_site_extra_arguments1871:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_literal_in_field_initial_value517:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_local_in_debug_directive1666:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_fixed_32bit_literal843:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_fixed_64bit_literal770:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_fixed_64bit_literal_number699:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_integral_literal3744:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_literal547:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_long_literal_in_short_integral_literal3689:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_handle_literal_in_literal667:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_handle_reference_in_insn_format21c_method_handle2558:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_handle_reference_in_method_handle_literal1393:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_handle_type_in_method_handle_reference1367:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_in_methods455:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_literal_in_literal651:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_name_and_prototype_in_method1066:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_call_site_reference1310:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_insn_format21c_method_type2591:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_insn_format45cc_method3380:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_insn_format4rcc_method3411:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_literal675:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_method_name_and_prototype1235:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_prototype_in_method_reference1414:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_call_site_reference1322:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_insn_format35c_method3228:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_insn_format3rc_method3320:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_insn_format45cc_method3378:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_insn_format4rcc_method3409:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_method_handle_reference1374:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_method_literal4135:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_reference_in_verification_error_reference2025:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_method_type_list_in_method_prototype1215:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_methods_in_smali_file56:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_catch_directive1560:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_field489:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_field_reference1436:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type2649:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type2878:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type3257:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type3349:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_local1742:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_method_type_list1269:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_nonvoid_type_descriptor_in_type_descriptor3671:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_ordered_method_items_in_method1158:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_packed_switch_elements_in_insn_packed_switch_directive3501:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_parameter_in_parameters1620:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_parameters_in_method1174:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_prologue_in_debug_directive1684:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_reference_type_descriptor_in_field_reference1431:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_reference_type_descriptor_in_method_reference1409:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_list_in_insn_format35c_call_site3197:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_list_in_insn_format35c_method3226:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_list_in_insn_format35c_type3255:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_list_in_insn_format45cc_method3376:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_range_in_insn_format3rc_call_site3289:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_range_in_insn_format3rc_method3318:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_range_in_insn_format3rc_type3347:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_register_range_in_insn_format4rcc_method3407:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_registers_directive_in_method1101:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_restart_local_in_debug_directive1678:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_set_in_insn_format21c_field2515:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_set_in_insn_format22c_field2827:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_set_in_method_handle_type1342:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_array_data_directive3468:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_format11n2372:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_format21s2736:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_format22b2800:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_insn_format22s2913:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_integral_literal_in_registers_directive1492:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_fixed_32bit_literal851:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_fixed_64bit_literal778:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_fixed_64bit_literal_number707:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_integral_literal3764:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_literal555:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_short_literal_in_short_integral_literal3713:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_source_in_debug_directive1696:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_source_spec_in_header92:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_sparse_switch_elements_in_insn_sparse_switch_directive3527:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_call_site_reference1308:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_insn_format21c_string2620:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_insn_format31c3074:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_literal595:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_local1739:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_local1747:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_parameter1640:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_source1842:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_string_literal_in_source_spec215:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_subannotation_in_annotation3998:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_subannotation_in_literal635:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_super_spec_in_header87:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_type_descriptor_in_literal619:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_type_descriptor_in_method_prototype1212:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_verification_error_reference_in_insn_format20bc2461:Lorg/antlr/runtime/BitSet;

.field public static final FOLLOW_verification_error_type_in_insn_format20bc2459:Lorg/antlr/runtime/BitSet;

.field public static final tokenNames:[Ljava/lang/String;


# instance fields
.field private apiLevel:I

.field private callSiteNameIndex:I

.field public classType:Ljava/lang/String;

.field private dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

.field protected method_stack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lorg/jf/smali/smaliTreeWalker$method_scope;",
            ">;"
        }
    .end annotation
.end field

.field private opcodes:Lorg/jf/dexlib2/Opcodes;

.field private verboseErrors:Z


# direct methods
.method static constructor <clinit>()V
    .locals 15

    const/16 v0, 0xda

    .line 53
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "<invalid>"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "<EOR>"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "<DOWN>"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "<UP>"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const-string v1, "ACCESS_SPEC"

    const/4 v6, 0x4

    aput-object v1, v0, v6

    const/4 v1, 0x5

    const-string v7, "ANNOTATION_DIRECTIVE"

    aput-object v7, v0, v1

    const/4 v1, 0x6

    const-string v7, "ANNOTATION_VISIBILITY"

    aput-object v7, v0, v1

    const/4 v1, 0x7

    const-string v7, "ARRAY_DATA_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x8

    const-string v7, "ARRAY_TYPE_PREFIX"

    aput-object v7, v0, v1

    const/16 v1, 0x9

    const-string v7, "ARROW"

    aput-object v7, v0, v1

    const/16 v1, 0xa

    const-string v7, "AT"

    aput-object v7, v0, v1

    const/16 v1, 0xb

    const-string v7, "BOOL_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xc

    const-string v7, "BYTE_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xd

    const-string v7, "CATCHALL_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xe

    const-string v7, "CATCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xf

    const-string v7, "CHAR_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0x10

    const-string v7, "CLASS_DESCRIPTOR"

    aput-object v7, v0, v1

    const/16 v1, 0x11

    const-string v7, "CLASS_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x12

    const-string v7, "CLOSE_BRACE"

    aput-object v7, v0, v1

    const/16 v1, 0x13

    const-string v7, "CLOSE_PAREN"

    aput-object v7, v0, v1

    const/16 v1, 0x14

    const-string v7, "COLON"

    aput-object v7, v0, v1

    const/16 v1, 0x15

    const-string v7, "COMMA"

    aput-object v7, v0, v1

    const/16 v1, 0x16

    const-string v7, "DOTDOT"

    aput-object v7, v0, v1

    const/16 v1, 0x17

    const-string v7, "DOUBLE_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0x18

    const-string v7, "DOUBLE_LITERAL_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x19

    const-string v7, "END_ANNOTATION_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1a

    const-string v7, "END_ARRAY_DATA_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1b

    const-string v7, "END_FIELD_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1c

    const-string v7, "END_LOCAL_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1d

    const-string v7, "END_METHOD_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1e

    const-string v7, "END_PACKED_SWITCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x1f

    const-string v7, "END_PARAMETER_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x20

    const-string v7, "END_SPARSE_SWITCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x21

    const-string v7, "END_SUBANNOTATION_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x22

    const-string v7, "ENUM_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x23

    const-string v7, "EPILOGUE_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x24

    const-string v7, "EQUAL"

    aput-object v7, v0, v1

    const/16 v1, 0x25

    const-string v7, "FIELD_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x26

    const-string v7, "FIELD_OFFSET"

    aput-object v7, v0, v1

    const/16 v1, 0x27

    const-string v7, "FLOAT_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0x28

    const-string v7, "FLOAT_LITERAL_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x29

    const-string v7, "HIDDENAPI_RESTRICTION"

    aput-object v7, v0, v1

    const/16 v1, 0x2a

    const-string v7, "IMPLEMENTS_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0x2b

    const-string v7, "INLINE_INDEX"

    aput-object v7, v0, v1

    const/16 v1, 0x2c

    const-string v7, "INSTRUCTION_FORMAT10t"

    aput-object v7, v0, v1

    const/16 v1, 0x2d

    const-string v7, "INSTRUCTION_FORMAT10x"

    aput-object v7, v0, v1

    const/16 v1, 0x2e

    const-string v7, "INSTRUCTION_FORMAT10x_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x2f

    const-string v7, "INSTRUCTION_FORMAT11n"

    aput-object v7, v0, v1

    const/16 v1, 0x30

    const-string v7, "INSTRUCTION_FORMAT11x"

    aput-object v7, v0, v1

    const/16 v1, 0x31

    const-string v7, "INSTRUCTION_FORMAT12x"

    aput-object v7, v0, v1

    const/16 v1, 0x32

    const-string v7, "INSTRUCTION_FORMAT12x_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x33

    const-string v7, "INSTRUCTION_FORMAT20bc"

    aput-object v7, v0, v1

    const/16 v1, 0x34

    const-string v7, "INSTRUCTION_FORMAT20t"

    aput-object v7, v0, v1

    const/16 v1, 0x35

    const-string v7, "INSTRUCTION_FORMAT21c_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x36

    const-string v7, "INSTRUCTION_FORMAT21c_FIELD_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x37

    const-string v7, "INSTRUCTION_FORMAT21c_METHOD_HANDLE"

    aput-object v7, v0, v1

    const/16 v1, 0x38

    const-string v7, "INSTRUCTION_FORMAT21c_METHOD_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x39

    const-string v7, "INSTRUCTION_FORMAT21c_STRING"

    aput-object v7, v0, v1

    const/16 v1, 0x3a

    const-string v7, "INSTRUCTION_FORMAT21c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x3b

    const-string v7, "INSTRUCTION_FORMAT21ih"

    aput-object v7, v0, v1

    const/16 v1, 0x3c

    const-string v7, "INSTRUCTION_FORMAT21lh"

    aput-object v7, v0, v1

    const/16 v1, 0x3d

    const-string v7, "INSTRUCTION_FORMAT21s"

    aput-object v7, v0, v1

    const/16 v1, 0x3e

    const-string v7, "INSTRUCTION_FORMAT21t"

    aput-object v7, v0, v1

    const/16 v1, 0x3f

    const-string v7, "INSTRUCTION_FORMAT22b"

    aput-object v7, v0, v1

    const/16 v1, 0x40

    const-string v7, "INSTRUCTION_FORMAT22c_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x41

    const-string v7, "INSTRUCTION_FORMAT22c_FIELD_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x42

    const-string v7, "INSTRUCTION_FORMAT22c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x43

    const-string v7, "INSTRUCTION_FORMAT22cs_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x44

    const-string v7, "INSTRUCTION_FORMAT22s"

    aput-object v7, v0, v1

    const/16 v1, 0x45

    const-string v7, "INSTRUCTION_FORMAT22s_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x46

    const-string v7, "INSTRUCTION_FORMAT22t"

    aput-object v7, v0, v1

    const/16 v1, 0x47

    const-string v7, "INSTRUCTION_FORMAT22x"

    aput-object v7, v0, v1

    const/16 v1, 0x48

    const-string v7, "INSTRUCTION_FORMAT23x"

    aput-object v7, v0, v1

    const/16 v1, 0x49

    const-string v7, "INSTRUCTION_FORMAT30t"

    aput-object v7, v0, v1

    const/16 v1, 0x4a

    const-string v7, "INSTRUCTION_FORMAT31c"

    aput-object v7, v0, v1

    const/16 v1, 0x4b

    const-string v7, "INSTRUCTION_FORMAT31i"

    aput-object v7, v0, v1

    const/16 v1, 0x4c

    const-string v7, "INSTRUCTION_FORMAT31i_OR_ID"

    aput-object v7, v0, v1

    const/16 v1, 0x4d

    const-string v7, "INSTRUCTION_FORMAT31t"

    aput-object v7, v0, v1

    const/16 v1, 0x4e

    const-string v7, "INSTRUCTION_FORMAT32x"

    aput-object v7, v0, v1

    const/16 v1, 0x4f

    const-string v7, "INSTRUCTION_FORMAT35c_CALL_SITE"

    aput-object v7, v0, v1

    const/16 v1, 0x50

    const-string v7, "INSTRUCTION_FORMAT35c_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x51

    const-string v7, "INSTRUCTION_FORMAT35c_METHOD_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x52

    const-string v7, "INSTRUCTION_FORMAT35c_METHOD_OR_METHOD_HANDLE_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x53

    const-string v7, "INSTRUCTION_FORMAT35c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x54

    const-string v7, "INSTRUCTION_FORMAT35mi_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x55

    const-string v7, "INSTRUCTION_FORMAT35ms_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x56

    const-string v7, "INSTRUCTION_FORMAT3rc_CALL_SITE"

    aput-object v7, v0, v1

    const/16 v1, 0x57

    const-string v7, "INSTRUCTION_FORMAT3rc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x58

    const-string v7, "INSTRUCTION_FORMAT3rc_METHOD_ODEX"

    aput-object v7, v0, v1

    const/16 v1, 0x59

    const-string v7, "INSTRUCTION_FORMAT3rc_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x5a

    const-string v7, "INSTRUCTION_FORMAT3rmi_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x5b

    const-string v7, "INSTRUCTION_FORMAT3rms_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x5c

    const-string v7, "INSTRUCTION_FORMAT45cc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x5d

    const-string v7, "INSTRUCTION_FORMAT4rcc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x5e

    const-string v7, "INSTRUCTION_FORMAT51l"

    aput-object v7, v0, v1

    const/16 v1, 0x5f

    const-string v7, "INTEGER_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0x60

    const-string v7, "INVALID_TOKEN"

    aput-object v7, v0, v1

    const/16 v1, 0x61

    const-string v7, "I_ACCESS_LIST"

    aput-object v7, v0, v1

    const/16 v1, 0x62

    const-string v7, "I_ACCESS_OR_RESTRICTION_LIST"

    aput-object v7, v0, v1

    const/16 v1, 0x63

    const-string v7, "I_ANNOTATION"

    aput-object v7, v0, v1

    const/16 v1, 0x64

    const-string v7, "I_ANNOTATIONS"

    aput-object v7, v0, v1

    const/16 v1, 0x65

    const-string v7, "I_ANNOTATION_ELEMENT"

    aput-object v7, v0, v1

    const/16 v1, 0x66

    const-string v7, "I_ARRAY_ELEMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x67

    const-string v7, "I_ARRAY_ELEMENT_SIZE"

    aput-object v7, v0, v1

    const/16 v1, 0x68

    const-string v7, "I_CALL_SITE_EXTRA_ARGUMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x69

    const-string v7, "I_CALL_SITE_REFERENCE"

    aput-object v7, v0, v1

    const/16 v1, 0x6a

    const-string v7, "I_CATCH"

    aput-object v7, v0, v1

    const/16 v1, 0x6b

    const-string v7, "I_CATCHALL"

    aput-object v7, v0, v1

    const/16 v1, 0x6c

    const-string v7, "I_CATCHES"

    aput-object v7, v0, v1

    const/16 v1, 0x6d

    const-string v7, "I_CLASS_DEF"

    aput-object v7, v0, v1

    const/16 v1, 0x6e

    const-string v7, "I_ENCODED_ARRAY"

    aput-object v7, v0, v1

    const/16 v1, 0x6f

    const-string v7, "I_ENCODED_ENUM"

    aput-object v7, v0, v1

    const/16 v1, 0x70

    const-string v7, "I_ENCODED_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x71

    const-string v7, "I_ENCODED_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x72

    const-string v7, "I_ENCODED_METHOD_HANDLE"

    aput-object v7, v0, v1

    const/16 v1, 0x73

    const-string v7, "I_END_LOCAL"

    aput-object v7, v0, v1

    const/16 v1, 0x74

    const-string v7, "I_EPILOGUE"

    aput-object v7, v0, v1

    const/16 v1, 0x75

    const-string v7, "I_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x76

    const-string v7, "I_FIELDS"

    aput-object v7, v0, v1

    const/16 v1, 0x77

    const-string v7, "I_FIELD_INITIAL_VALUE"

    aput-object v7, v0, v1

    const/16 v1, 0x78

    const-string v7, "I_FIELD_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x79

    const-string v7, "I_IMPLEMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x7a

    const-string v7, "I_LABEL"

    aput-object v7, v0, v1

    const/16 v1, 0x7b

    const-string v7, "I_LINE"

    aput-object v7, v0, v1

    const/16 v1, 0x7c

    const-string v7, "I_LOCAL"

    aput-object v7, v0, v1

    const/16 v1, 0x7d

    const-string v7, "I_LOCALS"

    aput-object v7, v0, v1

    const/16 v1, 0x7e

    const-string v7, "I_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0x7f

    const-string v7, "I_METHODS"

    aput-object v7, v0, v1

    const/16 v1, 0x80

    const-string v7, "I_METHOD_PROTOTYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x81

    const-string v7, "I_METHOD_RETURN_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x82

    const-string v7, "I_ORDERED_METHOD_ITEMS"

    aput-object v7, v0, v1

    const/16 v1, 0x83

    const-string v7, "I_PACKED_SWITCH_ELEMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x84

    const-string v7, "I_PACKED_SWITCH_START_KEY"

    aput-object v7, v0, v1

    const/16 v1, 0x85

    const-string v7, "I_PARAMETER"

    aput-object v7, v0, v1

    const/16 v1, 0x86

    const-string v7, "I_PARAMETERS"

    aput-object v7, v0, v1

    const/16 v1, 0x87

    const-string v7, "I_PARAMETER_NOT_SPECIFIED"

    aput-object v7, v0, v1

    const/16 v1, 0x88

    const-string v7, "I_PROLOGUE"

    aput-object v7, v0, v1

    const/16 v1, 0x89

    const-string v7, "I_REGISTERS"

    aput-object v7, v0, v1

    const/16 v1, 0x8a

    const-string v7, "I_REGISTER_LIST"

    aput-object v7, v0, v1

    const/16 v1, 0x8b

    const-string v7, "I_REGISTER_RANGE"

    aput-object v7, v0, v1

    const/16 v1, 0x8c

    const-string v7, "I_RESTART_LOCAL"

    aput-object v7, v0, v1

    const/16 v1, 0x8d

    const-string v7, "I_SOURCE"

    aput-object v7, v0, v1

    const/16 v1, 0x8e

    const-string v7, "I_SPARSE_SWITCH_ELEMENTS"

    aput-object v7, v0, v1

    const/16 v1, 0x8f

    const-string v7, "I_STATEMENT_ARRAY_DATA"

    aput-object v7, v0, v1

    const/16 v1, 0x90

    const-string v7, "I_STATEMENT_FORMAT10t"

    aput-object v7, v0, v1

    const/16 v1, 0x91

    const-string v7, "I_STATEMENT_FORMAT10x"

    aput-object v7, v0, v1

    const/16 v1, 0x92

    const-string v7, "I_STATEMENT_FORMAT11n"

    aput-object v7, v0, v1

    const/16 v1, 0x93

    const-string v7, "I_STATEMENT_FORMAT11x"

    aput-object v7, v0, v1

    const/16 v1, 0x94

    const-string v7, "I_STATEMENT_FORMAT12x"

    aput-object v7, v0, v1

    const/16 v1, 0x95

    const-string v7, "I_STATEMENT_FORMAT20bc"

    aput-object v7, v0, v1

    const/16 v1, 0x96

    const-string v7, "I_STATEMENT_FORMAT20t"

    aput-object v7, v0, v1

    const/16 v1, 0x97

    const-string v7, "I_STATEMENT_FORMAT21c_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0x98

    const-string v7, "I_STATEMENT_FORMAT21c_METHOD_HANDLE"

    aput-object v7, v0, v1

    const/16 v1, 0x99

    const-string v7, "I_STATEMENT_FORMAT21c_METHOD_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x9a

    const-string v7, "I_STATEMENT_FORMAT21c_STRING"

    aput-object v7, v0, v1

    const/16 v1, 0x9b

    const-string v7, "I_STATEMENT_FORMAT21c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0x9c

    const-string v7, "I_STATEMENT_FORMAT21ih"

    aput-object v7, v0, v1

    const/16 v1, 0x9d

    const-string v7, "I_STATEMENT_FORMAT21lh"

    aput-object v7, v0, v1

    const/16 v1, 0x9e

    const-string v7, "I_STATEMENT_FORMAT21s"

    aput-object v7, v0, v1

    const/16 v1, 0x9f

    const-string v7, "I_STATEMENT_FORMAT21t"

    aput-object v7, v0, v1

    const/16 v1, 0xa0

    const-string v7, "I_STATEMENT_FORMAT22b"

    aput-object v7, v0, v1

    const/16 v1, 0xa1

    const-string v7, "I_STATEMENT_FORMAT22c_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0xa2

    const-string v7, "I_STATEMENT_FORMAT22c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xa3

    const-string v7, "I_STATEMENT_FORMAT22s"

    aput-object v7, v0, v1

    const/16 v1, 0xa4

    const-string v7, "I_STATEMENT_FORMAT22t"

    aput-object v7, v0, v1

    const/16 v1, 0xa5

    const-string v7, "I_STATEMENT_FORMAT22x"

    aput-object v7, v0, v1

    const/16 v1, 0xa6

    const-string v7, "I_STATEMENT_FORMAT23x"

    aput-object v7, v0, v1

    const/16 v1, 0xa7

    const-string v7, "I_STATEMENT_FORMAT30t"

    aput-object v7, v0, v1

    const/16 v1, 0xa8

    const-string v7, "I_STATEMENT_FORMAT31c"

    aput-object v7, v0, v1

    const/16 v1, 0xa9

    const-string v7, "I_STATEMENT_FORMAT31i"

    aput-object v7, v0, v1

    const/16 v1, 0xaa

    const-string v7, "I_STATEMENT_FORMAT31t"

    aput-object v7, v0, v1

    const/16 v1, 0xab

    const-string v7, "I_STATEMENT_FORMAT32x"

    aput-object v7, v0, v1

    const/16 v1, 0xac

    const-string v7, "I_STATEMENT_FORMAT35c_CALL_SITE"

    aput-object v7, v0, v1

    const/16 v1, 0xad

    const-string v7, "I_STATEMENT_FORMAT35c_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xae

    const-string v7, "I_STATEMENT_FORMAT35c_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xaf

    const-string v7, "I_STATEMENT_FORMAT3rc_CALL_SITE"

    aput-object v7, v0, v1

    const/16 v1, 0xb0

    const-string v7, "I_STATEMENT_FORMAT3rc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xb1

    const-string v7, "I_STATEMENT_FORMAT3rc_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xb2

    const-string v7, "I_STATEMENT_FORMAT45cc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xb3

    const-string v7, "I_STATEMENT_FORMAT4rcc_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xb4

    const-string v7, "I_STATEMENT_FORMAT51l"

    aput-object v7, v0, v1

    const/16 v1, 0xb5

    const-string v7, "I_STATEMENT_PACKED_SWITCH"

    aput-object v7, v0, v1

    const/16 v1, 0xb6

    const-string v7, "I_STATEMENT_SPARSE_SWITCH"

    aput-object v7, v0, v1

    const/16 v1, 0xb7

    const-string v7, "I_SUBANNOTATION"

    aput-object v7, v0, v1

    const/16 v1, 0xb8

    const-string v7, "I_SUPER"

    aput-object v7, v0, v1

    const/16 v1, 0xb9

    const-string v7, "LINE_COMMENT"

    aput-object v7, v0, v1

    const/16 v1, 0xba

    const-string v7, "LINE_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xbb

    const-string v7, "LOCALS_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xbc

    const-string v7, "LOCAL_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xbd

    const-string v7, "LONG_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xbe

    const-string v7, "MEMBER_NAME"

    aput-object v7, v0, v1

    const/16 v1, 0xbf

    const-string v7, "METHOD_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xc0

    const-string v7, "METHOD_HANDLE_TYPE_FIELD"

    aput-object v7, v0, v1

    const/16 v1, 0xc1

    const-string v7, "METHOD_HANDLE_TYPE_METHOD"

    aput-object v7, v0, v1

    const/16 v1, 0xc2

    const-string v7, "NEGATIVE_INTEGER_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xc3

    const-string v7, "NULL_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xc4

    const-string v7, "OPEN_BRACE"

    aput-object v7, v0, v1

    const/16 v1, 0xc5

    const-string v7, "OPEN_PAREN"

    aput-object v7, v0, v1

    const/16 v1, 0xc6

    const-string v7, "PACKED_SWITCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xc7

    const-string v7, "PARAMETER_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xc8

    const-string v7, "PARAM_LIST_OR_ID_PRIMITIVE_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xc9

    const-string v7, "POSITIVE_INTEGER_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xca

    const-string v7, "PRIMITIVE_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xcb

    const-string v7, "PROLOGUE_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xcc

    const-string v7, "REGISTER"

    aput-object v7, v0, v1

    const/16 v1, 0xcd

    const-string v7, "REGISTERS_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xce

    const-string v7, "RESTART_LOCAL_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xcf

    const-string v7, "SHORT_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xd0

    const-string v7, "SIMPLE_NAME"

    aput-object v7, v0, v1

    const/16 v1, 0xd1

    const-string v7, "SOURCE_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xd2

    const-string v7, "SPARSE_SWITCH_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xd3

    const-string v7, "STRING_LITERAL"

    aput-object v7, v0, v1

    const/16 v1, 0xd4

    const-string v7, "SUBANNOTATION_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xd5

    const-string v7, "SUPER_DIRECTIVE"

    aput-object v7, v0, v1

    const/16 v1, 0xd6

    const-string v7, "VERIFICATION_ERROR_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xd7

    const-string v7, "VOID_TYPE"

    aput-object v7, v0, v1

    const/16 v1, 0xd8

    const-string v7, "VTABLE_INDEX"

    aput-object v7, v0, v1

    const/16 v1, 0xd9

    const-string v7, "WHITE_SPACE"

    aput-object v7, v0, v1

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->tokenNames:[Ljava/lang/String;

    .line 8240
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v7, 0x4

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CLASS_DEF_in_smali_file52:Lorg/antlr/runtime/BitSet;

    .line 8241
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_0

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_header_in_smali_file54:Lorg/antlr/runtime/BitSet;

    .line 8242
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_1

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_methods_in_smali_file56:Lorg/antlr/runtime/BitSet;

    .line 8243
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fields_in_smali_file58:Lorg/antlr/runtime/BitSet;

    .line 8244
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v9, 0x8

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_smali_file60:Lorg/antlr/runtime/BitSet;

    .line 8245
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_3

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_class_spec_in_header85:Lorg/antlr/runtime/BitSet;

    .line 8246
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_4

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_super_spec_in_header87:Lorg/antlr/runtime/BitSet;

    .line 8247
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_5

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_list_in_header90:Lorg/antlr/runtime/BitSet;

    .line 8248
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v11, 0x2

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_spec_in_header92:Lorg/antlr/runtime/BitSet;

    .line 8249
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_6

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_class_spec110:Lorg/antlr/runtime/BitSet;

    .line 8250
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_list_in_class_spec112:Lorg/antlr/runtime/BitSet;

    .line 8251
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUPER_in_super_spec130:Lorg/antlr/runtime/BitSet;

    .line 8252
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_super_spec132:Lorg/antlr/runtime/BitSet;

    .line 8253
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_IMPLEMENTS_in_implements_spec152:Lorg/antlr/runtime/BitSet;

    .line 8254
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_implements_spec154:Lorg/antlr/runtime/BitSet;

    .line 8255
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_7

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_spec_in_implements_list184:Lorg/antlr/runtime/BitSet;

    .line 8256
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source_spec213:Lorg/antlr/runtime/BitSet;

    .line 8257
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source_spec215:Lorg/antlr/runtime/BitSet;

    .line 8258
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_LIST_in_access_list247:Lorg/antlr/runtime/BitSet;

    .line 8259
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide/16 v13, 0x18

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_list265:Lorg/antlr/runtime/BitSet;

    .line 8260
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_OR_RESTRICTION_LIST_in_access_or_restriction_list308:Lorg/antlr/runtime/BitSet;

    .line 8261
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    const-wide v13, 0x20000000018L

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_or_restriction_list326:Lorg/antlr/runtime/BitSet;

    .line 8262
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v13, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_HIDDENAPI_RESTRICTION_in_access_or_restriction_list356:Lorg/antlr/runtime/BitSet;

    .line 8263
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELDS_in_fields405:Lorg/antlr/runtime/BitSet;

    .line 8264
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_8

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_in_fields414:Lorg/antlr/runtime/BitSet;

    .line 8265
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHODS_in_methods446:Lorg/antlr/runtime/BitSet;

    .line 8266
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_9

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_in_methods455:Lorg/antlr/runtime/BitSet;

    .line 8267
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_in_field480:Lorg/antlr/runtime/BitSet;

    .line 8268
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field482:Lorg/antlr/runtime/BitSet;

    .line 8269
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_field484:Lorg/antlr/runtime/BitSet;

    .line 8270
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_TYPE_in_field487:Lorg/antlr/runtime/BitSet;

    .line 8271
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field489:Lorg/antlr/runtime/BitSet;

    .line 8272
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_initial_value_in_field492:Lorg/antlr/runtime/BitSet;

    .line 8273
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_field494:Lorg/antlr/runtime/BitSet;

    .line 8274
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_INITIAL_VALUE_in_field_initial_value515:Lorg/antlr/runtime/BitSet;

    .line 8275
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_field_initial_value517:Lorg/antlr/runtime/BitSet;

    .line 8276
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_literal539:Lorg/antlr/runtime/BitSet;

    .line 8277
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_literal547:Lorg/antlr/runtime/BitSet;

    .line 8278
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_literal555:Lorg/antlr/runtime/BitSet;

    .line 8279
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_literal563:Lorg/antlr/runtime/BitSet;

    .line 8280
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_literal571:Lorg/antlr/runtime/BitSet;

    .line 8281
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_literal579:Lorg/antlr/runtime/BitSet;

    .line 8282
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_literal587:Lorg/antlr/runtime/BitSet;

    .line 8283
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_literal595:Lorg/antlr/runtime/BitSet;

    .line 8284
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_literal603:Lorg/antlr/runtime/BitSet;

    .line 8285
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_literal611:Lorg/antlr/runtime/BitSet;

    .line 8286
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_literal619:Lorg/antlr/runtime/BitSet;

    .line 8287
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_literal_in_literal627:Lorg/antlr/runtime/BitSet;

    .line 8288
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_literal635:Lorg/antlr/runtime/BitSet;

    .line 8289
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_literal_in_literal643:Lorg/antlr/runtime/BitSet;

    .line 8290
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_literal_in_literal651:Lorg/antlr/runtime/BitSet;

    .line 8291
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_enum_literal_in_literal659:Lorg/antlr/runtime/BitSet;

    .line 8292
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_literal_in_literal667:Lorg/antlr/runtime/BitSet;

    .line 8293
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_literal675:Lorg/antlr/runtime/BitSet;

    .line 8294
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal_number691:Lorg/antlr/runtime/BitSet;

    .line 8295
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal_number699:Lorg/antlr/runtime/BitSet;

    .line 8296
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal_number707:Lorg/antlr/runtime/BitSet;

    .line 8297
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal_number715:Lorg/antlr/runtime/BitSet;

    .line 8298
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal_number723:Lorg/antlr/runtime/BitSet;

    .line 8299
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal_number731:Lorg/antlr/runtime/BitSet;

    .line 8300
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal_number739:Lorg/antlr/runtime/BitSet;

    .line 8301
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal_number747:Lorg/antlr/runtime/BitSet;

    .line 8302
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal762:Lorg/antlr/runtime/BitSet;

    .line 8303
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal770:Lorg/antlr/runtime/BitSet;

    .line 8304
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal778:Lorg/antlr/runtime/BitSet;

    .line 8305
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal786:Lorg/antlr/runtime/BitSet;

    .line 8306
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal794:Lorg/antlr/runtime/BitSet;

    .line 8307
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal802:Lorg/antlr/runtime/BitSet;

    .line 8308
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal810:Lorg/antlr/runtime/BitSet;

    .line 8309
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal818:Lorg/antlr/runtime/BitSet;

    .line 8310
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_32bit_literal835:Lorg/antlr/runtime/BitSet;

    .line 8311
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_32bit_literal843:Lorg/antlr/runtime/BitSet;

    .line 8312
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_32bit_literal851:Lorg/antlr/runtime/BitSet;

    .line 8313
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_32bit_literal859:Lorg/antlr/runtime/BitSet;

    .line 8314
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_32bit_literal867:Lorg/antlr/runtime/BitSet;

    .line 8315
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_32bit_literal875:Lorg/antlr/runtime/BitSet;

    .line 8316
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_32bit_literal883:Lorg/antlr/runtime/BitSet;

    .line 8317
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENTS_in_array_elements905:Lorg/antlr/runtime/BitSet;

    .line 8318
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_number_in_array_elements914:Lorg/antlr/runtime/BitSet;

    .line 8319
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_ELEMENTS_in_packed_switch_elements950:Lorg/antlr/runtime/BitSet;

    .line 8320
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_packed_switch_elements959:Lorg/antlr/runtime/BitSet;

    .line 8321
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SPARSE_SWITCH_ELEMENTS_in_sparse_switch_elements994:Lorg/antlr/runtime/BitSet;

    .line 8322
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_sparse_switch_elements1004:Lorg/antlr/runtime/BitSet;

    .line 8323
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_10

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_sparse_switch_elements1006:Lorg/antlr/runtime/BitSet;

    .line 8324
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_in_method1058:Lorg/antlr/runtime/BitSet;

    .line 8325
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_11

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_name_and_prototype_in_method1066:Lorg/antlr/runtime/BitSet;

    .line 8326
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_12

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_method1074:Lorg/antlr/runtime/BitSet;

    .line 8327
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_13

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_registers_directive_in_method1101:Lorg/antlr/runtime/BitSet;

    .line 8328
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_14

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ordered_method_items_in_method1158:Lorg/antlr/runtime/BitSet;

    .line 8329
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_15

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catches_in_method1166:Lorg/antlr/runtime/BitSet;

    .line 8330
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_16

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameters_in_method1174:Lorg/antlr/runtime/BitSet;

    .line 8331
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_method1183:Lorg/antlr/runtime/BitSet;

    .line 8332
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_PROTOTYPE_in_method_prototype1207:Lorg/antlr/runtime/BitSet;

    .line 8333
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_RETURN_TYPE_in_method_prototype1210:Lorg/antlr/runtime/BitSet;

    .line 8334
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_method_prototype1212:Lorg/antlr/runtime/BitSet;

    .line 8335
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_type_list_in_method_prototype1215:Lorg/antlr/runtime/BitSet;

    .line 8336
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_17

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_name_and_prototype1233:Lorg/antlr/runtime/BitSet;

    .line 8337
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_name_and_prototype1235:Lorg/antlr/runtime/BitSet;

    .line 8338
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_18

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_method_type_list1269:Lorg/antlr/runtime/BitSet;

    .line 8339
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_REFERENCE_in_call_site_reference1300:Lorg/antlr/runtime/BitSet;

    .line 8340
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_19

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_call_site_reference1304:Lorg/antlr/runtime/BitSet;

    .line 8341
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_1a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_call_site_reference1308:Lorg/antlr/runtime/BitSet;

    .line 8342
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_1b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_call_site_reference1310:Lorg/antlr/runtime/BitSet;

    .line 8343
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_extra_arguments_in_call_site_reference1320:Lorg/antlr/runtime/BitSet;

    .line 8344
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_call_site_reference1322:Lorg/antlr/runtime/BitSet;

    .line 8345
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_method_handle_type1342:Lorg/antlr/runtime/BitSet;

    .line 8346
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_type_in_method_handle_reference1367:Lorg/antlr/runtime/BitSet;

    .line 8347
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_method_handle_reference1370:Lorg/antlr/runtime/BitSet;

    .line 8348
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_handle_reference1374:Lorg/antlr/runtime/BitSet;

    .line 8349
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_HANDLE_in_method_handle_literal1391:Lorg/antlr/runtime/BitSet;

    .line 8350
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_method_handle_literal1393:Lorg/antlr/runtime/BitSet;

    .line 8351
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_1e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_method_reference1409:Lorg/antlr/runtime/BitSet;

    .line 8352
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_1f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_reference1412:Lorg/antlr/runtime/BitSet;

    .line 8353
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_reference1414:Lorg/antlr/runtime/BitSet;

    .line 8354
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_20

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_field_reference1431:Lorg/antlr/runtime/BitSet;

    .line 8355
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_21

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field_reference1434:Lorg/antlr/runtime/BitSet;

    .line 8356
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field_reference1436:Lorg/antlr/runtime/BitSet;

    .line 8357
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTERS_in_registers_directive1462:Lorg/antlr/runtime/BitSet;

    .line 8358
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCALS_in_registers_directive1474:Lorg/antlr/runtime/BitSet;

    .line 8359
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_registers_directive1492:Lorg/antlr/runtime/BitSet;

    .line 8360
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LABEL_in_label_def1512:Lorg/antlr/runtime/BitSet;

    .line 8361
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_def1514:Lorg/antlr/runtime/BitSet;

    .line 8362
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHES_in_catches1540:Lorg/antlr/runtime/BitSet;

    .line 8363
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_22

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catch_directive_in_catches1542:Lorg/antlr/runtime/BitSet;

    .line 8364
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_23

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catchall_directive_in_catches1545:Lorg/antlr/runtime/BitSet;

    .line 8365
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCH_in_catch_directive1558:Lorg/antlr/runtime/BitSet;

    .line 8366
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_24

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_catch_directive1560:Lorg/antlr/runtime/BitSet;

    .line 8367
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_25

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1564:Lorg/antlr/runtime/BitSet;

    .line 8368
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_26

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1568:Lorg/antlr/runtime/BitSet;

    .line 8369
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1572:Lorg/antlr/runtime/BitSet;

    .line 8370
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHALL_in_catchall_directive1588:Lorg/antlr/runtime/BitSet;

    .line 8371
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_27

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1592:Lorg/antlr/runtime/BitSet;

    .line 8372
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_28

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1596:Lorg/antlr/runtime/BitSet;

    .line 8373
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1600:Lorg/antlr/runtime/BitSet;

    .line 8374
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETERS_in_parameters1617:Lorg/antlr/runtime/BitSet;

    .line 8375
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_29

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameter_in_parameters1620:Lorg/antlr/runtime/BitSet;

    .line 8376
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETER_in_parameter1636:Lorg/antlr/runtime/BitSet;

    .line 8377
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_parameter1638:Lorg/antlr/runtime/BitSet;

    .line 8378
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_2b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_parameter1640:Lorg/antlr/runtime/BitSet;

    .line 8379
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_parameter1643:Lorg/antlr/runtime/BitSet;

    .line 8380
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_line_in_debug_directive1660:Lorg/antlr/runtime/BitSet;

    .line 8381
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_local_in_debug_directive1666:Lorg/antlr/runtime/BitSet;

    .line 8382
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_end_local_in_debug_directive1672:Lorg/antlr/runtime/BitSet;

    .line 8383
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_restart_local_in_debug_directive1678:Lorg/antlr/runtime/BitSet;

    .line 8384
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_prologue_in_debug_directive1684:Lorg/antlr/runtime/BitSet;

    .line 8385
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_epilogue_in_debug_directive1690:Lorg/antlr/runtime/BitSet;

    .line 8386
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_in_debug_directive1696:Lorg/antlr/runtime/BitSet;

    .line 8387
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LINE_in_line1707:Lorg/antlr/runtime/BitSet;

    .line 8388
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integral_literal_in_line1709:Lorg/antlr/runtime/BitSet;

    .line 8389
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCAL_in_local1727:Lorg/antlr/runtime/BitSet;

    .line 8390
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_local1729:Lorg/antlr/runtime/BitSet;

    .line 8391
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_local1733:Lorg/antlr/runtime/BitSet;

    .line 8392
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1739:Lorg/antlr/runtime/BitSet;

    .line 8393
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_2f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_local1742:Lorg/antlr/runtime/BitSet;

    .line 8394
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1747:Lorg/antlr/runtime/BitSet;

    .line 8395
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_END_LOCAL_in_end_local1768:Lorg/antlr/runtime/BitSet;

    .line 8396
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_end_local1770:Lorg/antlr/runtime/BitSet;

    .line 8397
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_RESTART_LOCAL_in_restart_local1788:Lorg/antlr/runtime/BitSet;

    .line 8398
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_restart_local1790:Lorg/antlr/runtime/BitSet;

    .line 8399
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PROLOGUE_in_prologue1807:Lorg/antlr/runtime/BitSet;

    .line 8400
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_EPILOGUE_in_epilogue1823:Lorg/antlr/runtime/BitSet;

    .line 8401
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source1840:Lorg/antlr/runtime/BitSet;

    .line 8402
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source1842:Lorg/antlr/runtime/BitSet;

    .line 8403
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_EXTRA_ARGUMENTS_in_call_site_extra_arguments1868:Lorg/antlr/runtime/BitSet;

    .line 8404
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_30

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_call_site_extra_arguments1871:Lorg/antlr/runtime/BitSet;

    .line 8405
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ORDERED_METHOD_ITEMS_in_ordered_method_items1887:Lorg/antlr/runtime/BitSet;

    .line 8406
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_31

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_def_in_ordered_method_items1890:Lorg/antlr/runtime/BitSet;

    .line 8407
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_32

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_instruction_in_ordered_method_items1894:Lorg/antlr/runtime/BitSet;

    .line 8408
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_33

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_debug_directive_in_ordered_method_items1898:Lorg/antlr/runtime/BitSet;

    .line 8409
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_ref1914:Lorg/antlr/runtime/BitSet;

    .line 8410
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_LIST_in_register_list1939:Lorg/antlr/runtime/BitSet;

    .line 8411
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_34

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_list1948:Lorg/antlr/runtime/BitSet;

    .line 8412
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_RANGE_in_register_range1973:Lorg/antlr/runtime/BitSet;

    .line 8413
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_35

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1978:Lorg/antlr/runtime/BitSet;

    .line 8414
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1982:Lorg/antlr/runtime/BitSet;

    .line 8415
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference2005:Lorg/antlr/runtime/BitSet;

    .line 8416
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_verification_error_reference2015:Lorg/antlr/runtime/BitSet;

    .line 8417
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_verification_error_reference2025:Lorg/antlr/runtime/BitSet;

    .line 8418
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VERIFICATION_ERROR_TYPE_in_verification_error_type2042:Lorg/antlr/runtime/BitSet;

    .line 8419
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10t_in_instruction2056:Lorg/antlr/runtime/BitSet;

    .line 8420
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10x_in_instruction2062:Lorg/antlr/runtime/BitSet;

    .line 8421
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11n_in_instruction2068:Lorg/antlr/runtime/BitSet;

    .line 8422
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11x_in_instruction2074:Lorg/antlr/runtime/BitSet;

    .line 8423
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format12x_in_instruction2080:Lorg/antlr/runtime/BitSet;

    .line 8424
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20bc_in_instruction2086:Lorg/antlr/runtime/BitSet;

    .line 8425
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20t_in_instruction2092:Lorg/antlr/runtime/BitSet;

    .line 8426
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_field_in_instruction2098:Lorg/antlr/runtime/BitSet;

    .line 8427
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_handle_in_instruction2104:Lorg/antlr/runtime/BitSet;

    .line 8428
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_type_in_instruction2110:Lorg/antlr/runtime/BitSet;

    .line 8429
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_string_in_instruction2116:Lorg/antlr/runtime/BitSet;

    .line 8430
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_type_in_instruction2122:Lorg/antlr/runtime/BitSet;

    .line 8431
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21ih_in_instruction2128:Lorg/antlr/runtime/BitSet;

    .line 8432
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21lh_in_instruction2134:Lorg/antlr/runtime/BitSet;

    .line 8433
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21s_in_instruction2140:Lorg/antlr/runtime/BitSet;

    .line 8434
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21t_in_instruction2146:Lorg/antlr/runtime/BitSet;

    .line 8435
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22b_in_instruction2152:Lorg/antlr/runtime/BitSet;

    .line 8436
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_field_in_instruction2158:Lorg/antlr/runtime/BitSet;

    .line 8437
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_type_in_instruction2164:Lorg/antlr/runtime/BitSet;

    .line 8438
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22s_in_instruction2170:Lorg/antlr/runtime/BitSet;

    .line 8439
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22t_in_instruction2176:Lorg/antlr/runtime/BitSet;

    .line 8440
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22x_in_instruction2182:Lorg/antlr/runtime/BitSet;

    .line 8441
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format23x_in_instruction2188:Lorg/antlr/runtime/BitSet;

    .line 8442
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format30t_in_instruction2194:Lorg/antlr/runtime/BitSet;

    .line 8443
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31c_in_instruction2200:Lorg/antlr/runtime/BitSet;

    .line 8444
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31i_in_instruction2206:Lorg/antlr/runtime/BitSet;

    .line 8445
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31t_in_instruction2212:Lorg/antlr/runtime/BitSet;

    .line 8446
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format32x_in_instruction2218:Lorg/antlr/runtime/BitSet;

    .line 8447
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_call_site_in_instruction2224:Lorg/antlr/runtime/BitSet;

    .line 8448
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_method_in_instruction2230:Lorg/antlr/runtime/BitSet;

    .line 8449
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_type_in_instruction2236:Lorg/antlr/runtime/BitSet;

    .line 8450
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_call_site_in_instruction2242:Lorg/antlr/runtime/BitSet;

    .line 8451
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_method_in_instruction2248:Lorg/antlr/runtime/BitSet;

    .line 8452
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_type_in_instruction2254:Lorg/antlr/runtime/BitSet;

    .line 8453
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format45cc_method_in_instruction2260:Lorg/antlr/runtime/BitSet;

    .line 8454
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format4rcc_method_in_instruction2266:Lorg/antlr/runtime/BitSet;

    .line 8455
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format51l_type_in_instruction2272:Lorg/antlr/runtime/BitSet;

    .line 8456
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_array_data_directive_in_instruction2278:Lorg/antlr/runtime/BitSet;

    .line 8457
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_packed_switch_directive_in_instruction2284:Lorg/antlr/runtime/BitSet;

    .line 8458
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_sparse_switch_directive_in_instruction2290:Lorg/antlr/runtime/BitSet;

    .line 8459
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10t_in_insn_format10t2314:Lorg/antlr/runtime/BitSet;

    .line 8460
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_36

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t2316:Lorg/antlr/runtime/BitSet;

    .line 8461
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format10t2318:Lorg/antlr/runtime/BitSet;

    .line 8462
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10x_in_insn_format10x2341:Lorg/antlr/runtime/BitSet;

    .line 8463
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x2343:Lorg/antlr/runtime/BitSet;

    .line 8464
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11n_in_insn_format11n2366:Lorg/antlr/runtime/BitSet;

    .line 8465
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_37

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n2368:Lorg/antlr/runtime/BitSet;

    .line 8466
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_38

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11n2370:Lorg/antlr/runtime/BitSet;

    .line 8467
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format11n2372:Lorg/antlr/runtime/BitSet;

    .line 8468
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11x_in_insn_format11x2395:Lorg/antlr/runtime/BitSet;

    .line 8469
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_39

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x2397:Lorg/antlr/runtime/BitSet;

    .line 8470
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11x2399:Lorg/antlr/runtime/BitSet;

    .line 8471
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT12x_in_insn_format12x2422:Lorg/antlr/runtime/BitSet;

    .line 8472
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT12x_in_insn_format12x2424:Lorg/antlr/runtime/BitSet;

    .line 8473
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2428:Lorg/antlr/runtime/BitSet;

    .line 8474
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2432:Lorg/antlr/runtime/BitSet;

    .line 8475
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20bc_in_insn_format20bc2455:Lorg/antlr/runtime/BitSet;

    .line 8476
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc2457:Lorg/antlr/runtime/BitSet;

    .line 8477
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_type_in_insn_format20bc2459:Lorg/antlr/runtime/BitSet;

    .line 8478
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_reference_in_insn_format20bc2461:Lorg/antlr/runtime/BitSet;

    .line 8479
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20t_in_insn_format20t2484:Lorg/antlr/runtime/BitSet;

    .line 8480
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t2486:Lorg/antlr/runtime/BitSet;

    .line 8481
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format20t2488:Lorg/antlr/runtime/BitSet;

    .line 8482
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_FIELD_in_insn_format21c_field2511:Lorg/antlr/runtime/BitSet;

    .line 8483
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_3f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_insn_format21c_field2515:Lorg/antlr/runtime/BitSet;

    .line 8484
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_40

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_field2523:Lorg/antlr/runtime/BitSet;

    .line 8485
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format21c_field2525:Lorg/antlr/runtime/BitSet;

    .line 8486
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2548:Lorg/antlr/runtime/BitSet;

    .line 8487
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_41

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2553:Lorg/antlr/runtime/BitSet;

    .line 8488
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_42

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_handle2556:Lorg/antlr/runtime/BitSet;

    .line 8489
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_insn_format21c_method_handle2558:Lorg/antlr/runtime/BitSet;

    .line 8490
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2581:Lorg/antlr/runtime/BitSet;

    .line 8491
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_43

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2586:Lorg/antlr/runtime/BitSet;

    .line 8492
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_44

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_type2589:Lorg/antlr/runtime/BitSet;

    .line 8493
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format21c_method_type2591:Lorg/antlr/runtime/BitSet;

    .line 8494
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_STRING_in_insn_format21c_string2614:Lorg/antlr/runtime/BitSet;

    .line 8495
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_45

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string2616:Lorg/antlr/runtime/BitSet;

    .line 8496
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_46

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_string2618:Lorg/antlr/runtime/BitSet;

    .line 8497
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format21c_string2620:Lorg/antlr/runtime/BitSet;

    .line 8498
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_TYPE_in_insn_format21c_type2643:Lorg/antlr/runtime/BitSet;

    .line 8499
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_47

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type2645:Lorg/antlr/runtime/BitSet;

    .line 8500
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_48

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_type2647:Lorg/antlr/runtime/BitSet;

    .line 8501
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type2649:Lorg/antlr/runtime/BitSet;

    .line 8502
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21ih_in_insn_format21ih2672:Lorg/antlr/runtime/BitSet;

    .line 8503
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_49

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih2674:Lorg/antlr/runtime/BitSet;

    .line 8504
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21ih2676:Lorg/antlr/runtime/BitSet;

    .line 8505
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format21ih2678:Lorg/antlr/runtime/BitSet;

    .line 8506
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21lh_in_insn_format21lh2701:Lorg/antlr/runtime/BitSet;

    .line 8507
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh2703:Lorg/antlr/runtime/BitSet;

    .line 8508
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21lh2705:Lorg/antlr/runtime/BitSet;

    .line 8509
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format21lh2707:Lorg/antlr/runtime/BitSet;

    .line 8510
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21s_in_insn_format21s2730:Lorg/antlr/runtime/BitSet;

    .line 8511
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s2732:Lorg/antlr/runtime/BitSet;

    .line 8512
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21s2734:Lorg/antlr/runtime/BitSet;

    .line 8513
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format21s2736:Lorg/antlr/runtime/BitSet;

    .line 8514
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21t_in_insn_format21t2759:Lorg/antlr/runtime/BitSet;

    .line 8515
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_4f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t2761:Lorg/antlr/runtime/BitSet;

    .line 8516
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_50

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21t2763:Lorg/antlr/runtime/BitSet;

    .line 8517
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format21t2765:Lorg/antlr/runtime/BitSet;

    .line 8518
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22b_in_insn_format22b2788:Lorg/antlr/runtime/BitSet;

    .line 8519
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_51

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b2790:Lorg/antlr/runtime/BitSet;

    .line 8520
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_52

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2794:Lorg/antlr/runtime/BitSet;

    .line 8521
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_53

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2798:Lorg/antlr/runtime/BitSet;

    .line 8522
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22b2800:Lorg/antlr/runtime/BitSet;

    .line 8523
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_FIELD_in_insn_format22c_field2823:Lorg/antlr/runtime/BitSet;

    .line 8524
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_54

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_set_in_insn_format22c_field2827:Lorg/antlr/runtime/BitSet;

    .line 8525
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_55

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2837:Lorg/antlr/runtime/BitSet;

    .line 8526
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_56

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2841:Lorg/antlr/runtime/BitSet;

    .line 8527
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format22c_field2843:Lorg/antlr/runtime/BitSet;

    .line 8528
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_TYPE_in_insn_format22c_type2866:Lorg/antlr/runtime/BitSet;

    .line 8529
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_57

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type2868:Lorg/antlr/runtime/BitSet;

    .line 8530
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_58

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2872:Lorg/antlr/runtime/BitSet;

    .line 8531
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_59

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2876:Lorg/antlr/runtime/BitSet;

    .line 8532
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type2878:Lorg/antlr/runtime/BitSet;

    .line 8533
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22s_in_insn_format22s2901:Lorg/antlr/runtime/BitSet;

    .line 8534
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22s_in_insn_format22s2903:Lorg/antlr/runtime/BitSet;

    .line 8535
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2907:Lorg/antlr/runtime/BitSet;

    .line 8536
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2911:Lorg/antlr/runtime/BitSet;

    .line 8537
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22s2913:Lorg/antlr/runtime/BitSet;

    .line 8538
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22t_in_insn_format22t2936:Lorg/antlr/runtime/BitSet;

    .line 8539
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t2938:Lorg/antlr/runtime/BitSet;

    .line 8540
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2942:Lorg/antlr/runtime/BitSet;

    .line 8541
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_5f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2946:Lorg/antlr/runtime/BitSet;

    .line 8542
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format22t2948:Lorg/antlr/runtime/BitSet;

    .line 8543
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22x_in_insn_format22x2971:Lorg/antlr/runtime/BitSet;

    .line 8544
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_60

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x2973:Lorg/antlr/runtime/BitSet;

    .line 8545
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_61

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2977:Lorg/antlr/runtime/BitSet;

    .line 8546
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2981:Lorg/antlr/runtime/BitSet;

    .line 8547
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT23x_in_insn_format23x3004:Lorg/antlr/runtime/BitSet;

    .line 8548
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_62

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x3006:Lorg/antlr/runtime/BitSet;

    .line 8549
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_63

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3010:Lorg/antlr/runtime/BitSet;

    .line 8550
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_64

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3014:Lorg/antlr/runtime/BitSet;

    .line 8551
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3018:Lorg/antlr/runtime/BitSet;

    .line 8552
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT30t_in_insn_format30t3041:Lorg/antlr/runtime/BitSet;

    .line 8553
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_65

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t3043:Lorg/antlr/runtime/BitSet;

    .line 8554
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format30t3045:Lorg/antlr/runtime/BitSet;

    .line 8555
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31c_in_insn_format31c3068:Lorg/antlr/runtime/BitSet;

    .line 8556
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_66

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c3070:Lorg/antlr/runtime/BitSet;

    .line 8557
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_67

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31c3072:Lorg/antlr/runtime/BitSet;

    .line 8558
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format31c3074:Lorg/antlr/runtime/BitSet;

    .line 8559
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31i_in_insn_format31i3097:Lorg/antlr/runtime/BitSet;

    .line 8560
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_68

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31i_in_insn_format31i3099:Lorg/antlr/runtime/BitSet;

    .line 8561
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_69

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31i3101:Lorg/antlr/runtime/BitSet;

    .line 8562
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format31i3103:Lorg/antlr/runtime/BitSet;

    .line 8563
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31t_in_insn_format31t3126:Lorg/antlr/runtime/BitSet;

    .line 8564
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t3128:Lorg/antlr/runtime/BitSet;

    .line 8565
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31t3130:Lorg/antlr/runtime/BitSet;

    .line 8566
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format31t3132:Lorg/antlr/runtime/BitSet;

    .line 8567
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT32x_in_insn_format32x3155:Lorg/antlr/runtime/BitSet;

    .line 8568
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x3157:Lorg/antlr/runtime/BitSet;

    .line 8569
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_6d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3161:Lorg/antlr/runtime/BitSet;

    .line 8570
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3165:Lorg/antlr/runtime/BitSet;

    .line 8571
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3193:Lorg/antlr/runtime/BitSet;

    .line 8572
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_6e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3195:Lorg/antlr/runtime/BitSet;

    .line 8573
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_6f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_call_site3197:Lorg/antlr/runtime/BitSet;

    .line 8574
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format35c_call_site3199:Lorg/antlr/runtime/BitSet;

    .line 8575
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_METHOD_in_insn_format35c_method3222:Lorg/antlr/runtime/BitSet;

    .line 8576
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_70

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_insn_format35c_method3224:Lorg/antlr/runtime/BitSet;

    .line 8577
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_71

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_method3226:Lorg/antlr/runtime/BitSet;

    .line 8578
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format35c_method3228:Lorg/antlr/runtime/BitSet;

    .line 8579
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_TYPE_in_insn_format35c_type3251:Lorg/antlr/runtime/BitSet;

    .line 8580
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_72

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type3253:Lorg/antlr/runtime/BitSet;

    .line 8581
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_73

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_type3255:Lorg/antlr/runtime/BitSet;

    .line 8582
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type3257:Lorg/antlr/runtime/BitSet;

    .line 8583
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3285:Lorg/antlr/runtime/BitSet;

    .line 8584
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_74

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3287:Lorg/antlr/runtime/BitSet;

    .line 8585
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_75

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_call_site3289:Lorg/antlr/runtime/BitSet;

    .line 8586
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format3rc_call_site3291:Lorg/antlr/runtime/BitSet;

    .line 8587
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_METHOD_in_insn_format3rc_method3314:Lorg/antlr/runtime/BitSet;

    .line 8588
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_76

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method3316:Lorg/antlr/runtime/BitSet;

    .line 8589
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_77

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_method3318:Lorg/antlr/runtime/BitSet;

    .line 8590
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format3rc_method3320:Lorg/antlr/runtime/BitSet;

    .line 8591
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_TYPE_in_insn_format3rc_type3343:Lorg/antlr/runtime/BitSet;

    .line 8592
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_78

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type3345:Lorg/antlr/runtime/BitSet;

    .line 8593
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_79

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_type3347:Lorg/antlr/runtime/BitSet;

    .line 8594
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type3349:Lorg/antlr/runtime/BitSet;

    .line 8595
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT45cc_METHOD_in_insn_format45cc_method3372:Lorg/antlr/runtime/BitSet;

    .line 8596
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7a

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method3374:Lorg/antlr/runtime/BitSet;

    .line 8597
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_7b

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format45cc_method3376:Lorg/antlr/runtime/BitSet;

    .line 8598
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7c

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format45cc_method3378:Lorg/antlr/runtime/BitSet;

    .line 8599
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format45cc_method3380:Lorg/antlr/runtime/BitSet;

    .line 8600
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT4rcc_METHOD_in_insn_format4rcc_method3403:Lorg/antlr/runtime/BitSet;

    .line 8601
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7d

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method3405:Lorg/antlr/runtime/BitSet;

    .line 8602
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_7e

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format4rcc_method3407:Lorg/antlr/runtime/BitSet;

    .line 8603
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_7f

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format4rcc_method3409:Lorg/antlr/runtime/BitSet;

    .line 8604
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format4rcc_method3411:Lorg/antlr/runtime/BitSet;

    .line 8605
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT51l_in_insn_format51l_type3434:Lorg/antlr/runtime/BitSet;

    .line 8606
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_80

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l_type3436:Lorg/antlr/runtime/BitSet;

    .line 8607
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_81

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format51l_type3438:Lorg/antlr/runtime/BitSet;

    .line 8608
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format51l_type3440:Lorg/antlr/runtime/BitSet;

    .line 8609
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_ARRAY_DATA_in_insn_array_data_directive3463:Lorg/antlr/runtime/BitSet;

    .line 8610
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENT_SIZE_in_insn_array_data_directive3466:Lorg/antlr/runtime/BitSet;

    .line 8611
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_array_data_directive3468:Lorg/antlr/runtime/BitSet;

    .line 8612
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_elements_in_insn_array_data_directive3471:Lorg/antlr/runtime/BitSet;

    .line 8613
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_PACKED_SWITCH_in_insn_packed_switch_directive3493:Lorg/antlr/runtime/BitSet;

    .line 8614
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_START_KEY_in_insn_packed_switch_directive3496:Lorg/antlr/runtime/BitSet;

    .line 8615
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive3498:Lorg/antlr/runtime/BitSet;

    .line 8616
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_packed_switch_elements_in_insn_packed_switch_directive3501:Lorg/antlr/runtime/BitSet;

    .line 8617
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_SPARSE_SWITCH_in_insn_sparse_switch_directive3525:Lorg/antlr/runtime/BitSet;

    .line 8618
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_sparse_switch_elements_in_insn_sparse_switch_directive3527:Lorg/antlr/runtime/BitSet;

    .line 8619
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_82

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor3548:Lorg/antlr/runtime/BitSet;

    .line 8620
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_array_descriptor3552:Lorg/antlr/runtime/BitSet;

    .line 8621
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_array_descriptor3580:Lorg/antlr/runtime/BitSet;

    .line 8622
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor3598:Lorg/antlr/runtime/BitSet;

    .line 8623
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor3606:Lorg/antlr/runtime/BitSet;

    .line 8624
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_nonvoid_type_descriptor3614:Lorg/antlr/runtime/BitSet;

    .line 8625
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor3635:Lorg/antlr/runtime/BitSet;

    .line 8626
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_reference_type_descriptor3643:Lorg/antlr/runtime/BitSet;

    .line 8627
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VOID_TYPE_in_type_descriptor3663:Lorg/antlr/runtime/BitSet;

    .line 8628
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_type_descriptor3671:Lorg/antlr/runtime/BitSet;

    .line 8629
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_short_integral_literal3689:Lorg/antlr/runtime/BitSet;

    .line 8630
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_short_integral_literal3701:Lorg/antlr/runtime/BitSet;

    .line 8631
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_short_integral_literal3713:Lorg/antlr/runtime/BitSet;

    .line 8632
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_short_integral_literal3721:Lorg/antlr/runtime/BitSet;

    .line 8633
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_short_integral_literal3729:Lorg/antlr/runtime/BitSet;

    .line 8634
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_integral_literal3744:Lorg/antlr/runtime/BitSet;

    .line 8635
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_integral_literal3756:Lorg/antlr/runtime/BitSet;

    .line 8636
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_integral_literal3764:Lorg/antlr/runtime/BitSet;

    .line 8637
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_integral_literal3772:Lorg/antlr/runtime/BitSet;

    .line 8638
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INTEGER_LITERAL_in_integer_literal3788:Lorg/antlr/runtime/BitSet;

    .line 8639
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_LONG_LITERAL_in_long_literal3803:Lorg/antlr/runtime/BitSet;

    .line 8640
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SHORT_LITERAL_in_short_literal3818:Lorg/antlr/runtime/BitSet;

    .line 8641
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BYTE_LITERAL_in_byte_literal3833:Lorg/antlr/runtime/BitSet;

    .line 8642
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_FLOAT_LITERAL_in_float_literal3848:Lorg/antlr/runtime/BitSet;

    .line 8643
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_DOUBLE_LITERAL_in_double_literal3863:Lorg/antlr/runtime/BitSet;

    .line 8644
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CHAR_LITERAL_in_char_literal3878:Lorg/antlr/runtime/BitSet;

    .line 8645
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_STRING_LITERAL_in_string_literal3893:Lorg/antlr/runtime/BitSet;

    .line 8646
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v11, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BOOL_LITERAL_in_bool_literal3912:Lorg/antlr/runtime/BitSet;

    .line 8647
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ARRAY_in_array_literal3934:Lorg/antlr/runtime/BitSet;

    .line 8648
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_83

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_array_literal3937:Lorg/antlr/runtime/BitSet;

    .line 8649
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATIONS_in_annotations3962:Lorg/antlr/runtime/BitSet;

    .line 8650
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_84

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_in_annotations3965:Lorg/antlr/runtime/BitSet;

    .line 8651
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_in_annotation3994:Lorg/antlr/runtime/BitSet;

    .line 8652
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v5, [J

    fill-array-data v1, :array_85

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ANNOTATION_VISIBILITY_in_annotation3996:Lorg/antlr/runtime/BitSet;

    .line 8653
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_annotation3998:Lorg/antlr/runtime/BitSet;

    .line 8654
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_ELEMENT_in_annotation_element4019:Lorg/antlr/runtime/BitSet;

    .line 8655
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v6, [J

    fill-array-data v1, :array_86

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_annotation_element4021:Lorg/antlr/runtime/BitSet;

    .line 8656
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_annotation_element4023:Lorg/antlr/runtime/BitSet;

    .line 8657
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUBANNOTATION_in_subannotation4050:Lorg/antlr/runtime/BitSet;

    .line 8658
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_87

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_subannotation4060:Lorg/antlr/runtime/BitSet;

    .line 8659
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v4, [J

    fill-array-data v1, :array_88

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_element_in_subannotation4071:Lorg/antlr/runtime/BitSet;

    .line 8660
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_FIELD_in_field_literal4110:Lorg/antlr/runtime/BitSet;

    .line 8661
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_field_literal4112:Lorg/antlr/runtime/BitSet;

    .line 8662
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_in_method_literal4133:Lorg/antlr/runtime/BitSet;

    .line 8663
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_literal4135:Lorg/antlr/runtime/BitSet;

    .line 8664
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v7, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ENUM_in_enum_literal4156:Lorg/antlr/runtime/BitSet;

    .line 8665
    new-instance v0, Lorg/antlr/runtime/BitSet;

    new-array v1, v3, [J

    aput-wide v9, v1, v2

    invoke-direct {v0, v1}, Lorg/antlr/runtime/BitSet;-><init>([J)V

    sput-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_enum_literal4158:Lorg/antlr/runtime/BitSet;

    return-void

    nop

    :array_0
    .array-data 8
        0x0
        -0x8000000000000000L
    .end array-data

    :array_1
    .array-data 8
        0x0
        0x40000000000000L
    .end array-data

    :array_2
    .array-data 8
        0x0
        0x1000000000L
    .end array-data

    :array_3
    .array-data 8
        0x0
        0x200000000000000L
        0x100000000002000L
    .end array-data

    :array_4
    .array-data 8
        0x0
        0x200000000000000L
        0x2000
    .end array-data

    :array_5
    .array-data 8
        0x0
        0x0
        0x2000
    .end array-data

    :array_6
    .array-data 8
        0x0
        0x200000000L
    .end array-data

    :array_7
    .array-data 8
        0x2
        0x200000000000000L
    .end array-data

    :array_8
    .array-data 8
        0x8
        0x20000000000000L
    .end array-data

    :array_9
    .array-data 8
        0x8
        0x4000000000000000L    # 2.0
    .end array-data

    :array_a
    .array-data 8
        0x0
        0x400000000L
    .end array-data

    :array_b
    .array-data 8
        0x0
        0x100000000000000L
    .end array-data

    :array_c
    .array-data 8
        0x8
        0x1000000000L
    .end array-data

    :array_d
    .array-data 8
        0x8000809808L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_e
    .array-data 8
        0x8
        0x0
        0x0
        0x10000
    .end array-data

    :array_f
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_10
    .array-data 8
        0x8000009808L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_11
    .array-data 8
        0x0
        0x400000000L
    .end array-data

    :array_12
    .array-data 8
        0x0
        0x2000000000000000L
        0x204
    .end array-data

    :array_13
    .array-data 8
        0x0
        0x0
        0x4
    .end array-data

    :array_14
    .array-data 8
        0x0
        0x100000000000L
    .end array-data

    :array_15
    .array-data 8
        0x0
        0x0
        0x40
    .end array-data

    :array_16
    .array-data 8
        0x0
        0x1000000000L
    .end array-data

    :array_17
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_18
    .array-data 8
        0x10102
        0x0
        0x0
        0x400
    .end array-data

    :array_19
    .array-data 8
        0x0
        0x0
        0x0
        0x80000
    .end array-data

    :array_1a
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_1b
    .array-data 8
        0x0
        0x10000000000L
    .end array-data

    :array_1c
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_1d
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_1e
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_1f
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_20
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_21
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_22
    .array-data 8
        0x8
        0xc0000000000L
    .end array-data

    :array_23
    .array-data 8
        0x8
        0x80000000000L
    .end array-data

    :array_24
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_25
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_26
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_27
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_28
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_29
    .array-data 8
        0x8
        0x0
        0x20
    .end array-data

    :array_2a
    .array-data 8
        0x0
        0x1000000000L
        0x0
        0x80000
    .end array-data

    :array_2b
    .array-data 8
        0x0
        0x1000000000L
    .end array-data

    :array_2c
    .array-data 8
        0x8
        0x0
        0x0
        0x80008
    .end array-data

    :array_2d
    .array-data 8
        0x10108
        0x0
        0x0
        0x80400
    .end array-data

    :array_2e
    .array-data 8
        0x10108
        0x0
        0x0
        0x80400
    .end array-data

    :array_2f
    .array-data 8
        0x8
        0x0
        0x0
        0x80000
    .end array-data

    :array_30
    .array-data 8
        0x8000819908L
        0x7c00080000000L
        0x2080000000000001L    # 3.818670454374507E-152
        0x888408
    .end array-data

    :array_31
    .array-data 8
        0x8
        0x1c18000000000000L    # 2.425904767171317E-173
        0x7fffffffffb100L
    .end array-data

    :array_32
    .array-data 8
        0x8
        0x1c18000000000000L    # 2.425904767171317E-173
        0x7fffffffffb100L
    .end array-data

    :array_33
    .array-data 8
        0x8
        0x1c18000000000000L    # 2.425904767171317E-173
        0x7fffffffffb100L
    .end array-data

    :array_34
    .array-data 8
        0x8
        0x0
        0x0
        0x1000
    .end array-data

    :array_35
    .array-data 8
        0x8
        0x0
        0x0
        0x1000
    .end array-data

    :array_36
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_37
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_38
    .array-data 8
        0x9000
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_39
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_3a
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_3b
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_3c
    .array-data 8
        0x0
        0x0
        0x0
        0x400000
    .end array-data

    :array_3d
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_3e
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_3f
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_40
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_41
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_42
    .array-data 8
        0x0
        0x40000
        0x0
        0x3
    .end array-data

    :array_43
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_44
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_45
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_46
    .array-data 8
        0x0
        0x0
        0x0
        0x80000
    .end array-data

    :array_47
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_48
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_49
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_4a
    .array-data 8
        0x8000009800L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_4b
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_4c
    .array-data 8
        0x8000809800L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_4d
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_4e
    .array-data 8
        0x9000
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_4f
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_50
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_51
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_52
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_53
    .array-data 8
        0x9000
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_54
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_55
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_56
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_57
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_58
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_59
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_5a
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_5b
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_5c
    .array-data 8
        0x9000
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_5d
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_5e
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_5f
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_60
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_61
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_62
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_63
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_64
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_65
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_66
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_67
    .array-data 8
        0x0
        0x0
        0x0
        0x80000
    .end array-data

    :array_68
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_69
    .array-data 8
        0x8000009800L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_6a
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_6b
    .array-data 8
        0x0
        0x0
        0x0
        0x10000
    .end array-data

    :array_6c
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_6d
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_6e
    .array-data 8
        0x0
        0x0
        0x400
    .end array-data

    :array_6f
    .array-data 8
        0x0
        0x20000000000L
    .end array-data

    :array_70
    .array-data 8
        0x0
        0x0
        0x400
    .end array-data

    :array_71
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_72
    .array-data 8
        0x0
        0x0
        0x400
    .end array-data

    :array_73
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_74
    .array-data 8
        0x0
        0x0
        0x800
    .end array-data

    :array_75
    .array-data 8
        0x0
        0x20000000000L
    .end array-data

    :array_76
    .array-data 8
        0x0
        0x0
        0x800
    .end array-data

    :array_77
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_78
    .array-data 8
        0x0
        0x0
        0x800
    .end array-data

    :array_79
    .array-data 8
        0x10100
        0x0
        0x0
        0x400
    .end array-data

    :array_7a
    .array-data 8
        0x0
        0x0
        0x400
    .end array-data

    :array_7b
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_7c
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_7d
    .array-data 8
        0x0
        0x0
        0x800
    .end array-data

    :array_7e
    .array-data 8
        0x10100
        0x0
        0x0
        0x10000
    .end array-data

    :array_7f
    .array-data 8
        0x0
        0x0
        0x1
    .end array-data

    :array_80
    .array-data 8
        0x0
        0x0
        0x0
        0x1000
    .end array-data

    :array_81
    .array-data 8
        0x8000809800L
        0x80000000L
        0x2000000000000000L
        0x8000
    .end array-data

    :array_82
    .array-data 8
        0x10000
        0x0
        0x0
        0x400
    .end array-data

    :array_83
    .array-data 8
        0x8000819908L
        0x7c00080000000L
        0x2080000000000001L    # 3.818670454374507E-152
        0x888408
    .end array-data

    :array_84
    .array-data 8
        0x8
        0x800000000L
    .end array-data

    :array_85
    .array-data 8
        0x0
        0x0
        0x80000000000000L
    .end array-data

    :array_86
    .array-data 8
        0x8000819900L
        0x7c00080000000L
        0x2080000000000001L    # 3.818670454374507E-152
        0x888408
    .end array-data

    :array_87
    .array-data 8
        0x8
        0x2000000000L
    .end array-data

    :array_88
    .array-data 8
        0x8
        0x2000000000L
    .end array-data
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;)V
    .locals 1

    .line 342
    new-instance v0, Lorg/antlr/runtime/RecognizerSharedState;

    invoke-direct {v0}, Lorg/antlr/runtime/RecognizerSharedState;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/jf/smali/smaliTreeWalker;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 0

    .line 345
    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeParser;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    const/4 p1, 0x0

    .line 353
    iput-boolean p1, p0, Lorg/jf/smali/smaliTreeWalker;->verboseErrors:Z

    const/16 p2, 0xf

    .line 354
    iput p2, p0, Lorg/jf/smali/smaliTreeWalker;->apiLevel:I

    .line 355
    invoke-static {p2}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object p2

    iput-object p2, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    .line 357
    iput p1, p0, Lorg/jf/smali/smaliTreeWalker;->callSiteNameIndex:I

    .line 2232
    new-instance p1, Ljava/util/Stack;

    invoke-direct {p1}, Ljava/util/Stack;-><init>()V

    iput-object p1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    return-void
.end method

.method private parseRegister_byte(Ljava/lang/String;)S
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jf/smali/SemanticException;
        }
    .end annotation

    .line 392
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 393
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    .line 395
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v2

    const/4 v3, 0x0

    .line 396
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v4, 0x70

    if-ne p1, v4, :cond_0

    sub-int/2addr v0, v1

    add-int/2addr v2, v0

    :cond_0
    const/16 p1, 0x200

    if-ge v2, p1, :cond_1

    int-to-short p1, v2

    return p1

    .line 400
    :cond_1
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v1, "The maximum allowed register in this context is v255"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-direct {p1, v0, v1, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method

.method private parseRegister_nibble(Ljava/lang/String;)B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jf/smali/SemanticException;
        }
    .end annotation

    .line 374
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 375
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    .line 378
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v2

    const/4 v3, 0x0

    .line 379
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v4, 0x70

    if-ne p1, v4, :cond_0

    sub-int/2addr v0, v1

    add-int/2addr v2, v0

    :cond_0
    const/16 p1, 0x20

    if-ge v2, p1, :cond_1

    int-to-byte p1, v2

    return p1

    .line 383
    :cond_1
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v1, "The maximum allowed register in this context is list of registers is v15"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-direct {p1, v0, v1, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method

.method private parseRegister_short(Ljava/lang/String;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jf/smali/SemanticException;
        }
    .end annotation

    .line 408
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 409
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    const/4 v2, 0x1

    .line 411
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    .line 412
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v4, 0x70

    if-ne p1, v4, :cond_0

    sub-int/2addr v0, v1

    add-int/2addr v2, v0

    :cond_0
    const/high16 p1, 0x20000

    if-ge v2, p1, :cond_1

    return v2

    .line 416
    :cond_1
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v1, "The maximum allowed register in this context is v65535"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-direct {p1, v0, v1, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method


# virtual methods
.method public final access_list()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 829
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_LIST_in_access_list247:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x61

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 830
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 831
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 836
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x4

    if-ne v1, v3, :cond_0

    .line 845
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_list265:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v3, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 847
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jf/dexlib2/AccessFlags;->getAccessFlag(Ljava/lang/String;)Lorg/jf/dexlib2/AccessFlags;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v1

    or-int/2addr v0, v1

    goto :goto_0

    .line 857
    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return v0

    :catchall_0
    move-exception v0

    .line 869
    throw v0

    :catch_0
    move-exception v1

    .line 864
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 865
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return v0
.end method

.method public final access_or_restriction_list()Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 884
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;-><init>()V

    .line 885
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 891
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    .line 893
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 899
    :try_start_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ACCESS_OR_RESTRICTION_LIST_in_access_or_restriction_list308:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x62

    invoke-virtual {p0, v4, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 900
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ne v4, v5, :cond_5

    .line 901
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v4, v6

    .line 906
    :goto_0
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/4 v7, 0x4

    if-ne v5, v7, :cond_0

    .line 918
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ACCESS_SPEC_in_access_or_restriction_list326:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5, v7, v8}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    .line 920
    iget v7, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    invoke-virtual {v5}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/jf/dexlib2/AccessFlags;->getAccessFlag(Ljava/lang/String;)Lorg/jf/dexlib2/AccessFlags;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v5

    or-int/2addr v5, v7

    iput v5, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    goto :goto_0

    :cond_0
    const/16 v7, 0x29

    if-ne v5, v7, :cond_4

    .line 927
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_HIDDENAPI_RESTRICTION_in_access_or_restriction_list356:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5, v7, v8}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    .line 929
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iget v7, v7, Lorg/jf/dexlib2/Opcodes;->api:I

    const/16 v8, 0x1d

    if-lt v7, v8, :cond_3

    .line 933
    invoke-virtual {v5}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/jf/dexlib2/HiddenApiRestriction;->forName(Ljava/lang/String;)Lorg/jf/dexlib2/HiddenApiRestriction;

    move-result-object v7

    .line 934
    invoke-virtual {v7}, Lorg/jf/dexlib2/HiddenApiRestriction;->isDomainSpecificApiFlag()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 935
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    move-object v4, v7

    goto :goto_0

    .line 938
    :cond_2
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Only one hidden api restriction may be specified."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v2, v3, v5, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 930
    :cond_3
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Hidden API restrictions are only supported on api 29 and above."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v2, v3, v5, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 951
    :cond_4
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v6, v4

    .line 955
    :cond_5
    invoke-static {}, Lcom/google/common/collect/ImmutableSet;->builder()Lcom/google/common/collect/ImmutableSet$Builder;

    move-result-object v1

    if-eqz v6, :cond_6

    .line 957
    invoke-virtual {v1, v6}, Lcom/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableSet$Builder;

    .line 959
    :cond_6
    invoke-virtual {v1, v3}, Lcom/google/common/collect/ImmutableSet$Builder;->addAll(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableSet$Builder;

    .line 960
    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableSet$Builder;->build()Lcom/google/common/collect/ImmutableSet;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 971
    throw v0

    :catch_0
    move-exception v1

    .line 966
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 967
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final annotation()Lorg/jf/dexlib2/iface/Annotation;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7979
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_in_annotation3994:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x63

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7980
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7981
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ANNOTATION_VISIBILITY_in_annotation3996:Lorg/antlr/runtime/BitSet;

    const/4 v3, 0x6

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 7982
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_annotation3998:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7983
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->subannotation()Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    move-result-object v2

    .line 7984
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7986
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 7989
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-static {v1}, Lorg/jf/dexlib2/AnnotationVisibility;->getVisibility(Ljava/lang/String;)I

    move-result v1

    .line 7990
    new-instance v3, Lorg/jf/dexlib2/immutable/ImmutableAnnotation;

    if-eqz v2, :cond_1

    move-object v4, v2

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    iget-object v4, v2, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->annotationType:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v4, v0

    :goto_1
    if-eqz v2, :cond_2

    move-object v5, v2

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->elements:Ljava/util/List;

    goto :goto_2

    :cond_2
    move-object v2, v0

    :goto_2
    invoke-direct {v3, v1, v4, v2}, Lorg/jf/dexlib2/immutable/ImmutableAnnotation;-><init>(ILjava/lang/String;Ljava/util/Collection;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception v0

    .line 8001
    throw v0

    :catch_0
    move-exception v1

    .line 7996
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7997
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final annotation_element()Lorg/jf/dexlib2/iface/AnnotationElement;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8021
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATION_ELEMENT_in_annotation_element4019:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x65

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8022
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8023
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_annotation_element4021:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 8024
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_annotation_element4023:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8025
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    .line 8026
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8028
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8031
    new-instance v3, Lorg/jf/dexlib2/immutable/ImmutableAnnotationElement;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-direct {v3, v1, v2}, Lorg/jf/dexlib2/immutable/ImmutableAnnotationElement;-><init>(Ljava/lang/String;Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception v0

    .line 8042
    throw v0

    :catch_0
    move-exception v1

    .line 8037
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8038
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final annotations()Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7908
    :try_start_0
    invoke-static {}, Lcom/google/common/collect/Maps;->newHashMap()Ljava/util/HashMap;

    move-result-object v1

    .line 7909
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ANNOTATIONS_in_annotations3962:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x64

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7910
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    .line 7911
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7916
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0x63

    if-ne v2, v4, :cond_1

    .line 7925
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_in_annotations3965:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7926
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotation()Lorg/jf/dexlib2/iface/Annotation;

    move-result-object v2

    .line 7927
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7931
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/Annotation;

    if-nez v4, :cond_0

    goto :goto_0

    .line 7933
    :cond_0
    new-instance v1, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Multiple annotations of type %s"

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v1, v3, v4, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 7944
    :cond_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7948
    :cond_2
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableSet;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 7959
    throw v0

    :catch_0
    move-exception v1

    .line 7954
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7955
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final array_descriptor()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7081
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ARRAY_TYPE_PREFIX_in_array_descriptor3548:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x8

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 7084
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v3, 0xca

    if-ne v2, v3, :cond_2

    .line 7102
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_array_descriptor3552:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    .line 7103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const/16 v3, 0x10

    if-ne v2, v3, :cond_5

    .line 7109
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_array_descriptor3580:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    .line 7110
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v0

    :goto_2
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_4
    move-object v2, v0

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 7093
    :cond_5
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x28

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7095
    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 7125
    throw v0

    :catch_0
    move-exception v1

    .line 7120
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7121
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final array_elements()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Number;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2047
    :try_start_0
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2048
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENTS_in_array_elements905:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x66

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2049
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_3

    .line 2050
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2055
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0xb

    if-lt v2, v4, :cond_0

    const/16 v4, 0xc

    if-le v2, v4, :cond_2

    :cond_0
    const/16 v4, 0xf

    if-eq v2, v4, :cond_2

    const/16 v4, 0x17

    if-eq v2, v4, :cond_2

    const/16 v4, 0x27

    if-eq v2, v4, :cond_2

    const/16 v4, 0x5f

    if-eq v2, v4, :cond_2

    const/16 v4, 0xbd

    if-eq v2, v4, :cond_2

    const/16 v4, 0xcf

    if-ne v2, v4, :cond_1

    goto :goto_1

    .line 2079
    :cond_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    .line 2064
    :cond_2
    :goto_1
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_number_in_array_elements914:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2065
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal_number()Ljava/lang/Number;

    move-result-object v2

    .line 2066
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2069
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_3
    return-object v1

    :catch_0
    move-exception v0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 2091
    throw v0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 2086
    :goto_2
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2087
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final array_literal()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7847
    :try_start_0
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7848
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ARRAY_in_array_literal3934:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x6e

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7849
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v5, 0x2

    if-ne v2, v5, :cond_5

    .line 7850
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v5, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7855
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v5, 0x8

    if-eq v2, v5, :cond_4

    const/16 v5, 0xb

    if-lt v2, v5, :cond_0

    const/16 v5, 0xc

    if-le v2, v5, :cond_4

    :cond_0
    const/16 v5, 0xf

    if-lt v2, v5, :cond_1

    const/16 v5, 0x10

    if-le v2, v5, :cond_4

    :cond_1
    const/16 v5, 0x17

    if-eq v2, v5, :cond_4

    const/16 v5, 0x27

    if-eq v2, v5, :cond_4

    const/16 v5, 0x5f

    if-eq v2, v5, :cond_4

    if-lt v2, v4, :cond_2

    const/16 v5, 0x72

    if-le v2, v5, :cond_4

    :cond_2
    const/16 v5, 0x80

    if-eq v2, v5, :cond_4

    const/16 v5, 0xb7

    if-eq v2, v5, :cond_4

    const/16 v5, 0xbd

    if-eq v2, v5, :cond_4

    const/16 v5, 0xc3

    if-eq v2, v5, :cond_4

    const/16 v5, 0xca

    if-eq v2, v5, :cond_4

    const/16 v5, 0xcf

    if-eq v2, v5, :cond_4

    const/16 v5, 0xd3

    if-eq v2, v5, :cond_4

    const/16 v5, 0xd7

    if-ne v2, v5, :cond_3

    goto :goto_1

    .line 7877
    :cond_3
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    .line 7864
    :cond_4
    :goto_1
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_array_literal3937:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7865
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    .line 7866
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7868
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_5
    return-object v1

    :catch_0
    move-exception v0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 7889
    throw v0

    :catch_1
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    .line 7884
    :goto_2
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7885
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final bool_literal()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7817
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BOOL_LITERAL_in_bool_literal3912:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7818
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 7828
    throw v0

    :catch_0
    move-exception v0

    .line 7823
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7824
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final byte_literal()B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7664
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_BYTE_LITERAL_in_byte_literal3833:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xc

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7665
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseByte(Ljava/lang/String;)B

    move-result v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 7675
    throw v0

    :catch_0
    move-exception v0

    .line 7670
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7671
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final call_site_extra_arguments()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4011
    :try_start_0
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4012
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_EXTRA_ARGUMENTS_in_call_site_extra_arguments1868:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x68

    invoke-virtual {p0, v2, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4013
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_5

    .line 4014
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4019
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0x8

    if-eq v2, v4, :cond_4

    const/16 v4, 0xb

    if-lt v2, v4, :cond_0

    const/16 v4, 0xc

    if-le v2, v4, :cond_4

    :cond_0
    const/16 v4, 0xf

    if-lt v2, v4, :cond_1

    const/16 v4, 0x10

    if-le v2, v4, :cond_4

    :cond_1
    const/16 v4, 0x17

    if-eq v2, v4, :cond_4

    const/16 v4, 0x27

    if-eq v2, v4, :cond_4

    const/16 v4, 0x5f

    if-eq v2, v4, :cond_4

    const/16 v4, 0x6e

    if-lt v2, v4, :cond_2

    const/16 v4, 0x72

    if-le v2, v4, :cond_4

    :cond_2
    const/16 v4, 0x80

    if-eq v2, v4, :cond_4

    const/16 v4, 0xb7

    if-eq v2, v4, :cond_4

    const/16 v4, 0xbd

    if-eq v2, v4, :cond_4

    const/16 v4, 0xc3

    if-eq v2, v4, :cond_4

    const/16 v4, 0xca

    if-eq v2, v4, :cond_4

    const/16 v4, 0xcf

    if-eq v2, v4, :cond_4

    const/16 v4, 0xd3

    if-eq v2, v4, :cond_4

    const/16 v4, 0xd7

    if-ne v2, v4, :cond_3

    goto :goto_1

    .line 4041
    :cond_3
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    .line 4028
    :cond_4
    :goto_1
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_call_site_extra_arguments1871:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4029
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v2

    .line 4030
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 4032
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_5
    return-object v1

    :catch_0
    move-exception v0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 4053
    throw v0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 4048
    :goto_2
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4049
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final call_site_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v1, 0x0

    .line 2616
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CALL_SITE_REFERENCE_in_call_site_reference1300:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x69

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2617
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2618
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_call_site_reference1304:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 2619
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_call_site_reference1308:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2620
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v6

    .line 2621
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2623
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_call_site_reference1310:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2624
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v7

    .line 2625
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2627
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_extra_arguments_in_call_site_reference1320:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2628
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->call_site_extra_arguments()Ljava/util/List;

    move-result-object v8

    .line 2629
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2631
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_call_site_reference1322:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2632
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v2

    .line 2633
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2635
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 2638
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, v1

    .line 2639
    :goto_0
    new-instance v5, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    const/4 v0, 0x4

    invoke-direct {v5, v0, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;-><init>(ILorg/jf/dexlib2/immutable/reference/ImmutableReference;)V

    .line 2642
    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    invoke-direct/range {v3 .. v8}, Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;-><init>(Ljava/lang/String;Lorg/jf/dexlib2/iface/reference/MethodHandleReference;Ljava/lang/String;Lorg/jf/dexlib2/iface/reference/MethodProtoReference;Ljava/lang/Iterable;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception v0

    .line 2655
    throw v0

    :catch_0
    move-exception v0

    .line 2650
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2651
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final catch_directive()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3318
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCH_in_catch_directive1558:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x6a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3319
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3320
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_catch_directive1560:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3321
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v0

    .line 3322
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3324
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1564:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3325
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 3326
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3328
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1568:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3329
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 3330
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3332
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catch_directive1572:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3333
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v4

    .line 3334
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3336
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3339
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v5, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v0, :cond_0

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_0
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v0

    invoke-virtual {v5, v0, v1, v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addCatch(Lorg/jf/dexlib2/iface/reference/TypeReference;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3351
    throw v0

    :catch_0
    move-exception v0

    .line 3346
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3347
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final catchall_directive()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3368
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHALL_in_catchall_directive1588:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x6b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3369
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3370
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1592:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3371
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v0

    .line 3372
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3374
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1596:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3375
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 3376
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3378
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_catchall_directive1600:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3379
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 3380
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3382
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3385
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v2, v0, v1, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addCatch(Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3396
    throw v0

    :catch_0
    move-exception v0

    .line 3391
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3392
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final catches()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3229
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 3234
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CATCHES_in_catches1540:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6c

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3235
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    .line 3236
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3241
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x6a

    if-ne v1, v3, :cond_0

    .line 3250
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catch_directive_in_catches1542:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3251
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catch_directive()V

    .line 3252
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v2

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 3266
    :cond_0
    :goto_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x6b

    if-ne v1, v3, :cond_1

    .line 3275
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catchall_directive_in_catches1545:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3276
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catchall_directive()V

    .line 3277
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v2

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_1

    .line 3287
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 3299
    throw v0

    :catch_0
    move-exception v1

    .line 3294
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3295
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_2
    return-object v0
.end method

.method public final char_literal()C
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7754
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CHAR_LITERAL_in_char_literal3878:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7755
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 7765
    throw v0

    :catch_0
    move-exception v0

    .line 7760
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7761
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final class_spec()Lorg/jf/smali/smaliTreeWalker$class_spec_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 582
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$class_spec_return;-><init>()V

    .line 583
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->start:Ljava/lang/Object;

    .line 592
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_class_spec110:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x10

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 593
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_list_in_class_spec112:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 594
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_list()I

    move-result v3

    .line 595
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_0

    .line 598
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->type:Ljava/lang/String;

    .line 599
    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->accessFlags:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 610
    throw v0

    :catch_0
    move-exception v1

    .line 605
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 606
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final debug_directive()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3547
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0x73

    if-eq v0, v2, :cond_6

    const/16 v2, 0x74

    if-eq v0, v2, :cond_5

    const/16 v2, 0x7b

    if-eq v0, v2, :cond_4

    const/16 v2, 0x7c

    if-eq v0, v2, :cond_3

    const/16 v2, 0x88

    if-eq v0, v2, :cond_2

    const/16 v2, 0x8c

    if-eq v0, v2, :cond_1

    const/16 v2, 0x8d

    if-ne v0, v2, :cond_0

    .line 3646
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_in_debug_directive1696:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3647
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->source()V

    .line 3648
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3584
    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v3, 0x1b

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 3586
    throw v0

    .line 3619
    :cond_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_restart_local_in_debug_directive1678:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3620
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->restart_local()V

    .line 3621
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3628
    :cond_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_prologue_in_debug_directive1684:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3629
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->prologue()V

    .line 3630
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3601
    :cond_3
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_local_in_debug_directive1666:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3602
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->local()V

    .line 3603
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3592
    :cond_4
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_line_in_debug_directive1660:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3593
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->line()V

    .line 3594
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3637
    :cond_5
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_epilogue_in_debug_directive1690:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3638
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->epilogue()V

    .line 3639
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-void

    .line 3610
    :cond_6
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_end_local_in_debug_directive1672:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3611
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->end_local()V

    .line 3612
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3661
    throw v0

    :catch_0
    move-exception v0

    .line 3656
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3657
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final double_literal()D
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7724
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_DOUBLE_LITERAL_in_double_literal3863:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x17

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7725
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception v0

    .line 7735
    throw v0

    :catch_0
    move-exception v0

    .line 7730
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7731
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final end_local()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3838
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_END_LOCAL_in_end_local1768:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x73

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3839
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3840
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_end_local1770:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3841
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 3844
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

    .line 3845
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addEndLocal(I)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3856
    throw v0

    :catch_0
    move-exception v0

    .line 3851
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3852
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final enum_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8211
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_ENUM_in_enum_literal4156:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6f

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8212
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8213
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_enum_literal4158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8214
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    .line 8215
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8217
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 8220
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    .line 8231
    throw v0

    :catch_0
    move-exception v1

    .line 8226
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8227
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final epilogue()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3928
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_EPILOGUE_in_epilogue1823:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x74

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3930
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addEpilogue()V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3941
    throw v0

    :catch_0
    move-exception v0

    .line 3936
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3937
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final field()Lorg/jf/dexlib2/writer/builder/BuilderField;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v1, 0x0

    .line 1120
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_in_field480:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x75

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1121
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1122
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field482:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xd0

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 1123
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_field484:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1124
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_or_restriction_list()Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    move-result-object v3

    .line 1125
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1127
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_TYPE_in_field487:Lorg/antlr/runtime/BitSet;

    const/16 v7, 0x78

    invoke-virtual {p0, v4, v7, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1128
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1129
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field489:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1130
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v2

    .line 1131
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v6

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1133
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1135
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_initial_value_in_field492:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1136
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_initial_value()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v12

    .line 1137
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v6

    iput v7, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1141
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v6}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/16 v7, 0x64

    if-ne v4, v7, :cond_0

    .line 1149
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_field494:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1150
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v4

    .line 1151
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v6

    iput v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object v13, v4

    goto :goto_0

    :cond_0
    move-object v13, v1

    .line 1158
    :goto_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 1161
    move-object v5, v3

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget v5, v3, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    move v11, v5

    goto :goto_1

    :cond_1
    move v11, v4

    :goto_1
    if-eqz v3, :cond_2

    .line 1162
    move-object v5, v3

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;

    move-object v14, v3

    goto :goto_2

    :cond_2
    move-object v14, v1

    .line 1164
    :goto_2
    sget-object v3, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v3, v11}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v3

    if-nez v3, :cond_4

    if-nez v12, :cond_3

    goto :goto_3

    .line 1165
    :cond_3
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v3, "Initial field values can only be specified for static fields."

    new-array v4, v4, [Ljava/lang/Object;

    invoke-direct {v0, v2, v3, v4}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 1168
    :cond_4
    :goto_3
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    goto :goto_4

    :cond_5
    move-object v9, v1

    :goto_4
    if-eqz v2, :cond_6

    move-object v0, v2

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v0, v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    move-object v10, v0

    goto :goto_5

    :cond_6
    move-object v10, v1

    :goto_5
    invoke-virtual/range {v7 .. v14}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/jf/dexlib2/iface/value/EncodedValue;Ljava/util/Set;Ljava/util/Set;)Lorg/jf/dexlib2/writer/builder/BuilderField;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1180
    throw v0

    :catch_0
    move-exception v0

    .line 1175
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1176
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final field_initial_value()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1198
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x3

    const/16 v4, 0x77

    if-ne v1, v4, :cond_0

    .line 1216
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELD_INITIAL_VALUE_in_field_initial_value515:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1217
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    invoke-virtual {p0, v1, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1218
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_literal_in_field_initial_value517:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1219
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object v1

    .line 1220
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1222
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v1

    :cond_0
    if-eq v1, v3, :cond_2

    const/16 v2, 0x64

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 1207
    :cond_1
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x9

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1209
    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    return-object v0

    :catchall_0
    move-exception v0

    .line 1241
    throw v0

    :catch_0
    move-exception v1

    .line 1236
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1237
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final field_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8133
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_FIELD_in_field_literal4110:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x70

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8134
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8135
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_field_literal4112:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8136
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    .line 8137
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8139
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 8142
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    .line 8153
    throw v0

    :catch_0
    move-exception v1

    .line 8148
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8149
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3054
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$field_reference_return;-><init>()V

    .line 3055
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->start:Ljava/lang/Object;

    .line 3067
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v4

    goto :goto_1

    .line 3075
    :cond_1
    :goto_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_field_reference1431:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3076
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->reference_type_descriptor()Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    move-result-object v1

    .line 3077
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3084
    :goto_1
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_field_reference1434:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0xd0

    invoke-virtual {p0, v3, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 3085
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_field_reference1436:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3086
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    .line 3087
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_2

    .line 3091
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v2, v4

    :goto_2
    if-nez v2, :cond_3

    .line 3092
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    goto :goto_3

    :cond_3
    if-eqz v1, :cond_4

    .line 3094
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_3

    :cond_4
    move-object v1, v4

    .line 3096
    :goto_3
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_5
    move-object v3, v4

    :goto_4
    if-eqz v5, :cond_6

    .line 3097
    move-object v4, v5

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v4, v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_6
    invoke-direct {v2, v1, v3, v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v0, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 3108
    throw v0

    :catch_0
    move-exception v1

    .line 3103
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3104
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final fields()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 986
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 991
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_FIELDS_in_fields405:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x76

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 992
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 993
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 998
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x75

    if-ne v1, v3, :cond_0

    .line 1007
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_in_fields414:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1008
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field()Lorg/jf/dexlib2/writer/builder/BuilderField;

    move-result-object v1

    .line 1009
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1012
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1022
    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1034
    throw v0

    :catch_0
    move-exception v1

    .line 1029
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1030
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-object v0
.end method

.method public final fixed_32bit_literal()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1907
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xb

    if-eq v1, v3, :cond_6

    const/16 v3, 0xc

    if-eq v1, v3, :cond_5

    const/16 v3, 0xf

    if-eq v1, v3, :cond_4

    const/16 v3, 0x27

    if-eq v1, v3, :cond_3

    const/16 v3, 0x5f

    if-eq v1, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v1, v3, :cond_1

    const/16 v3, 0xcf

    if-ne v1, v3, :cond_0

    .line 1972
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_32bit_literal851:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1973
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    .line 1974
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 1944
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0xd

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1946
    throw v1

    .line 1962
    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_32bit_literal843:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1963
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    .line 1964
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1966
    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkInt(J)V

    long-to-int v0, v3

    return v0

    .line 1952
    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_32bit_literal835:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1953
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    .line 1954
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 1992
    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_32bit_literal867:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1993
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v1

    .line 1994
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1996
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    return v0

    .line 2002
    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_32bit_literal875:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2003
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    .line 2004
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 1982
    :cond_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_32bit_literal859:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1983
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    .line 1984
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 2012
    :cond_6
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_32bit_literal883:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2013
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v1

    .line 2014
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception v0

    .line 2028
    throw v0

    :catch_0
    move-exception v1

    .line 2023
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2024
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return v0
.end method

.method public final fixed_64bit_literal()J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 1747
    :try_start_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0xb

    if-eq v2, v4, :cond_7

    const/16 v4, 0xc

    if-eq v2, v4, :cond_6

    const/16 v5, 0xf

    if-eq v2, v5, :cond_5

    const/16 v5, 0x17

    if-eq v2, v5, :cond_4

    const/16 v5, 0x27

    if-eq v2, v5, :cond_3

    const/16 v5, 0x5f

    if-eq v2, v5, :cond_2

    const/16 v5, 0xbd

    if-eq v2, v5, :cond_1

    const/16 v5, 0xcf

    if-ne v2, v5, :cond_0

    .line 1817
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal778:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1818
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v2

    .line 1819
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    int-to-long v0, v2

    return-wide v0

    .line 1789
    :cond_0
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v6, v5}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1791
    throw v2

    .line 1807
    :cond_1
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal770:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1808
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v4

    .line 1809
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-wide v4

    .line 1797
    :cond_2
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal762:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1798
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v2

    .line 1799
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    int-to-long v0, v2

    return-wide v0

    .line 1837
    :cond_3
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal794:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1838
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v2

    .line 1839
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1841
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    return-wide v0

    .line 1847
    :cond_4
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal802:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1848
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v4

    .line 1849
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1851
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    return-wide v0

    .line 1857
    :cond_5
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal810:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1858
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v2

    .line 1859
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    int-to-long v0, v2

    return-wide v0

    .line 1827
    :cond_6
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal786:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1828
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v2

    .line 1829
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    int-to-long v0, v2

    return-wide v0

    .line 1867
    :cond_7
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal818:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1868
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v2

    .line 1869
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_8

    const-wide/16 v0, 0x1

    :cond_8
    return-wide v0

    :catchall_0
    move-exception v0

    .line 1883
    throw v0

    :catch_0
    move-exception v2

    .line 1878
    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1879
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-wide v0
.end method

.method public final fixed_64bit_literal_number()Ljava/lang/Number;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 1586
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0xb

    if-eq v0, v2, :cond_7

    const/16 v3, 0xc

    if-eq v0, v3, :cond_6

    const/16 v3, 0xf

    if-eq v0, v3, :cond_5

    const/16 v3, 0x17

    if-eq v0, v3, :cond_4

    const/16 v3, 0x27

    if-eq v0, v3, :cond_3

    const/16 v3, 0x5f

    if-eq v0, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v0, v3, :cond_1

    const/16 v3, 0xcf

    if-ne v0, v3, :cond_0

    .line 1656
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_fixed_64bit_literal_number707:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1657
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v0

    .line 1658
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1660
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    return-object v0

    .line 1628
    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1630
    throw v0

    .line 1646
    :cond_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_fixed_64bit_literal_number699:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1647
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v2

    .line 1648
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1650
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 1636
    :cond_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_fixed_64bit_literal_number691:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1637
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v0

    .line 1638
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1640
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1676
    :cond_3
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_fixed_64bit_literal_number723:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1677
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v0

    .line 1678
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1680
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1686
    :cond_4
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_fixed_64bit_literal_number731:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1687
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v2

    .line 1688
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1690
    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 1696
    :cond_5
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_fixed_64bit_literal_number739:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1697
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v0

    .line 1698
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1700
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1666
    :cond_6
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_fixed_64bit_literal_number715:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1667
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v0

    .line 1668
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1670
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 1706
    :cond_7
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_fixed_64bit_literal_number747:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1707
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v0

    .line 1708
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1710
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1722
    throw v0

    :catch_0
    move-exception v0

    .line 1717
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1718
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final float_literal()F
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7694
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_FLOAT_LITERAL_in_float_literal3848:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x27

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7695
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 7705
    throw v0

    :catch_0
    move-exception v0

    .line 7700
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7701
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 v0, 0x0

    return v0
.end method

.method public getErrorHeader(Lorg/antlr/runtime/RecognitionException;)Ljava/lang/String;
    .locals 2

    .line 431
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lorg/antlr/runtime/RecognitionException;->line:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getErrorMessage(Lorg/antlr/runtime/RecognitionException;[Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 423
    instance-of v0, p1, Lorg/jf/smali/SemanticException;

    if-eqz v0, :cond_0

    .line 424
    invoke-virtual {p1}, Lorg/antlr/runtime/RecognitionException;->getMessage()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 426
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeParser;->getErrorMessage(Lorg/antlr/runtime/RecognitionException;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getGrammarFileName()Ljava/lang/String;
    .locals 1

    .line 349
    const-string v0, "smaliTreeWalker.g"

    return-object v0
.end method

.method public getTokenNames()[Ljava/lang/String;
    .locals 1

    .line 348
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->tokenNames:[Ljava/lang/String;

    return-object v0
.end method

.method public final header()Lorg/jf/smali/smaliTreeWalker$header_return;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 507
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$header_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$header_return;-><init>()V

    .line 508
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->start:Ljava/lang/Object;

    .line 519
    :try_start_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_class_spec_in_header85:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 520
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->class_spec()Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    move-result-object v1

    .line 521
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 525
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0xb8

    const/4 v5, 0x0

    if-ne v3, v4, :cond_0

    .line 533
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_super_spec_in_header87:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 534
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->super_spec()Ljava/lang/String;

    move-result-object v3

    .line 535
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v3, v5

    .line 542
    :goto_0
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_list_in_header90:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 543
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->implements_list()Ljava/util/List;

    move-result-object v4

    .line 544
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 546
    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_source_spec_in_header92:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v6}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 547
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->source_spec()Ljava/lang/String;

    move-result-object v6

    .line 548
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v2

    iput v8, v7, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    .line 551
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->type:Ljava/lang/String;

    :cond_1
    iput-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    .line 552
    iput-object v5, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->classType:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 553
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$class_spec_return;

    iget v1, v1, Lorg/jf/smali/smaliTreeWalker$class_spec_return;->accessFlags:I

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->accessFlags:I

    .line 554
    iput-object v3, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->superType:Ljava/lang/String;

    .line 555
    iput-object v4, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->implementsList:Ljava/util/List;

    .line 556
    iput-object v6, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->sourceSpec:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 567
    throw v0

    :catch_0
    move-exception v1

    .line 562
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 563
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final implements_list()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 702
    :try_start_0
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    .line 707
    :goto_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v4, 0x79

    if-ne v2, v4, :cond_0

    .line 716
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_implements_spec_in_implements_list184:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 717
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->implements_spec()Ljava/lang/String;

    move-result-object v2

    .line 718
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v3

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 720
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 730
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v2, :cond_1

    return-object v1

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    .line 745
    throw v0

    :catch_0
    move-exception v1

    .line 740
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 741
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final implements_spec()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 665
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_IMPLEMENTS_in_implements_spec152:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x79

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 666
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 667
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_implements_spec154:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x10

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 668
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 671
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    .line 682
    throw v0

    :catch_0
    move-exception v1

    .line 677
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 678
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final insn_array_data_directive()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6949
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_ARRAY_DATA_in_insn_array_data_directive3463:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6950
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6951
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ARRAY_ELEMENT_SIZE_in_insn_array_data_directive3466:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x67

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6952
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6953
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_array_data_directive3468:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6954
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v0

    .line 6955
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6957
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6959
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_elements_in_insn_array_data_directive3471:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6960
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_elements()Ljava/util/List;

    move-result-object v1

    .line 6961
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6963
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6969
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderArrayPayload;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderArrayPayload;-><init>(ILjava/util/List;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6980
    throw v0

    :catch_0
    move-exception v0

    .line 6975
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6976
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format10t()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5262
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10t_in_insn_format10t2314:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x90

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5263
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5264
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10t_in_insn_format10t2316:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2c

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5265
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format10t2318:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5266
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 5267
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5269
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5272
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 5273
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10t;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5284
    throw v0

    :catch_0
    move-exception v0

    .line 5279
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5280
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format10x()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5299
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT10x_in_insn_format10x2341:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x91

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5300
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5301
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT10x_in_insn_format10x2343:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5302
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5305
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 5306
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    invoke-direct {v2, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5317
    throw v0

    :catch_0
    move-exception v0

    .line 5312
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5313
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format11n()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5334
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11n_in_insn_format11n2366:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x92

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5335
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5336
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11n_in_insn_format11n2368:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x2f

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5337
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11n2370:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5338
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format11n2372:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5339
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v3

    .line 5340
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5342
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5345
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5346
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    int-to-long v4, v3

    .line 5349
    invoke-static {v4, v5}, Lorg/jf/smali/LiteralTools;->checkNibble(J)V

    .line 5351
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5362
    throw v0

    :catch_0
    move-exception v0

    .line 5357
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5358
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format11x()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5378
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT11x_in_insn_format11x2395:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x93

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5379
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5380
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT11x_in_insn_format11x2397:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x30

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5381
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format11x2399:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5382
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5385
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v3, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5386
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5388
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5399
    throw v0

    :catch_0
    move-exception v0

    .line 5394
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5395
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format12x()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5416
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT12x_in_insn_format12x2422:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x94

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5417
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5418
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT12x_in_insn_format12x2424:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x31

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5419
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2428:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5420
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format12x2432:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 5421
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5424
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5425
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    .line 5426
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

    .line 5428
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction12x;

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction12x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5439
    throw v0

    :catch_0
    move-exception v0

    .line 5434
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5435
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format20bc()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5456
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20bc_in_insn_format20bc2455:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x95

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5457
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5458
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20bc_in_insn_format20bc2457:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x33

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5459
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_type_in_insn_format20bc2459:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5460
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->verification_error_type()I

    move-result v1

    .line 5461
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5463
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_verification_error_reference_in_insn_format20bc2461:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5464
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->verification_error_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableReference;

    move-result-object v3

    .line 5465
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5467
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5470
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 5475
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20bc;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5476
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internReference(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/writer/builder/BuilderReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20bc;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5475
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5487
    throw v0

    :catch_0
    move-exception v0

    .line 5482
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5483
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format20t()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5503
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT20t_in_insn_format20t2484:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x96

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5504
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5505
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT20t_in_insn_format20t2486:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x34

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5506
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format20t2488:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5507
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 5508
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5510
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5513
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 5514
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20t;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5525
    throw v0

    :catch_0
    move-exception v0

    .line 5520
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5521
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_field()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5542
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_FIELD_in_insn_format21c_field2511:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x97

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5543
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5544
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5545
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x35

    if-lt v3, v4, :cond_3

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x36

    if-gt v3, v4, :cond_3

    .line 5546
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 5547
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    .line 5553
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_field2523:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xcc

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 5554
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format21c_field2525:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5555
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v4

    .line 5556
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5558
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v1, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5561
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v3, :cond_1

    .line 5562
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v4, :cond_2

    .line 5564
    move-object v2, v4

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v4, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    .line 5566
    :cond_2
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5567
    invoke-virtual {v5, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object v2

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5566
    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 5550
    :cond_3
    new-instance v0, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v2, v1}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    .line 5551
    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 5578
    throw v0

    :catch_0
    move-exception v0

    .line 5573
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5574
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_method_handle()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5595
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2548:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x98

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5596
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5600
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_HANDLE_in_insn_format21c_method_handle2553:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x37

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5603
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_handle2556:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5604
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_insn_format21c_method_handle2558:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5605
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v3

    .line 5606
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5608
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5611
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5612
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5616
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5617
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5616
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5628
    throw v0

    :catch_0
    move-exception v0

    .line 5623
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5624
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_method_type()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5645
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2581:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x99

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5646
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5650
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_METHOD_TYPE_in_insn_format21c_method_type2586:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x38

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5653
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_method_type2589:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5654
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format21c_method_type2591:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5655
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v3

    .line 5656
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5658
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5661
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5662
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5666
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5667
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5666
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5678
    throw v0

    :catch_0
    move-exception v0

    .line 5673
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5674
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_string()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5695
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_STRING_in_insn_format21c_string2614:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5696
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5697
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_STRING_in_insn_format21c_string2616:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x39

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5698
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_string2618:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5699
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format21c_string2620:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5700
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v3

    .line 5701
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5703
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5706
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5707
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5709
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 5710
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5709
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5721
    throw v0

    :catch_0
    move-exception v0

    .line 5716
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5717
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21c_type()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5738
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21c_TYPE_in_insn_format21c_type2643:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5739
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5740
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21c_TYPE_in_insn_format21c_type2645:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3a

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5741
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21c_type2647:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5742
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format21c_type2649:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5743
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v3

    .line 5744
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5746
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5749
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5750
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5752
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v3, :cond_2

    .line 5753
    move-object v2, v3

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v3, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_2
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v5, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 5752
    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5764
    throw v0

    :catch_0
    move-exception v0

    .line 5759
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5760
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21ih()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5781
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21ih_in_insn_format21ih2672:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5782
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5783
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21ih_in_insn_format21ih2674:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3b

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5784
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21ih2676:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5785
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format21ih2678:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5786
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v3

    .line 5787
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5789
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5792
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5793
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5797
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5808
    throw v0

    :catch_0
    move-exception v0

    .line 5803
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5804
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21lh()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5825
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21lh_in_insn_format21lh2701:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9d

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5826
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5827
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21lh_in_insn_format21lh2703:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3c

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5828
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21lh2705:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5829
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format21lh2707:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5830
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal()J

    move-result-wide v3

    .line 5831
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5833
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5836
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5837
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5841
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21lh;

    invoke-direct {v5, v0, v1, v3, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21lh;-><init>(Lorg/jf/dexlib2/Opcode;IJ)V

    invoke-virtual {v2, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5852
    throw v0

    :catch_0
    move-exception v0

    .line 5847
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5848
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21s()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5869
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21s_in_insn_format21s2730:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9e

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5870
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5871
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21s_in_insn_format21s2732:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5872
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21s2734:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5873
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format21s2736:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5874
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v3

    .line 5875
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5877
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5880
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5881
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5885
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5896
    throw v0

    :catch_0
    move-exception v0

    .line 5891
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5892
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format21t()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5913
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT21t_in_insn_format21t2759:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x9f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5914
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5915
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT21t_in_insn_format21t2761:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5916
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format21t2763:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5917
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format21t2765:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5918
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 5919
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5921
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5924
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5925
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 5927
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5938
    throw v0

    :catch_0
    move-exception v0

    .line 5933
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5934
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22b()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 5956
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22b_in_insn_format22b2788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa0

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5957
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5958
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22b_in_insn_format22b2790:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x3f

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 5959
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2794:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 5960
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22b2798:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 5961
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22b2800:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5962
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v4

    .line 5963
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 5965
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 5968
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 5969
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    .line 5970
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v2

    int-to-long v5, v4

    .line 5973
    invoke-static {v5, v6}, Lorg/jf/smali/LiteralTools;->checkByte(J)V

    .line 5975
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22b;

    invoke-direct {v5, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22b;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    invoke-virtual {v3, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5986
    throw v0

    :catch_0
    move-exception v0

    .line 5981
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5982
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22c_field()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6004
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_FIELD_in_insn_format22c_field2823:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa1

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6005
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6006
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6007
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x40

    if-lt v3, v4, :cond_4

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x41

    if-gt v3, v4, :cond_4

    .line 6008
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 6009
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    .line 6015
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2837:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xcc

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6016
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_field2841:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    .line 6017
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_insn_format22c_field2843:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6018
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v5

    .line 6019
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v1

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6021
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v1, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6024
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v3, :cond_1

    .line 6025
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v4, :cond_2

    .line 6026
    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v3

    if-eqz v5, :cond_3

    .line 6028
    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v5, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    .line 6030
    :cond_3
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6031
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object v2

    invoke-direct {v5, v0, v1, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6030
    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 6012
    :cond_4
    new-instance v0, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v0, v2, v1}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    .line 6013
    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 6042
    throw v0

    :catch_0
    move-exception v0

    .line 6037
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6038
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22c_type()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6060
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22c_TYPE_in_insn_format22c_type2866:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6061
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6062
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22c_TYPE_in_insn_format22c_type2868:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x42

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6063
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2872:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6064
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22c_type2876:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6065
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format22c_type2878:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6066
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v4

    .line 6067
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6069
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6072
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6073
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    .line 6074
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v3

    .line 6076
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v5, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v4, :cond_3

    .line 6077
    move-object v2, v4

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v4, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v7, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v6, v0, v1, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6076
    invoke-virtual {v5, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6088
    throw v0

    :catch_0
    move-exception v0

    .line 6083
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6084
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22s()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6106
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22s_in_insn_format22s2901:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa3

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6107
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6108
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22s_in_insn_format22s2903:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x44

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6109
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2907:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6110
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22s2911:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6111
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_insn_format22s2913:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6112
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v4

    .line 6113
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6115
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6118
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6119
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    .line 6120
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

    .line 6124
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;

    invoke-direct {v5, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    invoke-virtual {v3, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6135
    throw v0

    :catch_0
    move-exception v0

    .line 6130
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6131
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22t()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6153
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22t_in_insn_format22t2936:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa4

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6154
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6155
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22t_in_insn_format22t2938:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x46

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6156
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2942:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6157
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22t2946:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6158
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format22t2948:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6159
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v4

    .line 6160
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6162
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6165
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6166
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v1

    if-eqz v3, :cond_2

    .line 6167
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v2

    .line 6169
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22t;

    invoke-direct {v5, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22t;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v3, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6180
    throw v0

    :catch_0
    move-exception v0

    .line 6175
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6176
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format22x()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6197
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT22x_in_insn_format22x2971:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa5

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6198
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6199
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT22x_in_insn_format22x2973:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x47

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6200
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2977:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6201
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format22x2981:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6202
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6205
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6206
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    .line 6207
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v2

    .line 6209
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22x;

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6220
    throw v0

    :catch_0
    move-exception v0

    .line 6215
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6216
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format23x()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6238
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT23x_in_insn_format23x3004:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6239
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6240
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT23x_in_insn_format23x3006:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x48

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6241
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3010:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6242
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3014:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6243
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format23x3018:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5, v4, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    .line 6244
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6247
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6248
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    if-eqz v3, :cond_2

    .line 6249
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v3

    if-eqz v4, :cond_3

    .line 6250
    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_3
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v2

    .line 6252
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction23x;

    invoke-direct {v5, v0, v1, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction23x;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    invoke-virtual {v4, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6263
    throw v0

    :catch_0
    move-exception v0

    .line 6258
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6259
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format30t()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6279
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT30t_in_insn_format30t3041:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa7

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6280
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6281
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT30t_in_insn_format30t3043:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x49

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6282
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format30t3045:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6283
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 6284
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6286
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6289
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 6291
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction30t;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction30t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6302
    throw v0

    :catch_0
    move-exception v0

    .line 6297
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6298
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format31c()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6319
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31c_in_insn_format31c3068:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa8

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6320
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6321
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31c_in_insn_format31c3070:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4a

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6322
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31c3072:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6323
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_insn_format31c3074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6324
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v3

    .line 6325
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6327
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6330
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6331
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 6333
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6334
    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v3

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6333
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6345
    throw v0

    :catch_0
    move-exception v0

    .line 6340
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6341
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format31i()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6362
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31i_in_insn_format31i3097:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xa9

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6363
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6364
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31i_in_insn_format31i3099:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4b

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6365
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31i3101:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6366
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_format31i3103:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6367
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v3

    .line 6368
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6370
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6373
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6374
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 6378
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6389
    throw v0

    :catch_0
    move-exception v0

    .line 6384
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6385
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format31t()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6406
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT31t_in_insn_format31t3126:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xaa

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6407
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6408
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT31t_in_insn_format31t3128:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6409
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format31t3130:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6410
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_insn_format31t3132:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6411
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 6412
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6414
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6417
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6419
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 6421
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31t;

    invoke-direct {v4, v0, v1, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6432
    throw v0

    :catch_0
    move-exception v0

    .line 6427
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6428
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format32x()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6449
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT32x_in_insn_format32x3155:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xab

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6450
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6451
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT32x_in_insn_format32x3157:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x4e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6452
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3161:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6453
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format32x3165:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 6454
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6457
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6458
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v1

    if-eqz v3, :cond_2

    .line 6459
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v2

    .line 6461
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction32x;

    invoke-direct {v4, v0, v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction32x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6472
    throw v0

    :catch_0
    move-exception v0

    .line 6467
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6468
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format35c_call_site()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 6489
    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3193:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xac

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6490
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6491
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_CALL_SITE_in_insn_format35c_call_site3195:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x4f

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6492
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_call_site3197:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6493
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    .line 6494
    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6496
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format35c_call_site3199:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6497
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->call_site_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    move-result-object v5

    .line 6498
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6500
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6503
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v10

    if-eqz v4, :cond_1

    .line 6506
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    .line 6507
    move-object v6, v4

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_1

    :cond_2
    move v11, v0

    .line 6511
    :goto_1
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v9, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    aget-byte v12, v3, v0

    aget-byte v13, v3, v7

    aget-byte v14, v3, v2

    aget-byte v15, v3, v8

    const/4 v0, 0x4

    aget-byte v16, v3, v0

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6512
    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6511
    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6523
    throw v0

    :catch_0
    move-exception v0

    .line 6518
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6519
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format35c_method()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 6540
    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_METHOD_in_insn_format35c_method3222:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xad

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6541
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6542
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_METHOD_in_insn_format35c_method3224:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x50

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6543
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_method3226:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6544
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    .line 6545
    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6547
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format35c_method3228:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6548
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v5

    .line 6549
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6551
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6554
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v10

    if-eqz v4, :cond_1

    .line 6557
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    .line 6558
    move-object v6, v4

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_1

    :cond_2
    move v11, v0

    .line 6562
    :goto_1
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v9, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    aget-byte v12, v3, v0

    aget-byte v13, v3, v7

    aget-byte v14, v3, v2

    aget-byte v15, v3, v8

    const/4 v0, 0x4

    aget-byte v16, v3, v0

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6563
    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6562
    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6574
    throw v0

    :catch_0
    move-exception v0

    .line 6569
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6570
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format35c_type()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 6591
    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT35c_TYPE_in_insn_format35c_type3251:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xae

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6592
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6593
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT35c_TYPE_in_insn_format35c_type3253:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x53

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6594
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format35c_type3255:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6595
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    .line 6596
    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6598
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format35c_type3257:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6599
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    .line 6600
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6602
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v8, 0x3

    invoke-virtual {v1, v6, v8, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6605
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v10

    if-eqz v4, :cond_1

    .line 6608
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v0, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    const/4 v6, 0x0

    if-eqz v4, :cond_2

    .line 6609
    move-object v9, v4

    check-cast v9, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v11, v4

    goto :goto_2

    :cond_2
    move v11, v6

    .line 6611
    :goto_2
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v9, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    aget-byte v12, v0, v6

    aget-byte v13, v0, v7

    aget-byte v14, v0, v2

    aget-byte v15, v0, v8

    const/4 v2, 0x4

    aget-byte v16, v0, v2

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v5, :cond_3

    .line 6612
    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v3, v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v0, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v17

    invoke-direct/range {v9 .. v17}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6611
    invoke-virtual {v4, v9}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6623
    throw v0

    :catch_0
    move-exception v0

    .line 6618
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6619
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format3rc_call_site()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6640
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3285:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xaf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6641
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6642
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_CALL_SITE_in_insn_format3rc_call_site3287:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x56

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6643
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_call_site3289:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6644
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    .line 6645
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6647
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_call_site_reference_in_insn_format3rc_call_site3291:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6648
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->call_site_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableCallSiteReference;

    move-result-object v3

    .line 6649
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6651
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6654
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 6655
    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 6656
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x1

    .line 6662
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6663
    invoke-virtual {v6, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object v3

    invoke-direct {v5, v0, v4, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6662
    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6674
    throw v0

    :catch_0
    move-exception v0

    .line 6669
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6670
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format3rc_method()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6691
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_METHOD_in_insn_format3rc_method3314:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb0

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6692
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6693
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_METHOD_in_insn_format3rc_method3316:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x57

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6694
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_method3318:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6695
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    .line 6696
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6698
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format3rc_method3320:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6699
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v3

    .line 6700
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6702
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6705
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v4, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 6706
    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 6707
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x1

    .line 6713
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6714
    invoke-virtual {v6, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v3

    invoke-direct {v5, v0, v4, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6713
    invoke-virtual {v1, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6725
    throw v0

    :catch_0
    move-exception v0

    .line 6720
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6721
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format3rc_type()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6742
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT3rc_TYPE_in_insn_format3rc_type3343:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb1

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6743
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6744
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT3rc_TYPE_in_insn_format3rc_type3345:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x59

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6745
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format3rc_type3347:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6746
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    .line 6747
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6749
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_insn_format3rc_type3349:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6750
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v3

    .line 6751
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6753
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x3

    invoke-virtual {p0, v4, v5, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6756
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 6757
    move-object v5, v1

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v5, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    if-eqz v1, :cond_2

    .line 6758
    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v4, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x1

    .line 6762
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v3, :cond_3

    .line 6763
    move-object v2, v3

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v3, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_3
    invoke-virtual {v7, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    invoke-direct {v6, v0, v5, v4, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6762
    invoke-virtual {v1, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6774
    throw v0

    :catch_0
    move-exception v0

    .line 6769
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6770
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format45cc_method()V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 6792
    :try_start_0
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT45cc_METHOD_in_insn_format45cc_method3372:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xb2

    invoke-virtual {v1, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6793
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6794
    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT45cc_METHOD_in_insn_format45cc_method3374:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x5c

    invoke-virtual {v1, v0, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6795
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_list_in_insn_format45cc_method3376:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6796
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;

    move-result-object v4

    .line 6797
    iget-object v5, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6799
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format45cc_method3378:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6800
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v5

    .line 6801
    iget-object v6, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6803
    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format45cc_method3380:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v1, v6}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6804
    invoke-virtual {v1}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v6

    .line 6805
    iget-object v8, v1, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v9, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v9, v7

    iput v9, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6807
    iget-object v8, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v9, 0x3

    invoke-virtual {v1, v8, v9, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6810
    iget-object v8, v1, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {v8, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v11

    if-eqz v4, :cond_1

    .line 6813
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-object v3, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    :cond_1
    const/4 v0, 0x0

    if-eqz v4, :cond_2

    .line 6814
    move-object v8, v4

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    iget-byte v4, v4, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    move v12, v4

    goto :goto_1

    :cond_2
    move v12, v0

    .line 6818
    :goto_1
    iget-object v4, v1, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v10, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;

    aget-byte v13, v3, v0

    aget-byte v14, v3, v7

    aget-byte v15, v3, v2

    aget-byte v16, v3, v9

    const/4 v0, 0x4

    aget-byte v17, v3, v0

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6820
    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v18

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6821
    invoke-virtual {v0, v6}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v19

    invoke-direct/range {v10 .. v19}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction45cc;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6818
    invoke-virtual {v4, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6832
    throw v0

    :catch_0
    move-exception v0

    .line 6827
    invoke-virtual {v1, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6828
    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format4rcc_method()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6850
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT4rcc_METHOD_in_insn_format4rcc_method3403:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb3

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6851
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6852
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT4rcc_METHOD_in_insn_format4rcc_method3405:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x5d

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6853
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_register_range_in_insn_format4rcc_method3407:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6854
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;

    move-result-object v1

    .line 6855
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6857
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_insn_format4rcc_method3409:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6858
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v3

    .line 6859
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6861
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_insn_format4rcc_method3411:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6862
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v4

    .line 6863
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6865
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6868
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v5, v2}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v7

    const/4 v0, 0x0

    if-eqz v1, :cond_1

    .line 6869
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v2, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    move v8, v2

    goto :goto_0

    :cond_1
    move v8, v0

    :goto_0
    if-eqz v1, :cond_2

    .line 6870
    move-object v0, v1

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    iget v0, v1, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    :cond_2
    sub-int/2addr v0, v8

    add-int/lit8 v9, v0, 0x1

    .line 6876
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v6, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6877
    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v10

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 6878
    invoke-virtual {v1, v4}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object v11

    invoke-direct/range {v6 .. v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction4rcc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;Lorg/jf/dexlib2/iface/reference/Reference;)V

    .line 6876
    invoke-virtual {v0, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6889
    throw v0

    :catch_0
    move-exception v0

    .line 6884
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6885
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_format51l_type()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6906
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_FORMAT51l_in_insn_format51l_type3434:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb4

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6907
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6908
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INSTRUCTION_FORMAT51l_in_insn_format51l_type3436:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x5e

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 6909
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_insn_format51l_type3438:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 6910
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_64bit_literal_in_insn_format51l_type3440:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 6911
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_64bit_literal()J

    move-result-wide v3

    .line 6912
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 6914
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6917
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-virtual {v5, v0}, Lorg/jf/dexlib2/Opcodes;->getOpcodeByName(Ljava/lang/String;)Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 6918
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_byte(Ljava/lang/String;)S

    move-result v1

    .line 6922
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v5, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;

    invoke-direct {v5, v0, v1, v3, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;-><init>(Lorg/jf/dexlib2/Opcode;IJ)V

    invoke-virtual {v2, v5}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 6933
    throw v0

    :catch_0
    move-exception v0

    .line 6928
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 6929
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_packed_switch_directive()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 6996
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_PACKED_SWITCH_in_insn_packed_switch_directive3493:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb5

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6997
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6998
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_START_KEY_in_insn_packed_switch_directive3496:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x84

    invoke-virtual {p0, v0, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 6999
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7000
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_insn_packed_switch_directive3498:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7001
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v0

    .line 7002
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7004
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7006
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_packed_switch_elements_in_insn_packed_switch_directive3501:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7007
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->packed_switch_elements()Ljava/util/List;

    move-result-object v1

    .line 7008
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7010
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7014
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;

    invoke-direct {v3, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;-><init>(ILjava/util/List;)V

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 7026
    throw v0

    :catch_0
    move-exception v0

    .line 7021
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7022
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final insn_sparse_switch_directive()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7041
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_STATEMENT_SPARSE_SWITCH_in_insn_sparse_switch_directive3525:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xb6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7042
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7043
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_sparse_switch_elements_in_insn_sparse_switch_directive3527:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7044
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->sparse_switch_elements()Ljava/util/List;

    move-result-object v0

    .line 7045
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7047
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7050
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderSparseSwitchPayload;

    invoke-direct {v2, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderSparseSwitchPayload;-><init>(Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 7061
    throw v0

    :catch_0
    move-exception v0

    .line 7056
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7057
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final instruction()Lorg/jf/smali/smaliTreeWalker$instruction_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4660
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$instruction_return;-><init>()V

    .line 4661
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 4666
    :try_start_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 4868
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    goto/16 :goto_0

    .line 5227
    :pswitch_0
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_sparse_switch_directive_in_instruction2290:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5228
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_sparse_switch_directive()V

    .line 5229
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5218
    :pswitch_1
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_packed_switch_directive_in_instruction2284:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5219
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_packed_switch_directive()V

    .line 5220
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5200
    :pswitch_2
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format51l_type_in_instruction2272:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5201
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format51l_type()V

    .line 5202
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5191
    :pswitch_3
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format4rcc_method_in_instruction2266:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5192
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format4rcc_method()V

    .line 5193
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5182
    :pswitch_4
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format45cc_method_in_instruction2260:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5183
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format45cc_method()V

    .line 5184
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5173
    :pswitch_5
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_type_in_instruction2254:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5174
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_type()V

    .line 5175
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5164
    :pswitch_6
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_method_in_instruction2248:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5165
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_method()V

    .line 5166
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5155
    :pswitch_7
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format3rc_call_site_in_instruction2242:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5156
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format3rc_call_site()V

    .line 5157
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5146
    :pswitch_8
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_type_in_instruction2236:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5147
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_type()V

    .line 5148
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5137
    :pswitch_9
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_method_in_instruction2230:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5138
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_method()V

    .line 5139
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5128
    :pswitch_a
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format35c_call_site_in_instruction2224:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5129
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format35c_call_site()V

    .line 5130
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5119
    :pswitch_b
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format32x_in_instruction2218:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5120
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format32x()V

    .line 5121
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5110
    :pswitch_c
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31t_in_instruction2212:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5111
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31t()V

    .line 5112
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5101
    :pswitch_d
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31i_in_instruction2206:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5102
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31i()V

    .line 5103
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5092
    :pswitch_e
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format31c_in_instruction2200:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5093
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format31c()V

    .line 5094
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5083
    :pswitch_f
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format30t_in_instruction2194:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5084
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format30t()V

    .line 5085
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5074
    :pswitch_10
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format23x_in_instruction2188:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5075
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format23x()V

    .line 5076
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5065
    :pswitch_11
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22x_in_instruction2182:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5066
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22x()V

    .line 5067
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5056
    :pswitch_12
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22t_in_instruction2176:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5057
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22t()V

    .line 5058
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5047
    :pswitch_13
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22s_in_instruction2170:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5048
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22s()V

    .line 5049
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5038
    :pswitch_14
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_type_in_instruction2164:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5039
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22c_type()V

    .line 5040
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5029
    :pswitch_15
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22c_field_in_instruction2158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5030
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22c_field()V

    .line 5031
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5020
    :pswitch_16
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format22b_in_instruction2152:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5021
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format22b()V

    .line 5022
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5011
    :pswitch_17
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21t_in_instruction2146:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5012
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21t()V

    .line 5013
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5002
    :pswitch_18
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21s_in_instruction2140:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5003
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21s()V

    .line 5004
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4993
    :pswitch_19
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21lh_in_instruction2134:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4994
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21lh()V

    .line 4995
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4984
    :pswitch_1a
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21ih_in_instruction2128:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4985
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21ih()V

    .line 4986
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4975
    :pswitch_1b
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_type_in_instruction2122:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4976
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_type()V

    .line 4977
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4966
    :pswitch_1c
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_string_in_instruction2116:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4967
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_string()V

    .line 4968
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4957
    :pswitch_1d
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_type_in_instruction2110:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4958
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_method_type()V

    .line 4959
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4948
    :pswitch_1e
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_method_handle_in_instruction2104:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4949
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_method_handle()V

    .line 4950
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4939
    :pswitch_1f
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format21c_field_in_instruction2098:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4940
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format21c_field()V

    .line 4941
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4930
    :pswitch_20
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20t_in_instruction2092:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4931
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format20t()V

    .line 4932
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4921
    :pswitch_21
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format20bc_in_instruction2086:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4922
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format20bc()V

    .line 4923
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4912
    :pswitch_22
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format12x_in_instruction2080:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4913
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format12x()V

    .line 4914
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4903
    :pswitch_23
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11x_in_instruction2074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4904
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format11x()V

    .line 4905
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4894
    :pswitch_24
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format11n_in_instruction2068:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4895
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format11n()V

    .line 4896
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4885
    :pswitch_25
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10x_in_instruction2062:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4886
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format10x()V

    .line 4887
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4876
    :pswitch_26
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_format10t_in_instruction2056:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4877
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_format10t()V

    .line 4878
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 5209
    :pswitch_27
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_insn_array_data_directive_in_instruction2278:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 5210
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->insn_array_data_directive()V

    .line 5211
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v0

    .line 4868
    :goto_0
    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x27

    invoke-direct {v2, v3, v5, v1, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4870
    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 5245
    throw v0

    :catch_0
    move-exception v2

    .line 5238
    new-instance v3, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    iget-object v5, v0, Lorg/jf/smali/smaliTreeWalker$instruction_return;->start:Ljava/lang/Object;

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v3, v4, v5, v2, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 5239
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x8f
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final integer_literal()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7574
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_INTEGER_LITERAL_in_integer_literal3788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x5f

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7575
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 7585
    throw v0

    :catch_0
    move-exception v0

    .line 7580
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7581
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final integral_literal()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7476
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xc

    if-eq v1, v3, :cond_3

    const/16 v3, 0x5f

    if-eq v1, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v1, v3, :cond_1

    const/16 v3, 0xcf

    if-ne v1, v3, :cond_0

    .line 7529
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_integral_literal3764:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7530
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    .line 7531
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 7498
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2d

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7500
    throw v1

    .line 7506
    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_integral_literal3744:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7507
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    .line 7508
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7511
    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkInt(J)V

    long-to-int v0, v3

    return v0

    .line 7519
    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_integral_literal3756:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7520
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    .line 7521
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 7539
    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_integral_literal3772:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7540
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    .line 7541
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception v0

    .line 7555
    throw v0

    :catch_0
    move-exception v1

    .line 7550
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7551
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return v0
.end method

.method public final label_def()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3200
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LABEL_in_label_def1512:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7a

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3201
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3202
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_def1514:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3203
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3206
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3217
    throw v0

    :catch_0
    move-exception v0

    .line 3212
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3213
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final label_ref()Lorg/jf/dexlib2/builder/Label;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4200
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_label_ref1914:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd0

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 4201
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 4211
    throw v0

    :catch_0
    move-exception v1

    .line 4206
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4207
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final line()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3676
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LINE_in_line1707:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7b

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3677
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3678
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integral_literal_in_line1709:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3679
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integral_literal()I

    move-result v0

    .line 3680
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3682
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3685
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLineNumber(I)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3696
    throw v0

    :catch_0
    move-exception v0

    .line 3691
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3692
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final literal()Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1275
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xb

    if-eq v1, v3, :cond_5

    const/16 v3, 0xc

    if-eq v1, v3, :cond_4

    const/16 v3, 0xf

    if-eq v1, v3, :cond_3

    const/16 v3, 0x10

    if-eq v1, v3, :cond_2

    sparse-switch v1, :sswitch_data_0

    packed-switch v1, :pswitch_data_0

    .line 1370
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0xa

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 1372
    throw v1

    .line 1535
    :pswitch_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_literal_in_literal667:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1536
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v1

    .line 1537
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1539
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodHandleEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodHandleEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;)V

    return-object v2

    .line 1515
    :pswitch_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_literal_in_literal651:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1516
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    .line 1517
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1519
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;)V

    return-object v2

    .line 1505
    :pswitch_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_literal_in_literal643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1506
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object v1

    .line 1507
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1509
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableFieldEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableFieldEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;)V

    return-object v2

    .line 1525
    :pswitch_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_enum_literal_in_literal659:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1526
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->enum_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object v1

    .line 1527
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1529
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;)V

    return-object v2

    .line 1485
    :pswitch_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_literal_in_literal627:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1486
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_literal()Ljava/util/List;

    move-result-object v1

    .line 1487
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1489
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;-><init>(Ljava/util/Collection;)V

    return-object v2

    .line 1448
    :sswitch_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_literal595:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1449
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    .line 1450
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1452
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 1398
    :sswitch_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_literal555:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1399
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    .line 1400
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1402
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;-><init>(S)V

    return-object v2

    .line 1468
    :sswitch_2
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_literal611:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xc3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1469
    sget-object v0, Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;->INSTANCE:Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;

    return-object v0

    .line 1388
    :sswitch_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_literal547:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1389
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    .line 1390
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1392
    new-instance v1, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;

    invoke-direct {v1, v3, v4}, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;-><init>(J)V

    return-object v1

    .line 1495
    :sswitch_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_subannotation_in_literal635:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1496
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->subannotation()Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    move-result-object v1

    .line 1497
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1499
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;

    if-eqz v1, :cond_0

    move-object v3, v1

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    iget-object v3, v1, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->annotationType:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v3, v0

    :goto_0
    if-eqz v1, :cond_1

    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->elements:Ljava/util/List;

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    invoke-direct {v2, v3, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;-><init>(Ljava/lang/String;Ljava/util/Collection;)V

    return-object v2

    .line 1545
    :sswitch_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_literal675:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1546
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v1

    .line 1547
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1549
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;)V

    return-object v2

    .line 1378
    :sswitch_6
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_literal539:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1379
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    .line 1380
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1382
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;-><init>(I)V

    return-object v2

    .line 1418
    :sswitch_7
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_float_literal_in_literal571:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1419
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->float_literal()F

    move-result v1

    .line 1420
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1422
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;-><init>(F)V

    return-object v2

    .line 1428
    :sswitch_8
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_double_literal_in_literal579:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1429
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->double_literal()D

    move-result-wide v3

    .line 1430
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1432
    new-instance v1, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;

    invoke-direct {v1, v3, v4}, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;-><init>(D)V

    return-object v1

    .line 1475
    :cond_2
    :sswitch_9
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_literal619:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1476
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->type_descriptor()Ljava/lang/String;

    move-result-object v1

    .line 1477
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1479
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 1438
    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_literal587:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1439
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    .line 1440
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1442
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;-><init>(C)V

    return-object v2

    .line 1408
    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_literal563:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1409
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    .line 1410
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1412
    new-instance v2, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;

    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;-><init>(B)V

    return-object v2

    .line 1458
    :cond_5
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_bool_literal_in_literal603:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1459
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->bool_literal()Z

    move-result v1

    .line 1460
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1462
    invoke-static {v1}, Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->forBoolean(Z)Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1561
    throw v0

    :catch_0
    move-exception v1

    .line 1556
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1557
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_9
        0x17 -> :sswitch_8
        0x27 -> :sswitch_7
        0x5f -> :sswitch_6
        0x80 -> :sswitch_5
        0xb7 -> :sswitch_4
        0xbd -> :sswitch_3
        0xc3 -> :sswitch_2
        0xca -> :sswitch_9
        0xcf -> :sswitch_1
        0xd3 -> :sswitch_0
        0xd7 -> :sswitch_9
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x6e
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final local()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3714
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCAL_in_local1727:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x7c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3715
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3716
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_local1729:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3719
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v4, 0xd3

    const/16 v5, 0xc3

    if-eq v1, v5, :cond_1

    if-ne v1, v4, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    move-object v4, v1

    move-object v5, v4

    goto :goto_4

    .line 3729
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-ne v1, v5, :cond_2

    .line 3747
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_NULL_LITERAL_in_local1733:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v5, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v1, v2

    goto :goto_1

    :cond_2
    if-ne v1, v4, :cond_8

    .line 3753
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1739:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3754
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    .line 3755
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v3

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3764
    :goto_1
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/16 v6, 0x8

    if-eq v5, v6, :cond_4

    const/16 v6, 0x10

    if-eq v5, v6, :cond_4

    const/16 v6, 0xca

    if-ne v5, v6, :cond_3

    goto :goto_2

    :cond_3
    move-object v5, v2

    goto :goto_3

    .line 3772
    :cond_4
    :goto_2
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_local1742:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3773
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v5

    .line 3774
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v3

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3783
    :goto_3
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v6, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v6

    if-ne v6, v4, :cond_5

    .line 3791
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_local1747:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3792
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v4

    .line 3793
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v3

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_4

    :cond_5
    move-object v4, v2

    .line 3805
    :goto_4
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v6, 0x3

    invoke-virtual {p0, v3, v6, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_6

    .line 3808
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_6
    move-object v0, v2

    :goto_5
    invoke-direct {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

    .line 3809
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 3810
    invoke-virtual {v6, v1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v1

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v5, :cond_7

    .line 3811
    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v2, v5, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    :cond_7
    invoke-virtual {v6, v2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v2

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    .line 3812
    invoke-virtual {v5, v4}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v4

    .line 3809
    invoke-virtual {v3, v0, v1, v2, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addStartLocal(ILorg/jf/dexlib2/iface/reference/StringReference;Lorg/jf/dexlib2/iface/reference/TypeReference;Lorg/jf/dexlib2/iface/reference/StringReference;)V

    return-void

    .line 3738
    :cond_8
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v1, ""

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v3, 0x1c

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 3740
    throw v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 3823
    throw v0

    :catch_0
    move-exception v0

    .line 3818
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3819
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final long_literal()J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7604
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_LONG_LITERAL_in_long_literal3803:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xbd

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7605
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception v0

    .line 7615
    throw v0

    :catch_0
    move-exception v0

    .line 7610
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7611
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final method()Lorg/jf/dexlib2/writer/builder/BuilderMethod;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const-string v0, "This method requires at least "

    .line 2238
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    new-instance v2, Lorg/jf/smali/smaliTreeWalker$method_scope;

    invoke-direct {v2}, Lorg/jf/smali/smaliTreeWalker$method_scope;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2250
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    const/4 v2, 0x0

    iput v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 2251
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iput v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    .line 2253
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iput-boolean v2, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    const/4 v1, 0x0

    .line 2260
    :try_start_0
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_in_method1058:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0x7e

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 2261
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x2

    invoke-virtual {p0, v4, v5, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2262
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_name_and_prototype_in_method1066:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2263
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_name_and_prototype()Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    move-result-object v4

    .line 2264
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2266
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_access_or_restriction_list_in_method1074:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2267
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->access_or_restriction_list()Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    move-result-object v5

    .line 2268
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v8, v7

    iput v8, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v5, :cond_0

    .line 2271
    move-object v6, v5

    check-cast v6, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget v6, v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->value:I

    goto :goto_0

    :cond_0
    move v6, v2

    :goto_0
    if-eqz v5, :cond_1

    .line 2272
    move-object v8, v5

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;

    iget-object v5, v5, Lorg/jf/smali/smaliTreeWalker$access_or_restriction_list_return;->hiddenApiRestrictions:Ljava/util/Set;

    move-object v9, v5

    goto :goto_1

    :cond_1
    move-object v9, v1

    .line 2273
    :goto_1
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    sget-object v8, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v8, v6}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v8

    iput-boolean v8, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    .line 2274
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    if-eqz v4, :cond_2

    .line 2275
    move-object v8, v4

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v8, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    goto :goto_2

    :cond_2
    move-object v8, v1

    :goto_2
    iget-object v10, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-boolean v10, v10, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    invoke-static {v8, v10}, Lorg/jf/dexlib2/util/MethodUtil;->getParameterRegisterCount(Ljava/util/Collection;Z)I

    move-result v8

    iput v8, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    .line 2279
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v7}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/16 v8, 0x7d

    if-eq v5, v8, :cond_5

    const/16 v8, 0x89

    if-ne v5, v8, :cond_3

    goto :goto_3

    :cond_3
    const/16 v8, 0x82

    if-ne v5, v8, :cond_4

    .line 2322
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_scope;

    new-instance v8, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v8, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    iput-object v8, v5, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    move-object v5, v1

    goto/16 :goto_7

    .line 2288
    :cond_4
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x11

    invoke-direct {v0, v3, v5, v2, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2290
    throw v0

    .line 2300
    :cond_5
    :goto_3
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_registers_directive_in_method1101:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2301
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->registers_directive()Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    move-result-object v5

    .line 2302
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v5, :cond_7

    .line 2305
    move-object v8, v5

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget-boolean v8, v5, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    if-eqz v8, :cond_7

    .line 2306
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    if-eqz v5, :cond_6

    move-object v10, v5

    check-cast v10, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget v10, v5, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    goto :goto_4

    :cond_6
    move v10, v2

    :goto_4
    iget-object v11, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v11}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v11, v11, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    add-int/2addr v10, v11

    iput v10, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    goto :goto_6

    .line 2308
    :cond_7
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    if-eqz v5, :cond_8

    move-object v10, v5

    check-cast v10, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget v10, v5, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    goto :goto_5

    :cond_8
    move v10, v2

    :goto_5
    iput v10, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 2311
    :goto_6
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    new-instance v10, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v11, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v11}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v11, v11, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    invoke-direct {v10, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    iput-object v10, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    .line 2329
    :goto_7
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_ordered_method_items_in_method1158:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2330
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->ordered_method_items()V

    .line 2331
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2333
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_catches_in_method1166:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2334
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->catches()Ljava/util/List;

    .line 2335
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2337
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameters_in_method1174:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    if-eqz v4, :cond_9

    .line 2338
    move-object v8, v4

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v8, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    goto :goto_8

    :cond_9
    move-object v8, v1

    :goto_8
    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->parameters(Ljava/util/List;)V

    .line 2339
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v10, v7

    iput v10, v8, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2341
    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_method1183:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v8}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2342
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v8

    .line 2343
    iget-object v10, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v11, v10, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v11, v7

    iput v11, v10, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2345
    iget-object v10, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v11, 0x3

    invoke-virtual {p0, v10, v11, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2354
    sget-object v10, Lorg/jf/dexlib2/AccessFlags;->ABSTRACT:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v10}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v10

    and-int/2addr v10, v6

    if-eqz v10, :cond_a

    move v10, v2

    goto :goto_9

    .line 2356
    :cond_a
    sget-object v10, Lorg/jf/dexlib2/AccessFlags;->NATIVE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v10}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v10

    and-int/2addr v10, v6

    if-eqz v10, :cond_b

    move v10, v7

    move v7, v2

    goto :goto_9

    :cond_b
    move v7, v2

    move v10, v7

    .line 2360
    :goto_9
    iget-object v11, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v11}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v11, v11, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v11

    .line 2362
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v12

    invoke-static {v12}, Lcom/google/common/collect/Iterables;->isEmpty(Ljava/lang/Iterable;)Z

    move-result v12

    if-eqz v12, :cond_16

    if-nez v7, :cond_d

    if-eqz v10, :cond_c

    goto :goto_a

    .line 2364
    :cond_c
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A non-abstract/non-native method must have at least 1 instruction"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_d
    :goto_a
    if-eqz v7, :cond_e

    .line 2369
    const-string v0, "an abstract"

    goto :goto_b

    .line 2371
    :cond_e
    const-string v0, "a native"

    :goto_b
    if-eqz v5, :cond_f

    .line 2374
    iget-object v2, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_c

    :cond_f
    move-object v2, v1

    :goto_c
    if-eqz v2, :cond_13

    if-eqz v5, :cond_11

    .line 2375
    move-object v2, v5

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    iget-boolean v2, v5, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    if-eqz v2, :cond_11

    .line 2376
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-eqz v5, :cond_10

    iget-object v4, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_d

    :cond_10
    move-object v4, v1

    :goto_d
    const-string v5, "A .locals directive is not valid in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v3, v4, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 2378
    :cond_11
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-eqz v5, :cond_12

    iget-object v4, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_e

    :cond_12
    move-object v4, v1

    :goto_e
    const-string v5, "A .registers directive is not valid in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v3, v4, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 2382
    :cond_13
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_15

    .line 2386
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/MethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/collect/Iterables;->isEmpty(Ljava/lang/Iterable;)Z

    move-result v2

    if-eqz v2, :cond_14

    move-object v10, v1

    goto/16 :goto_11

    .line 2387
    :cond_14
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "debug directives cannot be present in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v4, v3, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    .line 2383
    :cond_15
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "try/catch blocks cannot be present in %s method"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v4, v3, v5, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    :cond_16
    if-nez v7, :cond_1f

    if-nez v10, :cond_1e

    if-eqz v5, :cond_17

    .line 2399
    iget-object v7, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v7, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_f

    :cond_17
    move-object v7, v1

    :goto_f
    if-eqz v7, :cond_1d

    .line 2403
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v3, v3, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v7, v7, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    if-ge v3, v7, :cond_19

    .line 2404
    new-instance v3, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    if-eqz v5, :cond_18

    iget-object v5, v5, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_10

    :cond_18
    move-object v5, v1

    :goto_10
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    .line 2405
    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " registers, for the method parameters"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v3, v4, v5, v0, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v3

    :cond_19
    move-object v10, v11

    .line 2410
    :goto_11
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    if-eqz v4, :cond_1a

    .line 2412
    move-object v0, v4

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v0, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->name:Ljava/lang/String;

    goto :goto_12

    :cond_1a
    move-object v0, v1

    :goto_12
    if-eqz v4, :cond_1b

    .line 2413
    move-object v5, v4

    check-cast v5, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v5, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    goto :goto_13

    :cond_1b
    move-object v5, v1

    :goto_13
    if-eqz v4, :cond_1c

    .line 2414
    move-object v7, v4

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    iget-object v4, v4, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->returnType:Ljava/lang/String;

    move v7, v6

    move-object v6, v4

    goto :goto_14

    :cond_1c
    move v7, v6

    move-object v6, v1

    :goto_14
    move-object v4, v0

    .line 2410
    invoke-virtual/range {v2 .. v10}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethod(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2429
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return-object v0

    .line 2400
    :cond_1d
    :try_start_1
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A .registers or .locals directive must be present for a non-abstract/non-final method"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 2396
    :cond_1e
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A native method cannot have any instructions"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 2393
    :cond_1f
    new-instance v0, Lorg/jf/smali/SemanticException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "An abstract method cannot have any instructions"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v4, v3, v5, v2}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_15

    :catch_0
    move-exception v0

    .line 2424
    :try_start_2
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2425
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2429
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return-object v1

    :goto_15
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 2430
    throw v0
.end method

.method public final method_handle_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2956
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_HANDLE_in_method_handle_literal1391:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x72

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2957
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2958
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_reference_in_method_handle_literal1393:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2959
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    move-result-object v1

    .line 2960
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2962
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v0

    .line 2976
    throw v0

    :catch_0
    move-exception v1

    .line 2971
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2972
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_handle_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2717
    :try_start_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_handle_type_in_method_handle_reference1367:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2718
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_handle_type()Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;

    move-result-object v1

    .line 2719
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2723
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v4}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    const/16 v3, 0x80

    const/16 v5, 0xd0

    const/16 v6, 0xca

    const/16 v7, 0x8

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v10, 0x3

    const/16 v11, 0x13

    const-string v12, ""

    const/4 v13, 0x2

    if-eq v2, v7, :cond_9

    if-eq v2, v8, :cond_4

    if-ne v2, v5, :cond_3

    .line 2870
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-eq v2, v7, :cond_2

    if-eq v2, v8, :cond_2

    if-ne v2, v6, :cond_0

    goto :goto_1

    :cond_0
    if-ne v2, v3, :cond_1

    :goto_0
    move v2, v13

    goto/16 :goto_6

    .line 2879
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    .line 2881
    :try_start_2
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 2882
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v12, v11, v10, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2884
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v2

    .line 2886
    :try_start_3
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2887
    throw v2

    :cond_2
    :goto_1
    move v2, v4

    goto/16 :goto_6

    .line 2893
    :cond_3
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v1, v12, v11, v9, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2895
    throw v1

    .line 2726
    :cond_4
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-ne v2, v5, :cond_8

    .line 2728
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v10}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-eq v2, v7, :cond_2

    if-eq v2, v8, :cond_2

    if-ne v2, v6, :cond_5

    goto :goto_1

    :cond_5
    if-ne v2, v3, :cond_6

    goto :goto_0

    .line 2737
    :cond_6
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_3
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    :goto_2
    if-ge v9, v13, :cond_7

    .line 2740
    :try_start_4
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 2742
    :cond_7
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v12, v11, v10, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2744
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v2

    .line 2746
    :try_start_5
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2747
    throw v2

    .line 2753
    :cond_8
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_5
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    .line 2755
    :try_start_6
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 2756
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v12, v11, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2758
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    .line 2760
    :try_start_7
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2761
    throw v2

    .line 2768
    :cond_9
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/4 v14, 0x4

    if-ne v2, v6, :cond_f

    .line 2770
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v10}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-ne v2, v5, :cond_d

    .line 2772
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-eq v2, v7, :cond_2

    if-eq v2, v8, :cond_2

    if-ne v2, v6, :cond_a

    goto :goto_1

    :cond_a
    if-ne v2, v3, :cond_b

    goto/16 :goto_0

    .line 2781
    :cond_b
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_7
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    :goto_3
    if-ge v9, v10, :cond_c

    .line 2784
    :try_start_8
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 2786
    :cond_c
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v12, v11, v10, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2788
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v2

    .line 2790
    :try_start_9
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2791
    throw v2

    .line 2797
    :cond_d
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_9
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :goto_4
    if-ge v9, v13, :cond_e

    .line 2800
    :try_start_a
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 2802
    :cond_e
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v12, v11, v14, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2804
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception v2

    .line 2806
    :try_start_b
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2807
    throw v2

    :cond_f
    if-ne v2, v8, :cond_1b

    .line 2812
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v10}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-ne v2, v5, :cond_19

    .line 2814
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2, v14}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    if-eq v2, v7, :cond_2

    if-eq v2, v8, :cond_2

    if-ne v2, v6, :cond_10

    goto/16 :goto_1

    :cond_10
    if-ne v2, v3, :cond_11

    goto/16 :goto_0

    .line 2823
    :cond_11
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_b
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    :goto_5
    if-ge v9, v10, :cond_12

    .line 2826
    :try_start_c
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 2828
    :cond_12
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v12, v11, v10, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2830
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception v2

    .line 2832
    :try_start_d
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2833
    throw v2

    :goto_6
    if-eq v2, v4, :cond_14

    if-eq v2, v13, :cond_13

    move-object v2, v0

    move-object v3, v2

    goto :goto_7

    .line 2910
    :cond_13
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_handle_reference1374:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2911
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v2

    .line 2912
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v4

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object v3, v2

    move-object v2, v0

    goto :goto_7

    .line 2901
    :cond_14
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_method_handle_reference1370:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2902
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v2

    .line 2903
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v4

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    move-object v3, v0

    :goto_7
    if-eqz v2, :cond_15

    .line 2921
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v5

    iget-object v6, v2, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    invoke-interface {v5, v6}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v5

    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v6}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v6

    iget-object v7, v2, Lorg/antlr/runtime/tree/TreeRuleReturnScope;->start:Ljava/lang/Object;

    invoke-interface {v6, v7}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {v4, v5, v6}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_8

    :cond_15
    move-object v4, v0

    :goto_8
    if-eqz v4, :cond_17

    if-eqz v2, :cond_16

    .line 2922
    move-object v3, v2

    check-cast v3, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v2, v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-object v3, v2

    goto :goto_9

    :cond_16
    move-object v3, v0

    .line 2926
    :cond_17
    :goto_9
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    if-eqz v1, :cond_18

    move-object v4, v1

    check-cast v4, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;

    iget v9, v1, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->methodHandleType:I

    :cond_18
    invoke-direct {v2, v9, v3}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodHandleReference;-><init>(ILorg/jf/dexlib2/immutable/reference/ImmutableReference;)V

    return-object v2

    .line 2839
    :cond_19
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_d
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    :goto_a
    if-ge v9, v13, :cond_1a

    .line 2842
    :try_start_e
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    .line 2844
    :cond_1a
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x5

    invoke-direct {v2, v12, v11, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2846
    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catchall_6
    move-exception v2

    .line 2848
    :try_start_f
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2849
    throw v2

    .line 2855
    :cond_1b
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_f
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    .line 2857
    :try_start_10
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 2858
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v12, v11, v13, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 2860
    throw v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    :catchall_7
    move-exception v2

    .line 2862
    :try_start_11
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 2863
    throw v2
    :try_end_11
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_11 .. :try_end_11} :catch_0
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :catchall_8
    move-exception v0

    .line 2937
    throw v0

    :catch_0
    move-exception v1

    .line 2932
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2933
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_handle_type()Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2669
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;-><init>()V

    .line 2670
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->start:Ljava/lang/Object;

    .line 2676
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x52

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xc0

    if-lt v1, v3, :cond_0

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v2, 0xc1

    if-gt v1, v2, :cond_0

    goto :goto_0

    .line 2681
    :cond_0
    new-instance v1, Lorg/antlr/runtime/MismatchedSetException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    .line 2682
    throw v1

    .line 2677
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 2678
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    .line 2685
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v2

    iget-object v3, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->start:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v3

    iget-object v4, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->start:Ljava/lang/Object;

    invoke-interface {v3, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jf/dexlib2/MethodHandleType;->getMethodHandleType(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$method_handle_type_return;->methodHandleType:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 2696
    throw v0

    :catch_0
    move-exception v1

    .line 2691
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2692
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_literal()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 8172
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ENCODED_METHOD_in_method_literal4133:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x71

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8173
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8174
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_method_literal4135:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8175
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    .line 8176
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8178
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v0

    .line 8192
    throw v0

    :catch_0
    move-exception v1

    .line 8187
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8188
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_name_and_prototype()Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2496
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;-><init>()V

    .line 2497
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->start:Ljava/lang/Object;

    .line 2506
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_name_and_prototype1233:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xd0

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 2507
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_name_and_prototype1235:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2508
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v3

    .line 2509
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_0

    .line 2512
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->name:Ljava/lang/String;

    .line 2513
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    .line 2516
    invoke-virtual {v3}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v4, v2

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    .line 2517
    iget-object v6, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->parameters:Ljava/util/List;

    new-instance v7, Lorg/jf/smali/SmaliMethodParameter;

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v4, v9}, Lorg/jf/smali/SmaliMethodParameter;-><init>(ILjava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2518
    invoke-interface {v5, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x44

    if-eq v5, v6, :cond_2

    const/16 v6, 0x4a

    if-ne v5, v6, :cond_1

    goto :goto_2

    :cond_1
    move v4, v8

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x2

    goto :goto_1

    .line 2523
    :cond_3
    invoke-virtual {v3}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;->returnType:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 2534
    throw v0

    :catch_0
    move-exception v1

    .line 2529
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2530
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2450
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_PROTOTYPE_in_method_prototype1207:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x80

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2451
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2452
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHOD_RETURN_TYPE_in_method_prototype1210:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x81

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2453
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2454
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_type_descriptor_in_method_prototype1212:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2455
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->type_descriptor()Ljava/lang/String;

    move-result-object v1

    .line 2456
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2458
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2460
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_type_list_in_method_prototype1215:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2461
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_type_list()Ljava/util/List;

    move-result-object v2

    .line 2462
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2464
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v4, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2469
    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    invoke-direct {v3, v2, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;-><init>(Ljava/lang/Iterable;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception v0

    .line 2480
    throw v0

    :catch_0
    move-exception v1

    .line 2475
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2476
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 2999
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    goto :goto_1

    .line 3007
    :cond_1
    :goto_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_reference_type_descriptor_in_method_reference1409:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3008
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->reference_type_descriptor()Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    move-result-object v1

    .line 3009
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3016
    :goto_1
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SIMPLE_NAME_in_method_reference1412:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xd0

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 3017
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_prototype_in_method_reference1414:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3018
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_prototype()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object v4

    .line 3019
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_2

    .line 3023
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v2, v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v2, v0

    :goto_2
    if-nez v2, :cond_3

    .line 3024
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->classType:Ljava/lang/String;

    goto :goto_3

    :cond_3
    if-eqz v1, :cond_4

    .line 3026
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_3

    :cond_4
    move-object v1, v0

    .line 3028
    :goto_3
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_5
    move-object v3, v0

    .line 3029
    :goto_4
    invoke-virtual {v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v1, v3, v5, v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v0

    .line 3040
    throw v0

    :catch_0
    move-exception v1

    .line 3035
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3036
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final method_type_list()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2550
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 2560
    :goto_0
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-eq v1, v3, :cond_0

    const/16 v3, 0x10

    if-eq v1, v3, :cond_0

    const/16 v3, 0xca

    if-ne v1, v3, :cond_2

    .line 2569
    :cond_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_method_type_list1269:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2570
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v1

    .line 2571
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_1

    .line 2574
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2593
    throw v0

    :catch_0
    move-exception v1

    .line 2588
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2589
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_2
    return-object v0
.end method

.method public final methods()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 1049
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 1054
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_METHODS_in_methods446:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x7f

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1055
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 1056
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 1061
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x7e

    if-ne v1, v3, :cond_0

    .line 1070
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_in_methods455:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 1071
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method()Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    move-result-object v1

    .line 1072
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 1075
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1085
    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1097
    throw v0

    :catch_0
    move-exception v1

    .line 1092
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 1093
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-object v0
.end method

.method public final nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7139
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;-><init>()V

    .line 7140
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    .line 7150
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-eq v1, v3, :cond_2

    const/16 v2, 0x10

    if-eq v1, v2, :cond_1

    const/16 v2, 0xca

    if-ne v1, v2, :cond_0

    .line 7175
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_PRIMITIVE_TYPE_in_nonvoid_type_descriptor3598:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7176
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v2

    iget-object v3, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v3

    iget-object v4, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v3, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    .line 7167
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x29

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7169
    throw v1

    .line 7182
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_nonvoid_type_descriptor3606:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7183
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v2

    iget-object v3, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v3

    iget-object v4, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v3, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    .line 7189
    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_nonvoid_type_descriptor3614:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7190
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_descriptor()Ljava/lang/String;

    move-result-object v1

    .line 7191
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7193
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 7208
    throw v0

    :catch_0
    move-exception v1

    .line 7203
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7204
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final ordered_method_items()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4067
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_ORDERED_METHOD_ITEMS_in_ordered_method_items1887:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x82

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4068
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 4069
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4074
    :goto_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0x73

    if-eq v0, v2, :cond_0

    const/16 v2, 0x74

    if-eq v0, v2, :cond_0

    const/16 v2, 0x88

    if-eq v0, v2, :cond_0

    const/16 v2, 0x8c

    if-eq v0, v2, :cond_0

    const/16 v2, 0x8d

    if-eq v0, v2, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    .line 4170
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-void

    .line 4149
    :pswitch_0
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_instruction_in_ordered_method_items1894:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4150
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->instruction()Lorg/jf/smali/smaliTreeWalker$instruction_return;

    .line 4151
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 4140
    :pswitch_1
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_def_in_ordered_method_items1890:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4141
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_def()V

    .line 4142
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 4158
    :cond_0
    :pswitch_2
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_debug_directive_in_ordered_method_items1898:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4159
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->debug_directive()V

    .line 4160
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 4182
    throw v0

    :catch_0
    move-exception v0

    .line 4177
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4178
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x7a
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x8f
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final packed_switch_elements()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/builder/Label;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2106
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 2111
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PACKED_SWITCH_ELEMENTS_in_packed_switch_elements950:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x83

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2112
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 2113
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2118
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xd0

    if-ne v1, v3, :cond_0

    .line 2127
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_packed_switch_elements959:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2128
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    .line 2129
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2131
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2140
    :cond_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 2152
    throw v0

    :catch_0
    move-exception v1

    .line 2147
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2148
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-object v0
.end method

.method public final parameter(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/smali/SmaliMethodParameter;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3467
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETER_in_parameter1636:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x85

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3468
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3469
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_parameter1638:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0xcc

    invoke-virtual {p0, v1, v4, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 3472
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x1

    invoke-interface {v2, v4}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v2

    const/16 v5, 0xd3

    if-ne v2, v5, :cond_0

    .line 3480
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_parameter1640:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3481
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v2

    .line 3482
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v4

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v2, v3

    .line 3489
    :goto_0
    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_parameter1643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3490
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v5

    .line 3491
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v4

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 3493
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v7, 0x3

    invoke-virtual {p0, v6, v7, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 3496
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_1
    move-object v6, v3

    :goto_1
    invoke-direct {p0, v6}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v6

    .line 3497
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v7, v7, Lorg/jf/smali/smaliTreeWalker$method_scope;->totalMethodRegisters:I

    .line 3498
    iget-object v8, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v8}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget v8, v8, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodParameterRegisters:I

    if-lt v6, v7, :cond_3

    .line 3501
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "Register %s is larger than the maximum register v%d for this method"

    if-eqz v1, :cond_2

    .line 3502
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_2
    sub-int/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p1, v2, v0, v5, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_3
    sub-int/2addr v7, v8

    sub-int/2addr v6, v7

    .line 3504
    iget-object v7, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-boolean v7, v7, Lorg/jf/smali/smaliTreeWalker$method_scope;->isStatic:Z

    xor-int/2addr v4, v7

    sub-int/2addr v6, v4

    if-gez v6, :cond_5

    .line 3507
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Register %s is not a parameter register."

    if-eqz v1, :cond_4

    .line 3508
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_4
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p1, v2, v0, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 3511
    :cond_5
    sget-object v4, Lorg/jf/smali/SmaliMethodParameter;->COMPARATOR:Ljava/util/Comparator;

    new-instance v7, Lorg/jf/smali/smaliTreeWalker$1;

    invoke-direct {v7, p0, v6}, Lorg/jf/smali/smaliTreeWalker$1;-><init>(Lorg/jf/smali/smaliTreeWalker;I)V

    invoke-static {p1, v4, v7, v6}, Lorg/jf/util/LinearSearch;->linearSearch(Ljava/util/List;Ljava/util/Comparator;Ljava/lang/Object;I)I

    move-result v4

    if-gez v4, :cond_7

    .line 3516
    new-instance p1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "Register %s is the second half of a wide parameter."

    if-eqz v1, :cond_6

    .line 3517
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    :cond_6
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p1, v2, v0, v4, v1}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 3520
    :cond_7
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jf/smali/SmaliMethodParameter;

    .line 3521
    iput-object v2, p1, Lorg/jf/smali/SmaliMethodParameter;->name:Ljava/lang/String;

    if-eqz v5, :cond_8

    .line 3522
    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_8

    .line 3523
    iput-object v5, p1, Lorg/jf/smali/SmaliMethodParameter;->annotations:Ljava/util/Set;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3535
    throw p1

    :catch_0
    move-exception p1

    .line 3530
    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3531
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, p1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_8
    return-void
.end method

.method public final parameters(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/smali/SmaliMethodParameter;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3409
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PARAMETERS_in_parameters1617:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x86

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3410
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 3411
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3416
    :goto_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0x85

    if-ne v0, v2, :cond_0

    .line 3425
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_parameter_in_parameters1620:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3426
    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->parameter(Ljava/util/List;)V

    .line 3427
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v2, v1

    iput v2, v0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    .line 3437
    :cond_0
    iget-object p1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3449
    throw p1

    :catch_0
    move-exception p1

    .line 3444
    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3445
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, p1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_1
    return-void
.end method

.method public final prologue()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3902
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_PROLOGUE_in_prologue1807:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x88

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3904
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addPrologue()V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3915
    throw v0

    :catch_0
    move-exception v0

    .line 3910
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3911
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final reference_type_descriptor()Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7222
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;-><init>()V

    .line 7223
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->start:Ljava/lang/Object;

    .line 7233
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0x10

    if-ne v1, v3, :cond_0

    .line 7251
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_reference_type_descriptor3635:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7252
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v2

    iget-object v3, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v3

    iget-object v4, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->start:Ljava/lang/Object;

    invoke-interface {v3, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    :cond_0
    const/16 v3, 0x8

    if-ne v1, v3, :cond_1

    .line 7258
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_array_descriptor_in_reference_type_descriptor3643:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7259
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->array_descriptor()Ljava/lang/String;

    move-result-object v1

    .line 7260
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7262
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$reference_type_descriptor_return;->type:Ljava/lang/String;

    return-object v0

    .line 7242
    :cond_1
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2a

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7244
    throw v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 7277
    throw v0

    :catch_0
    move-exception v1

    .line 7272
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7273
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final register_list()Lorg/jf/smali/smaliTreeWalker$register_list_return;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4226
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$register_list_return;-><init>()V

    .line 4227
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->start:Ljava/lang/Object;

    const/4 v1, 0x5

    .line 4233
    new-array v3, v1, [B

    iput-object v3, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    const/4 v3, 0x0

    .line 4234
    iput-byte v3, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    .line 4240
    :try_start_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_LIST_in_register_list1939:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x8a

    invoke-virtual {p0, v4, v6, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    .line 4241
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3

    .line 4242
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v7, 0x0

    invoke-virtual {p0, v5, v6, v7}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4247
    :goto_0
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v5, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v5

    const/16 v6, 0xcc

    if-ne v5, v6, :cond_2

    .line 4256
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v8, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_list1948:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v5, v6, v8}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/runtime/tree/CommonTree;

    .line 4258
    iget-byte v6, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    if-eq v6, v1, :cond_1

    .line 4262
    iget-object v6, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registers:[B

    iget-byte v8, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    add-int/lit8 v9, v8, 0x1

    int-to-byte v9, v9

    iput-byte v9, v0, Lorg/jf/smali/smaliTreeWalker$register_list_return;->registerCount:B

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_0
    move-object v5, v7

    :goto_1
    invoke-direct {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_nibble(Ljava/lang/String;)B

    move-result v5

    aput-byte v5, v6, v8

    goto :goto_0

    .line 4259
    :cond_1
    new-instance v1, Lorg/jf/smali/SemanticException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v5, "A list of registers can only have a maximum of 5 registers. Use the <op>/range alternate opcode instead."

    new-array v3, v3, [Ljava/lang/Object;

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 4272
    :cond_2
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v7}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 4284
    throw v0

    :catch_0
    move-exception v1

    .line 4279
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4280
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_3
    return-object v0
.end method

.method public final register_range()Lorg/jf/smali/smaliTreeWalker$register_range_return;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4299
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$register_range_return;-><init>()V

    .line 4300
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->start:Ljava/lang/Object;

    .line 4310
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTER_RANGE_in_register_range1973:Lorg/antlr/runtime/BitSet;

    const/16 v4, 0x8b

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 4311
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-ne v3, v4, :cond_2

    .line 4312
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 4315
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0xcc

    if-ne v3, v4, :cond_1

    .line 4323
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v6, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1978:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v6}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 4326
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v6, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v6

    if-ne v6, v4, :cond_0

    .line 4334
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v7, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_register_range1982:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v6, v4, v7}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/CommonTree;

    goto :goto_0

    :cond_0
    move-object v4, v5

    goto :goto_0

    :cond_1
    move-object v3, v5

    move-object v4, v3

    .line 4345
    :goto_0
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v7, 0x3

    invoke-virtual {p0, v6, v7, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    move-object v3, v5

    move-object v4, v3

    :goto_1
    const/4 v6, 0x0

    if-nez v3, :cond_3

    .line 4350
    iput v6, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    const/4 v1, -0x1

    .line 4351
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    return-object v0

    :cond_3
    if-eqz v3, :cond_4

    .line 4353
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    move-object v3, v5

    :goto_2
    invoke-direct {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    if-nez v4, :cond_5

    .line 4355
    iget v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    goto :goto_3

    :cond_5
    if-eqz v4, :cond_6

    .line 4357
    invoke-virtual {v4}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    :cond_6
    invoke-direct {p0, v5}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    .line 4360
    :goto_3
    iget v3, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->endRegister:I

    iget v4, v0, Lorg/jf/smali/smaliTreeWalker$register_range_return;->startRegister:I

    sub-int/2addr v3, v4

    add-int/2addr v3, v2

    if-lt v3, v2, :cond_7

    goto :goto_4

    .line 4362
    :cond_7
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const-string v4, "A register range must have the lower register listed first"

    new-array v5, v6, [Ljava/lang/Object;

    invoke-direct {v2, v3, v1, v4, v5}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 4375
    throw v0

    :catch_0
    move-exception v1

    .line 4370
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4371
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :goto_4
    return-object v0
.end method

.method public final registers_directive()Lorg/jf/smali/smaliTreeWalker$registers_directive_return;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3123
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;-><init>()V

    .line 3124
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->start:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 3132
    :try_start_0
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    .line 3135
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v3

    const/16 v4, 0x89

    if-ne v3, v4, :cond_0

    .line 3153
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_REGISTERS_in_registers_directive1462:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3154
    iput-boolean v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    goto :goto_0

    :cond_0
    const/16 v4, 0x7d

    if-ne v3, v4, :cond_1

    .line 3160
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_LOCALS_in_registers_directive1474:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3161
    iput-boolean v2, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->isLocalsDirective:Z

    .line 3167
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3168
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_integral_literal_in_registers_directive1492:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3169
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_integral_literal()S

    move-result v1

    .line 3170
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const v2, 0xffff

    and-int/2addr v1, v2

    .line 3172
    iput v1, v0, Lorg/jf/smali/smaliTreeWalker$registers_directive_return;->registers:I

    .line 3173
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v0

    .line 3144
    :cond_1
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    const-string v3, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v5, 0x16

    invoke-direct {v2, v3, v5, v1, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 3146
    throw v2
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 3184
    throw v0

    :catch_0
    move-exception v1

    .line 3179
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3180
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final restart_local()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3871
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_RESTART_LOCAL_in_restart_local1788:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8c

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3872
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3873
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_REGISTER_in_restart_local1790:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xcc

    invoke-virtual {p0, v0, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 3874
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 3877
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->parseRegister_short(Ljava/lang/String;)I

    move-result v0

    .line 3878
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v1, v1, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addRestartLocal(I)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3889
    throw v0

    :catch_0
    move-exception v0

    .line 3884
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3885
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public setApiLevel(I)V
    .locals 1

    .line 364
    invoke-static {p1}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->opcodes:Lorg/jf/dexlib2/Opcodes;

    .line 365
    iput p1, p0, Lorg/jf/smali/smaliTreeWalker;->apiLevel:I

    return-void
.end method

.method public setDexBuilder(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V
    .locals 0

    .line 360
    iput-object p1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    return-void
.end method

.method public setVerboseErrors(Z)V
    .locals 0

    .line 369
    iput-boolean p1, p0, Lorg/jf/smali/smaliTreeWalker;->verboseErrors:Z

    return-void
.end method

.method public final short_integral_literal()S
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7358
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xc

    if-eq v1, v3, :cond_4

    const/16 v3, 0xf

    if-eq v1, v3, :cond_3

    const/16 v3, 0x5f

    if-eq v1, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v1, v3, :cond_1

    const/16 v3, 0xcf

    if-ne v1, v3, :cond_0

    .line 7419
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_short_literal_in_short_integral_literal3713:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7420
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->short_literal()S

    move-result v1

    .line 7421
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return v1

    .line 7385
    :cond_0
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2c

    invoke-direct {v1, v2, v4, v0, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7387
    throw v1

    .line 7393
    :cond_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_long_literal_in_short_integral_literal3689:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7394
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->long_literal()J

    move-result-wide v3

    .line 7395
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 7398
    invoke-static {v3, v4}, Lorg/jf/smali/LiteralTools;->checkShort(J)V

    long-to-int v0, v3

    int-to-short v0, v0

    return v0

    .line 7406
    :cond_2
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_integer_literal_in_short_integral_literal3701:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7407
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->integer_literal()I

    move-result v1

    .line 7408
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    int-to-long v2, v1

    .line 7411
    invoke-static {v2, v3}, Lorg/jf/smali/LiteralTools;->checkShort(J)V

    int-to-short v0, v1

    return v0

    .line 7429
    :cond_3
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_char_literal_in_short_integral_literal3721:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7430
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->char_literal()C

    move-result v1

    .line 7431
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    int-to-short v0, v1

    return v0

    .line 7439
    :cond_4
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_byte_literal_in_short_integral_literal3729:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7440
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->byte_literal()B

    move-result v1

    .line 7441
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-short v0, v1

    return v0

    :catchall_0
    move-exception v0

    .line 7455
    throw v0

    :catch_0
    move-exception v1

    .line 7450
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7451
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return v0
.end method

.method public final short_literal()S
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 7634
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_SHORT_LITERAL_in_short_literal3818:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xcf

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 7635
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/smali/LiteralTools;->parseShort(Ljava/lang/String;)S

    move-result v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 7645
    throw v0

    :catch_0
    move-exception v0

    .line 7640
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7641
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final smali_file()Lorg/jf/dexlib2/iface/ClassDef;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v1, 0x0

    .line 451
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_CLASS_DEF_in_smali_file52:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x6d

    invoke-virtual {p0, v0, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 452
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 453
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_header_in_smali_file54:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 454
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->header()Lorg/jf/smali/smaliTreeWalker$header_return;

    move-result-object v0

    .line 455
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 457
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_methods_in_smali_file56:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 458
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->methods()Ljava/util/List;

    move-result-object v11

    .line 459
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 461
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fields_in_smali_file58:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 462
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fields()Ljava/util/List;

    move-result-object v10

    .line 463
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 465
    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotations_in_smali_file60:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 466
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotations()Ljava/util/Set;

    move-result-object v9

    .line 467
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 469
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 472
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    if-eqz v0, :cond_0

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget-object v2, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->classType:Ljava/lang/String;

    move-object v4, v2

    goto :goto_0

    :cond_0
    move-object v4, v1

    :goto_0
    if-eqz v0, :cond_1

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget v2, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->accessFlags:I

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    move v5, v2

    if-eqz v0, :cond_2

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget-object v2, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->superType:Ljava/lang/String;

    move-object v6, v2

    goto :goto_2

    :cond_2
    move-object v6, v1

    :goto_2
    if-eqz v0, :cond_3

    .line 473
    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget-object v2, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->implementsList:Ljava/util/List;

    move-object v7, v2

    goto :goto_3

    :cond_3
    move-object v7, v1

    :goto_3
    if-eqz v0, :cond_4

    move-object v2, v0

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$header_return;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$header_return;->sourceSpec:Ljava/lang/String;

    move-object v8, v0

    goto :goto_4

    :cond_4
    move-object v8, v1

    .line 472
    :goto_4
    invoke-virtual/range {v3 .. v11}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internClassDef(Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/lang/Iterable;Ljava/lang/Iterable;)Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 489
    throw v0

    :catch_0
    move-exception v0

    .line 480
    iget-boolean v2, p0, Lorg/jf/smali/smaliTreeWalker;->verboseErrors:Z

    if-eqz v2, :cond_5

    .line 481
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V

    .line 483
    :cond_5
    new-instance v2, Lorg/jf/smali/SemanticException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v3, v0}, Lorg/jf/smali/SemanticException;-><init>(Lorg/antlr/runtime/IntStream;Ljava/lang/Exception;)V

    invoke-virtual {p0, v2}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final source()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 3956
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source1840:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0x8d

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3957
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    .line 3958
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v0, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 3961
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v0

    const/16 v2, 0xd3

    if-ne v0, v2, :cond_0

    .line 3969
    sget-object v0, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source1842:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 3970
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v0

    .line 3971
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v1

    iput v4, v2, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    goto :goto_0

    :cond_0
    move-object v0, v3

    .line 3978
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v3}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-object v3, v0

    .line 3982
    :cond_1
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->method_stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/smali/smaliTreeWalker$method_scope;

    iget-object v0, v0, Lorg/jf/smali/smaliTreeWalker$method_scope;->methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addSetSourceFile(Lorg/jf/dexlib2/iface/reference/StringReference;)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3993
    throw v0

    :catch_0
    move-exception v0

    .line 3988
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 3989
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public final source_spec()Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 763
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x3

    const/16 v4, 0x8d

    if-ne v1, v4, :cond_0

    .line 782
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v5, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SOURCE_in_source_spec213:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 783
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    invoke-virtual {p0, v1, v4, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 784
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_string_literal_in_source_spec215:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 785
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->string_literal()Ljava/lang/String;

    move-result-object v1

    .line 786
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v4, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 789
    :try_start_1
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v1

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_0
    const/16 v2, 0x7f

    if-ne v1, v2, :cond_1

    return-object v0

    .line 772
    :cond_1
    :try_start_2
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v5, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 774
    throw v1
    :try_end_2
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    .line 807
    throw v0

    :catch_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 802
    :goto_0
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 803
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v1
.end method

.method public final sparse_switch_elements()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/builder/SwitchLabelElement;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 2168
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 2173
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SPARSE_SWITCH_ELEMENTS_in_sparse_switch_elements994:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x8e

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2174
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_3

    .line 2175
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 2180
    :goto_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xb

    if-lt v1, v3, :cond_0

    const/16 v3, 0xc

    if-le v1, v3, :cond_2

    :cond_0
    const/16 v3, 0xf

    if-eq v1, v3, :cond_2

    const/16 v3, 0x27

    if-eq v1, v3, :cond_2

    const/16 v3, 0x5f

    if-eq v1, v3, :cond_2

    const/16 v3, 0xbd

    if-eq v1, v3, :cond_2

    const/16 v3, 0xcf

    if-ne v1, v3, :cond_1

    goto :goto_1

    .line 2208
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    return-object v0

    .line 2189
    :cond_2
    :goto_1
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_fixed_32bit_literal_in_sparse_switch_elements1004:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2190
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->fixed_32bit_literal()I

    move-result v1

    .line 2191
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v5, v2

    iput v5, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2193
    sget-object v3, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_label_ref_in_sparse_switch_elements1006:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 2194
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->label_ref()Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 2195
    iget-object v5, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v6, v2

    iput v6, v5, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 2198
    new-instance v5, Lorg/jf/dexlib2/builder/SwitchLabelElement;

    invoke-direct {v5, v1, v3}, Lorg/jf/dexlib2/builder/SwitchLabelElement;-><init>(ILorg/jf/dexlib2/builder/Label;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2220
    throw v0

    :catch_0
    move-exception v1

    .line 2215
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 2216
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :cond_3
    return-object v0
.end method

.method public final string_literal()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7784
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_STRING_LITERAL_in_string_literal3893:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xd3

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v1, :cond_0

    .line 7786
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    .line 7787
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 7798
    throw v0

    :catch_0
    move-exception v1

    .line 7793
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7794
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final subannotation()Lorg/jf/smali/smaliTreeWalker$subannotation_return;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 8057
    new-instance v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;

    invoke-direct {v0}, Lorg/jf/smali/smaliTreeWalker$subannotation_return;-><init>()V

    .line 8058
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->start:Ljava/lang/Object;

    .line 8067
    :try_start_0
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v1

    .line 8068
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUBANNOTATION_in_subannotation4050:Lorg/antlr/runtime/BitSet;

    const/16 v5, 0xb7

    invoke-virtual {p0, v3, v5, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8069
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-virtual {p0, v3, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 8070
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_subannotation4060:Lorg/antlr/runtime/BitSet;

    const/16 v6, 0x10

    invoke-virtual {p0, v3, v6, v4}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    .line 8075
    :goto_0
    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v4, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v4

    const/16 v6, 0x65

    if-ne v4, v6, :cond_0

    .line 8084
    sget-object v4, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_annotation_element_in_subannotation4071:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v4}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 8085
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->annotation_element()Lorg/jf/dexlib2/iface/AnnotationElement;

    move-result-object v4

    .line 8086
    iget-object v6, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v7, v2

    iput v7, v6, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    .line 8089
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 8099
    :cond_0
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x3

    invoke-virtual {p0, v2, v4, v5}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v3, :cond_1

    .line 8102
    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v5

    :cond_1
    iput-object v5, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->annotationType:Ljava/lang/String;

    .line 8103
    iput-object v1, v0, Lorg/jf/smali/smaliTreeWalker$subannotation_return;->elements:Ljava/util/List;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 8114
    throw v0

    :catch_0
    move-exception v1

    .line 8109
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 8110
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final super_spec()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 629
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_I_SUPER_in_super_spec130:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0xb8

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 630
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 631
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_super_spec132:Lorg/antlr/runtime/BitSet;

    const/16 v3, 0x10

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 632
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3, v0}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 635
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    .line 646
    throw v0

    :catch_0
    move-exception v1

    .line 641
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 642
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final type_descriptor()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 7295
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/16 v3, 0xd7

    if-ne v1, v3, :cond_0

    .line 7313
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VOID_TYPE_in_type_descriptor3663:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v3, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    .line 7314
    const-string v0, "V"

    return-object v0

    :cond_0
    const/16 v3, 0x8

    if-eq v1, v3, :cond_2

    const/16 v3, 0x10

    if-eq v1, v3, :cond_2

    const/16 v3, 0xca

    if-ne v1, v3, :cond_1

    goto :goto_0

    .line 7304
    :cond_1
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    const-string v2, ""

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/16 v4, 0x2b

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 7306
    throw v1

    .line 7320
    :cond_2
    :goto_0
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_nonvoid_type_descriptor_in_type_descriptor3671:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 7321
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->nonvoid_type_descriptor()Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    move-result-object v1

    .line 7322
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_3

    .line 7324
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker$nonvoid_type_descriptor_return;->type:Ljava/lang/String;
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-object v0

    :catchall_0
    move-exception v0

    .line 7336
    throw v0

    :catch_0
    move-exception v1

    .line 7331
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 7332
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    return-object v0
.end method

.method public final verification_error_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableReference;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4395
    :try_start_0
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    const/16 v3, 0x80

    const/16 v4, 0xd0

    const/16 v5, 0xca

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/16 v9, 0x26

    const-string v10, ""

    const/4 v11, 0x2

    const/4 v12, 0x3

    if-eq v1, v6, :cond_a

    if-eq v1, v8, :cond_4

    if-ne v1, v4, :cond_3

    .line 4545
    :try_start_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_2

    if-eq v1, v8, :cond_2

    if-ne v1, v5, :cond_0

    goto :goto_1

    :cond_0
    if-ne v1, v3, :cond_1

    :goto_0
    move v1, v12

    goto/16 :goto_6

    .line 4554
    :cond_1
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_1
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    .line 4556
    :try_start_2
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 4557
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4559
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v2

    .line 4561
    :try_start_3
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4562
    throw v2

    :cond_2
    :goto_1
    move v1, v11

    goto/16 :goto_6

    .line 4568
    :cond_3
    new-instance v1, Lorg/antlr/runtime/NoViableAltException;

    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v1, v10, v9, v7, v2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4570
    throw v1

    .line 4398
    :cond_4
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-ne v1, v12, :cond_5

    move v1, v2

    goto/16 :goto_6

    :cond_5
    if-ne v1, v4, :cond_9

    .line 4403
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_2

    if-eq v1, v8, :cond_2

    if-ne v1, v5, :cond_6

    goto :goto_1

    :cond_6
    if-ne v1, v3, :cond_7

    goto :goto_0

    .line 4412
    :cond_7
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_3
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    :goto_2
    if-ge v7, v11, :cond_8

    .line 4415
    :try_start_4
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 4417
    :cond_8
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4419
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v2

    .line 4421
    :try_start_5
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4422
    throw v2

    .line 4428
    :cond_9
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_5
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    .line 4430
    :try_start_6
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 4431
    new-instance v3, Lorg/antlr/runtime/NoViableAltException;

    iget-object v4, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v3, v10, v9, v2, v4}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4433
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    .line 4435
    :try_start_7
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4436
    throw v2

    .line 4443
    :cond_a
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v11}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    const/4 v13, 0x4

    if-ne v1, v5, :cond_10

    .line 4445
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-ne v1, v4, :cond_e

    .line 4447
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_2

    if-eq v1, v8, :cond_2

    if-ne v1, v5, :cond_b

    goto :goto_1

    :cond_b
    if-ne v1, v3, :cond_c

    goto/16 :goto_0

    .line 4456
    :cond_c
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_7
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    :goto_3
    if-ge v7, v12, :cond_d

    .line 4459
    :try_start_8
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 4461
    :cond_d
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4463
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v2

    .line 4465
    :try_start_9
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4466
    throw v2

    .line 4472
    :cond_e
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_9
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :goto_4
    if-ge v7, v11, :cond_f

    .line 4475
    :try_start_a
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 4477
    :cond_f
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x5

    invoke-direct {v2, v10, v9, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4479
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception v2

    .line 4481
    :try_start_b
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4482
    throw v2

    :cond_10
    if-ne v1, v8, :cond_1b

    .line 4487
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v12}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-ne v1, v4, :cond_19

    .line 4489
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1, v13}, Lorg/antlr/runtime/tree/TreeNodeStream;->LA(I)I

    move-result v1

    if-eq v1, v6, :cond_2

    if-eq v1, v8, :cond_2

    if-ne v1, v5, :cond_11

    goto/16 :goto_1

    :cond_11
    if-ne v1, v3, :cond_12

    goto/16 :goto_0

    .line 4498
    :cond_12
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_b
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    :goto_5
    if-ge v7, v12, :cond_13

    .line 4501
    :try_start_c
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 4503
    :cond_13
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v12, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4505
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception v2

    .line 4507
    :try_start_d
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4508
    throw v2

    :goto_6
    if-eq v1, v2, :cond_17

    if-eq v1, v11, :cond_15

    if-eq v1, v12, :cond_14

    goto/16 :goto_9

    .line 4597
    :cond_14
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_method_reference_in_verification_error_reference2025:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4598
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->method_reference()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v1

    .line 4599
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    return-object v1

    .line 4585
    :cond_15
    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_field_reference_in_verification_error_reference2015:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->pushFollow(Lorg/antlr/runtime/BitSet;)V

    .line 4586
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->field_reference()Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    move-result-object v1

    .line 4587
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    sub-int/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    if-eqz v1, :cond_16

    .line 4590
    move-object v2, v1

    check-cast v2, Lorg/jf/smali/smaliTreeWalker$field_reference_return;

    iget-object v0, v1, Lorg/jf/smali/smaliTreeWalker$field_reference_return;->fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    :cond_16
    return-object v0

    .line 4576
    :cond_17
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v2, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_CLASS_DESCRIPTOR_in_verification_error_reference2005:Lorg/antlr/runtime/BitSet;

    invoke-virtual {p0, v1, v8, v2}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 4578
    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_18
    move-object v1, v0

    :goto_7
    invoke-direct {v2, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 4514
    :cond_19
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_d
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    :goto_8
    if-ge v7, v11, :cond_1a

    .line 4517
    :try_start_e
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    .line 4519
    :cond_1a
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v4, 0x6

    invoke-direct {v2, v10, v9, v4, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4521
    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catchall_6
    move-exception v2

    .line 4523
    :try_start_f
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4524
    throw v2

    .line 4530
    :cond_1b
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v1
    :try_end_f
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    .line 4532
    :try_start_10
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v2}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 4533
    new-instance v2, Lorg/antlr/runtime/NoViableAltException;

    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-direct {v2, v10, v9, v11, v3}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 4535
    throw v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    :catchall_7
    move-exception v2

    .line 4537
    :try_start_11
    iget-object v3, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    .line 4538
    throw v2
    :try_end_11
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_11 .. :try_end_11} :catch_0
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :catchall_8
    move-exception v0

    .line 4615
    throw v0

    :catch_0
    move-exception v1

    .line 4610
    invoke-virtual {p0, v1}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4611
    iget-object v2, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    :goto_9
    return-object v0
.end method

.method public final verification_error_type()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 4634
    :try_start_0
    iget-object v0, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    sget-object v1, Lorg/jf/smali/smaliTreeWalker;->FOLLOW_VERIFICATION_ERROR_TYPE_in_verification_error_type2042:Lorg/antlr/runtime/BitSet;

    const/16 v2, 0xd6

    invoke-virtual {p0, v0, v2, v1}, Lorg/jf/smali/smaliTreeWalker;->match(Lorg/antlr/runtime/IntStream;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_0

    .line 4636
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jf/dexlib2/VerificationError;->getVerificationError(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 4647
    throw v0

    :catch_0
    move-exception v0

    .line 4642
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 4643
    iget-object v1, p0, Lorg/jf/smali/smaliTreeWalker;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-virtual {p0, v1, v0}, Lorg/jf/smali/smaliTreeWalker;->recover(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;)V

    const/4 v0, 0x0

    return v0
.end method
