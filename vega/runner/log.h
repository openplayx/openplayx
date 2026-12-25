#pragma once

#include <apmf/log.h>

APMF_DEFINE_LOGGER(OpenPlayXLogger, "com.openplayx.client");

#define OPX_INFO APMF_LOG(OpenPlayXLogger, ::apmf::log_levels::INFO)
#define OPX_ERROR APMF_LOG(OpenPlayXLogger, ::apmf::log_levels::ERROR)
