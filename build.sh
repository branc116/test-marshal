set -ex
test -d build || mkdir build
TO_AR=""
function build_one {
  name=$1
  input="unravel/$name.o"
  output="build/$name.o"
  test "$output" -nt "$input" || cc -Iunravel -O3 -g -Wno-compare-distinct-pointer-types -c -o "$output" "$input" 
  TO_AR="$TO_AR $output"
}

build_one f_math.c
build_one f_matrix_make.c
build_one f_matrix_operations.c
build_one f_noise.c
build_one f_path.c
build_one f_sort.c
build_one f_text.c
build_one f_types.c
build_one marshal_access.c
build_one marshal_allocations.c
build_one marshal_api_access.c
build_one marshal_api_allocation.c
build_one marshal_api_enum.c
build_one marshal_api_generated.c
build_one marshal_api_pointer.c
build_one marshal_api_struct.c
build_one marshal_api_text.c
build_one marshal_api_types.c
build_one marshal_api_union.c
build_one marshal_buffer.c
build_one marshal_code_gen_access.c
build_one marshal_code_gen.c
build_one marshal_code_gen_convert.c
build_one marshal_conversion_generated.c
build_one marshal_convert.c
build_one marshal_convert_enum.c
build_one marshal_convert_text.c
build_one marshal_debug_print.c
build_one marshal_enum.c
build_one marshal_generated_access_api.c
build_one marshal_generated.c
build_one marshal_generated_convert2.c
build_one marshal_generated_convert.c
build_one marshal_handle.c
build_one marshal_main.c
build_one marshal_micro.c
build_one marshal_pack_allocation.c
build_one marshal_pack_enum.c
build_one marshal_pack_enum_orderd.c
build_one marshal_pack_struct.c
build_one marshal_pack_union.c
build_one marshal_parser.c
build_one marshal_parser_create_marshal.c
build_one marshal_parser_create_memory_layout.c
build_one marshal_parser_expression.c
build_one marshal_parser_layout.c
build_one marshal_section.c
build_one marshal_structure.c
build_one marshal_transform2.c
build_one marshal_transform_allocation.c
build_one marshal_transform_compile.c
build_one marshal_transform_compiler.c
build_one marshal_transform_execute.c
build_one marshal_transform_free.c
build_one marshal_transform_type_match.c
build_one marshal_transform_union.c
build_one marshal_transform_work_order.c
build_one marshal_traverse_enum.c
build_one marshal_traverse_struct.c
build_one marshal_units.c
build_one marshal_verify.c

test -f build/marshal.a && rm build/marshal.a
ar rcs marshal.a $TO_AR
mv marshal.a build

cc -Iunravel -O3 -g -o build/br_test br_test.c build/marshal.a

