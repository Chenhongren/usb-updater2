cmake_minimum_required(VERSION 3.20)
project(usb_updater2 C)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)

find_package(PkgConfig REQUIRED)
pkg_check_modules(LIBUSB REQUIRED IMPORTED_TARGET libusb-1.0)

add_executable(usb_updater2
	usb-updater2/usb_updater2.c
	usb-updater2/fmap_minimal.c
)

target_include_directories(usb_updater2 PRIVATE
	usb-updater2
	flashmap/lib
)

target_link_libraries(usb_updater2 PRIVATE PkgConfig::LIBUSB)

if(WIN32)
	target_link_libraries(usb_updater2 PRIVATE bcrypt)
endif()

if(MINGW)
	target_compile_options(usb_updater2 PRIVATE -Wall -Wextra)
	target_link_options(usb_updater2 PRIVATE -static-libgcc)
endif()

install(TARGETS usb_updater2 RUNTIME DESTINATION .)
