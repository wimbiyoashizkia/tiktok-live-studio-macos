use std::ffi::CString;
use std::os::raw::c_char;

#[no_mangle]
pub extern "C" fn tls_core_version() -> *mut c_char {
    CString::new("0.1.0")
        .expect("Static version string must not contain null bytes")
        .into_raw()
}

#[no_mangle]
pub extern "C" fn tls_string_free(value: *mut c_char) {
    if value.is_null() {
        return;
    }

    unsafe {
        drop(CString::from_raw(value));
    }
}
