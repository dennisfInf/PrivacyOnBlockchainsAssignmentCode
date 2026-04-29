target_sources(tornado
  PRIVATE
    "${CMAKE_CURRENT_LIST_DIR}/main.cpp"

)

include(${CMAKE_CURRENT_LIST_DIR}/tornado/CMakeLists.txt)
