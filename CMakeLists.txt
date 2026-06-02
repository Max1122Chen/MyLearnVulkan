cmake_minimum_required(VERSION 3.16)

project(MyLearnVulkan LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

set(THIRD_PARTY_DIR ${CMAKE_SOURCE_DIR}/Third-Party)

find_package(Vulkan REQUIRED)

file(GLOB_RECURSE APP_SOURCES CONFIGURE_DEPENDS
    ${CMAKE_SOURCE_DIR}/src/*.cpp
)

add_executable(${PROJECT_NAME}
    ${APP_SOURCES}
    ${THIRD_PARTY_DIR}/stb_image/stb_image.cpp
)

target_include_directories(${PROJECT_NAME} PRIVATE
    ${CMAKE_SOURCE_DIR}/src
    ${THIRD_PARTY_DIR}
    ${THIRD_PARTY_DIR}/glfw/include
    ${THIRD_PARTY_DIR}/stb_image
)

target_link_directories(${PROJECT_NAME} PRIVATE
    ${THIRD_PARTY_DIR}/glfw/lib-mingw-w64
)

target_compile_definitions(${PROJECT_NAME} PRIVATE
    GLFW_INCLUDE_VULKAN
)

target_link_libraries(${PROJECT_NAME} PRIVATE
    glfw3
    Vulkan::Vulkan
)

if(WIN32)
    add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            ${THIRD_PARTY_DIR}/glfw/lib-mingw-w64/glfw3.dll
            $<TARGET_FILE_DIR:${PROJECT_NAME}>
        COMMENT "Copy glfw3.dll next to executable"
    )
endif()
