#include "AnyCalendarKind.h"
#include "Calendar.h"
#include "Duration.h"
#include "ErrorKind.h"
#include "I128Nanoseconds.h"
#include "Instant.h"
#include "OwnedRelativeTo.h"
#include "ParsedDate.h"
#include "ParsedDateTime.h"
#include "ParsedZonedDateTime.h"
#include "PlainDate.h"
#include "PlainDateTime.h"
#include "PlainMonthDay.h"
#include "PlainTime.h"
#include "PlainYearMonth.h"
#include "RelativeTo.h"
#include "TimeZone.h"
#include "ZonedDateTime.h"

// Function-like macros translate-c cannot translate; it would emit their absolute path instead.
#undef MAKE_SLICES
#undef MAKE_SLICES_AND_OPTIONS
