mkdir build
cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
cmake --build .
php SplitSource.php
mkdir build
cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
cmake --build . --target tdjson
cmake --build . --target tdjson_static
cd ..
php SplitSource.php --undo
add_subdirectory(td)
target_link_libraries(YourTarget PRIVATE Td::TdStatic)
