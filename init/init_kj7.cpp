//
// SPDX-License-Identifier: Apache-2.0
//

#include <string>

#define _REALLY_INCLUDE_SYS__SYSTEM_PROPERTIES_H_
#include <sys/_system_properties.h>

using std::string;

static void property_override(const string& prop, const string& value) {
    auto* pi = const_cast<prop_info*>(__system_property_find(prop.c_str()));

    if (pi != nullptr) {
        __system_property_update(pi, value.c_str(), value.size());
    } else {
        __system_property_add(prop.c_str(), prop.size(), value.c_str(), value.size());
    }
}

void vendor_load_properties() {
    const string prop_partitions[] = {"", "system.", "system_ext.", "product.", "vendor.", "odm."};
    for (const string& prop : prop_partitions) {
        property_override("ro.product." + prop + "brand", "TECNO");
        property_override("ro.product." + prop + "name", "KJ7-OP");
        property_override("ro.product." + prop + "device", "TECNO-KJ7");
        property_override("ro.product." + prop + "model", "TECNO KJ7");
        property_override("ro.product." + prop + "marketname", "TECNO SPARK 20 Pro+");
    }

    // OrangeFox displays ro.product.system.device inside parentheses in the
    // "* Device: {1} ({2})" banner when ro.orangefox.device_model is unset.
    // Keep ro.product.device and all other partition device props as TECNO-KJ7.
    property_override("ro.product.system.device", "Tecno Spark 20 Pro+");
}
