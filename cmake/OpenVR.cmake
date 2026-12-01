set(_openvr_root "${CMAKE_CURRENT_SOURCE_DIR}/extern/openvr")
if(NOT EXISTS "${_openvr_root}/headers/openvr.h" OR
   NOT EXISTS "${_openvr_root}/lib/win64/openvr_api.lib")
	include(FetchContent)
	FetchContent_Declare(
		openvr_sdk
		URL "https://codeload.github.com/ValveSoftware/openvr/tar.gz/60eb187801956ad277f1cae6680e3a410ee0873b"
		URL_HASH "SHA256=bf41cda072173cc37b1077e991f98c7e079e5b237f194cbae43bd34a376965d2"
		SOURCE_SUBDIR headers
	)
	FetchContent_MakeAvailable(openvr_sdk)
	set(_openvr_root "${openvr_sdk_SOURCE_DIR}")
endif()

set(OPENVR_INCLUDE_DIR "${_openvr_root}/headers")
set(OPENVR_LIB_DIR "${_openvr_root}/lib/win64")
