#include <stdio.h>

#include "marshal.h"

#define NULL3 0, 0, 0
int main(void) {
  MarshalHandleHeader* root = marshal_handle_create_root(1024, "Root", 0, NULL);

  boolean success;
  MarshalTypeID bar_s = marshal_struct_allocate(root, "bar", NULL, NULL3);
  success = marshal_struct_member_add(root, bar_s, MARSHAL_TYPE_TEXT, 0, 1, "data", NULL3);

  MarshalTypeID foo_s = marshal_struct_allocate(root, "foo", "Lol", NULL3);
  success = marshal_struct_member_add(root, foo_s, MARSHAL_TYPE_INT64, 0, 3, "hehe", NULL3);
  success = marshal_struct_member_add(root, foo_s, bar_s, 0, 0, "bar", NULL3);

  MarshalAllocationID alloc_id;
  uint8* data;
  data = marshal_allocation_allocate(root, 4, foo_s, &alloc_id, (uint32[7]) { 2, 2 }, 2, true);
  printf("alloc=%d\n", alloc_id);

  MarshalAccessReturnCode	ret_code;
  ret_code = marshal_int64_index_set(root, alloc_id, 0, "hehe", 69);
  printf("ret_code=%d\n", ret_code);
  ret_code = marshal_int64_index_vector_set(root, alloc_id, 1, "hehe", (int64[3]) { 1, 2, 3 }, 3);
  printf("ret_code=%d\n", ret_code);
  ret_code = marshal_int64_index_vector_set(root, alloc_id, 3, "hehe", (int64[3]) { 128, 256, 512 }, 3);
  printf("ret_code=%d\n", ret_code);
  ret_code = marshal_int64_index_vector_set_create(root, alloc_id, 14, "hehe", (int64[3]) { 1, 2, 3 }, 3);
  printf("ret_code=%d, should be 10\n", ret_code);

  MarshalAllocationID bar_alloc_id;
  data = marshal_allocation_allocate(root, 1, bar_s, &bar_alloc_id, NULL3);
  printf("alloc=%d\n", bar_alloc_id);

  ret_code = marshal_text_set(root, bar_alloc_id, "data", "OlaaaaLaaa");
  printf("ret_code=%d\n", ret_code);

  ret_code = marshal_pointer_index_set(root, alloc_id, 0, "bar", bar_alloc_id);
  printf("ret_code=%d\n", ret_code);

  marshal_print(root, stdout, false);
  boolean	write_ok = marshal_handle_write_to_file(root, "test.marsh");
  printf("write_ok=%d\n", write_ok);
  return 0;
}
