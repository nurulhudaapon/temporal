const __root = @This();
pub const __builtin = @import("c_builtins");
pub const __helpers = @import("helpers");

pub const struct_FILE = opaque {};
pub const FILE = struct_FILE;
pub const int8_t = i8;
pub const uint8_t = u8;
pub const int16_t = i16;
pub const uint16_t = u16;
pub const int32_t = i32;
pub const uint32_t = u32;
pub const int64_t = i64;
pub const uint64_t = u64;
pub const int_least8_t = i8;
pub const uint_least8_t = u8;
pub const int_least16_t = i16;
pub const uint_least16_t = u16;
pub const int_least32_t = i32;
pub const uint_least32_t = u32;
pub const int_least64_t = i64;
pub const uint_least64_t = u64;
pub const intptr_t = isize;
pub const uintptr_t = usize;
pub const size_t = usize;
pub const ptrdiff_t = c_long;
pub const @"bool" = bool;
pub const char16_t = uint_least16_t;
pub const char32_t = uint_least32_t;
comptime {
    if (!(@as(usize, @sizeOf(u8)) == @as(usize, @sizeOf(u8)))) @compileError("static assertion failed \"your architecture's `char` is not 8 bits\"");
}
comptime {
    if (!(@as(usize, @sizeOf(char16_t)) == @as(usize, @sizeOf(u16)))) @compileError("static assertion failed \"your architecture's `char16_t` is not 16 bits\"");
}
comptime {
    if (!(@as(usize, @sizeOf(char32_t)) == @as(usize, @sizeOf(u32)))) @compileError("static assertion failed \"your architecture's `char32_t` is not 32 bits\"");
}
pub const struct_DiplomatWrite = extern struct {
    context: ?*anyopaque = null,
    buf: [*c]u8 = null,
    len: usize = 0,
    cap: usize = 0,
    grow_failed: @"bool" = false,
    flush: ?*const fn ([*c]struct_DiplomatWrite) callconv(.c) void = null,
    grow: ?*const fn ([*c]struct_DiplomatWrite, usize) callconv(.c) @"bool" = null,
    pub const diplomat_buffer_write_get_bytes = __root.diplomat_buffer_write_get_bytes;
    pub const diplomat_buffer_write_len = __root.diplomat_buffer_write_len;
    pub const diplomat_buffer_write_destroy = __root.diplomat_buffer_write_destroy;
    pub const bytes = __root.diplomat_buffer_write_get_bytes;
    pub const destroy = __root.diplomat_buffer_write_destroy;
};
pub const DiplomatWrite = struct_DiplomatWrite;
pub extern fn diplomat_is_utf8_str(buf: [*c]const u8, len: usize) @"bool";
pub extern fn diplomat_is_str(buf: [*c]const u8, len: usize) @"bool";
pub const struct_DiplomatI8View = extern struct {
    data: [*c]const i8 = null,
    len: usize = 0,
};
pub const DiplomatI8View = struct_DiplomatI8View;
pub const struct_DiplomatI8ViewMut = extern struct {
    data: [*c]i8 = null,
    len: usize = 0,
};
pub const DiplomatI8ViewMut = struct_DiplomatI8ViewMut;
pub const struct_DiplomatI8Array = extern struct {
    data: [*c]const i8 = null,
    len: usize = 0,
};
pub const DiplomatI8Array = struct_DiplomatI8Array;
const union_unnamed_1 = extern union {
    ok: i8,
};
pub const struct_OptionI8 = extern struct {
    unnamed_0: union_unnamed_1 = __helpers.zeroes(union_unnamed_1),
    is_ok: @"bool" = false,
};
pub const OptionI8 = struct_OptionI8;
const union_unnamed_2 = extern union {
    ok: DiplomatI8View,
};
pub const struct_OptionI8View = extern struct {
    unnamed_0: union_unnamed_2 = __helpers.zeroes(union_unnamed_2),
    is_ok: @"bool" = false,
};
pub const OptionI8View = struct_OptionI8View;
const union_unnamed_3 = extern union {
    ok: DiplomatI8ViewMut,
};
pub const struct_OptionI8ViewMut = extern struct {
    unnamed_0: union_unnamed_3 = __helpers.zeroes(union_unnamed_3),
    is_ok: @"bool" = false,
};
pub const OptionI8ViewMut = struct_OptionI8ViewMut;
const union_unnamed_4 = extern union {
    ok: DiplomatI8Array,
};
pub const struct_OptionI8Array = extern struct {
    unnamed_0: union_unnamed_4 = __helpers.zeroes(union_unnamed_4),
    is_ok: @"bool" = false,
};
pub const OptionI8Array = struct_OptionI8Array;
pub const struct_DiplomatU8View = extern struct {
    data: [*c]const u8 = null,
    len: usize = 0,
};
pub const DiplomatU8View = struct_DiplomatU8View;
pub const struct_DiplomatU8ViewMut = extern struct {
    data: [*c]u8 = null,
    len: usize = 0,
};
pub const DiplomatU8ViewMut = struct_DiplomatU8ViewMut;
pub const struct_DiplomatU8Array = extern struct {
    data: [*c]const u8 = null,
    len: usize = 0,
};
pub const DiplomatU8Array = struct_DiplomatU8Array;
const union_unnamed_5 = extern union {
    ok: u8,
};
pub const struct_OptionU8 = extern struct {
    unnamed_0: union_unnamed_5 = __helpers.zeroes(union_unnamed_5),
    is_ok: @"bool" = false,
};
pub const OptionU8 = struct_OptionU8;
const union_unnamed_6 = extern union {
    ok: DiplomatU8View,
};
pub const struct_OptionU8View = extern struct {
    unnamed_0: union_unnamed_6 = __helpers.zeroes(union_unnamed_6),
    is_ok: @"bool" = false,
};
pub const OptionU8View = struct_OptionU8View;
const union_unnamed_7 = extern union {
    ok: DiplomatU8ViewMut,
};
pub const struct_OptionU8ViewMut = extern struct {
    unnamed_0: union_unnamed_7 = __helpers.zeroes(union_unnamed_7),
    is_ok: @"bool" = false,
};
pub const OptionU8ViewMut = struct_OptionU8ViewMut;
const union_unnamed_8 = extern union {
    ok: DiplomatU8Array,
};
pub const struct_OptionU8Array = extern struct {
    unnamed_0: union_unnamed_8 = __helpers.zeroes(union_unnamed_8),
    is_ok: @"bool" = false,
};
pub const OptionU8Array = struct_OptionU8Array;
pub const struct_DiplomatI16View = extern struct {
    data: [*c]const i16 = null,
    len: usize = 0,
};
pub const DiplomatI16View = struct_DiplomatI16View;
pub const struct_DiplomatI16ViewMut = extern struct {
    data: [*c]i16 = null,
    len: usize = 0,
};
pub const DiplomatI16ViewMut = struct_DiplomatI16ViewMut;
pub const struct_DiplomatI16Array = extern struct {
    data: [*c]const i16 = null,
    len: usize = 0,
};
pub const DiplomatI16Array = struct_DiplomatI16Array;
const union_unnamed_9 = extern union {
    ok: i16,
};
pub const struct_OptionI16 = extern struct {
    unnamed_0: union_unnamed_9 = __helpers.zeroes(union_unnamed_9),
    is_ok: @"bool" = false,
};
pub const OptionI16 = struct_OptionI16;
const union_unnamed_10 = extern union {
    ok: DiplomatI16View,
};
pub const struct_OptionI16View = extern struct {
    unnamed_0: union_unnamed_10 = __helpers.zeroes(union_unnamed_10),
    is_ok: @"bool" = false,
};
pub const OptionI16View = struct_OptionI16View;
const union_unnamed_11 = extern union {
    ok: DiplomatI16ViewMut,
};
pub const struct_OptionI16ViewMut = extern struct {
    unnamed_0: union_unnamed_11 = __helpers.zeroes(union_unnamed_11),
    is_ok: @"bool" = false,
};
pub const OptionI16ViewMut = struct_OptionI16ViewMut;
const union_unnamed_12 = extern union {
    ok: DiplomatI16Array,
};
pub const struct_OptionI16Array = extern struct {
    unnamed_0: union_unnamed_12 = __helpers.zeroes(union_unnamed_12),
    is_ok: @"bool" = false,
};
pub const OptionI16Array = struct_OptionI16Array;
pub const struct_DiplomatU16View = extern struct {
    data: [*c]const u16 = null,
    len: usize = 0,
};
pub const DiplomatU16View = struct_DiplomatU16View;
pub const struct_DiplomatU16ViewMut = extern struct {
    data: [*c]u16 = null,
    len: usize = 0,
};
pub const DiplomatU16ViewMut = struct_DiplomatU16ViewMut;
pub const struct_DiplomatU16Array = extern struct {
    data: [*c]const u16 = null,
    len: usize = 0,
};
pub const DiplomatU16Array = struct_DiplomatU16Array;
const union_unnamed_13 = extern union {
    ok: u16,
};
pub const struct_OptionU16 = extern struct {
    unnamed_0: union_unnamed_13 = __helpers.zeroes(union_unnamed_13),
    is_ok: @"bool" = false,
};
pub const OptionU16 = struct_OptionU16;
const union_unnamed_14 = extern union {
    ok: DiplomatU16View,
};
pub const struct_OptionU16View = extern struct {
    unnamed_0: union_unnamed_14 = __helpers.zeroes(union_unnamed_14),
    is_ok: @"bool" = false,
};
pub const OptionU16View = struct_OptionU16View;
const union_unnamed_15 = extern union {
    ok: DiplomatU16ViewMut,
};
pub const struct_OptionU16ViewMut = extern struct {
    unnamed_0: union_unnamed_15 = __helpers.zeroes(union_unnamed_15),
    is_ok: @"bool" = false,
};
pub const OptionU16ViewMut = struct_OptionU16ViewMut;
const union_unnamed_16 = extern union {
    ok: DiplomatU16Array,
};
pub const struct_OptionU16Array = extern struct {
    unnamed_0: union_unnamed_16 = __helpers.zeroes(union_unnamed_16),
    is_ok: @"bool" = false,
};
pub const OptionU16Array = struct_OptionU16Array;
pub const struct_DiplomatI32View = extern struct {
    data: [*c]const i32 = null,
    len: usize = 0,
};
pub const DiplomatI32View = struct_DiplomatI32View;
pub const struct_DiplomatI32ViewMut = extern struct {
    data: [*c]i32 = null,
    len: usize = 0,
};
pub const DiplomatI32ViewMut = struct_DiplomatI32ViewMut;
pub const struct_DiplomatI32Array = extern struct {
    data: [*c]const i32 = null,
    len: usize = 0,
};
pub const DiplomatI32Array = struct_DiplomatI32Array;
const union_unnamed_17 = extern union {
    ok: i32,
};
pub const struct_OptionI32 = extern struct {
    unnamed_0: union_unnamed_17 = __helpers.zeroes(union_unnamed_17),
    is_ok: @"bool" = false,
};
pub const OptionI32 = struct_OptionI32;
const union_unnamed_18 = extern union {
    ok: DiplomatI32View,
};
pub const struct_OptionI32View = extern struct {
    unnamed_0: union_unnamed_18 = __helpers.zeroes(union_unnamed_18),
    is_ok: @"bool" = false,
};
pub const OptionI32View = struct_OptionI32View;
const union_unnamed_19 = extern union {
    ok: DiplomatI32ViewMut,
};
pub const struct_OptionI32ViewMut = extern struct {
    unnamed_0: union_unnamed_19 = __helpers.zeroes(union_unnamed_19),
    is_ok: @"bool" = false,
};
pub const OptionI32ViewMut = struct_OptionI32ViewMut;
const union_unnamed_20 = extern union {
    ok: DiplomatI32Array,
};
pub const struct_OptionI32Array = extern struct {
    unnamed_0: union_unnamed_20 = __helpers.zeroes(union_unnamed_20),
    is_ok: @"bool" = false,
};
pub const OptionI32Array = struct_OptionI32Array;
pub const struct_DiplomatU32View = extern struct {
    data: [*c]const u32 = null,
    len: usize = 0,
};
pub const DiplomatU32View = struct_DiplomatU32View;
pub const struct_DiplomatU32ViewMut = extern struct {
    data: [*c]u32 = null,
    len: usize = 0,
};
pub const DiplomatU32ViewMut = struct_DiplomatU32ViewMut;
pub const struct_DiplomatU32Array = extern struct {
    data: [*c]const u32 = null,
    len: usize = 0,
};
pub const DiplomatU32Array = struct_DiplomatU32Array;
const union_unnamed_21 = extern union {
    ok: u32,
};
pub const struct_OptionU32 = extern struct {
    unnamed_0: union_unnamed_21 = __helpers.zeroes(union_unnamed_21),
    is_ok: @"bool" = false,
};
pub const OptionU32 = struct_OptionU32;
const union_unnamed_22 = extern union {
    ok: DiplomatU32View,
};
pub const struct_OptionU32View = extern struct {
    unnamed_0: union_unnamed_22 = __helpers.zeroes(union_unnamed_22),
    is_ok: @"bool" = false,
};
pub const OptionU32View = struct_OptionU32View;
const union_unnamed_23 = extern union {
    ok: DiplomatU32ViewMut,
};
pub const struct_OptionU32ViewMut = extern struct {
    unnamed_0: union_unnamed_23 = __helpers.zeroes(union_unnamed_23),
    is_ok: @"bool" = false,
};
pub const OptionU32ViewMut = struct_OptionU32ViewMut;
const union_unnamed_24 = extern union {
    ok: DiplomatU32Array,
};
pub const struct_OptionU32Array = extern struct {
    unnamed_0: union_unnamed_24 = __helpers.zeroes(union_unnamed_24),
    is_ok: @"bool" = false,
};
pub const OptionU32Array = struct_OptionU32Array;
pub const struct_DiplomatI64View = extern struct {
    data: [*c]const i64 = null,
    len: usize = 0,
};
pub const DiplomatI64View = struct_DiplomatI64View;
pub const struct_DiplomatI64ViewMut = extern struct {
    data: [*c]i64 = null,
    len: usize = 0,
};
pub const DiplomatI64ViewMut = struct_DiplomatI64ViewMut;
pub const struct_DiplomatI64Array = extern struct {
    data: [*c]const i64 = null,
    len: usize = 0,
};
pub const DiplomatI64Array = struct_DiplomatI64Array;
const union_unnamed_25 = extern union {
    ok: i64,
};
pub const struct_OptionI64 = extern struct {
    unnamed_0: union_unnamed_25 = __helpers.zeroes(union_unnamed_25),
    is_ok: @"bool" = false,
};
pub const OptionI64 = struct_OptionI64;
const union_unnamed_26 = extern union {
    ok: DiplomatI64View,
};
pub const struct_OptionI64View = extern struct {
    unnamed_0: union_unnamed_26 = __helpers.zeroes(union_unnamed_26),
    is_ok: @"bool" = false,
};
pub const OptionI64View = struct_OptionI64View;
const union_unnamed_27 = extern union {
    ok: DiplomatI64ViewMut,
};
pub const struct_OptionI64ViewMut = extern struct {
    unnamed_0: union_unnamed_27 = __helpers.zeroes(union_unnamed_27),
    is_ok: @"bool" = false,
};
pub const OptionI64ViewMut = struct_OptionI64ViewMut;
const union_unnamed_28 = extern union {
    ok: DiplomatI64Array,
};
pub const struct_OptionI64Array = extern struct {
    unnamed_0: union_unnamed_28 = __helpers.zeroes(union_unnamed_28),
    is_ok: @"bool" = false,
};
pub const OptionI64Array = struct_OptionI64Array;
pub const struct_DiplomatU64View = extern struct {
    data: [*c]const u64 = null,
    len: usize = 0,
};
pub const DiplomatU64View = struct_DiplomatU64View;
pub const struct_DiplomatU64ViewMut = extern struct {
    data: [*c]u64 = null,
    len: usize = 0,
};
pub const DiplomatU64ViewMut = struct_DiplomatU64ViewMut;
pub const struct_DiplomatU64Array = extern struct {
    data: [*c]const u64 = null,
    len: usize = 0,
};
pub const DiplomatU64Array = struct_DiplomatU64Array;
const union_unnamed_29 = extern union {
    ok: u64,
};
pub const struct_OptionU64 = extern struct {
    unnamed_0: union_unnamed_29 = __helpers.zeroes(union_unnamed_29),
    is_ok: @"bool" = false,
};
pub const OptionU64 = struct_OptionU64;
const union_unnamed_30 = extern union {
    ok: DiplomatU64View,
};
pub const struct_OptionU64View = extern struct {
    unnamed_0: union_unnamed_30 = __helpers.zeroes(union_unnamed_30),
    is_ok: @"bool" = false,
};
pub const OptionU64View = struct_OptionU64View;
const union_unnamed_31 = extern union {
    ok: DiplomatU64ViewMut,
};
pub const struct_OptionU64ViewMut = extern struct {
    unnamed_0: union_unnamed_31 = __helpers.zeroes(union_unnamed_31),
    is_ok: @"bool" = false,
};
pub const OptionU64ViewMut = struct_OptionU64ViewMut;
const union_unnamed_32 = extern union {
    ok: DiplomatU64Array,
};
pub const struct_OptionU64Array = extern struct {
    unnamed_0: union_unnamed_32 = __helpers.zeroes(union_unnamed_32),
    is_ok: @"bool" = false,
};
pub const OptionU64Array = struct_OptionU64Array;
pub const struct_DiplomatIsizeView = extern struct {
    data: [*c]const isize = null,
    len: usize = 0,
};
pub const DiplomatIsizeView = struct_DiplomatIsizeView;
pub const struct_DiplomatIsizeViewMut = extern struct {
    data: [*c]isize = null,
    len: usize = 0,
};
pub const DiplomatIsizeViewMut = struct_DiplomatIsizeViewMut;
pub const struct_DiplomatIsizeArray = extern struct {
    data: [*c]const isize = null,
    len: usize = 0,
};
pub const DiplomatIsizeArray = struct_DiplomatIsizeArray;
const union_unnamed_33 = extern union {
    ok: isize,
};
pub const struct_OptionIsize = extern struct {
    unnamed_0: union_unnamed_33 = __helpers.zeroes(union_unnamed_33),
    is_ok: @"bool" = false,
};
pub const OptionIsize = struct_OptionIsize;
const union_unnamed_34 = extern union {
    ok: DiplomatIsizeView,
};
pub const struct_OptionIsizeView = extern struct {
    unnamed_0: union_unnamed_34 = __helpers.zeroes(union_unnamed_34),
    is_ok: @"bool" = false,
};
pub const OptionIsizeView = struct_OptionIsizeView;
const union_unnamed_35 = extern union {
    ok: DiplomatIsizeViewMut,
};
pub const struct_OptionIsizeViewMut = extern struct {
    unnamed_0: union_unnamed_35 = __helpers.zeroes(union_unnamed_35),
    is_ok: @"bool" = false,
};
pub const OptionIsizeViewMut = struct_OptionIsizeViewMut;
const union_unnamed_36 = extern union {
    ok: DiplomatIsizeArray,
};
pub const struct_OptionIsizeArray = extern struct {
    unnamed_0: union_unnamed_36 = __helpers.zeroes(union_unnamed_36),
    is_ok: @"bool" = false,
};
pub const OptionIsizeArray = struct_OptionIsizeArray;
pub const struct_DiplomatUsizeView = extern struct {
    data: [*c]const usize = null,
    len: usize = 0,
};
pub const DiplomatUsizeView = struct_DiplomatUsizeView;
pub const struct_DiplomatUsizeViewMut = extern struct {
    data: [*c]usize = null,
    len: usize = 0,
};
pub const DiplomatUsizeViewMut = struct_DiplomatUsizeViewMut;
pub const struct_DiplomatUsizeArray = extern struct {
    data: [*c]const usize = null,
    len: usize = 0,
};
pub const DiplomatUsizeArray = struct_DiplomatUsizeArray;
const union_unnamed_37 = extern union {
    ok: usize,
};
pub const struct_OptionUsize = extern struct {
    unnamed_0: union_unnamed_37 = __helpers.zeroes(union_unnamed_37),
    is_ok: @"bool" = false,
};
pub const OptionUsize = struct_OptionUsize;
const union_unnamed_38 = extern union {
    ok: DiplomatUsizeView,
};
pub const struct_OptionUsizeView = extern struct {
    unnamed_0: union_unnamed_38 = __helpers.zeroes(union_unnamed_38),
    is_ok: @"bool" = false,
};
pub const OptionUsizeView = struct_OptionUsizeView;
const union_unnamed_39 = extern union {
    ok: DiplomatUsizeViewMut,
};
pub const struct_OptionUsizeViewMut = extern struct {
    unnamed_0: union_unnamed_39 = __helpers.zeroes(union_unnamed_39),
    is_ok: @"bool" = false,
};
pub const OptionUsizeViewMut = struct_OptionUsizeViewMut;
const union_unnamed_40 = extern union {
    ok: DiplomatUsizeArray,
};
pub const struct_OptionUsizeArray = extern struct {
    unnamed_0: union_unnamed_40 = __helpers.zeroes(union_unnamed_40),
    is_ok: @"bool" = false,
};
pub const OptionUsizeArray = struct_OptionUsizeArray;
pub const struct_DiplomatF32View = extern struct {
    data: [*c]const f32 = null,
    len: usize = 0,
};
pub const DiplomatF32View = struct_DiplomatF32View;
pub const struct_DiplomatF32ViewMut = extern struct {
    data: [*c]f32 = null,
    len: usize = 0,
};
pub const DiplomatF32ViewMut = struct_DiplomatF32ViewMut;
pub const struct_DiplomatF32Array = extern struct {
    data: [*c]const f32 = null,
    len: usize = 0,
};
pub const DiplomatF32Array = struct_DiplomatF32Array;
const union_unnamed_41 = extern union {
    ok: f32,
};
pub const struct_OptionF32 = extern struct {
    unnamed_0: union_unnamed_41 = __helpers.zeroes(union_unnamed_41),
    is_ok: @"bool" = false,
};
pub const OptionF32 = struct_OptionF32;
const union_unnamed_42 = extern union {
    ok: DiplomatF32View,
};
pub const struct_OptionF32View = extern struct {
    unnamed_0: union_unnamed_42 = __helpers.zeroes(union_unnamed_42),
    is_ok: @"bool" = false,
};
pub const OptionF32View = struct_OptionF32View;
const union_unnamed_43 = extern union {
    ok: DiplomatF32ViewMut,
};
pub const struct_OptionF32ViewMut = extern struct {
    unnamed_0: union_unnamed_43 = __helpers.zeroes(union_unnamed_43),
    is_ok: @"bool" = false,
};
pub const OptionF32ViewMut = struct_OptionF32ViewMut;
const union_unnamed_44 = extern union {
    ok: DiplomatF32Array,
};
pub const struct_OptionF32Array = extern struct {
    unnamed_0: union_unnamed_44 = __helpers.zeroes(union_unnamed_44),
    is_ok: @"bool" = false,
};
pub const OptionF32Array = struct_OptionF32Array;
pub const struct_DiplomatF64View = extern struct {
    data: [*c]const f64 = null,
    len: usize = 0,
};
pub const DiplomatF64View = struct_DiplomatF64View;
pub const struct_DiplomatF64ViewMut = extern struct {
    data: [*c]f64 = null,
    len: usize = 0,
};
pub const DiplomatF64ViewMut = struct_DiplomatF64ViewMut;
pub const struct_DiplomatF64Array = extern struct {
    data: [*c]const f64 = null,
    len: usize = 0,
};
pub const DiplomatF64Array = struct_DiplomatF64Array;
const union_unnamed_45 = extern union {
    ok: f64,
};
pub const struct_OptionF64 = extern struct {
    unnamed_0: union_unnamed_45 = __helpers.zeroes(union_unnamed_45),
    is_ok: @"bool" = false,
};
pub const OptionF64 = struct_OptionF64;
const union_unnamed_46 = extern union {
    ok: DiplomatF64View,
};
pub const struct_OptionF64View = extern struct {
    unnamed_0: union_unnamed_46 = __helpers.zeroes(union_unnamed_46),
    is_ok: @"bool" = false,
};
pub const OptionF64View = struct_OptionF64View;
const union_unnamed_47 = extern union {
    ok: DiplomatF64ViewMut,
};
pub const struct_OptionF64ViewMut = extern struct {
    unnamed_0: union_unnamed_47 = __helpers.zeroes(union_unnamed_47),
    is_ok: @"bool" = false,
};
pub const OptionF64ViewMut = struct_OptionF64ViewMut;
const union_unnamed_48 = extern union {
    ok: DiplomatF64Array,
};
pub const struct_OptionF64Array = extern struct {
    unnamed_0: union_unnamed_48 = __helpers.zeroes(union_unnamed_48),
    is_ok: @"bool" = false,
};
pub const OptionF64Array = struct_OptionF64Array;
pub const struct_DiplomatBoolView = extern struct {
    data: [*c]const @"bool" = null,
    len: usize = 0,
};
pub const DiplomatBoolView = struct_DiplomatBoolView;
pub const struct_DiplomatBoolViewMut = extern struct {
    data: [*c]@"bool" = null,
    len: usize = 0,
};
pub const DiplomatBoolViewMut = struct_DiplomatBoolViewMut;
pub const struct_DiplomatBoolArray = extern struct {
    data: [*c]const @"bool" = null,
    len: usize = 0,
};
pub const DiplomatBoolArray = struct_DiplomatBoolArray;
const union_unnamed_49 = extern union {
    ok: @"bool",
};
pub const struct_OptionBool = extern struct {
    unnamed_0: union_unnamed_49 = __helpers.zeroes(union_unnamed_49),
    is_ok: @"bool" = false,
};
pub const OptionBool = struct_OptionBool;
const union_unnamed_50 = extern union {
    ok: DiplomatBoolView,
};
pub const struct_OptionBoolView = extern struct {
    unnamed_0: union_unnamed_50 = __helpers.zeroes(union_unnamed_50),
    is_ok: @"bool" = false,
};
pub const OptionBoolView = struct_OptionBoolView;
const union_unnamed_51 = extern union {
    ok: DiplomatBoolViewMut,
};
pub const struct_OptionBoolViewMut = extern struct {
    unnamed_0: union_unnamed_51 = __helpers.zeroes(union_unnamed_51),
    is_ok: @"bool" = false,
};
pub const OptionBoolViewMut = struct_OptionBoolViewMut;
const union_unnamed_52 = extern union {
    ok: DiplomatBoolArray,
};
pub const struct_OptionBoolArray = extern struct {
    unnamed_0: union_unnamed_52 = __helpers.zeroes(union_unnamed_52),
    is_ok: @"bool" = false,
};
pub const OptionBoolArray = struct_OptionBoolArray;
pub const struct_DiplomatCharView = extern struct {
    data: [*c]const char32_t = null,
    len: usize = 0,
};
pub const DiplomatCharView = struct_DiplomatCharView;
pub const struct_DiplomatCharViewMut = extern struct {
    data: [*c]char32_t = null,
    len: usize = 0,
};
pub const DiplomatCharViewMut = struct_DiplomatCharViewMut;
pub const struct_DiplomatCharArray = extern struct {
    data: [*c]const char32_t = null,
    len: usize = 0,
};
pub const DiplomatCharArray = struct_DiplomatCharArray;
const union_unnamed_53 = extern union {
    ok: char32_t,
};
pub const struct_OptionChar = extern struct {
    unnamed_0: union_unnamed_53 = __helpers.zeroes(union_unnamed_53),
    is_ok: @"bool" = false,
};
pub const OptionChar = struct_OptionChar;
const union_unnamed_54 = extern union {
    ok: DiplomatCharView,
};
pub const struct_OptionCharView = extern struct {
    unnamed_0: union_unnamed_54 = __helpers.zeroes(union_unnamed_54),
    is_ok: @"bool" = false,
};
pub const OptionCharView = struct_OptionCharView;
const union_unnamed_55 = extern union {
    ok: DiplomatCharViewMut,
};
pub const struct_OptionCharViewMut = extern struct {
    unnamed_0: union_unnamed_55 = __helpers.zeroes(union_unnamed_55),
    is_ok: @"bool" = false,
};
pub const OptionCharViewMut = struct_OptionCharViewMut;
const union_unnamed_56 = extern union {
    ok: DiplomatCharArray,
};
pub const struct_OptionCharArray = extern struct {
    unnamed_0: union_unnamed_56 = __helpers.zeroes(union_unnamed_56),
    is_ok: @"bool" = false,
};
pub const OptionCharArray = struct_OptionCharArray;
pub const struct_DiplomatStringView = extern struct {
    data: [*c]const u8 = null,
    len: usize = 0,
    pub const temporal_AnyCalendarKind_get_for_str = __root.temporal_AnyCalendarKind_get_for_str;
    pub const temporal_AnyCalendarKind_parse_temporal_calendar_string = __root.temporal_AnyCalendarKind_parse_temporal_calendar_string;
    pub const temporal_Calendar_from_utf8 = __root.temporal_Calendar_from_utf8;
    pub const temporal_Duration_from_utf8 = __root.temporal_Duration_from_utf8;
    pub const temporal_Instant_from_utf8 = __root.temporal_Instant_from_utf8;
    pub const temporal_OwnedRelativeTo_from_utf8 = __root.temporal_OwnedRelativeTo_from_utf8;
    pub const temporal_OwnedRelativeTo_from_utf8_with_provider = __root.temporal_OwnedRelativeTo_from_utf8_with_provider;
    pub const temporal_ParsedDate_from_utf8 = __root.temporal_ParsedDate_from_utf8;
    pub const temporal_ParsedDate_year_month_from_utf8 = __root.temporal_ParsedDate_year_month_from_utf8;
    pub const temporal_ParsedDate_month_day_from_utf8 = __root.temporal_ParsedDate_month_day_from_utf8;
    pub const temporal_ParsedDateTime_from_utf8 = __root.temporal_ParsedDateTime_from_utf8;
    pub const temporal_ParsedZonedDateTime_from_utf8 = __root.temporal_ParsedZonedDateTime_from_utf8;
    pub const temporal_ParsedZonedDateTime_from_utf8_with_provider = __root.temporal_ParsedZonedDateTime_from_utf8_with_provider;
    pub const temporal_PlainDate_from_utf8 = __root.temporal_PlainDate_from_utf8;
    pub const temporal_PlainDateTime_from_utf8 = __root.temporal_PlainDateTime_from_utf8;
    pub const temporal_PlainMonthDay_from_utf8 = __root.temporal_PlainMonthDay_from_utf8;
    pub const temporal_PlainTime_from_utf8 = __root.temporal_PlainTime_from_utf8;
    pub const temporal_PlainYearMonth_from_utf8 = __root.temporal_PlainYearMonth_from_utf8;
    pub const temporal_TimeZone_try_from_identifier_str = __root.temporal_TimeZone_try_from_identifier_str;
    pub const temporal_TimeZone_try_from_identifier_str_with_provider = __root.temporal_TimeZone_try_from_identifier_str_with_provider;
    pub const temporal_TimeZone_try_from_offset_str = __root.temporal_TimeZone_try_from_offset_str;
    pub const temporal_TimeZone_try_from_str = __root.temporal_TimeZone_try_from_str;
    pub const temporal_TimeZone_try_from_str_with_provider = __root.temporal_TimeZone_try_from_str_with_provider;
    pub const temporal_ZonedDateTime_from_utf8 = __root.temporal_ZonedDateTime_from_utf8;
    pub const temporal_ZonedDateTime_from_utf8_with_provider = __root.temporal_ZonedDateTime_from_utf8_with_provider;
    pub const str = __root.temporal_AnyCalendarKind_get_for_str;
    pub const string = __root.temporal_AnyCalendarKind_parse_temporal_calendar_string;
    pub const utf8 = __root.temporal_Calendar_from_utf8;
    pub const provider = __root.temporal_OwnedRelativeTo_from_utf8_with_provider;
};
pub const DiplomatStringView = struct_DiplomatStringView;
pub const struct_DiplomatStringViewMut = extern struct {
    data: [*c]u8 = null,
    len: usize = 0,
};
pub const DiplomatStringViewMut = struct_DiplomatStringViewMut;
pub const struct_DiplomatStringArray = extern struct {
    data: [*c]const u8 = null,
    len: usize = 0,
};
pub const DiplomatStringArray = struct_DiplomatStringArray;
const union_unnamed_57 = extern union {
    ok: u8,
};
pub const struct_OptionString = extern struct {
    unnamed_0: union_unnamed_57 = __helpers.zeroes(union_unnamed_57),
    is_ok: @"bool" = false,
};
pub const OptionString = struct_OptionString;
const union_unnamed_58 = extern union {
    ok: DiplomatStringView,
};
pub const struct_OptionStringView = extern struct {
    unnamed_0: union_unnamed_58 = __helpers.zeroes(union_unnamed_58),
    is_ok: @"bool" = false,
};
pub const OptionStringView = struct_OptionStringView;
const union_unnamed_59 = extern union {
    ok: DiplomatStringViewMut,
};
pub const struct_OptionStringViewMut = extern struct {
    unnamed_0: union_unnamed_59 = __helpers.zeroes(union_unnamed_59),
    is_ok: @"bool" = false,
};
pub const OptionStringViewMut = struct_OptionStringViewMut;
const union_unnamed_60 = extern union {
    ok: DiplomatStringArray,
};
pub const struct_OptionStringArray = extern struct {
    unnamed_0: union_unnamed_60 = __helpers.zeroes(union_unnamed_60),
    is_ok: @"bool" = false,
};
pub const OptionStringArray = struct_OptionStringArray;
pub const struct_DiplomatString16View = extern struct {
    data: [*c]const char16_t = null,
    len: usize = 0,
    pub const temporal_Duration_from_utf16 = __root.temporal_Duration_from_utf16;
    pub const temporal_Instant_from_utf16 = __root.temporal_Instant_from_utf16;
    pub const temporal_OwnedRelativeTo_from_utf16 = __root.temporal_OwnedRelativeTo_from_utf16;
    pub const temporal_OwnedRelativeTo_from_utf16_with_provider = __root.temporal_OwnedRelativeTo_from_utf16_with_provider;
    pub const temporal_ParsedDate_from_utf16 = __root.temporal_ParsedDate_from_utf16;
    pub const temporal_ParsedDate_year_month_from_utf16 = __root.temporal_ParsedDate_year_month_from_utf16;
    pub const temporal_ParsedDate_month_day_from_utf16 = __root.temporal_ParsedDate_month_day_from_utf16;
    pub const temporal_ParsedDateTime_from_utf16 = __root.temporal_ParsedDateTime_from_utf16;
    pub const temporal_ParsedZonedDateTime_from_utf16 = __root.temporal_ParsedZonedDateTime_from_utf16;
    pub const temporal_ParsedZonedDateTime_from_utf16_with_provider = __root.temporal_ParsedZonedDateTime_from_utf16_with_provider;
    pub const temporal_PlainDate_from_utf16 = __root.temporal_PlainDate_from_utf16;
    pub const temporal_PlainDateTime_from_utf16 = __root.temporal_PlainDateTime_from_utf16;
    pub const temporal_PlainMonthDay_from_utf16 = __root.temporal_PlainMonthDay_from_utf16;
    pub const temporal_PlainTime_from_utf16 = __root.temporal_PlainTime_from_utf16;
    pub const temporal_PlainYearMonth_from_utf16 = __root.temporal_PlainYearMonth_from_utf16;
    pub const temporal_ZonedDateTime_from_utf16 = __root.temporal_ZonedDateTime_from_utf16;
    pub const temporal_ZonedDateTime_from_utf16_with_provider = __root.temporal_ZonedDateTime_from_utf16_with_provider;
    pub const utf16 = __root.temporal_Duration_from_utf16;
    pub const provider = __root.temporal_OwnedRelativeTo_from_utf16_with_provider;
};
pub const DiplomatString16View = struct_DiplomatString16View;
pub const struct_DiplomatString16ViewMut = extern struct {
    data: [*c]char16_t = null,
    len: usize = 0,
};
pub const DiplomatString16ViewMut = struct_DiplomatString16ViewMut;
pub const struct_DiplomatString16Array = extern struct {
    data: [*c]const char16_t = null,
    len: usize = 0,
};
pub const DiplomatString16Array = struct_DiplomatString16Array;
const union_unnamed_61 = extern union {
    ok: char16_t,
};
pub const struct_OptionString16 = extern struct {
    unnamed_0: union_unnamed_61 = __helpers.zeroes(union_unnamed_61),
    is_ok: @"bool" = false,
};
pub const OptionString16 = struct_OptionString16;
const union_unnamed_62 = extern union {
    ok: DiplomatString16View,
};
pub const struct_OptionString16View = extern struct {
    unnamed_0: union_unnamed_62 = __helpers.zeroes(union_unnamed_62),
    is_ok: @"bool" = false,
};
pub const OptionString16View = struct_OptionString16View;
const union_unnamed_63 = extern union {
    ok: DiplomatString16ViewMut,
};
pub const struct_OptionString16ViewMut = extern struct {
    unnamed_0: union_unnamed_63 = __helpers.zeroes(union_unnamed_63),
    is_ok: @"bool" = false,
};
pub const OptionString16ViewMut = struct_OptionString16ViewMut;
const union_unnamed_64 = extern union {
    ok: DiplomatString16Array,
};
pub const struct_OptionString16Array = extern struct {
    unnamed_0: union_unnamed_64 = __helpers.zeroes(union_unnamed_64),
    is_ok: @"bool" = false,
};
pub const OptionString16Array = struct_OptionString16Array;
pub const struct_DiplomatStringsView = extern struct {
    data: [*c]const DiplomatStringView = null,
    len: usize = 0,
};
pub const DiplomatStringsView = struct_DiplomatStringsView;
pub const struct_DiplomatStringsViewMut = extern struct {
    data: [*c]DiplomatStringView = null,
    len: usize = 0,
};
pub const DiplomatStringsViewMut = struct_DiplomatStringsViewMut;
pub const struct_DiplomatStringsArray = extern struct {
    data: [*c]const DiplomatStringView = null,
    len: usize = 0,
};
pub const DiplomatStringsArray = struct_DiplomatStringsArray;
const union_unnamed_65 = extern union {
    ok: DiplomatStringView,
};
pub const struct_OptionStrings = extern struct {
    unnamed_0: union_unnamed_65 = __helpers.zeroes(union_unnamed_65),
    is_ok: @"bool" = false,
};
pub const OptionStrings = struct_OptionStrings;
const union_unnamed_66 = extern union {
    ok: DiplomatStringsView,
};
pub const struct_OptionStringsView = extern struct {
    unnamed_0: union_unnamed_66 = __helpers.zeroes(union_unnamed_66),
    is_ok: @"bool" = false,
};
pub const OptionStringsView = struct_OptionStringsView;
const union_unnamed_67 = extern union {
    ok: DiplomatStringsViewMut,
};
pub const struct_OptionStringsViewMut = extern struct {
    unnamed_0: union_unnamed_67 = __helpers.zeroes(union_unnamed_67),
    is_ok: @"bool" = false,
};
pub const OptionStringsViewMut = struct_OptionStringsViewMut;
const union_unnamed_68 = extern union {
    ok: DiplomatStringsArray,
};
pub const struct_OptionStringsArray = extern struct {
    unnamed_0: union_unnamed_68 = __helpers.zeroes(union_unnamed_68),
    is_ok: @"bool" = false,
};
pub const OptionStringsArray = struct_OptionStringsArray;
pub const struct_DiplomatStrings16View = extern struct {
    data: [*c]const DiplomatString16View = null,
    len: usize = 0,
};
pub const DiplomatStrings16View = struct_DiplomatStrings16View;
pub const struct_DiplomatStrings16ViewMut = extern struct {
    data: [*c]DiplomatString16View = null,
    len: usize = 0,
};
pub const DiplomatStrings16ViewMut = struct_DiplomatStrings16ViewMut;
pub const struct_DiplomatStrings16Array = extern struct {
    data: [*c]const DiplomatString16View = null,
    len: usize = 0,
};
pub const DiplomatStrings16Array = struct_DiplomatStrings16Array;
const union_unnamed_69 = extern union {
    ok: DiplomatString16View,
};
pub const struct_OptionStrings16 = extern struct {
    unnamed_0: union_unnamed_69 = __helpers.zeroes(union_unnamed_69),
    is_ok: @"bool" = false,
};
pub const OptionStrings16 = struct_OptionStrings16;
const union_unnamed_70 = extern union {
    ok: DiplomatStrings16View,
};
pub const struct_OptionStrings16View = extern struct {
    unnamed_0: union_unnamed_70 = __helpers.zeroes(union_unnamed_70),
    is_ok: @"bool" = false,
};
pub const OptionStrings16View = struct_OptionStrings16View;
const union_unnamed_71 = extern union {
    ok: DiplomatStrings16ViewMut,
};
pub const struct_OptionStrings16ViewMut = extern struct {
    unnamed_0: union_unnamed_71 = __helpers.zeroes(union_unnamed_71),
    is_ok: @"bool" = false,
};
pub const OptionStrings16ViewMut = struct_OptionStrings16ViewMut;
const union_unnamed_72 = extern union {
    ok: DiplomatStrings16Array,
};
pub const struct_OptionStrings16Array = extern struct {
    unnamed_0: union_unnamed_72 = __helpers.zeroes(union_unnamed_72),
    is_ok: @"bool" = false,
};
pub const OptionStrings16Array = struct_OptionStrings16Array;
pub extern fn diplomat_array_write_create(buf: [*c]u8, buf_size: usize) DiplomatWrite;
pub extern fn diplomat_simple_write(buf: [*c]u8, buf_size: usize) DiplomatWrite;
pub extern fn diplomat_buffer_write_create(cap: usize) [*c]DiplomatWrite;
pub extern fn diplomat_buffer_write_get_bytes(t: [*c]DiplomatWrite) [*c]u8;
pub extern fn diplomat_buffer_write_len(t: [*c]DiplomatWrite) usize;
pub extern fn diplomat_buffer_write_destroy(t: [*c]DiplomatWrite) void;
pub const AnyCalendarKind_Iso: c_int = 0;
pub const AnyCalendarKind_Buddhist: c_int = 1;
pub const AnyCalendarKind_Chinese: c_int = 2;
pub const AnyCalendarKind_Coptic: c_int = 3;
pub const AnyCalendarKind_Dangi: c_int = 4;
pub const AnyCalendarKind_Ethiopian: c_int = 5;
pub const AnyCalendarKind_EthiopianAmeteAlem: c_int = 6;
pub const AnyCalendarKind_Gregorian: c_int = 7;
pub const AnyCalendarKind_Hebrew: c_int = 8;
pub const AnyCalendarKind_Indian: c_int = 9;
pub const AnyCalendarKind_HijriTabularTypeIIFriday: c_int = 10;
pub const AnyCalendarKind_HijriTabularTypeIIThursday: c_int = 11;
pub const AnyCalendarKind_HijriUmmAlQura: c_int = 12;
pub const AnyCalendarKind_Japanese: c_int = 13;
pub const AnyCalendarKind_JapaneseExtended: c_int = 14;
pub const AnyCalendarKind_Persian: c_int = 15;
pub const AnyCalendarKind_Roc: c_int = 16;
pub const enum_AnyCalendarKind = c_uint;
pub const AnyCalendarKind = enum_AnyCalendarKind;
const union_unnamed_73 = extern union {
    ok: AnyCalendarKind,
};
pub const struct_AnyCalendarKind_option = extern struct {
    unnamed_0: union_unnamed_73 = __helpers.zeroes(union_unnamed_73),
    is_ok: @"bool" = false,
};
pub const AnyCalendarKind_option = struct_AnyCalendarKind_option;
const union_unnamed_74 = extern union {
    ok: AnyCalendarKind,
};
pub const struct_temporal_AnyCalendarKind_get_for_str_result = extern struct {
    unnamed_0: union_unnamed_74 = __helpers.zeroes(union_unnamed_74),
    is_ok: @"bool" = false,
};
pub const temporal_AnyCalendarKind_get_for_str_result = struct_temporal_AnyCalendarKind_get_for_str_result;
pub extern fn temporal_AnyCalendarKind_get_for_str(s: DiplomatStringView) temporal_AnyCalendarKind_get_for_str_result;
const union_unnamed_75 = extern union {
    ok: AnyCalendarKind,
};
pub const struct_temporal_AnyCalendarKind_parse_temporal_calendar_string_result = extern struct {
    unnamed_0: union_unnamed_75 = __helpers.zeroes(union_unnamed_75),
    is_ok: @"bool" = false,
};
pub const temporal_AnyCalendarKind_parse_temporal_calendar_string_result = struct_temporal_AnyCalendarKind_parse_temporal_calendar_string_result;
pub extern fn temporal_AnyCalendarKind_parse_temporal_calendar_string(s: DiplomatStringView) temporal_AnyCalendarKind_parse_temporal_calendar_string_result;
pub const ErrorKind_Generic: c_int = 0;
pub const ErrorKind_Type: c_int = 1;
pub const ErrorKind_Range: c_int = 2;
pub const ErrorKind_Syntax: c_int = 3;
pub const ErrorKind_Assert: c_int = 4;
pub const enum_ErrorKind = c_uint;
pub const ErrorKind = enum_ErrorKind;
const union_unnamed_76 = extern union {
    ok: ErrorKind,
};
pub const struct_ErrorKind_option = extern struct {
    unnamed_0: union_unnamed_76 = __helpers.zeroes(union_unnamed_76),
    is_ok: @"bool" = false,
};
pub const ErrorKind_option = struct_ErrorKind_option;
pub const struct_TemporalError = extern struct {
    kind: ErrorKind = __helpers.zeroes(ErrorKind),
    msg: OptionStringView = __helpers.zeroes(OptionStringView),
};
pub const TemporalError = struct_TemporalError;
const union_unnamed_77 = extern union {
    ok: TemporalError,
};
pub const struct_TemporalError_option = extern struct {
    unnamed_0: union_unnamed_77 = __helpers.zeroes(union_unnamed_77),
    is_ok: @"bool" = false,
};
pub const TemporalError_option = struct_TemporalError_option;
pub const struct_Calendar = opaque {
    pub const temporal_Calendar_is_iso = __root.temporal_Calendar_is_iso;
    pub const temporal_Calendar_identifier = __root.temporal_Calendar_identifier;
    pub const temporal_Calendar_kind = __root.temporal_Calendar_kind;
    pub const temporal_Calendar_destroy = __root.temporal_Calendar_destroy;
    pub const iso = __root.temporal_Calendar_is_iso;
    pub const identifier = __root.temporal_Calendar_identifier;
    pub const kind = __root.temporal_Calendar_kind;
    pub const destroy = __root.temporal_Calendar_destroy;
};
pub const Calendar = struct_Calendar;
pub extern fn temporal_Calendar_try_new_constrain(kind: AnyCalendarKind) ?*Calendar;
const union_unnamed_78 = extern union {
    ok: ?*Calendar,
    err: TemporalError,
};
pub const struct_temporal_Calendar_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_78 = __helpers.zeroes(union_unnamed_78),
    is_ok: @"bool" = false,
};
pub const temporal_Calendar_from_utf8_result = struct_temporal_Calendar_from_utf8_result;
pub extern fn temporal_Calendar_from_utf8(s: DiplomatStringView) temporal_Calendar_from_utf8_result;
pub extern fn temporal_Calendar_is_iso(self: ?*const Calendar) @"bool";
pub extern fn temporal_Calendar_identifier(self: ?*const Calendar) DiplomatStringView;
pub extern fn temporal_Calendar_kind(self: ?*const Calendar) AnyCalendarKind;
pub extern fn temporal_Calendar_destroy(self: ?*Calendar) void;
pub const struct_PartialDuration = extern struct {
    years: OptionI64 = __helpers.zeroes(OptionI64),
    months: OptionI64 = __helpers.zeroes(OptionI64),
    weeks: OptionI64 = __helpers.zeroes(OptionI64),
    days: OptionI64 = __helpers.zeroes(OptionI64),
    hours: OptionI64 = __helpers.zeroes(OptionI64),
    minutes: OptionI64 = __helpers.zeroes(OptionI64),
    seconds: OptionI64 = __helpers.zeroes(OptionI64),
    milliseconds: OptionI64 = __helpers.zeroes(OptionI64),
    microseconds: OptionF64 = __helpers.zeroes(OptionF64),
    nanoseconds: OptionF64 = __helpers.zeroes(OptionF64),
    pub const temporal_Duration_from_partial_duration = __root.temporal_Duration_from_partial_duration;
    pub const duration = __root.temporal_Duration_from_partial_duration;
};
pub const PartialDuration = struct_PartialDuration;
const union_unnamed_79 = extern union {
    ok: PartialDuration,
};
pub const struct_PartialDuration_option = extern struct {
    unnamed_0: union_unnamed_79 = __helpers.zeroes(union_unnamed_79),
    is_ok: @"bool" = false,
};
pub const PartialDuration_option = struct_PartialDuration_option;
pub const struct_Provider = opaque {
    pub const temporal_TimeZone_utc_with_provider = __root.temporal_TimeZone_utc_with_provider;
    pub const provider = __root.temporal_TimeZone_utc_with_provider;
};
pub const Provider = struct_Provider;
pub const struct_PlainDate = opaque {
    pub const temporal_PlainDate_with = __root.temporal_PlainDate_with;
    pub const temporal_PlainDate_with_calendar = __root.temporal_PlainDate_with_calendar;
    pub const temporal_PlainDate_calendar = __root.temporal_PlainDate_calendar;
    pub const temporal_PlainDate_is_valid = __root.temporal_PlainDate_is_valid;
    pub const temporal_PlainDate_add = __root.temporal_PlainDate_add;
    pub const temporal_PlainDate_subtract = __root.temporal_PlainDate_subtract;
    pub const temporal_PlainDate_until = __root.temporal_PlainDate_until;
    pub const temporal_PlainDate_since = __root.temporal_PlainDate_since;
    pub const temporal_PlainDate_equals = __root.temporal_PlainDate_equals;
    pub const temporal_PlainDate_compare = __root.temporal_PlainDate_compare;
    pub const temporal_PlainDate_year = __root.temporal_PlainDate_year;
    pub const temporal_PlainDate_month = __root.temporal_PlainDate_month;
    pub const temporal_PlainDate_month_code = __root.temporal_PlainDate_month_code;
    pub const temporal_PlainDate_day = __root.temporal_PlainDate_day;
    pub const temporal_PlainDate_day_of_week = __root.temporal_PlainDate_day_of_week;
    pub const temporal_PlainDate_day_of_year = __root.temporal_PlainDate_day_of_year;
    pub const temporal_PlainDate_week_of_year = __root.temporal_PlainDate_week_of_year;
    pub const temporal_PlainDate_year_of_week = __root.temporal_PlainDate_year_of_week;
    pub const temporal_PlainDate_days_in_week = __root.temporal_PlainDate_days_in_week;
    pub const temporal_PlainDate_days_in_month = __root.temporal_PlainDate_days_in_month;
    pub const temporal_PlainDate_days_in_year = __root.temporal_PlainDate_days_in_year;
    pub const temporal_PlainDate_months_in_year = __root.temporal_PlainDate_months_in_year;
    pub const temporal_PlainDate_in_leap_year = __root.temporal_PlainDate_in_leap_year;
    pub const temporal_PlainDate_era = __root.temporal_PlainDate_era;
    pub const temporal_PlainDate_era_year = __root.temporal_PlainDate_era_year;
    pub const temporal_PlainDate_to_plain_date_time = __root.temporal_PlainDate_to_plain_date_time;
    pub const temporal_PlainDate_to_plain_month_day = __root.temporal_PlainDate_to_plain_month_day;
    pub const temporal_PlainDate_to_plain_year_month = __root.temporal_PlainDate_to_plain_year_month;
    pub const temporal_PlainDate_to_zoned_date_time = __root.temporal_PlainDate_to_zoned_date_time;
    pub const temporal_PlainDate_to_zoned_date_time_with_provider = __root.temporal_PlainDate_to_zoned_date_time_with_provider;
    pub const temporal_PlainDate_epoch_ms_for_utc = __root.temporal_PlainDate_epoch_ms_for_utc;
    pub const temporal_PlainDate_to_ixdtf_string = __root.temporal_PlainDate_to_ixdtf_string;
    pub const temporal_PlainDate_clone = __root.temporal_PlainDate_clone;
    pub const temporal_PlainDate_destroy = __root.temporal_PlainDate_destroy;
    pub const with = __root.temporal_PlainDate_with;
    pub const calendar = __root.temporal_PlainDate_with_calendar;
    pub const valid = __root.temporal_PlainDate_is_valid;
    pub const add = __root.temporal_PlainDate_add;
    pub const subtract = __root.temporal_PlainDate_subtract;
    pub const until = __root.temporal_PlainDate_until;
    pub const since = __root.temporal_PlainDate_since;
    pub const equals = __root.temporal_PlainDate_equals;
    pub const compare = __root.temporal_PlainDate_compare;
    pub const year = __root.temporal_PlainDate_year;
    pub const month = __root.temporal_PlainDate_month;
    pub const code = __root.temporal_PlainDate_month_code;
    pub const day = __root.temporal_PlainDate_day;
    pub const week = __root.temporal_PlainDate_day_of_week;
    pub const era = __root.temporal_PlainDate_era;
    pub const time = __root.temporal_PlainDate_to_plain_date_time;
    pub const provider = __root.temporal_PlainDate_to_zoned_date_time_with_provider;
    pub const utc = __root.temporal_PlainDate_epoch_ms_for_utc;
    pub const string = __root.temporal_PlainDate_to_ixdtf_string;
    pub const clone = __root.temporal_PlainDate_clone;
    pub const destroy = __root.temporal_PlainDate_destroy;
};
pub const PlainDate = struct_PlainDate;
pub const struct_ZonedDateTime = opaque {
    pub const temporal_ZonedDateTime_epoch_milliseconds = __root.temporal_ZonedDateTime_epoch_milliseconds;
    pub const temporal_ZonedDateTime_epoch_nanoseconds = __root.temporal_ZonedDateTime_epoch_nanoseconds;
    pub const temporal_ZonedDateTime_offset_nanoseconds = __root.temporal_ZonedDateTime_offset_nanoseconds;
    pub const temporal_ZonedDateTime_to_instant = __root.temporal_ZonedDateTime_to_instant;
    pub const temporal_ZonedDateTime_with = __root.temporal_ZonedDateTime_with;
    pub const temporal_ZonedDateTime_with_with_provider = __root.temporal_ZonedDateTime_with_with_provider;
    pub const temporal_ZonedDateTime_with_timezone = __root.temporal_ZonedDateTime_with_timezone;
    pub const temporal_ZonedDateTime_with_timezone_with_provider = __root.temporal_ZonedDateTime_with_timezone_with_provider;
    pub const temporal_ZonedDateTime_timezone = __root.temporal_ZonedDateTime_timezone;
    pub const temporal_ZonedDateTime_compare_instant = __root.temporal_ZonedDateTime_compare_instant;
    pub const temporal_ZonedDateTime_equals = __root.temporal_ZonedDateTime_equals;
    pub const temporal_ZonedDateTime_equals_with_provider = __root.temporal_ZonedDateTime_equals_with_provider;
    pub const temporal_ZonedDateTime_offset = __root.temporal_ZonedDateTime_offset;
    pub const temporal_ZonedDateTime_start_of_day = __root.temporal_ZonedDateTime_start_of_day;
    pub const temporal_ZonedDateTime_start_of_day_with_provider = __root.temporal_ZonedDateTime_start_of_day_with_provider;
    pub const temporal_ZonedDateTime_get_time_zone_transition = __root.temporal_ZonedDateTime_get_time_zone_transition;
    pub const temporal_ZonedDateTime_get_time_zone_transition_with_provider = __root.temporal_ZonedDateTime_get_time_zone_transition_with_provider;
    pub const temporal_ZonedDateTime_hours_in_day = __root.temporal_ZonedDateTime_hours_in_day;
    pub const temporal_ZonedDateTime_hours_in_day_with_provider = __root.temporal_ZonedDateTime_hours_in_day_with_provider;
    pub const temporal_ZonedDateTime_to_plain_datetime = __root.temporal_ZonedDateTime_to_plain_datetime;
    pub const temporal_ZonedDateTime_to_plain_date = __root.temporal_ZonedDateTime_to_plain_date;
    pub const temporal_ZonedDateTime_to_plain_time = __root.temporal_ZonedDateTime_to_plain_time;
    pub const temporal_ZonedDateTime_to_ixdtf_string = __root.temporal_ZonedDateTime_to_ixdtf_string;
    pub const temporal_ZonedDateTime_to_ixdtf_string_with_provider = __root.temporal_ZonedDateTime_to_ixdtf_string_with_provider;
    pub const temporal_ZonedDateTime_with_calendar = __root.temporal_ZonedDateTime_with_calendar;
    pub const temporal_ZonedDateTime_with_plain_time = __root.temporal_ZonedDateTime_with_plain_time;
    pub const temporal_ZonedDateTime_with_plain_time_and_provider = __root.temporal_ZonedDateTime_with_plain_time_and_provider;
    pub const temporal_ZonedDateTime_add = __root.temporal_ZonedDateTime_add;
    pub const temporal_ZonedDateTime_add_with_provider = __root.temporal_ZonedDateTime_add_with_provider;
    pub const temporal_ZonedDateTime_subtract = __root.temporal_ZonedDateTime_subtract;
    pub const temporal_ZonedDateTime_subtract_with_provider = __root.temporal_ZonedDateTime_subtract_with_provider;
    pub const temporal_ZonedDateTime_until = __root.temporal_ZonedDateTime_until;
    pub const temporal_ZonedDateTime_until_with_provider = __root.temporal_ZonedDateTime_until_with_provider;
    pub const temporal_ZonedDateTime_since = __root.temporal_ZonedDateTime_since;
    pub const temporal_ZonedDateTime_since_with_provider = __root.temporal_ZonedDateTime_since_with_provider;
    pub const temporal_ZonedDateTime_round = __root.temporal_ZonedDateTime_round;
    pub const temporal_ZonedDateTime_round_with_provider = __root.temporal_ZonedDateTime_round_with_provider;
    pub const temporal_ZonedDateTime_hour = __root.temporal_ZonedDateTime_hour;
    pub const temporal_ZonedDateTime_minute = __root.temporal_ZonedDateTime_minute;
    pub const temporal_ZonedDateTime_second = __root.temporal_ZonedDateTime_second;
    pub const temporal_ZonedDateTime_millisecond = __root.temporal_ZonedDateTime_millisecond;
    pub const temporal_ZonedDateTime_microsecond = __root.temporal_ZonedDateTime_microsecond;
    pub const temporal_ZonedDateTime_nanosecond = __root.temporal_ZonedDateTime_nanosecond;
    pub const temporal_ZonedDateTime_calendar = __root.temporal_ZonedDateTime_calendar;
    pub const temporal_ZonedDateTime_year = __root.temporal_ZonedDateTime_year;
    pub const temporal_ZonedDateTime_month = __root.temporal_ZonedDateTime_month;
    pub const temporal_ZonedDateTime_month_code = __root.temporal_ZonedDateTime_month_code;
    pub const temporal_ZonedDateTime_day = __root.temporal_ZonedDateTime_day;
    pub const temporal_ZonedDateTime_day_of_week = __root.temporal_ZonedDateTime_day_of_week;
    pub const temporal_ZonedDateTime_day_of_year = __root.temporal_ZonedDateTime_day_of_year;
    pub const temporal_ZonedDateTime_week_of_year = __root.temporal_ZonedDateTime_week_of_year;
    pub const temporal_ZonedDateTime_year_of_week = __root.temporal_ZonedDateTime_year_of_week;
    pub const temporal_ZonedDateTime_days_in_week = __root.temporal_ZonedDateTime_days_in_week;
    pub const temporal_ZonedDateTime_days_in_month = __root.temporal_ZonedDateTime_days_in_month;
    pub const temporal_ZonedDateTime_days_in_year = __root.temporal_ZonedDateTime_days_in_year;
    pub const temporal_ZonedDateTime_months_in_year = __root.temporal_ZonedDateTime_months_in_year;
    pub const temporal_ZonedDateTime_in_leap_year = __root.temporal_ZonedDateTime_in_leap_year;
    pub const temporal_ZonedDateTime_era = __root.temporal_ZonedDateTime_era;
    pub const temporal_ZonedDateTime_era_year = __root.temporal_ZonedDateTime_era_year;
    pub const temporal_ZonedDateTime_clone = __root.temporal_ZonedDateTime_clone;
    pub const temporal_ZonedDateTime_destroy = __root.temporal_ZonedDateTime_destroy;
    pub const milliseconds = __root.temporal_ZonedDateTime_epoch_milliseconds;
    pub const nanoseconds = __root.temporal_ZonedDateTime_epoch_nanoseconds;
    pub const instant = __root.temporal_ZonedDateTime_to_instant;
    pub const with = __root.temporal_ZonedDateTime_with;
    pub const provider = __root.temporal_ZonedDateTime_with_with_provider;
    pub const timezone = __root.temporal_ZonedDateTime_with_timezone;
    pub const equals = __root.temporal_ZonedDateTime_equals;
    pub const offset = __root.temporal_ZonedDateTime_offset;
    pub const day = __root.temporal_ZonedDateTime_start_of_day;
    pub const transition = __root.temporal_ZonedDateTime_get_time_zone_transition;
    pub const datetime = __root.temporal_ZonedDateTime_to_plain_datetime;
    pub const date = __root.temporal_ZonedDateTime_to_plain_date;
    pub const time = __root.temporal_ZonedDateTime_to_plain_time;
    pub const string = __root.temporal_ZonedDateTime_to_ixdtf_string;
    pub const calendar = __root.temporal_ZonedDateTime_with_calendar;
    pub const add = __root.temporal_ZonedDateTime_add;
    pub const subtract = __root.temporal_ZonedDateTime_subtract;
    pub const until = __root.temporal_ZonedDateTime_until;
    pub const since = __root.temporal_ZonedDateTime_since;
    pub const round = __root.temporal_ZonedDateTime_round;
    pub const hour = __root.temporal_ZonedDateTime_hour;
    pub const minute = __root.temporal_ZonedDateTime_minute;
    pub const second = __root.temporal_ZonedDateTime_second;
    pub const millisecond = __root.temporal_ZonedDateTime_millisecond;
    pub const microsecond = __root.temporal_ZonedDateTime_microsecond;
    pub const nanosecond = __root.temporal_ZonedDateTime_nanosecond;
    pub const year = __root.temporal_ZonedDateTime_year;
    pub const month = __root.temporal_ZonedDateTime_month;
    pub const code = __root.temporal_ZonedDateTime_month_code;
    pub const week = __root.temporal_ZonedDateTime_day_of_week;
    pub const era = __root.temporal_ZonedDateTime_era;
    pub const clone = __root.temporal_ZonedDateTime_clone;
    pub const destroy = __root.temporal_ZonedDateTime_destroy;
};
pub const ZonedDateTime = struct_ZonedDateTime;
pub const struct_RelativeTo = extern struct {
    date: ?*const PlainDate = null,
    zoned: ?*const ZonedDateTime = null,
};
pub const RelativeTo = struct_RelativeTo;
const union_unnamed_80 = extern union {
    ok: RelativeTo,
};
pub const struct_RelativeTo_option = extern struct {
    unnamed_0: union_unnamed_80 = __helpers.zeroes(union_unnamed_80),
    is_ok: @"bool" = false,
};
pub const RelativeTo_option = struct_RelativeTo_option;
pub const RoundingMode_Ceil: c_int = 0;
pub const RoundingMode_Floor: c_int = 1;
pub const RoundingMode_Expand: c_int = 2;
pub const RoundingMode_Trunc: c_int = 3;
pub const RoundingMode_HalfCeil: c_int = 4;
pub const RoundingMode_HalfFloor: c_int = 5;
pub const RoundingMode_HalfExpand: c_int = 6;
pub const RoundingMode_HalfTrunc: c_int = 7;
pub const RoundingMode_HalfEven: c_int = 8;
pub const enum_RoundingMode = c_uint;
pub const RoundingMode = enum_RoundingMode;
const union_unnamed_81 = extern union {
    ok: RoundingMode,
};
pub const struct_RoundingMode_option = extern struct {
    unnamed_0: union_unnamed_81 = __helpers.zeroes(union_unnamed_81),
    is_ok: @"bool" = false,
};
pub const RoundingMode_option = struct_RoundingMode_option;
pub const Unit_Auto: c_int = 0;
pub const Unit_Nanosecond: c_int = 1;
pub const Unit_Microsecond: c_int = 2;
pub const Unit_Millisecond: c_int = 3;
pub const Unit_Second: c_int = 4;
pub const Unit_Minute: c_int = 5;
pub const Unit_Hour: c_int = 6;
pub const Unit_Day: c_int = 7;
pub const Unit_Week: c_int = 8;
pub const Unit_Month: c_int = 9;
pub const Unit_Year: c_int = 10;
pub const enum_Unit = c_uint;
pub const Unit = enum_Unit;
const union_unnamed_82 = extern union {
    ok: Unit,
};
pub const struct_Unit_option = extern struct {
    unnamed_0: union_unnamed_82 = __helpers.zeroes(union_unnamed_82),
    is_ok: @"bool" = false,
};
pub const Unit_option = struct_Unit_option;
pub const struct_RoundingOptions = extern struct {
    largest_unit: Unit_option = __helpers.zeroes(Unit_option),
    smallest_unit: Unit_option = __helpers.zeroes(Unit_option),
    rounding_mode: RoundingMode_option = __helpers.zeroes(RoundingMode_option),
    increment: OptionU32 = __helpers.zeroes(OptionU32),
};
pub const RoundingOptions = struct_RoundingOptions;
const union_unnamed_83 = extern union {
    ok: RoundingOptions,
};
pub const struct_RoundingOptions_option = extern struct {
    unnamed_0: union_unnamed_83 = __helpers.zeroes(union_unnamed_83),
    is_ok: @"bool" = false,
};
pub const RoundingOptions_option = struct_RoundingOptions_option;
pub const Sign_Positive: c_int = 1;
pub const Sign_Zero: c_int = 0;
pub const Sign_Negative: c_int = -1;
pub const enum_Sign = c_int;
pub const Sign = enum_Sign;
const union_unnamed_84 = extern union {
    ok: Sign,
};
pub const struct_Sign_option = extern struct {
    unnamed_0: union_unnamed_84 = __helpers.zeroes(union_unnamed_84),
    is_ok: @"bool" = false,
};
pub const Sign_option = struct_Sign_option;
pub const struct_Precision = extern struct {
    is_minute: @"bool" = false,
    precision: OptionU8 = __helpers.zeroes(OptionU8),
};
pub const Precision = struct_Precision;
const union_unnamed_85 = extern union {
    ok: Precision,
};
pub const struct_Precision_option = extern struct {
    unnamed_0: union_unnamed_85 = __helpers.zeroes(union_unnamed_85),
    is_ok: @"bool" = false,
};
pub const Precision_option = struct_Precision_option;
pub const struct_ToStringRoundingOptions = extern struct {
    precision: Precision = __helpers.zeroes(Precision),
    smallest_unit: Unit_option = __helpers.zeroes(Unit_option),
    rounding_mode: RoundingMode_option = __helpers.zeroes(RoundingMode_option),
};
pub const ToStringRoundingOptions = struct_ToStringRoundingOptions;
const union_unnamed_86 = extern union {
    ok: ToStringRoundingOptions,
};
pub const struct_ToStringRoundingOptions_option = extern struct {
    unnamed_0: union_unnamed_86 = __helpers.zeroes(union_unnamed_86),
    is_ok: @"bool" = false,
};
pub const ToStringRoundingOptions_option = struct_ToStringRoundingOptions_option;
pub const struct_Duration = opaque {
    pub const temporal_Duration_is_time_within_range = __root.temporal_Duration_is_time_within_range;
    pub const temporal_Duration_years = __root.temporal_Duration_years;
    pub const temporal_Duration_months = __root.temporal_Duration_months;
    pub const temporal_Duration_weeks = __root.temporal_Duration_weeks;
    pub const temporal_Duration_days = __root.temporal_Duration_days;
    pub const temporal_Duration_hours = __root.temporal_Duration_hours;
    pub const temporal_Duration_minutes = __root.temporal_Duration_minutes;
    pub const temporal_Duration_seconds = __root.temporal_Duration_seconds;
    pub const temporal_Duration_milliseconds = __root.temporal_Duration_milliseconds;
    pub const temporal_Duration_microseconds = __root.temporal_Duration_microseconds;
    pub const temporal_Duration_nanoseconds = __root.temporal_Duration_nanoseconds;
    pub const temporal_Duration_sign = __root.temporal_Duration_sign;
    pub const temporal_Duration_is_zero = __root.temporal_Duration_is_zero;
    pub const temporal_Duration_abs = __root.temporal_Duration_abs;
    pub const temporal_Duration_negated = __root.temporal_Duration_negated;
    pub const temporal_Duration_add = __root.temporal_Duration_add;
    pub const temporal_Duration_subtract = __root.temporal_Duration_subtract;
    pub const temporal_Duration_to_string = __root.temporal_Duration_to_string;
    pub const temporal_Duration_round = __root.temporal_Duration_round;
    pub const temporal_Duration_round_with_provider = __root.temporal_Duration_round_with_provider;
    pub const temporal_Duration_compare = __root.temporal_Duration_compare;
    pub const temporal_Duration_compare_with_provider = __root.temporal_Duration_compare_with_provider;
    pub const temporal_Duration_total = __root.temporal_Duration_total;
    pub const temporal_Duration_total_with_provider = __root.temporal_Duration_total_with_provider;
    pub const temporal_Duration_clone = __root.temporal_Duration_clone;
    pub const temporal_Duration_destroy = __root.temporal_Duration_destroy;
    pub const range = __root.temporal_Duration_is_time_within_range;
    pub const years = __root.temporal_Duration_years;
    pub const months = __root.temporal_Duration_months;
    pub const weeks = __root.temporal_Duration_weeks;
    pub const days = __root.temporal_Duration_days;
    pub const hours = __root.temporal_Duration_hours;
    pub const minutes = __root.temporal_Duration_minutes;
    pub const seconds = __root.temporal_Duration_seconds;
    pub const milliseconds = __root.temporal_Duration_milliseconds;
    pub const microseconds = __root.temporal_Duration_microseconds;
    pub const nanoseconds = __root.temporal_Duration_nanoseconds;
    pub const sign = __root.temporal_Duration_sign;
    pub const zero = __root.temporal_Duration_is_zero;
    pub const abs = __root.temporal_Duration_abs;
    pub const negated = __root.temporal_Duration_negated;
    pub const add = __root.temporal_Duration_add;
    pub const subtract = __root.temporal_Duration_subtract;
    pub const string = __root.temporal_Duration_to_string;
    pub const round = __root.temporal_Duration_round;
    pub const provider = __root.temporal_Duration_round_with_provider;
    pub const compare = __root.temporal_Duration_compare;
    pub const total = __root.temporal_Duration_total;
    pub const clone = __root.temporal_Duration_clone;
    pub const destroy = __root.temporal_Duration_destroy;
};
pub const Duration = struct_Duration;
const union_unnamed_87 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_create_result = extern struct {
    unnamed_0: union_unnamed_87 = __helpers.zeroes(union_unnamed_87),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_create_result = struct_temporal_Duration_create_result;
pub extern fn temporal_Duration_create(years: i64, months: i64, weeks: i64, days: i64, hours: i64, minutes: i64, seconds: i64, milliseconds: i64, microseconds: f64, nanoseconds: f64) temporal_Duration_create_result;
const union_unnamed_88 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_try_new_result = extern struct {
    unnamed_0: union_unnamed_88 = __helpers.zeroes(union_unnamed_88),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_try_new_result = struct_temporal_Duration_try_new_result;
pub extern fn temporal_Duration_try_new(years: i64, months: i64, weeks: i64, days: i64, hours: i64, minutes: i64, seconds: i64, milliseconds: i64, microseconds: f64, nanoseconds: f64) temporal_Duration_try_new_result;
const union_unnamed_89 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_from_partial_duration_result = extern struct {
    unnamed_0: union_unnamed_89 = __helpers.zeroes(union_unnamed_89),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_from_partial_duration_result = struct_temporal_Duration_from_partial_duration_result;
pub extern fn temporal_Duration_from_partial_duration(partial: PartialDuration) temporal_Duration_from_partial_duration_result;
const union_unnamed_90 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_90 = __helpers.zeroes(union_unnamed_90),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_from_utf8_result = struct_temporal_Duration_from_utf8_result;
pub extern fn temporal_Duration_from_utf8(s: DiplomatStringView) temporal_Duration_from_utf8_result;
const union_unnamed_91 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_91 = __helpers.zeroes(union_unnamed_91),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_from_utf16_result = struct_temporal_Duration_from_utf16_result;
pub extern fn temporal_Duration_from_utf16(s: DiplomatString16View) temporal_Duration_from_utf16_result;
pub extern fn temporal_Duration_is_time_within_range(self: ?*const Duration) @"bool";
pub extern fn temporal_Duration_years(self: ?*const Duration) i64;
pub extern fn temporal_Duration_months(self: ?*const Duration) i64;
pub extern fn temporal_Duration_weeks(self: ?*const Duration) i64;
pub extern fn temporal_Duration_days(self: ?*const Duration) i64;
pub extern fn temporal_Duration_hours(self: ?*const Duration) i64;
pub extern fn temporal_Duration_minutes(self: ?*const Duration) i64;
pub extern fn temporal_Duration_seconds(self: ?*const Duration) i64;
pub extern fn temporal_Duration_milliseconds(self: ?*const Duration) i64;
pub extern fn temporal_Duration_microseconds(self: ?*const Duration) f64;
pub extern fn temporal_Duration_nanoseconds(self: ?*const Duration) f64;
pub extern fn temporal_Duration_sign(self: ?*const Duration) Sign;
pub extern fn temporal_Duration_is_zero(self: ?*const Duration) @"bool";
pub extern fn temporal_Duration_abs(self: ?*const Duration) ?*Duration;
pub extern fn temporal_Duration_negated(self: ?*const Duration) ?*Duration;
const union_unnamed_92 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_add_result = extern struct {
    unnamed_0: union_unnamed_92 = __helpers.zeroes(union_unnamed_92),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_add_result = struct_temporal_Duration_add_result;
pub extern fn temporal_Duration_add(self: ?*const Duration, other: ?*const Duration) temporal_Duration_add_result;
const union_unnamed_93 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_subtract_result = extern struct {
    unnamed_0: union_unnamed_93 = __helpers.zeroes(union_unnamed_93),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_subtract_result = struct_temporal_Duration_subtract_result;
pub extern fn temporal_Duration_subtract(self: ?*const Duration, other: ?*const Duration) temporal_Duration_subtract_result;
const union_unnamed_94 = extern union {
    err: TemporalError,
};
pub const struct_temporal_Duration_to_string_result = extern struct {
    unnamed_0: union_unnamed_94 = __helpers.zeroes(union_unnamed_94),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_to_string_result = struct_temporal_Duration_to_string_result;
pub extern fn temporal_Duration_to_string(self: ?*const Duration, options: ToStringRoundingOptions, write: [*c]DiplomatWrite) temporal_Duration_to_string_result;
const union_unnamed_95 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_round_result = extern struct {
    unnamed_0: union_unnamed_95 = __helpers.zeroes(union_unnamed_95),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_round_result = struct_temporal_Duration_round_result;
pub extern fn temporal_Duration_round(self: ?*const Duration, options: RoundingOptions, relative_to: RelativeTo) temporal_Duration_round_result;
const union_unnamed_96 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Duration_round_with_provider_result = extern struct {
    unnamed_0: union_unnamed_96 = __helpers.zeroes(union_unnamed_96),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_round_with_provider_result = struct_temporal_Duration_round_with_provider_result;
pub extern fn temporal_Duration_round_with_provider(self: ?*const Duration, options: RoundingOptions, relative_to: RelativeTo, p: ?*const Provider) temporal_Duration_round_with_provider_result;
const union_unnamed_97 = extern union {
    ok: i8,
    err: TemporalError,
};
pub const struct_temporal_Duration_compare_result = extern struct {
    unnamed_0: union_unnamed_97 = __helpers.zeroes(union_unnamed_97),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_compare_result = struct_temporal_Duration_compare_result;
pub extern fn temporal_Duration_compare(self: ?*const Duration, other: ?*const Duration, relative_to: RelativeTo) temporal_Duration_compare_result;
const union_unnamed_98 = extern union {
    ok: i8,
    err: TemporalError,
};
pub const struct_temporal_Duration_compare_with_provider_result = extern struct {
    unnamed_0: union_unnamed_98 = __helpers.zeroes(union_unnamed_98),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_compare_with_provider_result = struct_temporal_Duration_compare_with_provider_result;
pub extern fn temporal_Duration_compare_with_provider(self: ?*const Duration, other: ?*const Duration, relative_to: RelativeTo, p: ?*const Provider) temporal_Duration_compare_with_provider_result;
const union_unnamed_99 = extern union {
    ok: f64,
    err: TemporalError,
};
pub const struct_temporal_Duration_total_result = extern struct {
    unnamed_0: union_unnamed_99 = __helpers.zeroes(union_unnamed_99),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_total_result = struct_temporal_Duration_total_result;
pub extern fn temporal_Duration_total(self: ?*const Duration, unit: Unit, relative_to: RelativeTo) temporal_Duration_total_result;
const union_unnamed_100 = extern union {
    ok: f64,
    err: TemporalError,
};
pub const struct_temporal_Duration_total_with_provider_result = extern struct {
    unnamed_0: union_unnamed_100 = __helpers.zeroes(union_unnamed_100),
    is_ok: @"bool" = false,
};
pub const temporal_Duration_total_with_provider_result = struct_temporal_Duration_total_with_provider_result;
pub extern fn temporal_Duration_total_with_provider(self: ?*const Duration, unit: Unit, relative_to: RelativeTo, p: ?*const Provider) temporal_Duration_total_with_provider_result;
pub extern fn temporal_Duration_clone(self: ?*const Duration) ?*Duration;
pub extern fn temporal_Duration_destroy(self: ?*Duration) void;
pub const struct_I128Nanoseconds = extern struct {
    high: u64 = 0,
    low: u64 = 0,
    pub const temporal_I128Nanoseconds_is_valid = __root.temporal_I128Nanoseconds_is_valid;
    pub const temporal_Instant_try_new = __root.temporal_Instant_try_new;
    pub const temporal_PlainDate_from_epoch_nanoseconds = __root.temporal_PlainDate_from_epoch_nanoseconds;
    pub const temporal_PlainDate_from_epoch_nanoseconds_with_provider = __root.temporal_PlainDate_from_epoch_nanoseconds_with_provider;
    pub const temporal_PlainDateTime_from_epoch_nanoseconds = __root.temporal_PlainDateTime_from_epoch_nanoseconds;
    pub const temporal_PlainDateTime_from_epoch_nanoseconds_with_provider = __root.temporal_PlainDateTime_from_epoch_nanoseconds_with_provider;
    pub const temporal_PlainTime_from_epoch_nanoseconds = __root.temporal_PlainTime_from_epoch_nanoseconds;
    pub const temporal_PlainTime_from_epoch_nanoseconds_with_provider = __root.temporal_PlainTime_from_epoch_nanoseconds_with_provider;
    pub const temporal_ZonedDateTime_try_new = __root.temporal_ZonedDateTime_try_new;
    pub const temporal_ZonedDateTime_try_new_with_provider = __root.temporal_ZonedDateTime_try_new_with_provider;
    pub const temporal_ZonedDateTime_from_epoch_nanoseconds = __root.temporal_ZonedDateTime_from_epoch_nanoseconds;
    pub const temporal_ZonedDateTime_from_epoch_nanoseconds_with_provider = __root.temporal_ZonedDateTime_from_epoch_nanoseconds_with_provider;
    pub const valid = __root.temporal_I128Nanoseconds_is_valid;
    pub const new = __root.temporal_Instant_try_new;
    pub const nanoseconds = __root.temporal_PlainDate_from_epoch_nanoseconds;
    pub const provider = __root.temporal_PlainDate_from_epoch_nanoseconds_with_provider;
};
pub const I128Nanoseconds = struct_I128Nanoseconds;
const union_unnamed_101 = extern union {
    ok: I128Nanoseconds,
};
pub const struct_I128Nanoseconds_option = extern struct {
    unnamed_0: union_unnamed_101 = __helpers.zeroes(union_unnamed_101),
    is_ok: @"bool" = false,
};
pub const I128Nanoseconds_option = struct_I128Nanoseconds_option;
pub extern fn temporal_I128Nanoseconds_is_valid(self: I128Nanoseconds) @"bool";
pub const struct_DifferenceSettings = extern struct {
    largest_unit: Unit_option = __helpers.zeroes(Unit_option),
    smallest_unit: Unit_option = __helpers.zeroes(Unit_option),
    rounding_mode: RoundingMode_option = __helpers.zeroes(RoundingMode_option),
    increment: OptionU32 = __helpers.zeroes(OptionU32),
};
pub const DifferenceSettings = struct_DifferenceSettings;
const union_unnamed_102 = extern union {
    ok: DifferenceSettings,
};
pub const struct_DifferenceSettings_option = extern struct {
    unnamed_0: union_unnamed_102 = __helpers.zeroes(union_unnamed_102),
    is_ok: @"bool" = false,
};
pub const DifferenceSettings_option = struct_DifferenceSettings_option;
pub const struct_TimeZone = extern struct {
    offset_minutes: i16 = 0,
    resolved_id: usize = 0,
    normalized_id: usize = 0,
    is_iana_id: @"bool" = false,
    pub const temporal_TimeZone_identifier = __root.temporal_TimeZone_identifier;
    pub const temporal_TimeZone_identifier_with_provider = __root.temporal_TimeZone_identifier_with_provider;
    pub const temporal_TimeZone_primary_identifier = __root.temporal_TimeZone_primary_identifier;
    pub const temporal_TimeZone_primary_identifier_with_provider = __root.temporal_TimeZone_primary_identifier_with_provider;
    pub const identifier = __root.temporal_TimeZone_identifier;
    pub const provider = __root.temporal_TimeZone_identifier_with_provider;
};
pub const TimeZone = struct_TimeZone;
const union_unnamed_103 = extern union {
    ok: TimeZone,
};
pub const struct_TimeZone_option = extern struct {
    unnamed_0: union_unnamed_103 = __helpers.zeroes(union_unnamed_103),
    is_ok: @"bool" = false,
};
pub const TimeZone_option = struct_TimeZone_option;
pub const struct_Instant = opaque {
    pub const temporal_Instant_add = __root.temporal_Instant_add;
    pub const temporal_Instant_subtract = __root.temporal_Instant_subtract;
    pub const temporal_Instant_since = __root.temporal_Instant_since;
    pub const temporal_Instant_until = __root.temporal_Instant_until;
    pub const temporal_Instant_round = __root.temporal_Instant_round;
    pub const temporal_Instant_compare = __root.temporal_Instant_compare;
    pub const temporal_Instant_equals = __root.temporal_Instant_equals;
    pub const temporal_Instant_epoch_milliseconds = __root.temporal_Instant_epoch_milliseconds;
    pub const temporal_Instant_epoch_nanoseconds = __root.temporal_Instant_epoch_nanoseconds;
    pub const temporal_Instant_to_ixdtf_string_with_compiled_data = __root.temporal_Instant_to_ixdtf_string_with_compiled_data;
    pub const temporal_Instant_to_ixdtf_string_with_provider = __root.temporal_Instant_to_ixdtf_string_with_provider;
    pub const temporal_Instant_to_zoned_date_time_iso = __root.temporal_Instant_to_zoned_date_time_iso;
    pub const temporal_Instant_to_zoned_date_time_iso_with_provider = __root.temporal_Instant_to_zoned_date_time_iso_with_provider;
    pub const temporal_Instant_clone = __root.temporal_Instant_clone;
    pub const temporal_Instant_destroy = __root.temporal_Instant_destroy;
    pub const add = __root.temporal_Instant_add;
    pub const subtract = __root.temporal_Instant_subtract;
    pub const since = __root.temporal_Instant_since;
    pub const until = __root.temporal_Instant_until;
    pub const round = __root.temporal_Instant_round;
    pub const compare = __root.temporal_Instant_compare;
    pub const equals = __root.temporal_Instant_equals;
    pub const milliseconds = __root.temporal_Instant_epoch_milliseconds;
    pub const nanoseconds = __root.temporal_Instant_epoch_nanoseconds;
    pub const data = __root.temporal_Instant_to_ixdtf_string_with_compiled_data;
    pub const provider = __root.temporal_Instant_to_ixdtf_string_with_provider;
    pub const iso = __root.temporal_Instant_to_zoned_date_time_iso;
    pub const clone = __root.temporal_Instant_clone;
    pub const destroy = __root.temporal_Instant_destroy;
};
pub const Instant = struct_Instant;
const union_unnamed_104 = extern union {
    ok: ?*Instant,
    err: TemporalError,
};
pub const struct_temporal_Instant_try_new_result = extern struct {
    unnamed_0: union_unnamed_104 = __helpers.zeroes(union_unnamed_104),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_try_new_result = struct_temporal_Instant_try_new_result;
pub extern fn temporal_Instant_try_new(ns: I128Nanoseconds) temporal_Instant_try_new_result;
const union_unnamed_105 = extern union {
    ok: ?*Instant,
    err: TemporalError,
};
pub const struct_temporal_Instant_from_epoch_milliseconds_result = extern struct {
    unnamed_0: union_unnamed_105 = __helpers.zeroes(union_unnamed_105),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_from_epoch_milliseconds_result = struct_temporal_Instant_from_epoch_milliseconds_result;
pub extern fn temporal_Instant_from_epoch_milliseconds(epoch_milliseconds: i64) temporal_Instant_from_epoch_milliseconds_result;
const union_unnamed_106 = extern union {
    ok: ?*Instant,
    err: TemporalError,
};
pub const struct_temporal_Instant_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_106 = __helpers.zeroes(union_unnamed_106),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_from_utf8_result = struct_temporal_Instant_from_utf8_result;
pub extern fn temporal_Instant_from_utf8(s: DiplomatStringView) temporal_Instant_from_utf8_result;
const union_unnamed_107 = extern union {
    ok: ?*Instant,
    err: TemporalError,
};
pub const struct_temporal_Instant_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_107 = __helpers.zeroes(union_unnamed_107),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_from_utf16_result = struct_temporal_Instant_from_utf16_result;
pub extern fn temporal_Instant_from_utf16(s: DiplomatString16View) temporal_Instant_from_utf16_result;
const union_unnamed_108 = extern union {
    ok: ?*Instant,
    err: TemporalError,
};
pub const struct_temporal_Instant_add_result = extern struct {
    unnamed_0: union_unnamed_108 = __helpers.zeroes(union_unnamed_108),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_add_result = struct_temporal_Instant_add_result;
pub extern fn temporal_Instant_add(self: ?*const Instant, duration: ?*const Duration) temporal_Instant_add_result;
const union_unnamed_109 = extern union {
    ok: ?*Instant,
    err: TemporalError,
};
pub const struct_temporal_Instant_subtract_result = extern struct {
    unnamed_0: union_unnamed_109 = __helpers.zeroes(union_unnamed_109),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_subtract_result = struct_temporal_Instant_subtract_result;
pub extern fn temporal_Instant_subtract(self: ?*const Instant, duration: ?*const Duration) temporal_Instant_subtract_result;
const union_unnamed_110 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Instant_since_result = extern struct {
    unnamed_0: union_unnamed_110 = __helpers.zeroes(union_unnamed_110),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_since_result = struct_temporal_Instant_since_result;
pub extern fn temporal_Instant_since(self: ?*const Instant, other: ?*const Instant, settings: DifferenceSettings) temporal_Instant_since_result;
const union_unnamed_111 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_Instant_until_result = extern struct {
    unnamed_0: union_unnamed_111 = __helpers.zeroes(union_unnamed_111),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_until_result = struct_temporal_Instant_until_result;
pub extern fn temporal_Instant_until(self: ?*const Instant, other: ?*const Instant, settings: DifferenceSettings) temporal_Instant_until_result;
const union_unnamed_112 = extern union {
    ok: ?*Instant,
    err: TemporalError,
};
pub const struct_temporal_Instant_round_result = extern struct {
    unnamed_0: union_unnamed_112 = __helpers.zeroes(union_unnamed_112),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_round_result = struct_temporal_Instant_round_result;
pub extern fn temporal_Instant_round(self: ?*const Instant, options: RoundingOptions) temporal_Instant_round_result;
pub extern fn temporal_Instant_compare(self: ?*const Instant, other: ?*const Instant) i8;
pub extern fn temporal_Instant_equals(self: ?*const Instant, other: ?*const Instant) @"bool";
pub extern fn temporal_Instant_epoch_milliseconds(self: ?*const Instant) i64;
pub extern fn temporal_Instant_epoch_nanoseconds(self: ?*const Instant) I128Nanoseconds;
const union_unnamed_113 = extern union {
    err: TemporalError,
};
pub const struct_temporal_Instant_to_ixdtf_string_with_compiled_data_result = extern struct {
    unnamed_0: union_unnamed_113 = __helpers.zeroes(union_unnamed_113),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_to_ixdtf_string_with_compiled_data_result = struct_temporal_Instant_to_ixdtf_string_with_compiled_data_result;
pub extern fn temporal_Instant_to_ixdtf_string_with_compiled_data(self: ?*const Instant, zone: TimeZone_option, options: ToStringRoundingOptions, write: [*c]DiplomatWrite) temporal_Instant_to_ixdtf_string_with_compiled_data_result;
const union_unnamed_114 = extern union {
    err: TemporalError,
};
pub const struct_temporal_Instant_to_ixdtf_string_with_provider_result = extern struct {
    unnamed_0: union_unnamed_114 = __helpers.zeroes(union_unnamed_114),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_to_ixdtf_string_with_provider_result = struct_temporal_Instant_to_ixdtf_string_with_provider_result;
pub extern fn temporal_Instant_to_ixdtf_string_with_provider(self: ?*const Instant, zone: TimeZone_option, options: ToStringRoundingOptions, p: ?*const Provider, write: [*c]DiplomatWrite) temporal_Instant_to_ixdtf_string_with_provider_result;
const union_unnamed_115 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_Instant_to_zoned_date_time_iso_result = extern struct {
    unnamed_0: union_unnamed_115 = __helpers.zeroes(union_unnamed_115),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_to_zoned_date_time_iso_result = struct_temporal_Instant_to_zoned_date_time_iso_result;
pub extern fn temporal_Instant_to_zoned_date_time_iso(self: ?*const Instant, zone: TimeZone) temporal_Instant_to_zoned_date_time_iso_result;
const union_unnamed_116 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_Instant_to_zoned_date_time_iso_with_provider_result = extern struct {
    unnamed_0: union_unnamed_116 = __helpers.zeroes(union_unnamed_116),
    is_ok: @"bool" = false,
};
pub const temporal_Instant_to_zoned_date_time_iso_with_provider_result = struct_temporal_Instant_to_zoned_date_time_iso_with_provider_result;
pub extern fn temporal_Instant_to_zoned_date_time_iso_with_provider(self: ?*const Instant, zone: TimeZone, p: ?*const Provider) temporal_Instant_to_zoned_date_time_iso_with_provider_result;
pub extern fn temporal_Instant_clone(self: ?*const Instant) ?*Instant;
pub extern fn temporal_Instant_destroy(self: ?*Instant) void;
pub const struct_OwnedRelativeTo = extern struct {
    date: ?*PlainDate = null,
    zoned: ?*ZonedDateTime = null,
};
pub const OwnedRelativeTo = struct_OwnedRelativeTo;
const union_unnamed_117 = extern union {
    ok: OwnedRelativeTo,
};
pub const struct_OwnedRelativeTo_option = extern struct {
    unnamed_0: union_unnamed_117 = __helpers.zeroes(union_unnamed_117),
    is_ok: @"bool" = false,
};
pub const OwnedRelativeTo_option = struct_OwnedRelativeTo_option;
const union_unnamed_118 = extern union {
    ok: OwnedRelativeTo,
    err: TemporalError,
};
pub const struct_temporal_OwnedRelativeTo_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_118 = __helpers.zeroes(union_unnamed_118),
    is_ok: @"bool" = false,
};
pub const temporal_OwnedRelativeTo_from_utf8_result = struct_temporal_OwnedRelativeTo_from_utf8_result;
pub extern fn temporal_OwnedRelativeTo_from_utf8(s: DiplomatStringView) temporal_OwnedRelativeTo_from_utf8_result;
const union_unnamed_119 = extern union {
    ok: OwnedRelativeTo,
    err: TemporalError,
};
pub const struct_temporal_OwnedRelativeTo_from_utf8_with_provider_result = extern struct {
    unnamed_0: union_unnamed_119 = __helpers.zeroes(union_unnamed_119),
    is_ok: @"bool" = false,
};
pub const temporal_OwnedRelativeTo_from_utf8_with_provider_result = struct_temporal_OwnedRelativeTo_from_utf8_with_provider_result;
pub extern fn temporal_OwnedRelativeTo_from_utf8_with_provider(s: DiplomatStringView, p: ?*const Provider) temporal_OwnedRelativeTo_from_utf8_with_provider_result;
const union_unnamed_120 = extern union {
    ok: OwnedRelativeTo,
    err: TemporalError,
};
pub const struct_temporal_OwnedRelativeTo_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_120 = __helpers.zeroes(union_unnamed_120),
    is_ok: @"bool" = false,
};
pub const temporal_OwnedRelativeTo_from_utf16_result = struct_temporal_OwnedRelativeTo_from_utf16_result;
pub extern fn temporal_OwnedRelativeTo_from_utf16(s: DiplomatString16View) temporal_OwnedRelativeTo_from_utf16_result;
const union_unnamed_121 = extern union {
    ok: OwnedRelativeTo,
    err: TemporalError,
};
pub const struct_temporal_OwnedRelativeTo_from_utf16_with_provider_result = extern struct {
    unnamed_0: union_unnamed_121 = __helpers.zeroes(union_unnamed_121),
    is_ok: @"bool" = false,
};
pub const temporal_OwnedRelativeTo_from_utf16_with_provider_result = struct_temporal_OwnedRelativeTo_from_utf16_with_provider_result;
pub extern fn temporal_OwnedRelativeTo_from_utf16_with_provider(s: DiplomatString16View, p: ?*const Provider) temporal_OwnedRelativeTo_from_utf16_with_provider_result;
pub extern fn temporal_OwnedRelativeTo_empty() OwnedRelativeTo;
pub const struct_ParsedDate = opaque {
    pub const temporal_ParsedDate_destroy = __root.temporal_ParsedDate_destroy;
    pub const temporal_PlainDate_from_parsed = __root.temporal_PlainDate_from_parsed;
    pub const temporal_PlainMonthDay_from_parsed = __root.temporal_PlainMonthDay_from_parsed;
    pub const temporal_PlainYearMonth_from_parsed = __root.temporal_PlainYearMonth_from_parsed;
    pub const destroy = __root.temporal_ParsedDate_destroy;
    pub const parsed = __root.temporal_PlainDate_from_parsed;
};
pub const ParsedDate = struct_ParsedDate;
const union_unnamed_122 = extern union {
    ok: ?*ParsedDate,
    err: TemporalError,
};
pub const struct_temporal_ParsedDate_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_122 = __helpers.zeroes(union_unnamed_122),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedDate_from_utf8_result = struct_temporal_ParsedDate_from_utf8_result;
pub extern fn temporal_ParsedDate_from_utf8(s: DiplomatStringView) temporal_ParsedDate_from_utf8_result;
const union_unnamed_123 = extern union {
    ok: ?*ParsedDate,
    err: TemporalError,
};
pub const struct_temporal_ParsedDate_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_123 = __helpers.zeroes(union_unnamed_123),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedDate_from_utf16_result = struct_temporal_ParsedDate_from_utf16_result;
pub extern fn temporal_ParsedDate_from_utf16(s: DiplomatString16View) temporal_ParsedDate_from_utf16_result;
const union_unnamed_124 = extern union {
    ok: ?*ParsedDate,
    err: TemporalError,
};
pub const struct_temporal_ParsedDate_year_month_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_124 = __helpers.zeroes(union_unnamed_124),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedDate_year_month_from_utf8_result = struct_temporal_ParsedDate_year_month_from_utf8_result;
pub extern fn temporal_ParsedDate_year_month_from_utf8(s: DiplomatStringView) temporal_ParsedDate_year_month_from_utf8_result;
const union_unnamed_125 = extern union {
    ok: ?*ParsedDate,
    err: TemporalError,
};
pub const struct_temporal_ParsedDate_year_month_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_125 = __helpers.zeroes(union_unnamed_125),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedDate_year_month_from_utf16_result = struct_temporal_ParsedDate_year_month_from_utf16_result;
pub extern fn temporal_ParsedDate_year_month_from_utf16(s: DiplomatString16View) temporal_ParsedDate_year_month_from_utf16_result;
const union_unnamed_126 = extern union {
    ok: ?*ParsedDate,
    err: TemporalError,
};
pub const struct_temporal_ParsedDate_month_day_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_126 = __helpers.zeroes(union_unnamed_126),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedDate_month_day_from_utf8_result = struct_temporal_ParsedDate_month_day_from_utf8_result;
pub extern fn temporal_ParsedDate_month_day_from_utf8(s: DiplomatStringView) temporal_ParsedDate_month_day_from_utf8_result;
const union_unnamed_127 = extern union {
    ok: ?*ParsedDate,
    err: TemporalError,
};
pub const struct_temporal_ParsedDate_month_day_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_127 = __helpers.zeroes(union_unnamed_127),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedDate_month_day_from_utf16_result = struct_temporal_ParsedDate_month_day_from_utf16_result;
pub extern fn temporal_ParsedDate_month_day_from_utf16(s: DiplomatString16View) temporal_ParsedDate_month_day_from_utf16_result;
pub extern fn temporal_ParsedDate_destroy(self: ?*ParsedDate) void;
pub const struct_ParsedDateTime = opaque {
    pub const temporal_ParsedDateTime_destroy = __root.temporal_ParsedDateTime_destroy;
    pub const temporal_PlainDateTime_from_parsed = __root.temporal_PlainDateTime_from_parsed;
    pub const destroy = __root.temporal_ParsedDateTime_destroy;
    pub const parsed = __root.temporal_PlainDateTime_from_parsed;
};
pub const ParsedDateTime = struct_ParsedDateTime;
const union_unnamed_128 = extern union {
    ok: ?*ParsedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ParsedDateTime_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_128 = __helpers.zeroes(union_unnamed_128),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedDateTime_from_utf8_result = struct_temporal_ParsedDateTime_from_utf8_result;
pub extern fn temporal_ParsedDateTime_from_utf8(s: DiplomatStringView) temporal_ParsedDateTime_from_utf8_result;
const union_unnamed_129 = extern union {
    ok: ?*ParsedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ParsedDateTime_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_129 = __helpers.zeroes(union_unnamed_129),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedDateTime_from_utf16_result = struct_temporal_ParsedDateTime_from_utf16_result;
pub extern fn temporal_ParsedDateTime_from_utf16(s: DiplomatString16View) temporal_ParsedDateTime_from_utf16_result;
pub extern fn temporal_ParsedDateTime_destroy(self: ?*ParsedDateTime) void;
pub const struct_ParsedZonedDateTime = opaque {
    pub const temporal_ParsedZonedDateTime_destroy = __root.temporal_ParsedZonedDateTime_destroy;
    pub const temporal_ZonedDateTime_from_parsed = __root.temporal_ZonedDateTime_from_parsed;
    pub const temporal_ZonedDateTime_from_parsed_with_provider = __root.temporal_ZonedDateTime_from_parsed_with_provider;
    pub const destroy = __root.temporal_ParsedZonedDateTime_destroy;
    pub const parsed = __root.temporal_ZonedDateTime_from_parsed;
    pub const provider = __root.temporal_ZonedDateTime_from_parsed_with_provider;
};
pub const ParsedZonedDateTime = struct_ParsedZonedDateTime;
const union_unnamed_130 = extern union {
    ok: ?*ParsedZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ParsedZonedDateTime_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_130 = __helpers.zeroes(union_unnamed_130),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedZonedDateTime_from_utf8_result = struct_temporal_ParsedZonedDateTime_from_utf8_result;
pub extern fn temporal_ParsedZonedDateTime_from_utf8(s: DiplomatStringView) temporal_ParsedZonedDateTime_from_utf8_result;
const union_unnamed_131 = extern union {
    ok: ?*ParsedZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ParsedZonedDateTime_from_utf8_with_provider_result = extern struct {
    unnamed_0: union_unnamed_131 = __helpers.zeroes(union_unnamed_131),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedZonedDateTime_from_utf8_with_provider_result = struct_temporal_ParsedZonedDateTime_from_utf8_with_provider_result;
pub extern fn temporal_ParsedZonedDateTime_from_utf8_with_provider(s: DiplomatStringView, p: ?*const Provider) temporal_ParsedZonedDateTime_from_utf8_with_provider_result;
const union_unnamed_132 = extern union {
    ok: ?*ParsedZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ParsedZonedDateTime_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_132 = __helpers.zeroes(union_unnamed_132),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedZonedDateTime_from_utf16_result = struct_temporal_ParsedZonedDateTime_from_utf16_result;
pub extern fn temporal_ParsedZonedDateTime_from_utf16(s: DiplomatString16View) temporal_ParsedZonedDateTime_from_utf16_result;
const union_unnamed_133 = extern union {
    ok: ?*ParsedZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ParsedZonedDateTime_from_utf16_with_provider_result = extern struct {
    unnamed_0: union_unnamed_133 = __helpers.zeroes(union_unnamed_133),
    is_ok: @"bool" = false,
};
pub const temporal_ParsedZonedDateTime_from_utf16_with_provider_result = struct_temporal_ParsedZonedDateTime_from_utf16_with_provider_result;
pub extern fn temporal_ParsedZonedDateTime_from_utf16_with_provider(s: DiplomatString16View, p: ?*const Provider) temporal_ParsedZonedDateTime_from_utf16_with_provider_result;
pub extern fn temporal_ParsedZonedDateTime_destroy(self: ?*ParsedZonedDateTime) void;
pub const ArithmeticOverflow_Constrain: c_int = 0;
pub const ArithmeticOverflow_Reject: c_int = 1;
pub const enum_ArithmeticOverflow = c_uint;
pub const ArithmeticOverflow = enum_ArithmeticOverflow;
const union_unnamed_134 = extern union {
    ok: ArithmeticOverflow,
};
pub const struct_ArithmeticOverflow_option = extern struct {
    unnamed_0: union_unnamed_134 = __helpers.zeroes(union_unnamed_134),
    is_ok: @"bool" = false,
};
pub const ArithmeticOverflow_option = struct_ArithmeticOverflow_option;
pub const DisplayCalendar_Auto: c_int = 0;
pub const DisplayCalendar_Always: c_int = 1;
pub const DisplayCalendar_Never: c_int = 2;
pub const DisplayCalendar_Critical: c_int = 3;
pub const enum_DisplayCalendar = c_uint;
pub const DisplayCalendar = enum_DisplayCalendar;
const union_unnamed_135 = extern union {
    ok: DisplayCalendar,
};
pub const struct_DisplayCalendar_option = extern struct {
    unnamed_0: union_unnamed_135 = __helpers.zeroes(union_unnamed_135),
    is_ok: @"bool" = false,
};
pub const DisplayCalendar_option = struct_DisplayCalendar_option;
pub const struct_PartialDate = extern struct {
    year: OptionI32 = __helpers.zeroes(OptionI32),
    month: OptionU8 = __helpers.zeroes(OptionU8),
    month_code: DiplomatStringView = __helpers.zeroes(DiplomatStringView),
    day: OptionU8 = __helpers.zeroes(OptionU8),
    era: DiplomatStringView = __helpers.zeroes(DiplomatStringView),
    era_year: OptionI32 = __helpers.zeroes(OptionI32),
    calendar: AnyCalendarKind = __helpers.zeroes(AnyCalendarKind),
    pub const temporal_PlainDate_from_partial = __root.temporal_PlainDate_from_partial;
    pub const temporal_PlainMonthDay_from_partial = __root.temporal_PlainMonthDay_from_partial;
    pub const temporal_PlainYearMonth_from_partial = __root.temporal_PlainYearMonth_from_partial;
    pub const partial = __root.temporal_PlainDate_from_partial;
};
pub const PartialDate = struct_PartialDate;
const union_unnamed_136 = extern union {
    ok: PartialDate,
};
pub const struct_PartialDate_option = extern struct {
    unnamed_0: union_unnamed_136 = __helpers.zeroes(union_unnamed_136),
    is_ok: @"bool" = false,
};
pub const PartialDate_option = struct_PartialDate_option;
pub const struct_PlainDateTime = opaque {
    pub const temporal_PlainDateTime_with = __root.temporal_PlainDateTime_with;
    pub const temporal_PlainDateTime_with_time = __root.temporal_PlainDateTime_with_time;
    pub const temporal_PlainDateTime_with_calendar = __root.temporal_PlainDateTime_with_calendar;
    pub const temporal_PlainDateTime_hour = __root.temporal_PlainDateTime_hour;
    pub const temporal_PlainDateTime_minute = __root.temporal_PlainDateTime_minute;
    pub const temporal_PlainDateTime_second = __root.temporal_PlainDateTime_second;
    pub const temporal_PlainDateTime_millisecond = __root.temporal_PlainDateTime_millisecond;
    pub const temporal_PlainDateTime_microsecond = __root.temporal_PlainDateTime_microsecond;
    pub const temporal_PlainDateTime_nanosecond = __root.temporal_PlainDateTime_nanosecond;
    pub const temporal_PlainDateTime_calendar = __root.temporal_PlainDateTime_calendar;
    pub const temporal_PlainDateTime_year = __root.temporal_PlainDateTime_year;
    pub const temporal_PlainDateTime_month = __root.temporal_PlainDateTime_month;
    pub const temporal_PlainDateTime_month_code = __root.temporal_PlainDateTime_month_code;
    pub const temporal_PlainDateTime_day = __root.temporal_PlainDateTime_day;
    pub const temporal_PlainDateTime_day_of_week = __root.temporal_PlainDateTime_day_of_week;
    pub const temporal_PlainDateTime_day_of_year = __root.temporal_PlainDateTime_day_of_year;
    pub const temporal_PlainDateTime_week_of_year = __root.temporal_PlainDateTime_week_of_year;
    pub const temporal_PlainDateTime_year_of_week = __root.temporal_PlainDateTime_year_of_week;
    pub const temporal_PlainDateTime_days_in_week = __root.temporal_PlainDateTime_days_in_week;
    pub const temporal_PlainDateTime_days_in_month = __root.temporal_PlainDateTime_days_in_month;
    pub const temporal_PlainDateTime_days_in_year = __root.temporal_PlainDateTime_days_in_year;
    pub const temporal_PlainDateTime_months_in_year = __root.temporal_PlainDateTime_months_in_year;
    pub const temporal_PlainDateTime_in_leap_year = __root.temporal_PlainDateTime_in_leap_year;
    pub const temporal_PlainDateTime_era = __root.temporal_PlainDateTime_era;
    pub const temporal_PlainDateTime_era_year = __root.temporal_PlainDateTime_era_year;
    pub const temporal_PlainDateTime_add = __root.temporal_PlainDateTime_add;
    pub const temporal_PlainDateTime_subtract = __root.temporal_PlainDateTime_subtract;
    pub const temporal_PlainDateTime_until = __root.temporal_PlainDateTime_until;
    pub const temporal_PlainDateTime_since = __root.temporal_PlainDateTime_since;
    pub const temporal_PlainDateTime_equals = __root.temporal_PlainDateTime_equals;
    pub const temporal_PlainDateTime_compare = __root.temporal_PlainDateTime_compare;
    pub const temporal_PlainDateTime_round = __root.temporal_PlainDateTime_round;
    pub const temporal_PlainDateTime_to_plain_date = __root.temporal_PlainDateTime_to_plain_date;
    pub const temporal_PlainDateTime_to_plain_time = __root.temporal_PlainDateTime_to_plain_time;
    pub const temporal_PlainDateTime_to_zoned_date_time = __root.temporal_PlainDateTime_to_zoned_date_time;
    pub const temporal_PlainDateTime_to_zoned_date_time_with_provider = __root.temporal_PlainDateTime_to_zoned_date_time_with_provider;
    pub const temporal_PlainDateTime_epoch_ms_for_utc = __root.temporal_PlainDateTime_epoch_ms_for_utc;
    pub const temporal_PlainDateTime_to_ixdtf_string = __root.temporal_PlainDateTime_to_ixdtf_string;
    pub const temporal_PlainDateTime_clone = __root.temporal_PlainDateTime_clone;
    pub const temporal_PlainDateTime_destroy = __root.temporal_PlainDateTime_destroy;
    pub const with = __root.temporal_PlainDateTime_with;
    pub const time = __root.temporal_PlainDateTime_with_time;
    pub const calendar = __root.temporal_PlainDateTime_with_calendar;
    pub const hour = __root.temporal_PlainDateTime_hour;
    pub const minute = __root.temporal_PlainDateTime_minute;
    pub const second = __root.temporal_PlainDateTime_second;
    pub const millisecond = __root.temporal_PlainDateTime_millisecond;
    pub const microsecond = __root.temporal_PlainDateTime_microsecond;
    pub const nanosecond = __root.temporal_PlainDateTime_nanosecond;
    pub const year = __root.temporal_PlainDateTime_year;
    pub const month = __root.temporal_PlainDateTime_month;
    pub const code = __root.temporal_PlainDateTime_month_code;
    pub const day = __root.temporal_PlainDateTime_day;
    pub const week = __root.temporal_PlainDateTime_day_of_week;
    pub const era = __root.temporal_PlainDateTime_era;
    pub const add = __root.temporal_PlainDateTime_add;
    pub const subtract = __root.temporal_PlainDateTime_subtract;
    pub const until = __root.temporal_PlainDateTime_until;
    pub const since = __root.temporal_PlainDateTime_since;
    pub const equals = __root.temporal_PlainDateTime_equals;
    pub const compare = __root.temporal_PlainDateTime_compare;
    pub const round = __root.temporal_PlainDateTime_round;
    pub const date = __root.temporal_PlainDateTime_to_plain_date;
    pub const provider = __root.temporal_PlainDateTime_to_zoned_date_time_with_provider;
    pub const utc = __root.temporal_PlainDateTime_epoch_ms_for_utc;
    pub const string = __root.temporal_PlainDateTime_to_ixdtf_string;
    pub const clone = __root.temporal_PlainDateTime_clone;
    pub const destroy = __root.temporal_PlainDateTime_destroy;
};
pub const PlainDateTime = struct_PlainDateTime;
pub const struct_PlainMonthDay = opaque {
    pub const temporal_PlainMonthDay_with = __root.temporal_PlainMonthDay_with;
    pub const temporal_PlainMonthDay_equals = __root.temporal_PlainMonthDay_equals;
    pub const temporal_PlainMonthDay_day = __root.temporal_PlainMonthDay_day;
    pub const temporal_PlainMonthDay_calendar = __root.temporal_PlainMonthDay_calendar;
    pub const temporal_PlainMonthDay_month = __root.temporal_PlainMonthDay_month;
    pub const temporal_PlainMonthDay_month_code = __root.temporal_PlainMonthDay_month_code;
    pub const temporal_PlainMonthDay_reference_year = __root.temporal_PlainMonthDay_reference_year;
    pub const temporal_PlainMonthDay_to_plain_date = __root.temporal_PlainMonthDay_to_plain_date;
    pub const temporal_PlainMonthDay_epoch_ms_for_utc = __root.temporal_PlainMonthDay_epoch_ms_for_utc;
    pub const temporal_PlainMonthDay_epoch_ms_for = __root.temporal_PlainMonthDay_epoch_ms_for;
    pub const temporal_PlainMonthDay_epoch_ms_for_with_provider = __root.temporal_PlainMonthDay_epoch_ms_for_with_provider;
    pub const temporal_PlainMonthDay_to_ixdtf_string = __root.temporal_PlainMonthDay_to_ixdtf_string;
    pub const temporal_PlainMonthDay_clone = __root.temporal_PlainMonthDay_clone;
    pub const temporal_PlainMonthDay_destroy = __root.temporal_PlainMonthDay_destroy;
    pub const with = __root.temporal_PlainMonthDay_with;
    pub const equals = __root.temporal_PlainMonthDay_equals;
    pub const day = __root.temporal_PlainMonthDay_day;
    pub const calendar = __root.temporal_PlainMonthDay_calendar;
    pub const month = __root.temporal_PlainMonthDay_month;
    pub const code = __root.temporal_PlainMonthDay_month_code;
    pub const year = __root.temporal_PlainMonthDay_reference_year;
    pub const date = __root.temporal_PlainMonthDay_to_plain_date;
    pub const utc = __root.temporal_PlainMonthDay_epoch_ms_for_utc;
    pub const @"for" = __root.temporal_PlainMonthDay_epoch_ms_for;
    pub const provider = __root.temporal_PlainMonthDay_epoch_ms_for_with_provider;
    pub const string = __root.temporal_PlainMonthDay_to_ixdtf_string;
    pub const clone = __root.temporal_PlainMonthDay_clone;
    pub const destroy = __root.temporal_PlainMonthDay_destroy;
};
pub const PlainMonthDay = struct_PlainMonthDay;
pub const struct_PlainTime = opaque {
    pub const temporal_PlainTime_epoch_ms_for_utc = __root.temporal_PlainTime_epoch_ms_for_utc;
    pub const temporal_PlainTime_with = __root.temporal_PlainTime_with;
    pub const temporal_PlainTime_hour = __root.temporal_PlainTime_hour;
    pub const temporal_PlainTime_minute = __root.temporal_PlainTime_minute;
    pub const temporal_PlainTime_second = __root.temporal_PlainTime_second;
    pub const temporal_PlainTime_millisecond = __root.temporal_PlainTime_millisecond;
    pub const temporal_PlainTime_microsecond = __root.temporal_PlainTime_microsecond;
    pub const temporal_PlainTime_nanosecond = __root.temporal_PlainTime_nanosecond;
    pub const temporal_PlainTime_add = __root.temporal_PlainTime_add;
    pub const temporal_PlainTime_subtract = __root.temporal_PlainTime_subtract;
    pub const temporal_PlainTime_until = __root.temporal_PlainTime_until;
    pub const temporal_PlainTime_since = __root.temporal_PlainTime_since;
    pub const temporal_PlainTime_equals = __root.temporal_PlainTime_equals;
    pub const temporal_PlainTime_compare = __root.temporal_PlainTime_compare;
    pub const temporal_PlainTime_round = __root.temporal_PlainTime_round;
    pub const temporal_PlainTime_to_ixdtf_string = __root.temporal_PlainTime_to_ixdtf_string;
    pub const temporal_PlainTime_clone = __root.temporal_PlainTime_clone;
    pub const temporal_PlainTime_destroy = __root.temporal_PlainTime_destroy;
    pub const utc = __root.temporal_PlainTime_epoch_ms_for_utc;
    pub const with = __root.temporal_PlainTime_with;
    pub const hour = __root.temporal_PlainTime_hour;
    pub const minute = __root.temporal_PlainTime_minute;
    pub const second = __root.temporal_PlainTime_second;
    pub const millisecond = __root.temporal_PlainTime_millisecond;
    pub const microsecond = __root.temporal_PlainTime_microsecond;
    pub const nanosecond = __root.temporal_PlainTime_nanosecond;
    pub const add = __root.temporal_PlainTime_add;
    pub const subtract = __root.temporal_PlainTime_subtract;
    pub const until = __root.temporal_PlainTime_until;
    pub const since = __root.temporal_PlainTime_since;
    pub const equals = __root.temporal_PlainTime_equals;
    pub const compare = __root.temporal_PlainTime_compare;
    pub const round = __root.temporal_PlainTime_round;
    pub const string = __root.temporal_PlainTime_to_ixdtf_string;
    pub const clone = __root.temporal_PlainTime_clone;
    pub const destroy = __root.temporal_PlainTime_destroy;
};
pub const PlainTime = struct_PlainTime;
pub const struct_PlainYearMonth = opaque {
    pub const temporal_PlainYearMonth_with = __root.temporal_PlainYearMonth_with;
    pub const temporal_PlainYearMonth_year = __root.temporal_PlainYearMonth_year;
    pub const temporal_PlainYearMonth_month = __root.temporal_PlainYearMonth_month;
    pub const temporal_PlainYearMonth_month_code = __root.temporal_PlainYearMonth_month_code;
    pub const temporal_PlainYearMonth_in_leap_year = __root.temporal_PlainYearMonth_in_leap_year;
    pub const temporal_PlainYearMonth_days_in_month = __root.temporal_PlainYearMonth_days_in_month;
    pub const temporal_PlainYearMonth_days_in_year = __root.temporal_PlainYearMonth_days_in_year;
    pub const temporal_PlainYearMonth_months_in_year = __root.temporal_PlainYearMonth_months_in_year;
    pub const temporal_PlainYearMonth_era = __root.temporal_PlainYearMonth_era;
    pub const temporal_PlainYearMonth_era_year = __root.temporal_PlainYearMonth_era_year;
    pub const temporal_PlainYearMonth_reference_day = __root.temporal_PlainYearMonth_reference_day;
    pub const temporal_PlainYearMonth_calendar = __root.temporal_PlainYearMonth_calendar;
    pub const temporal_PlainYearMonth_add = __root.temporal_PlainYearMonth_add;
    pub const temporal_PlainYearMonth_subtract = __root.temporal_PlainYearMonth_subtract;
    pub const temporal_PlainYearMonth_until = __root.temporal_PlainYearMonth_until;
    pub const temporal_PlainYearMonth_since = __root.temporal_PlainYearMonth_since;
    pub const temporal_PlainYearMonth_equals = __root.temporal_PlainYearMonth_equals;
    pub const temporal_PlainYearMonth_compare = __root.temporal_PlainYearMonth_compare;
    pub const temporal_PlainYearMonth_to_plain_date = __root.temporal_PlainYearMonth_to_plain_date;
    pub const temporal_PlainYearMonth_epoch_ms_for_utc = __root.temporal_PlainYearMonth_epoch_ms_for_utc;
    pub const temporal_PlainYearMonth_epoch_ms_for = __root.temporal_PlainYearMonth_epoch_ms_for;
    pub const temporal_PlainYearMonth_epoch_ms_for_with_provider = __root.temporal_PlainYearMonth_epoch_ms_for_with_provider;
    pub const temporal_PlainYearMonth_to_ixdtf_string = __root.temporal_PlainYearMonth_to_ixdtf_string;
    pub const temporal_PlainYearMonth_clone = __root.temporal_PlainYearMonth_clone;
    pub const temporal_PlainYearMonth_destroy = __root.temporal_PlainYearMonth_destroy;
    pub const with = __root.temporal_PlainYearMonth_with;
    pub const year = __root.temporal_PlainYearMonth_year;
    pub const month = __root.temporal_PlainYearMonth_month;
    pub const code = __root.temporal_PlainYearMonth_month_code;
    pub const era = __root.temporal_PlainYearMonth_era;
    pub const day = __root.temporal_PlainYearMonth_reference_day;
    pub const calendar = __root.temporal_PlainYearMonth_calendar;
    pub const add = __root.temporal_PlainYearMonth_add;
    pub const subtract = __root.temporal_PlainYearMonth_subtract;
    pub const until = __root.temporal_PlainYearMonth_until;
    pub const since = __root.temporal_PlainYearMonth_since;
    pub const equals = __root.temporal_PlainYearMonth_equals;
    pub const compare = __root.temporal_PlainYearMonth_compare;
    pub const date = __root.temporal_PlainYearMonth_to_plain_date;
    pub const utc = __root.temporal_PlainYearMonth_epoch_ms_for_utc;
    pub const @"for" = __root.temporal_PlainYearMonth_epoch_ms_for;
    pub const provider = __root.temporal_PlainYearMonth_epoch_ms_for_with_provider;
    pub const string = __root.temporal_PlainYearMonth_to_ixdtf_string;
    pub const clone = __root.temporal_PlainYearMonth_clone;
    pub const destroy = __root.temporal_PlainYearMonth_destroy;
};
pub const PlainYearMonth = struct_PlainYearMonth;
const union_unnamed_137 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_try_new_constrain_result = extern struct {
    unnamed_0: union_unnamed_137 = __helpers.zeroes(union_unnamed_137),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_try_new_constrain_result = struct_temporal_PlainDate_try_new_constrain_result;
pub extern fn temporal_PlainDate_try_new_constrain(year: i32, month: u8, day: u8, calendar: AnyCalendarKind) temporal_PlainDate_try_new_constrain_result;
const union_unnamed_138 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_try_new_result = extern struct {
    unnamed_0: union_unnamed_138 = __helpers.zeroes(union_unnamed_138),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_try_new_result = struct_temporal_PlainDate_try_new_result;
pub extern fn temporal_PlainDate_try_new(year: i32, month: u8, day: u8, calendar: AnyCalendarKind) temporal_PlainDate_try_new_result;
const union_unnamed_139 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_try_new_with_overflow_result = extern struct {
    unnamed_0: union_unnamed_139 = __helpers.zeroes(union_unnamed_139),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_try_new_with_overflow_result = struct_temporal_PlainDate_try_new_with_overflow_result;
pub extern fn temporal_PlainDate_try_new_with_overflow(year: i32, month: u8, day: u8, calendar: AnyCalendarKind, overflow: ArithmeticOverflow) temporal_PlainDate_try_new_with_overflow_result;
const union_unnamed_140 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_from_partial_result = extern struct {
    unnamed_0: union_unnamed_140 = __helpers.zeroes(union_unnamed_140),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_from_partial_result = struct_temporal_PlainDate_from_partial_result;
pub extern fn temporal_PlainDate_from_partial(partial: PartialDate, overflow: ArithmeticOverflow_option) temporal_PlainDate_from_partial_result;
const union_unnamed_141 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_from_parsed_result = extern struct {
    unnamed_0: union_unnamed_141 = __helpers.zeroes(union_unnamed_141),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_from_parsed_result = struct_temporal_PlainDate_from_parsed_result;
pub extern fn temporal_PlainDate_from_parsed(parsed: ?*const ParsedDate) temporal_PlainDate_from_parsed_result;
const union_unnamed_142 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_from_epoch_milliseconds_result = extern struct {
    unnamed_0: union_unnamed_142 = __helpers.zeroes(union_unnamed_142),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_from_epoch_milliseconds_result = struct_temporal_PlainDate_from_epoch_milliseconds_result;
pub extern fn temporal_PlainDate_from_epoch_milliseconds(ms: i64, tz: TimeZone) temporal_PlainDate_from_epoch_milliseconds_result;
const union_unnamed_143 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_from_epoch_milliseconds_with_provider_result = extern struct {
    unnamed_0: union_unnamed_143 = __helpers.zeroes(union_unnamed_143),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_from_epoch_milliseconds_with_provider_result = struct_temporal_PlainDate_from_epoch_milliseconds_with_provider_result;
pub extern fn temporal_PlainDate_from_epoch_milliseconds_with_provider(ms: i64, tz: TimeZone, p: ?*const Provider) temporal_PlainDate_from_epoch_milliseconds_with_provider_result;
const union_unnamed_144 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_from_epoch_nanoseconds_result = extern struct {
    unnamed_0: union_unnamed_144 = __helpers.zeroes(union_unnamed_144),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_from_epoch_nanoseconds_result = struct_temporal_PlainDate_from_epoch_nanoseconds_result;
pub extern fn temporal_PlainDate_from_epoch_nanoseconds(ns: I128Nanoseconds, tz: TimeZone) temporal_PlainDate_from_epoch_nanoseconds_result;
const union_unnamed_145 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_from_epoch_nanoseconds_with_provider_result = extern struct {
    unnamed_0: union_unnamed_145 = __helpers.zeroes(union_unnamed_145),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_from_epoch_nanoseconds_with_provider_result = struct_temporal_PlainDate_from_epoch_nanoseconds_with_provider_result;
pub extern fn temporal_PlainDate_from_epoch_nanoseconds_with_provider(ns: I128Nanoseconds, tz: TimeZone, p: ?*const Provider) temporal_PlainDate_from_epoch_nanoseconds_with_provider_result;
const union_unnamed_146 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_with_result = extern struct {
    unnamed_0: union_unnamed_146 = __helpers.zeroes(union_unnamed_146),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_with_result = struct_temporal_PlainDate_with_result;
pub extern fn temporal_PlainDate_with(self: ?*const PlainDate, partial: PartialDate, overflow: ArithmeticOverflow_option) temporal_PlainDate_with_result;
pub extern fn temporal_PlainDate_with_calendar(self: ?*const PlainDate, calendar: AnyCalendarKind) ?*PlainDate;
const union_unnamed_147 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_147 = __helpers.zeroes(union_unnamed_147),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_from_utf8_result = struct_temporal_PlainDate_from_utf8_result;
pub extern fn temporal_PlainDate_from_utf8(s: DiplomatStringView) temporal_PlainDate_from_utf8_result;
const union_unnamed_148 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_148 = __helpers.zeroes(union_unnamed_148),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_from_utf16_result = struct_temporal_PlainDate_from_utf16_result;
pub extern fn temporal_PlainDate_from_utf16(s: DiplomatString16View) temporal_PlainDate_from_utf16_result;
pub extern fn temporal_PlainDate_calendar(self: ?*const PlainDate) ?*const Calendar;
pub extern fn temporal_PlainDate_is_valid(self: ?*const PlainDate) @"bool";
const union_unnamed_149 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_add_result = extern struct {
    unnamed_0: union_unnamed_149 = __helpers.zeroes(union_unnamed_149),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_add_result = struct_temporal_PlainDate_add_result;
pub extern fn temporal_PlainDate_add(self: ?*const PlainDate, duration: ?*const Duration, overflow: ArithmeticOverflow_option) temporal_PlainDate_add_result;
const union_unnamed_150 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_subtract_result = extern struct {
    unnamed_0: union_unnamed_150 = __helpers.zeroes(union_unnamed_150),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_subtract_result = struct_temporal_PlainDate_subtract_result;
pub extern fn temporal_PlainDate_subtract(self: ?*const PlainDate, duration: ?*const Duration, overflow: ArithmeticOverflow_option) temporal_PlainDate_subtract_result;
const union_unnamed_151 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_until_result = extern struct {
    unnamed_0: union_unnamed_151 = __helpers.zeroes(union_unnamed_151),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_until_result = struct_temporal_PlainDate_until_result;
pub extern fn temporal_PlainDate_until(self: ?*const PlainDate, other: ?*const PlainDate, settings: DifferenceSettings) temporal_PlainDate_until_result;
const union_unnamed_152 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_since_result = extern struct {
    unnamed_0: union_unnamed_152 = __helpers.zeroes(union_unnamed_152),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_since_result = struct_temporal_PlainDate_since_result;
pub extern fn temporal_PlainDate_since(self: ?*const PlainDate, other: ?*const PlainDate, settings: DifferenceSettings) temporal_PlainDate_since_result;
pub extern fn temporal_PlainDate_equals(self: ?*const PlainDate, other: ?*const PlainDate) @"bool";
pub extern fn temporal_PlainDate_compare(one: ?*const PlainDate, two: ?*const PlainDate) i8;
pub extern fn temporal_PlainDate_year(self: ?*const PlainDate) i32;
pub extern fn temporal_PlainDate_month(self: ?*const PlainDate) u8;
pub extern fn temporal_PlainDate_month_code(self: ?*const PlainDate, write: [*c]DiplomatWrite) void;
pub extern fn temporal_PlainDate_day(self: ?*const PlainDate) u8;
pub extern fn temporal_PlainDate_day_of_week(self: ?*const PlainDate) u16;
pub extern fn temporal_PlainDate_day_of_year(self: ?*const PlainDate) u16;
const union_unnamed_153 = extern union {
    ok: u8,
};
pub const struct_temporal_PlainDate_week_of_year_result = extern struct {
    unnamed_0: union_unnamed_153 = __helpers.zeroes(union_unnamed_153),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_week_of_year_result = struct_temporal_PlainDate_week_of_year_result;
pub extern fn temporal_PlainDate_week_of_year(self: ?*const PlainDate) temporal_PlainDate_week_of_year_result;
const union_unnamed_154 = extern union {
    ok: i32,
};
pub const struct_temporal_PlainDate_year_of_week_result = extern struct {
    unnamed_0: union_unnamed_154 = __helpers.zeroes(union_unnamed_154),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_year_of_week_result = struct_temporal_PlainDate_year_of_week_result;
pub extern fn temporal_PlainDate_year_of_week(self: ?*const PlainDate) temporal_PlainDate_year_of_week_result;
pub extern fn temporal_PlainDate_days_in_week(self: ?*const PlainDate) u16;
pub extern fn temporal_PlainDate_days_in_month(self: ?*const PlainDate) u16;
pub extern fn temporal_PlainDate_days_in_year(self: ?*const PlainDate) u16;
pub extern fn temporal_PlainDate_months_in_year(self: ?*const PlainDate) u16;
pub extern fn temporal_PlainDate_in_leap_year(self: ?*const PlainDate) @"bool";
pub extern fn temporal_PlainDate_era(self: ?*const PlainDate, write: [*c]DiplomatWrite) void;
const union_unnamed_155 = extern union {
    ok: i32,
};
pub const struct_temporal_PlainDate_era_year_result = extern struct {
    unnamed_0: union_unnamed_155 = __helpers.zeroes(union_unnamed_155),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_era_year_result = struct_temporal_PlainDate_era_year_result;
pub extern fn temporal_PlainDate_era_year(self: ?*const PlainDate) temporal_PlainDate_era_year_result;
const union_unnamed_156 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_to_plain_date_time_result = extern struct {
    unnamed_0: union_unnamed_156 = __helpers.zeroes(union_unnamed_156),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_to_plain_date_time_result = struct_temporal_PlainDate_to_plain_date_time_result;
pub extern fn temporal_PlainDate_to_plain_date_time(self: ?*const PlainDate, time: ?*const PlainTime) temporal_PlainDate_to_plain_date_time_result;
const union_unnamed_157 = extern union {
    ok: ?*PlainMonthDay,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_to_plain_month_day_result = extern struct {
    unnamed_0: union_unnamed_157 = __helpers.zeroes(union_unnamed_157),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_to_plain_month_day_result = struct_temporal_PlainDate_to_plain_month_day_result;
pub extern fn temporal_PlainDate_to_plain_month_day(self: ?*const PlainDate) temporal_PlainDate_to_plain_month_day_result;
const union_unnamed_158 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_to_plain_year_month_result = extern struct {
    unnamed_0: union_unnamed_158 = __helpers.zeroes(union_unnamed_158),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_to_plain_year_month_result = struct_temporal_PlainDate_to_plain_year_month_result;
pub extern fn temporal_PlainDate_to_plain_year_month(self: ?*const PlainDate) temporal_PlainDate_to_plain_year_month_result;
const union_unnamed_159 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_to_zoned_date_time_result = extern struct {
    unnamed_0: union_unnamed_159 = __helpers.zeroes(union_unnamed_159),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_to_zoned_date_time_result = struct_temporal_PlainDate_to_zoned_date_time_result;
pub extern fn temporal_PlainDate_to_zoned_date_time(self: ?*const PlainDate, time_zone: TimeZone, time: ?*const PlainTime) temporal_PlainDate_to_zoned_date_time_result;
const union_unnamed_160 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_to_zoned_date_time_with_provider_result = extern struct {
    unnamed_0: union_unnamed_160 = __helpers.zeroes(union_unnamed_160),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_to_zoned_date_time_with_provider_result = struct_temporal_PlainDate_to_zoned_date_time_with_provider_result;
pub extern fn temporal_PlainDate_to_zoned_date_time_with_provider(self: ?*const PlainDate, time_zone: TimeZone, time: ?*const PlainTime, p: ?*const Provider) temporal_PlainDate_to_zoned_date_time_with_provider_result;
const union_unnamed_161 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainDate_epoch_ms_for_utc_result = extern struct {
    unnamed_0: union_unnamed_161 = __helpers.zeroes(union_unnamed_161),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDate_epoch_ms_for_utc_result = struct_temporal_PlainDate_epoch_ms_for_utc_result;
pub extern fn temporal_PlainDate_epoch_ms_for_utc(self: ?*const PlainDate) temporal_PlainDate_epoch_ms_for_utc_result;
pub extern fn temporal_PlainDate_to_ixdtf_string(self: ?*const PlainDate, display_calendar: DisplayCalendar, write: [*c]DiplomatWrite) void;
pub extern fn temporal_PlainDate_clone(self: ?*const PlainDate) ?*PlainDate;
pub extern fn temporal_PlainDate_destroy(self: ?*PlainDate) void;
pub const Disambiguation_Compatible: c_int = 0;
pub const Disambiguation_Earlier: c_int = 1;
pub const Disambiguation_Later: c_int = 2;
pub const Disambiguation_Reject: c_int = 3;
pub const enum_Disambiguation = c_uint;
pub const Disambiguation = enum_Disambiguation;
const union_unnamed_162 = extern union {
    ok: Disambiguation,
};
pub const struct_Disambiguation_option = extern struct {
    unnamed_0: union_unnamed_162 = __helpers.zeroes(union_unnamed_162),
    is_ok: @"bool" = false,
};
pub const Disambiguation_option = struct_Disambiguation_option;
pub const struct_PartialTime = extern struct {
    hour: OptionU8 = __helpers.zeroes(OptionU8),
    minute: OptionU8 = __helpers.zeroes(OptionU8),
    second: OptionU8 = __helpers.zeroes(OptionU8),
    millisecond: OptionU16 = __helpers.zeroes(OptionU16),
    microsecond: OptionU16 = __helpers.zeroes(OptionU16),
    nanosecond: OptionU16 = __helpers.zeroes(OptionU16),
    pub const temporal_PlainTime_from_partial = __root.temporal_PlainTime_from_partial;
    pub const partial = __root.temporal_PlainTime_from_partial;
};
pub const PartialTime = struct_PartialTime;
const union_unnamed_163 = extern union {
    ok: PartialTime,
};
pub const struct_PartialTime_option = extern struct {
    unnamed_0: union_unnamed_163 = __helpers.zeroes(union_unnamed_163),
    is_ok: @"bool" = false,
};
pub const PartialTime_option = struct_PartialTime_option;
pub const struct_PartialDateTime = extern struct {
    date: PartialDate = __helpers.zeroes(PartialDate),
    time: PartialTime = __helpers.zeroes(PartialTime),
    pub const temporal_PlainDateTime_from_partial = __root.temporal_PlainDateTime_from_partial;
    pub const partial = __root.temporal_PlainDateTime_from_partial;
};
pub const PartialDateTime = struct_PartialDateTime;
const union_unnamed_164 = extern union {
    ok: PartialDateTime,
};
pub const struct_PartialDateTime_option = extern struct {
    unnamed_0: union_unnamed_164 = __helpers.zeroes(union_unnamed_164),
    is_ok: @"bool" = false,
};
pub const PartialDateTime_option = struct_PartialDateTime_option;
const union_unnamed_165 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_try_new_constrain_result = extern struct {
    unnamed_0: union_unnamed_165 = __helpers.zeroes(union_unnamed_165),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_try_new_constrain_result = struct_temporal_PlainDateTime_try_new_constrain_result;
pub extern fn temporal_PlainDateTime_try_new_constrain(year: i32, month: u8, day: u8, hour: u8, minute: u8, second: u8, millisecond: u16, microsecond: u16, nanosecond: u16, calendar: AnyCalendarKind) temporal_PlainDateTime_try_new_constrain_result;
const union_unnamed_166 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_try_new_result = extern struct {
    unnamed_0: union_unnamed_166 = __helpers.zeroes(union_unnamed_166),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_try_new_result = struct_temporal_PlainDateTime_try_new_result;
pub extern fn temporal_PlainDateTime_try_new(year: i32, month: u8, day: u8, hour: u8, minute: u8, second: u8, millisecond: u16, microsecond: u16, nanosecond: u16, calendar: AnyCalendarKind) temporal_PlainDateTime_try_new_result;
const union_unnamed_167 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_from_partial_result = extern struct {
    unnamed_0: union_unnamed_167 = __helpers.zeroes(union_unnamed_167),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_from_partial_result = struct_temporal_PlainDateTime_from_partial_result;
pub extern fn temporal_PlainDateTime_from_partial(partial: PartialDateTime, overflow: ArithmeticOverflow_option) temporal_PlainDateTime_from_partial_result;
const union_unnamed_168 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_from_parsed_result = extern struct {
    unnamed_0: union_unnamed_168 = __helpers.zeroes(union_unnamed_168),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_from_parsed_result = struct_temporal_PlainDateTime_from_parsed_result;
pub extern fn temporal_PlainDateTime_from_parsed(parsed: ?*const ParsedDateTime) temporal_PlainDateTime_from_parsed_result;
const union_unnamed_169 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_from_epoch_milliseconds_result = extern struct {
    unnamed_0: union_unnamed_169 = __helpers.zeroes(union_unnamed_169),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_from_epoch_milliseconds_result = struct_temporal_PlainDateTime_from_epoch_milliseconds_result;
pub extern fn temporal_PlainDateTime_from_epoch_milliseconds(ms: i64, tz: TimeZone) temporal_PlainDateTime_from_epoch_milliseconds_result;
const union_unnamed_170 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_from_epoch_milliseconds_with_provider_result = extern struct {
    unnamed_0: union_unnamed_170 = __helpers.zeroes(union_unnamed_170),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_from_epoch_milliseconds_with_provider_result = struct_temporal_PlainDateTime_from_epoch_milliseconds_with_provider_result;
pub extern fn temporal_PlainDateTime_from_epoch_milliseconds_with_provider(ms: i64, tz: TimeZone, p: ?*const Provider) temporal_PlainDateTime_from_epoch_milliseconds_with_provider_result;
const union_unnamed_171 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_from_epoch_nanoseconds_result = extern struct {
    unnamed_0: union_unnamed_171 = __helpers.zeroes(union_unnamed_171),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_from_epoch_nanoseconds_result = struct_temporal_PlainDateTime_from_epoch_nanoseconds_result;
pub extern fn temporal_PlainDateTime_from_epoch_nanoseconds(ns: I128Nanoseconds, tz: TimeZone) temporal_PlainDateTime_from_epoch_nanoseconds_result;
const union_unnamed_172 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_from_epoch_nanoseconds_with_provider_result = extern struct {
    unnamed_0: union_unnamed_172 = __helpers.zeroes(union_unnamed_172),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_from_epoch_nanoseconds_with_provider_result = struct_temporal_PlainDateTime_from_epoch_nanoseconds_with_provider_result;
pub extern fn temporal_PlainDateTime_from_epoch_nanoseconds_with_provider(ns: I128Nanoseconds, tz: TimeZone, p: ?*const Provider) temporal_PlainDateTime_from_epoch_nanoseconds_with_provider_result;
const union_unnamed_173 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_with_result = extern struct {
    unnamed_0: union_unnamed_173 = __helpers.zeroes(union_unnamed_173),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_with_result = struct_temporal_PlainDateTime_with_result;
pub extern fn temporal_PlainDateTime_with(self: ?*const PlainDateTime, partial: PartialDateTime, overflow: ArithmeticOverflow_option) temporal_PlainDateTime_with_result;
const union_unnamed_174 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_with_time_result = extern struct {
    unnamed_0: union_unnamed_174 = __helpers.zeroes(union_unnamed_174),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_with_time_result = struct_temporal_PlainDateTime_with_time_result;
pub extern fn temporal_PlainDateTime_with_time(self: ?*const PlainDateTime, time: ?*const PlainTime) temporal_PlainDateTime_with_time_result;
pub extern fn temporal_PlainDateTime_with_calendar(self: ?*const PlainDateTime, calendar: AnyCalendarKind) ?*PlainDateTime;
const union_unnamed_175 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_175 = __helpers.zeroes(union_unnamed_175),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_from_utf8_result = struct_temporal_PlainDateTime_from_utf8_result;
pub extern fn temporal_PlainDateTime_from_utf8(s: DiplomatStringView) temporal_PlainDateTime_from_utf8_result;
const union_unnamed_176 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_176 = __helpers.zeroes(union_unnamed_176),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_from_utf16_result = struct_temporal_PlainDateTime_from_utf16_result;
pub extern fn temporal_PlainDateTime_from_utf16(s: DiplomatString16View) temporal_PlainDateTime_from_utf16_result;
pub extern fn temporal_PlainDateTime_hour(self: ?*const PlainDateTime) u8;
pub extern fn temporal_PlainDateTime_minute(self: ?*const PlainDateTime) u8;
pub extern fn temporal_PlainDateTime_second(self: ?*const PlainDateTime) u8;
pub extern fn temporal_PlainDateTime_millisecond(self: ?*const PlainDateTime) u16;
pub extern fn temporal_PlainDateTime_microsecond(self: ?*const PlainDateTime) u16;
pub extern fn temporal_PlainDateTime_nanosecond(self: ?*const PlainDateTime) u16;
pub extern fn temporal_PlainDateTime_calendar(self: ?*const PlainDateTime) ?*const Calendar;
pub extern fn temporal_PlainDateTime_year(self: ?*const PlainDateTime) i32;
pub extern fn temporal_PlainDateTime_month(self: ?*const PlainDateTime) u8;
pub extern fn temporal_PlainDateTime_month_code(self: ?*const PlainDateTime, write: [*c]DiplomatWrite) void;
pub extern fn temporal_PlainDateTime_day(self: ?*const PlainDateTime) u8;
pub extern fn temporal_PlainDateTime_day_of_week(self: ?*const PlainDateTime) u16;
pub extern fn temporal_PlainDateTime_day_of_year(self: ?*const PlainDateTime) u16;
const union_unnamed_177 = extern union {
    ok: u8,
};
pub const struct_temporal_PlainDateTime_week_of_year_result = extern struct {
    unnamed_0: union_unnamed_177 = __helpers.zeroes(union_unnamed_177),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_week_of_year_result = struct_temporal_PlainDateTime_week_of_year_result;
pub extern fn temporal_PlainDateTime_week_of_year(self: ?*const PlainDateTime) temporal_PlainDateTime_week_of_year_result;
const union_unnamed_178 = extern union {
    ok: i32,
};
pub const struct_temporal_PlainDateTime_year_of_week_result = extern struct {
    unnamed_0: union_unnamed_178 = __helpers.zeroes(union_unnamed_178),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_year_of_week_result = struct_temporal_PlainDateTime_year_of_week_result;
pub extern fn temporal_PlainDateTime_year_of_week(self: ?*const PlainDateTime) temporal_PlainDateTime_year_of_week_result;
pub extern fn temporal_PlainDateTime_days_in_week(self: ?*const PlainDateTime) u16;
pub extern fn temporal_PlainDateTime_days_in_month(self: ?*const PlainDateTime) u16;
pub extern fn temporal_PlainDateTime_days_in_year(self: ?*const PlainDateTime) u16;
pub extern fn temporal_PlainDateTime_months_in_year(self: ?*const PlainDateTime) u16;
pub extern fn temporal_PlainDateTime_in_leap_year(self: ?*const PlainDateTime) @"bool";
pub extern fn temporal_PlainDateTime_era(self: ?*const PlainDateTime, write: [*c]DiplomatWrite) void;
const union_unnamed_179 = extern union {
    ok: i32,
};
pub const struct_temporal_PlainDateTime_era_year_result = extern struct {
    unnamed_0: union_unnamed_179 = __helpers.zeroes(union_unnamed_179),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_era_year_result = struct_temporal_PlainDateTime_era_year_result;
pub extern fn temporal_PlainDateTime_era_year(self: ?*const PlainDateTime) temporal_PlainDateTime_era_year_result;
const union_unnamed_180 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_add_result = extern struct {
    unnamed_0: union_unnamed_180 = __helpers.zeroes(union_unnamed_180),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_add_result = struct_temporal_PlainDateTime_add_result;
pub extern fn temporal_PlainDateTime_add(self: ?*const PlainDateTime, duration: ?*const Duration, overflow: ArithmeticOverflow_option) temporal_PlainDateTime_add_result;
const union_unnamed_181 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_subtract_result = extern struct {
    unnamed_0: union_unnamed_181 = __helpers.zeroes(union_unnamed_181),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_subtract_result = struct_temporal_PlainDateTime_subtract_result;
pub extern fn temporal_PlainDateTime_subtract(self: ?*const PlainDateTime, duration: ?*const Duration, overflow: ArithmeticOverflow_option) temporal_PlainDateTime_subtract_result;
const union_unnamed_182 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_until_result = extern struct {
    unnamed_0: union_unnamed_182 = __helpers.zeroes(union_unnamed_182),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_until_result = struct_temporal_PlainDateTime_until_result;
pub extern fn temporal_PlainDateTime_until(self: ?*const PlainDateTime, other: ?*const PlainDateTime, settings: DifferenceSettings) temporal_PlainDateTime_until_result;
const union_unnamed_183 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_since_result = extern struct {
    unnamed_0: union_unnamed_183 = __helpers.zeroes(union_unnamed_183),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_since_result = struct_temporal_PlainDateTime_since_result;
pub extern fn temporal_PlainDateTime_since(self: ?*const PlainDateTime, other: ?*const PlainDateTime, settings: DifferenceSettings) temporal_PlainDateTime_since_result;
pub extern fn temporal_PlainDateTime_equals(self: ?*const PlainDateTime, other: ?*const PlainDateTime) @"bool";
pub extern fn temporal_PlainDateTime_compare(one: ?*const PlainDateTime, two: ?*const PlainDateTime) i8;
const union_unnamed_184 = extern union {
    ok: ?*PlainDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_round_result = extern struct {
    unnamed_0: union_unnamed_184 = __helpers.zeroes(union_unnamed_184),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_round_result = struct_temporal_PlainDateTime_round_result;
pub extern fn temporal_PlainDateTime_round(self: ?*const PlainDateTime, options: RoundingOptions) temporal_PlainDateTime_round_result;
pub extern fn temporal_PlainDateTime_to_plain_date(self: ?*const PlainDateTime) ?*PlainDate;
pub extern fn temporal_PlainDateTime_to_plain_time(self: ?*const PlainDateTime) ?*PlainTime;
const union_unnamed_185 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_to_zoned_date_time_result = extern struct {
    unnamed_0: union_unnamed_185 = __helpers.zeroes(union_unnamed_185),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_to_zoned_date_time_result = struct_temporal_PlainDateTime_to_zoned_date_time_result;
pub extern fn temporal_PlainDateTime_to_zoned_date_time(self: ?*const PlainDateTime, time_zone: TimeZone, disambiguation: Disambiguation) temporal_PlainDateTime_to_zoned_date_time_result;
const union_unnamed_186 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_to_zoned_date_time_with_provider_result = extern struct {
    unnamed_0: union_unnamed_186 = __helpers.zeroes(union_unnamed_186),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_to_zoned_date_time_with_provider_result = struct_temporal_PlainDateTime_to_zoned_date_time_with_provider_result;
pub extern fn temporal_PlainDateTime_to_zoned_date_time_with_provider(self: ?*const PlainDateTime, time_zone: TimeZone, disambiguation: Disambiguation, p: ?*const Provider) temporal_PlainDateTime_to_zoned_date_time_with_provider_result;
const union_unnamed_187 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_epoch_ms_for_utc_result = extern struct {
    unnamed_0: union_unnamed_187 = __helpers.zeroes(union_unnamed_187),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_epoch_ms_for_utc_result = struct_temporal_PlainDateTime_epoch_ms_for_utc_result;
pub extern fn temporal_PlainDateTime_epoch_ms_for_utc(self: ?*const PlainDateTime) temporal_PlainDateTime_epoch_ms_for_utc_result;
const union_unnamed_188 = extern union {
    err: TemporalError,
};
pub const struct_temporal_PlainDateTime_to_ixdtf_string_result = extern struct {
    unnamed_0: union_unnamed_188 = __helpers.zeroes(union_unnamed_188),
    is_ok: @"bool" = false,
};
pub const temporal_PlainDateTime_to_ixdtf_string_result = struct_temporal_PlainDateTime_to_ixdtf_string_result;
pub extern fn temporal_PlainDateTime_to_ixdtf_string(self: ?*const PlainDateTime, options: ToStringRoundingOptions, display_calendar: DisplayCalendar, write: [*c]DiplomatWrite) temporal_PlainDateTime_to_ixdtf_string_result;
pub extern fn temporal_PlainDateTime_clone(self: ?*const PlainDateTime) ?*PlainDateTime;
pub extern fn temporal_PlainDateTime_destroy(self: ?*PlainDateTime) void;
const union_unnamed_189 = extern union {
    ok: ?*PlainMonthDay,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_try_new_with_overflow_result = extern struct {
    unnamed_0: union_unnamed_189 = __helpers.zeroes(union_unnamed_189),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_try_new_with_overflow_result = struct_temporal_PlainMonthDay_try_new_with_overflow_result;
pub extern fn temporal_PlainMonthDay_try_new_with_overflow(month: u8, day: u8, calendar: AnyCalendarKind, overflow: ArithmeticOverflow, ref_year: OptionI32) temporal_PlainMonthDay_try_new_with_overflow_result;
const union_unnamed_190 = extern union {
    ok: ?*PlainMonthDay,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_from_partial_result = extern struct {
    unnamed_0: union_unnamed_190 = __helpers.zeroes(union_unnamed_190),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_from_partial_result = struct_temporal_PlainMonthDay_from_partial_result;
pub extern fn temporal_PlainMonthDay_from_partial(partial: PartialDate, overflow: ArithmeticOverflow_option) temporal_PlainMonthDay_from_partial_result;
const union_unnamed_191 = extern union {
    ok: ?*PlainMonthDay,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_from_parsed_result = extern struct {
    unnamed_0: union_unnamed_191 = __helpers.zeroes(union_unnamed_191),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_from_parsed_result = struct_temporal_PlainMonthDay_from_parsed_result;
pub extern fn temporal_PlainMonthDay_from_parsed(parsed: ?*const ParsedDate) temporal_PlainMonthDay_from_parsed_result;
const union_unnamed_192 = extern union {
    ok: ?*PlainMonthDay,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_with_result = extern struct {
    unnamed_0: union_unnamed_192 = __helpers.zeroes(union_unnamed_192),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_with_result = struct_temporal_PlainMonthDay_with_result;
pub extern fn temporal_PlainMonthDay_with(self: ?*const PlainMonthDay, partial: PartialDate, overflow: ArithmeticOverflow_option) temporal_PlainMonthDay_with_result;
pub extern fn temporal_PlainMonthDay_equals(self: ?*const PlainMonthDay, other: ?*const PlainMonthDay) @"bool";
const union_unnamed_193 = extern union {
    ok: ?*PlainMonthDay,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_193 = __helpers.zeroes(union_unnamed_193),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_from_utf8_result = struct_temporal_PlainMonthDay_from_utf8_result;
pub extern fn temporal_PlainMonthDay_from_utf8(s: DiplomatStringView) temporal_PlainMonthDay_from_utf8_result;
const union_unnamed_194 = extern union {
    ok: ?*PlainMonthDay,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_194 = __helpers.zeroes(union_unnamed_194),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_from_utf16_result = struct_temporal_PlainMonthDay_from_utf16_result;
pub extern fn temporal_PlainMonthDay_from_utf16(s: DiplomatString16View) temporal_PlainMonthDay_from_utf16_result;
pub extern fn temporal_PlainMonthDay_day(self: ?*const PlainMonthDay) u8;
pub extern fn temporal_PlainMonthDay_calendar(self: ?*const PlainMonthDay) ?*const Calendar;
pub extern fn temporal_PlainMonthDay_month(self: ?*const PlainMonthDay) u8;
pub extern fn temporal_PlainMonthDay_month_code(self: ?*const PlainMonthDay, write: [*c]DiplomatWrite) void;
pub extern fn temporal_PlainMonthDay_reference_year(self: ?*const PlainMonthDay) i32;
const union_unnamed_195 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_to_plain_date_result = extern struct {
    unnamed_0: union_unnamed_195 = __helpers.zeroes(union_unnamed_195),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_to_plain_date_result = struct_temporal_PlainMonthDay_to_plain_date_result;
pub extern fn temporal_PlainMonthDay_to_plain_date(self: ?*const PlainMonthDay, year: PartialDate_option) temporal_PlainMonthDay_to_plain_date_result;
const union_unnamed_196 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_epoch_ms_for_utc_result = extern struct {
    unnamed_0: union_unnamed_196 = __helpers.zeroes(union_unnamed_196),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_epoch_ms_for_utc_result = struct_temporal_PlainMonthDay_epoch_ms_for_utc_result;
pub extern fn temporal_PlainMonthDay_epoch_ms_for_utc(self: ?*const PlainMonthDay) temporal_PlainMonthDay_epoch_ms_for_utc_result;
const union_unnamed_197 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_epoch_ms_for_result = extern struct {
    unnamed_0: union_unnamed_197 = __helpers.zeroes(union_unnamed_197),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_epoch_ms_for_result = struct_temporal_PlainMonthDay_epoch_ms_for_result;
pub extern fn temporal_PlainMonthDay_epoch_ms_for(self: ?*const PlainMonthDay, time_zone: TimeZone) temporal_PlainMonthDay_epoch_ms_for_result;
const union_unnamed_198 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainMonthDay_epoch_ms_for_with_provider_result = extern struct {
    unnamed_0: union_unnamed_198 = __helpers.zeroes(union_unnamed_198),
    is_ok: @"bool" = false,
};
pub const temporal_PlainMonthDay_epoch_ms_for_with_provider_result = struct_temporal_PlainMonthDay_epoch_ms_for_with_provider_result;
pub extern fn temporal_PlainMonthDay_epoch_ms_for_with_provider(self: ?*const PlainMonthDay, time_zone: TimeZone, p: ?*const Provider) temporal_PlainMonthDay_epoch_ms_for_with_provider_result;
pub extern fn temporal_PlainMonthDay_to_ixdtf_string(self: ?*const PlainMonthDay, display_calendar: DisplayCalendar, write: [*c]DiplomatWrite) void;
pub extern fn temporal_PlainMonthDay_clone(self: ?*const PlainMonthDay) ?*PlainMonthDay;
pub extern fn temporal_PlainMonthDay_destroy(self: ?*PlainMonthDay) void;
const union_unnamed_199 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_try_new_constrain_result = extern struct {
    unnamed_0: union_unnamed_199 = __helpers.zeroes(union_unnamed_199),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_try_new_constrain_result = struct_temporal_PlainTime_try_new_constrain_result;
pub extern fn temporal_PlainTime_try_new_constrain(hour: u8, minute: u8, second: u8, millisecond: u16, microsecond: u16, nanosecond: u16) temporal_PlainTime_try_new_constrain_result;
const union_unnamed_200 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_try_new_result = extern struct {
    unnamed_0: union_unnamed_200 = __helpers.zeroes(union_unnamed_200),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_try_new_result = struct_temporal_PlainTime_try_new_result;
pub extern fn temporal_PlainTime_try_new(hour: u8, minute: u8, second: u8, millisecond: u16, microsecond: u16, nanosecond: u16) temporal_PlainTime_try_new_result;
const union_unnamed_201 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_from_partial_result = extern struct {
    unnamed_0: union_unnamed_201 = __helpers.zeroes(union_unnamed_201),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_from_partial_result = struct_temporal_PlainTime_from_partial_result;
pub extern fn temporal_PlainTime_from_partial(partial: PartialTime, overflow: ArithmeticOverflow_option) temporal_PlainTime_from_partial_result;
const union_unnamed_202 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_from_epoch_milliseconds_result = extern struct {
    unnamed_0: union_unnamed_202 = __helpers.zeroes(union_unnamed_202),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_from_epoch_milliseconds_result = struct_temporal_PlainTime_from_epoch_milliseconds_result;
pub extern fn temporal_PlainTime_from_epoch_milliseconds(ms: i64, tz: TimeZone) temporal_PlainTime_from_epoch_milliseconds_result;
const union_unnamed_203 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_from_epoch_milliseconds_with_provider_result = extern struct {
    unnamed_0: union_unnamed_203 = __helpers.zeroes(union_unnamed_203),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_from_epoch_milliseconds_with_provider_result = struct_temporal_PlainTime_from_epoch_milliseconds_with_provider_result;
pub extern fn temporal_PlainTime_from_epoch_milliseconds_with_provider(ms: i64, tz: TimeZone, p: ?*const Provider) temporal_PlainTime_from_epoch_milliseconds_with_provider_result;
const union_unnamed_204 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_from_epoch_nanoseconds_result = extern struct {
    unnamed_0: union_unnamed_204 = __helpers.zeroes(union_unnamed_204),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_from_epoch_nanoseconds_result = struct_temporal_PlainTime_from_epoch_nanoseconds_result;
pub extern fn temporal_PlainTime_from_epoch_nanoseconds(ns: I128Nanoseconds, tz: TimeZone) temporal_PlainTime_from_epoch_nanoseconds_result;
const union_unnamed_205 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_from_epoch_nanoseconds_with_provider_result = extern struct {
    unnamed_0: union_unnamed_205 = __helpers.zeroes(union_unnamed_205),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_from_epoch_nanoseconds_with_provider_result = struct_temporal_PlainTime_from_epoch_nanoseconds_with_provider_result;
pub extern fn temporal_PlainTime_from_epoch_nanoseconds_with_provider(ns: I128Nanoseconds, tz: TimeZone, p: ?*const Provider) temporal_PlainTime_from_epoch_nanoseconds_with_provider_result;
const union_unnamed_206 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_epoch_ms_for_utc_result = extern struct {
    unnamed_0: union_unnamed_206 = __helpers.zeroes(union_unnamed_206),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_epoch_ms_for_utc_result = struct_temporal_PlainTime_epoch_ms_for_utc_result;
pub extern fn temporal_PlainTime_epoch_ms_for_utc(self: ?*const PlainTime) temporal_PlainTime_epoch_ms_for_utc_result;
const union_unnamed_207 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_with_result = extern struct {
    unnamed_0: union_unnamed_207 = __helpers.zeroes(union_unnamed_207),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_with_result = struct_temporal_PlainTime_with_result;
pub extern fn temporal_PlainTime_with(self: ?*const PlainTime, partial: PartialTime, overflow: ArithmeticOverflow_option) temporal_PlainTime_with_result;
const union_unnamed_208 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_208 = __helpers.zeroes(union_unnamed_208),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_from_utf8_result = struct_temporal_PlainTime_from_utf8_result;
pub extern fn temporal_PlainTime_from_utf8(s: DiplomatStringView) temporal_PlainTime_from_utf8_result;
const union_unnamed_209 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_209 = __helpers.zeroes(union_unnamed_209),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_from_utf16_result = struct_temporal_PlainTime_from_utf16_result;
pub extern fn temporal_PlainTime_from_utf16(s: DiplomatString16View) temporal_PlainTime_from_utf16_result;
pub extern fn temporal_PlainTime_hour(self: ?*const PlainTime) u8;
pub extern fn temporal_PlainTime_minute(self: ?*const PlainTime) u8;
pub extern fn temporal_PlainTime_second(self: ?*const PlainTime) u8;
pub extern fn temporal_PlainTime_millisecond(self: ?*const PlainTime) u16;
pub extern fn temporal_PlainTime_microsecond(self: ?*const PlainTime) u16;
pub extern fn temporal_PlainTime_nanosecond(self: ?*const PlainTime) u16;
const union_unnamed_210 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_add_result = extern struct {
    unnamed_0: union_unnamed_210 = __helpers.zeroes(union_unnamed_210),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_add_result = struct_temporal_PlainTime_add_result;
pub extern fn temporal_PlainTime_add(self: ?*const PlainTime, duration: ?*const Duration) temporal_PlainTime_add_result;
const union_unnamed_211 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_subtract_result = extern struct {
    unnamed_0: union_unnamed_211 = __helpers.zeroes(union_unnamed_211),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_subtract_result = struct_temporal_PlainTime_subtract_result;
pub extern fn temporal_PlainTime_subtract(self: ?*const PlainTime, duration: ?*const Duration) temporal_PlainTime_subtract_result;
const union_unnamed_212 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_until_result = extern struct {
    unnamed_0: union_unnamed_212 = __helpers.zeroes(union_unnamed_212),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_until_result = struct_temporal_PlainTime_until_result;
pub extern fn temporal_PlainTime_until(self: ?*const PlainTime, other: ?*const PlainTime, settings: DifferenceSettings) temporal_PlainTime_until_result;
const union_unnamed_213 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_since_result = extern struct {
    unnamed_0: union_unnamed_213 = __helpers.zeroes(union_unnamed_213),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_since_result = struct_temporal_PlainTime_since_result;
pub extern fn temporal_PlainTime_since(self: ?*const PlainTime, other: ?*const PlainTime, settings: DifferenceSettings) temporal_PlainTime_since_result;
pub extern fn temporal_PlainTime_equals(self: ?*const PlainTime, other: ?*const PlainTime) @"bool";
pub extern fn temporal_PlainTime_compare(one: ?*const PlainTime, two: ?*const PlainTime) i8;
const union_unnamed_214 = extern union {
    ok: ?*PlainTime,
    err: TemporalError,
};
pub const struct_temporal_PlainTime_round_result = extern struct {
    unnamed_0: union_unnamed_214 = __helpers.zeroes(union_unnamed_214),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_round_result = struct_temporal_PlainTime_round_result;
pub extern fn temporal_PlainTime_round(self: ?*const PlainTime, options: RoundingOptions) temporal_PlainTime_round_result;
const union_unnamed_215 = extern union {
    err: TemporalError,
};
pub const struct_temporal_PlainTime_to_ixdtf_string_result = extern struct {
    unnamed_0: union_unnamed_215 = __helpers.zeroes(union_unnamed_215),
    is_ok: @"bool" = false,
};
pub const temporal_PlainTime_to_ixdtf_string_result = struct_temporal_PlainTime_to_ixdtf_string_result;
pub extern fn temporal_PlainTime_to_ixdtf_string(self: ?*const PlainTime, options: ToStringRoundingOptions, write: [*c]DiplomatWrite) temporal_PlainTime_to_ixdtf_string_result;
pub extern fn temporal_PlainTime_clone(self: ?*const PlainTime) ?*PlainTime;
pub extern fn temporal_PlainTime_destroy(self: ?*PlainTime) void;
const union_unnamed_216 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_try_new_with_overflow_result = extern struct {
    unnamed_0: union_unnamed_216 = __helpers.zeroes(union_unnamed_216),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_try_new_with_overflow_result = struct_temporal_PlainYearMonth_try_new_with_overflow_result;
pub extern fn temporal_PlainYearMonth_try_new_with_overflow(year: i32, month: u8, reference_day: OptionU8, calendar: AnyCalendarKind, overflow: ArithmeticOverflow) temporal_PlainYearMonth_try_new_with_overflow_result;
const union_unnamed_217 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_from_partial_result = extern struct {
    unnamed_0: union_unnamed_217 = __helpers.zeroes(union_unnamed_217),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_from_partial_result = struct_temporal_PlainYearMonth_from_partial_result;
pub extern fn temporal_PlainYearMonth_from_partial(partial: PartialDate, overflow: ArithmeticOverflow_option) temporal_PlainYearMonth_from_partial_result;
const union_unnamed_218 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_from_parsed_result = extern struct {
    unnamed_0: union_unnamed_218 = __helpers.zeroes(union_unnamed_218),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_from_parsed_result = struct_temporal_PlainYearMonth_from_parsed_result;
pub extern fn temporal_PlainYearMonth_from_parsed(parsed: ?*const ParsedDate) temporal_PlainYearMonth_from_parsed_result;
const union_unnamed_219 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_with_result = extern struct {
    unnamed_0: union_unnamed_219 = __helpers.zeroes(union_unnamed_219),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_with_result = struct_temporal_PlainYearMonth_with_result;
pub extern fn temporal_PlainYearMonth_with(self: ?*const PlainYearMonth, partial: PartialDate, overflow: ArithmeticOverflow_option) temporal_PlainYearMonth_with_result;
const union_unnamed_220 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_220 = __helpers.zeroes(union_unnamed_220),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_from_utf8_result = struct_temporal_PlainYearMonth_from_utf8_result;
pub extern fn temporal_PlainYearMonth_from_utf8(s: DiplomatStringView) temporal_PlainYearMonth_from_utf8_result;
const union_unnamed_221 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_221 = __helpers.zeroes(union_unnamed_221),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_from_utf16_result = struct_temporal_PlainYearMonth_from_utf16_result;
pub extern fn temporal_PlainYearMonth_from_utf16(s: DiplomatString16View) temporal_PlainYearMonth_from_utf16_result;
pub extern fn temporal_PlainYearMonth_year(self: ?*const PlainYearMonth) i32;
pub extern fn temporal_PlainYearMonth_month(self: ?*const PlainYearMonth) u8;
pub extern fn temporal_PlainYearMonth_month_code(self: ?*const PlainYearMonth, write: [*c]DiplomatWrite) void;
pub extern fn temporal_PlainYearMonth_in_leap_year(self: ?*const PlainYearMonth) @"bool";
pub extern fn temporal_PlainYearMonth_days_in_month(self: ?*const PlainYearMonth) u16;
pub extern fn temporal_PlainYearMonth_days_in_year(self: ?*const PlainYearMonth) u16;
pub extern fn temporal_PlainYearMonth_months_in_year(self: ?*const PlainYearMonth) u16;
pub extern fn temporal_PlainYearMonth_era(self: ?*const PlainYearMonth, write: [*c]DiplomatWrite) void;
const union_unnamed_222 = extern union {
    ok: i32,
};
pub const struct_temporal_PlainYearMonth_era_year_result = extern struct {
    unnamed_0: union_unnamed_222 = __helpers.zeroes(union_unnamed_222),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_era_year_result = struct_temporal_PlainYearMonth_era_year_result;
pub extern fn temporal_PlainYearMonth_era_year(self: ?*const PlainYearMonth) temporal_PlainYearMonth_era_year_result;
pub extern fn temporal_PlainYearMonth_reference_day(self: ?*const PlainYearMonth) u8;
pub extern fn temporal_PlainYearMonth_calendar(self: ?*const PlainYearMonth) ?*const Calendar;
const union_unnamed_223 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_add_result = extern struct {
    unnamed_0: union_unnamed_223 = __helpers.zeroes(union_unnamed_223),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_add_result = struct_temporal_PlainYearMonth_add_result;
pub extern fn temporal_PlainYearMonth_add(self: ?*const PlainYearMonth, duration: ?*const Duration, overflow: ArithmeticOverflow) temporal_PlainYearMonth_add_result;
const union_unnamed_224 = extern union {
    ok: ?*PlainYearMonth,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_subtract_result = extern struct {
    unnamed_0: union_unnamed_224 = __helpers.zeroes(union_unnamed_224),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_subtract_result = struct_temporal_PlainYearMonth_subtract_result;
pub extern fn temporal_PlainYearMonth_subtract(self: ?*const PlainYearMonth, duration: ?*const Duration, overflow: ArithmeticOverflow) temporal_PlainYearMonth_subtract_result;
const union_unnamed_225 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_until_result = extern struct {
    unnamed_0: union_unnamed_225 = __helpers.zeroes(union_unnamed_225),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_until_result = struct_temporal_PlainYearMonth_until_result;
pub extern fn temporal_PlainYearMonth_until(self: ?*const PlainYearMonth, other: ?*const PlainYearMonth, settings: DifferenceSettings) temporal_PlainYearMonth_until_result;
const union_unnamed_226 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_since_result = extern struct {
    unnamed_0: union_unnamed_226 = __helpers.zeroes(union_unnamed_226),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_since_result = struct_temporal_PlainYearMonth_since_result;
pub extern fn temporal_PlainYearMonth_since(self: ?*const PlainYearMonth, other: ?*const PlainYearMonth, settings: DifferenceSettings) temporal_PlainYearMonth_since_result;
pub extern fn temporal_PlainYearMonth_equals(self: ?*const PlainYearMonth, other: ?*const PlainYearMonth) @"bool";
pub extern fn temporal_PlainYearMonth_compare(one: ?*const PlainYearMonth, two: ?*const PlainYearMonth) i8;
const union_unnamed_227 = extern union {
    ok: ?*PlainDate,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_to_plain_date_result = extern struct {
    unnamed_0: union_unnamed_227 = __helpers.zeroes(union_unnamed_227),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_to_plain_date_result = struct_temporal_PlainYearMonth_to_plain_date_result;
pub extern fn temporal_PlainYearMonth_to_plain_date(self: ?*const PlainYearMonth, day: PartialDate_option) temporal_PlainYearMonth_to_plain_date_result;
const union_unnamed_228 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_epoch_ms_for_utc_result = extern struct {
    unnamed_0: union_unnamed_228 = __helpers.zeroes(union_unnamed_228),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_epoch_ms_for_utc_result = struct_temporal_PlainYearMonth_epoch_ms_for_utc_result;
pub extern fn temporal_PlainYearMonth_epoch_ms_for_utc(self: ?*const PlainYearMonth) temporal_PlainYearMonth_epoch_ms_for_utc_result;
const union_unnamed_229 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_epoch_ms_for_result = extern struct {
    unnamed_0: union_unnamed_229 = __helpers.zeroes(union_unnamed_229),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_epoch_ms_for_result = struct_temporal_PlainYearMonth_epoch_ms_for_result;
pub extern fn temporal_PlainYearMonth_epoch_ms_for(self: ?*const PlainYearMonth, time_zone: TimeZone) temporal_PlainYearMonth_epoch_ms_for_result;
const union_unnamed_230 = extern union {
    ok: i64,
    err: TemporalError,
};
pub const struct_temporal_PlainYearMonth_epoch_ms_for_with_provider_result = extern struct {
    unnamed_0: union_unnamed_230 = __helpers.zeroes(union_unnamed_230),
    is_ok: @"bool" = false,
};
pub const temporal_PlainYearMonth_epoch_ms_for_with_provider_result = struct_temporal_PlainYearMonth_epoch_ms_for_with_provider_result;
pub extern fn temporal_PlainYearMonth_epoch_ms_for_with_provider(self: ?*const PlainYearMonth, time_zone: TimeZone, p: ?*const Provider) temporal_PlainYearMonth_epoch_ms_for_with_provider_result;
pub extern fn temporal_PlainYearMonth_to_ixdtf_string(self: ?*const PlainYearMonth, display_calendar: DisplayCalendar, write: [*c]DiplomatWrite) void;
pub extern fn temporal_PlainYearMonth_clone(self: ?*const PlainYearMonth) ?*PlainYearMonth;
pub extern fn temporal_PlainYearMonth_destroy(self: ?*PlainYearMonth) void;
const union_unnamed_231 = extern union {
    ok: TimeZone,
    err: TemporalError,
};
pub const struct_temporal_TimeZone_try_from_identifier_str_result = extern struct {
    unnamed_0: union_unnamed_231 = __helpers.zeroes(union_unnamed_231),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_try_from_identifier_str_result = struct_temporal_TimeZone_try_from_identifier_str_result;
pub extern fn temporal_TimeZone_try_from_identifier_str(ident: DiplomatStringView) temporal_TimeZone_try_from_identifier_str_result;
const union_unnamed_232 = extern union {
    ok: TimeZone,
    err: TemporalError,
};
pub const struct_temporal_TimeZone_try_from_identifier_str_with_provider_result = extern struct {
    unnamed_0: union_unnamed_232 = __helpers.zeroes(union_unnamed_232),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_try_from_identifier_str_with_provider_result = struct_temporal_TimeZone_try_from_identifier_str_with_provider_result;
pub extern fn temporal_TimeZone_try_from_identifier_str_with_provider(ident: DiplomatStringView, p: ?*const Provider) temporal_TimeZone_try_from_identifier_str_with_provider_result;
const union_unnamed_233 = extern union {
    ok: TimeZone,
    err: TemporalError,
};
pub const struct_temporal_TimeZone_try_from_offset_str_result = extern struct {
    unnamed_0: union_unnamed_233 = __helpers.zeroes(union_unnamed_233),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_try_from_offset_str_result = struct_temporal_TimeZone_try_from_offset_str_result;
pub extern fn temporal_TimeZone_try_from_offset_str(ident: DiplomatStringView) temporal_TimeZone_try_from_offset_str_result;
const union_unnamed_234 = extern union {
    ok: TimeZone,
    err: TemporalError,
};
pub const struct_temporal_TimeZone_try_from_str_result = extern struct {
    unnamed_0: union_unnamed_234 = __helpers.zeroes(union_unnamed_234),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_try_from_str_result = struct_temporal_TimeZone_try_from_str_result;
pub extern fn temporal_TimeZone_try_from_str(ident: DiplomatStringView) temporal_TimeZone_try_from_str_result;
const union_unnamed_235 = extern union {
    ok: TimeZone,
    err: TemporalError,
};
pub const struct_temporal_TimeZone_try_from_str_with_provider_result = extern struct {
    unnamed_0: union_unnamed_235 = __helpers.zeroes(union_unnamed_235),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_try_from_str_with_provider_result = struct_temporal_TimeZone_try_from_str_with_provider_result;
pub extern fn temporal_TimeZone_try_from_str_with_provider(ident: DiplomatStringView, p: ?*const Provider) temporal_TimeZone_try_from_str_with_provider_result;
pub extern fn temporal_TimeZone_identifier(self: TimeZone, write: [*c]DiplomatWrite) void;
const union_unnamed_236 = extern union {
    err: TemporalError,
};
pub const struct_temporal_TimeZone_identifier_with_provider_result = extern struct {
    unnamed_0: union_unnamed_236 = __helpers.zeroes(union_unnamed_236),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_identifier_with_provider_result = struct_temporal_TimeZone_identifier_with_provider_result;
pub extern fn temporal_TimeZone_identifier_with_provider(self: TimeZone, p: ?*const Provider, write: [*c]DiplomatWrite) temporal_TimeZone_identifier_with_provider_result;
pub extern fn temporal_TimeZone_utc() TimeZone;
const union_unnamed_237 = extern union {
    ok: TimeZone,
    err: TemporalError,
};
pub const struct_temporal_TimeZone_utc_with_provider_result = extern struct {
    unnamed_0: union_unnamed_237 = __helpers.zeroes(union_unnamed_237),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_utc_with_provider_result = struct_temporal_TimeZone_utc_with_provider_result;
pub extern fn temporal_TimeZone_utc_with_provider(p: ?*const Provider) temporal_TimeZone_utc_with_provider_result;
pub extern fn temporal_TimeZone_zero() TimeZone;
const union_unnamed_238 = extern union {
    ok: TimeZone,
    err: TemporalError,
};
pub const struct_temporal_TimeZone_primary_identifier_result = extern struct {
    unnamed_0: union_unnamed_238 = __helpers.zeroes(union_unnamed_238),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_primary_identifier_result = struct_temporal_TimeZone_primary_identifier_result;
pub extern fn temporal_TimeZone_primary_identifier(self: TimeZone) temporal_TimeZone_primary_identifier_result;
const union_unnamed_239 = extern union {
    ok: TimeZone,
    err: TemporalError,
};
pub const struct_temporal_TimeZone_primary_identifier_with_provider_result = extern struct {
    unnamed_0: union_unnamed_239 = __helpers.zeroes(union_unnamed_239),
    is_ok: @"bool" = false,
};
pub const temporal_TimeZone_primary_identifier_with_provider_result = struct_temporal_TimeZone_primary_identifier_with_provider_result;
pub extern fn temporal_TimeZone_primary_identifier_with_provider(self: TimeZone, p: ?*const Provider) temporal_TimeZone_primary_identifier_with_provider_result;
pub const DisplayOffset_Auto: c_int = 0;
pub const DisplayOffset_Never: c_int = 1;
pub const enum_DisplayOffset = c_uint;
pub const DisplayOffset = enum_DisplayOffset;
const union_unnamed_240 = extern union {
    ok: DisplayOffset,
};
pub const struct_DisplayOffset_option = extern struct {
    unnamed_0: union_unnamed_240 = __helpers.zeroes(union_unnamed_240),
    is_ok: @"bool" = false,
};
pub const DisplayOffset_option = struct_DisplayOffset_option;
pub const DisplayTimeZone_Auto: c_int = 0;
pub const DisplayTimeZone_Never: c_int = 1;
pub const DisplayTimeZone_Critical: c_int = 2;
pub const enum_DisplayTimeZone = c_uint;
pub const DisplayTimeZone = enum_DisplayTimeZone;
const union_unnamed_241 = extern union {
    ok: DisplayTimeZone,
};
pub const struct_DisplayTimeZone_option = extern struct {
    unnamed_0: union_unnamed_241 = __helpers.zeroes(union_unnamed_241),
    is_ok: @"bool" = false,
};
pub const DisplayTimeZone_option = struct_DisplayTimeZone_option;
pub const OffsetDisambiguation_Use: c_int = 0;
pub const OffsetDisambiguation_Prefer: c_int = 1;
pub const OffsetDisambiguation_Ignore: c_int = 2;
pub const OffsetDisambiguation_Reject: c_int = 3;
pub const enum_OffsetDisambiguation = c_uint;
pub const OffsetDisambiguation = enum_OffsetDisambiguation;
const union_unnamed_242 = extern union {
    ok: OffsetDisambiguation,
};
pub const struct_OffsetDisambiguation_option = extern struct {
    unnamed_0: union_unnamed_242 = __helpers.zeroes(union_unnamed_242),
    is_ok: @"bool" = false,
};
pub const OffsetDisambiguation_option = struct_OffsetDisambiguation_option;
pub const struct_PartialZonedDateTime = extern struct {
    date: PartialDate = __helpers.zeroes(PartialDate),
    time: PartialTime = __helpers.zeroes(PartialTime),
    offset: OptionStringView = __helpers.zeroes(OptionStringView),
    timezone: TimeZone_option = __helpers.zeroes(TimeZone_option),
    pub const temporal_ZonedDateTime_from_partial = __root.temporal_ZonedDateTime_from_partial;
    pub const temporal_ZonedDateTime_from_partial_with_provider = __root.temporal_ZonedDateTime_from_partial_with_provider;
    pub const partial = __root.temporal_ZonedDateTime_from_partial;
    pub const provider = __root.temporal_ZonedDateTime_from_partial_with_provider;
};
pub const PartialZonedDateTime = struct_PartialZonedDateTime;
const union_unnamed_243 = extern union {
    ok: PartialZonedDateTime,
};
pub const struct_PartialZonedDateTime_option = extern struct {
    unnamed_0: union_unnamed_243 = __helpers.zeroes(union_unnamed_243),
    is_ok: @"bool" = false,
};
pub const PartialZonedDateTime_option = struct_PartialZonedDateTime_option;
pub const TransitionDirection_Next: c_int = 0;
pub const TransitionDirection_Previous: c_int = 1;
pub const enum_TransitionDirection = c_uint;
pub const TransitionDirection = enum_TransitionDirection;
const union_unnamed_244 = extern union {
    ok: TransitionDirection,
};
pub const struct_TransitionDirection_option = extern struct {
    unnamed_0: union_unnamed_244 = __helpers.zeroes(union_unnamed_244),
    is_ok: @"bool" = false,
};
pub const TransitionDirection_option = struct_TransitionDirection_option;
const union_unnamed_245 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_try_new_result = extern struct {
    unnamed_0: union_unnamed_245 = __helpers.zeroes(union_unnamed_245),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_try_new_result = struct_temporal_ZonedDateTime_try_new_result;
pub extern fn temporal_ZonedDateTime_try_new(nanosecond: I128Nanoseconds, calendar: AnyCalendarKind, time_zone: TimeZone) temporal_ZonedDateTime_try_new_result;
const union_unnamed_246 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_try_new_with_provider_result = extern struct {
    unnamed_0: union_unnamed_246 = __helpers.zeroes(union_unnamed_246),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_try_new_with_provider_result = struct_temporal_ZonedDateTime_try_new_with_provider_result;
pub extern fn temporal_ZonedDateTime_try_new_with_provider(nanosecond: I128Nanoseconds, calendar: AnyCalendarKind, time_zone: TimeZone, p: ?*const Provider) temporal_ZonedDateTime_try_new_with_provider_result;
const union_unnamed_247 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_partial_result = extern struct {
    unnamed_0: union_unnamed_247 = __helpers.zeroes(union_unnamed_247),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_partial_result = struct_temporal_ZonedDateTime_from_partial_result;
pub extern fn temporal_ZonedDateTime_from_partial(partial: PartialZonedDateTime, overflow: ArithmeticOverflow_option, disambiguation: Disambiguation_option, offset_option: OffsetDisambiguation_option) temporal_ZonedDateTime_from_partial_result;
const union_unnamed_248 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_partial_with_provider_result = extern struct {
    unnamed_0: union_unnamed_248 = __helpers.zeroes(union_unnamed_248),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_partial_with_provider_result = struct_temporal_ZonedDateTime_from_partial_with_provider_result;
pub extern fn temporal_ZonedDateTime_from_partial_with_provider(partial: PartialZonedDateTime, overflow: ArithmeticOverflow_option, disambiguation: Disambiguation_option, offset_option: OffsetDisambiguation_option, p: ?*const Provider) temporal_ZonedDateTime_from_partial_with_provider_result;
const union_unnamed_249 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_parsed_result = extern struct {
    unnamed_0: union_unnamed_249 = __helpers.zeroes(union_unnamed_249),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_parsed_result = struct_temporal_ZonedDateTime_from_parsed_result;
pub extern fn temporal_ZonedDateTime_from_parsed(parsed: ?*const ParsedZonedDateTime, disambiguation: Disambiguation, offset_option: OffsetDisambiguation) temporal_ZonedDateTime_from_parsed_result;
const union_unnamed_250 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_parsed_with_provider_result = extern struct {
    unnamed_0: union_unnamed_250 = __helpers.zeroes(union_unnamed_250),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_parsed_with_provider_result = struct_temporal_ZonedDateTime_from_parsed_with_provider_result;
pub extern fn temporal_ZonedDateTime_from_parsed_with_provider(parsed: ?*const ParsedZonedDateTime, disambiguation: Disambiguation, offset_option: OffsetDisambiguation, p: ?*const Provider) temporal_ZonedDateTime_from_parsed_with_provider_result;
const union_unnamed_251 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_utf8_result = extern struct {
    unnamed_0: union_unnamed_251 = __helpers.zeroes(union_unnamed_251),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_utf8_result = struct_temporal_ZonedDateTime_from_utf8_result;
pub extern fn temporal_ZonedDateTime_from_utf8(s: DiplomatStringView, disambiguation: Disambiguation, offset_disambiguation: OffsetDisambiguation) temporal_ZonedDateTime_from_utf8_result;
const union_unnamed_252 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_utf8_with_provider_result = extern struct {
    unnamed_0: union_unnamed_252 = __helpers.zeroes(union_unnamed_252),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_utf8_with_provider_result = struct_temporal_ZonedDateTime_from_utf8_with_provider_result;
pub extern fn temporal_ZonedDateTime_from_utf8_with_provider(s: DiplomatStringView, disambiguation: Disambiguation, offset_disambiguation: OffsetDisambiguation, p: ?*const Provider) temporal_ZonedDateTime_from_utf8_with_provider_result;
const union_unnamed_253 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_utf16_result = extern struct {
    unnamed_0: union_unnamed_253 = __helpers.zeroes(union_unnamed_253),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_utf16_result = struct_temporal_ZonedDateTime_from_utf16_result;
pub extern fn temporal_ZonedDateTime_from_utf16(s: DiplomatString16View, disambiguation: Disambiguation, offset_disambiguation: OffsetDisambiguation) temporal_ZonedDateTime_from_utf16_result;
const union_unnamed_254 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_utf16_with_provider_result = extern struct {
    unnamed_0: union_unnamed_254 = __helpers.zeroes(union_unnamed_254),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_utf16_with_provider_result = struct_temporal_ZonedDateTime_from_utf16_with_provider_result;
pub extern fn temporal_ZonedDateTime_from_utf16_with_provider(s: DiplomatString16View, disambiguation: Disambiguation, offset_disambiguation: OffsetDisambiguation, p: ?*const Provider) temporal_ZonedDateTime_from_utf16_with_provider_result;
pub extern fn temporal_ZonedDateTime_epoch_milliseconds(self: ?*const ZonedDateTime) i64;
const union_unnamed_255 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_epoch_milliseconds_result = extern struct {
    unnamed_0: union_unnamed_255 = __helpers.zeroes(union_unnamed_255),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_epoch_milliseconds_result = struct_temporal_ZonedDateTime_from_epoch_milliseconds_result;
pub extern fn temporal_ZonedDateTime_from_epoch_milliseconds(ms: i64, tz: TimeZone) temporal_ZonedDateTime_from_epoch_milliseconds_result;
const union_unnamed_256 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_epoch_milliseconds_with_provider_result = extern struct {
    unnamed_0: union_unnamed_256 = __helpers.zeroes(union_unnamed_256),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_epoch_milliseconds_with_provider_result = struct_temporal_ZonedDateTime_from_epoch_milliseconds_with_provider_result;
pub extern fn temporal_ZonedDateTime_from_epoch_milliseconds_with_provider(ms: i64, tz: TimeZone, p: ?*const Provider) temporal_ZonedDateTime_from_epoch_milliseconds_with_provider_result;
const union_unnamed_257 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_epoch_nanoseconds_result = extern struct {
    unnamed_0: union_unnamed_257 = __helpers.zeroes(union_unnamed_257),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_epoch_nanoseconds_result = struct_temporal_ZonedDateTime_from_epoch_nanoseconds_result;
pub extern fn temporal_ZonedDateTime_from_epoch_nanoseconds(ns: I128Nanoseconds, tz: TimeZone) temporal_ZonedDateTime_from_epoch_nanoseconds_result;
const union_unnamed_258 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_from_epoch_nanoseconds_with_provider_result = extern struct {
    unnamed_0: union_unnamed_258 = __helpers.zeroes(union_unnamed_258),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_from_epoch_nanoseconds_with_provider_result = struct_temporal_ZonedDateTime_from_epoch_nanoseconds_with_provider_result;
pub extern fn temporal_ZonedDateTime_from_epoch_nanoseconds_with_provider(ns: I128Nanoseconds, tz: TimeZone, p: ?*const Provider) temporal_ZonedDateTime_from_epoch_nanoseconds_with_provider_result;
pub extern fn temporal_ZonedDateTime_epoch_nanoseconds(self: ?*const ZonedDateTime) I128Nanoseconds;
pub extern fn temporal_ZonedDateTime_offset_nanoseconds(self: ?*const ZonedDateTime) i64;
pub extern fn temporal_ZonedDateTime_to_instant(self: ?*const ZonedDateTime) ?*Instant;
const union_unnamed_259 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_with_result = extern struct {
    unnamed_0: union_unnamed_259 = __helpers.zeroes(union_unnamed_259),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_with_result = struct_temporal_ZonedDateTime_with_result;
pub extern fn temporal_ZonedDateTime_with(self: ?*const ZonedDateTime, partial: PartialZonedDateTime, disambiguation: Disambiguation_option, offset_option: OffsetDisambiguation_option, overflow: ArithmeticOverflow_option) temporal_ZonedDateTime_with_result;
const union_unnamed_260 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_with_with_provider_result = extern struct {
    unnamed_0: union_unnamed_260 = __helpers.zeroes(union_unnamed_260),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_with_with_provider_result = struct_temporal_ZonedDateTime_with_with_provider_result;
pub extern fn temporal_ZonedDateTime_with_with_provider(self: ?*const ZonedDateTime, partial: PartialZonedDateTime, disambiguation: Disambiguation_option, offset_option: OffsetDisambiguation_option, overflow: ArithmeticOverflow_option, p: ?*const Provider) temporal_ZonedDateTime_with_with_provider_result;
const union_unnamed_261 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_with_timezone_result = extern struct {
    unnamed_0: union_unnamed_261 = __helpers.zeroes(union_unnamed_261),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_with_timezone_result = struct_temporal_ZonedDateTime_with_timezone_result;
pub extern fn temporal_ZonedDateTime_with_timezone(self: ?*const ZonedDateTime, zone: TimeZone) temporal_ZonedDateTime_with_timezone_result;
const union_unnamed_262 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_with_timezone_with_provider_result = extern struct {
    unnamed_0: union_unnamed_262 = __helpers.zeroes(union_unnamed_262),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_with_timezone_with_provider_result = struct_temporal_ZonedDateTime_with_timezone_with_provider_result;
pub extern fn temporal_ZonedDateTime_with_timezone_with_provider(self: ?*const ZonedDateTime, zone: TimeZone, p: ?*const Provider) temporal_ZonedDateTime_with_timezone_with_provider_result;
pub extern fn temporal_ZonedDateTime_timezone(self: ?*const ZonedDateTime) TimeZone;
pub extern fn temporal_ZonedDateTime_compare_instant(self: ?*const ZonedDateTime, other: ?*const ZonedDateTime) i8;
pub extern fn temporal_ZonedDateTime_equals(self: ?*const ZonedDateTime, other: ?*const ZonedDateTime) @"bool";
const union_unnamed_263 = extern union {
    ok: @"bool",
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_equals_with_provider_result = extern struct {
    unnamed_0: union_unnamed_263 = __helpers.zeroes(union_unnamed_263),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_equals_with_provider_result = struct_temporal_ZonedDateTime_equals_with_provider_result;
pub extern fn temporal_ZonedDateTime_equals_with_provider(self: ?*const ZonedDateTime, other: ?*const ZonedDateTime, p: ?*const Provider) temporal_ZonedDateTime_equals_with_provider_result;
const union_unnamed_264 = extern union {
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_offset_result = extern struct {
    unnamed_0: union_unnamed_264 = __helpers.zeroes(union_unnamed_264),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_offset_result = struct_temporal_ZonedDateTime_offset_result;
pub extern fn temporal_ZonedDateTime_offset(self: ?*const ZonedDateTime, write: [*c]DiplomatWrite) temporal_ZonedDateTime_offset_result;
const union_unnamed_265 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_start_of_day_result = extern struct {
    unnamed_0: union_unnamed_265 = __helpers.zeroes(union_unnamed_265),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_start_of_day_result = struct_temporal_ZonedDateTime_start_of_day_result;
pub extern fn temporal_ZonedDateTime_start_of_day(self: ?*const ZonedDateTime) temporal_ZonedDateTime_start_of_day_result;
const union_unnamed_266 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_start_of_day_with_provider_result = extern struct {
    unnamed_0: union_unnamed_266 = __helpers.zeroes(union_unnamed_266),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_start_of_day_with_provider_result = struct_temporal_ZonedDateTime_start_of_day_with_provider_result;
pub extern fn temporal_ZonedDateTime_start_of_day_with_provider(self: ?*const ZonedDateTime, p: ?*const Provider) temporal_ZonedDateTime_start_of_day_with_provider_result;
const union_unnamed_267 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_get_time_zone_transition_result = extern struct {
    unnamed_0: union_unnamed_267 = __helpers.zeroes(union_unnamed_267),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_get_time_zone_transition_result = struct_temporal_ZonedDateTime_get_time_zone_transition_result;
pub extern fn temporal_ZonedDateTime_get_time_zone_transition(self: ?*const ZonedDateTime, direction: TransitionDirection) temporal_ZonedDateTime_get_time_zone_transition_result;
const union_unnamed_268 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_get_time_zone_transition_with_provider_result = extern struct {
    unnamed_0: union_unnamed_268 = __helpers.zeroes(union_unnamed_268),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_get_time_zone_transition_with_provider_result = struct_temporal_ZonedDateTime_get_time_zone_transition_with_provider_result;
pub extern fn temporal_ZonedDateTime_get_time_zone_transition_with_provider(self: ?*const ZonedDateTime, direction: TransitionDirection, p: ?*const Provider) temporal_ZonedDateTime_get_time_zone_transition_with_provider_result;
const union_unnamed_269 = extern union {
    ok: f64,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_hours_in_day_result = extern struct {
    unnamed_0: union_unnamed_269 = __helpers.zeroes(union_unnamed_269),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_hours_in_day_result = struct_temporal_ZonedDateTime_hours_in_day_result;
pub extern fn temporal_ZonedDateTime_hours_in_day(self: ?*const ZonedDateTime) temporal_ZonedDateTime_hours_in_day_result;
const union_unnamed_270 = extern union {
    ok: f64,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_hours_in_day_with_provider_result = extern struct {
    unnamed_0: union_unnamed_270 = __helpers.zeroes(union_unnamed_270),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_hours_in_day_with_provider_result = struct_temporal_ZonedDateTime_hours_in_day_with_provider_result;
pub extern fn temporal_ZonedDateTime_hours_in_day_with_provider(self: ?*const ZonedDateTime, p: ?*const Provider) temporal_ZonedDateTime_hours_in_day_with_provider_result;
pub extern fn temporal_ZonedDateTime_to_plain_datetime(self: ?*const ZonedDateTime) ?*PlainDateTime;
pub extern fn temporal_ZonedDateTime_to_plain_date(self: ?*const ZonedDateTime) ?*PlainDate;
pub extern fn temporal_ZonedDateTime_to_plain_time(self: ?*const ZonedDateTime) ?*PlainTime;
const union_unnamed_271 = extern union {
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_to_ixdtf_string_result = extern struct {
    unnamed_0: union_unnamed_271 = __helpers.zeroes(union_unnamed_271),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_to_ixdtf_string_result = struct_temporal_ZonedDateTime_to_ixdtf_string_result;
pub extern fn temporal_ZonedDateTime_to_ixdtf_string(self: ?*const ZonedDateTime, display_offset: DisplayOffset, display_timezone: DisplayTimeZone, display_calendar: DisplayCalendar, options: ToStringRoundingOptions, write: [*c]DiplomatWrite) temporal_ZonedDateTime_to_ixdtf_string_result;
const union_unnamed_272 = extern union {
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_to_ixdtf_string_with_provider_result = extern struct {
    unnamed_0: union_unnamed_272 = __helpers.zeroes(union_unnamed_272),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_to_ixdtf_string_with_provider_result = struct_temporal_ZonedDateTime_to_ixdtf_string_with_provider_result;
pub extern fn temporal_ZonedDateTime_to_ixdtf_string_with_provider(self: ?*const ZonedDateTime, display_offset: DisplayOffset, display_timezone: DisplayTimeZone, display_calendar: DisplayCalendar, options: ToStringRoundingOptions, p: ?*const Provider, write: [*c]DiplomatWrite) temporal_ZonedDateTime_to_ixdtf_string_with_provider_result;
pub extern fn temporal_ZonedDateTime_with_calendar(self: ?*const ZonedDateTime, calendar: AnyCalendarKind) ?*ZonedDateTime;
const union_unnamed_273 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_with_plain_time_result = extern struct {
    unnamed_0: union_unnamed_273 = __helpers.zeroes(union_unnamed_273),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_with_plain_time_result = struct_temporal_ZonedDateTime_with_plain_time_result;
pub extern fn temporal_ZonedDateTime_with_plain_time(self: ?*const ZonedDateTime, time: ?*const PlainTime) temporal_ZonedDateTime_with_plain_time_result;
const union_unnamed_274 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_with_plain_time_and_provider_result = extern struct {
    unnamed_0: union_unnamed_274 = __helpers.zeroes(union_unnamed_274),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_with_plain_time_and_provider_result = struct_temporal_ZonedDateTime_with_plain_time_and_provider_result;
pub extern fn temporal_ZonedDateTime_with_plain_time_and_provider(self: ?*const ZonedDateTime, time: ?*const PlainTime, p: ?*const Provider) temporal_ZonedDateTime_with_plain_time_and_provider_result;
const union_unnamed_275 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_add_result = extern struct {
    unnamed_0: union_unnamed_275 = __helpers.zeroes(union_unnamed_275),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_add_result = struct_temporal_ZonedDateTime_add_result;
pub extern fn temporal_ZonedDateTime_add(self: ?*const ZonedDateTime, duration: ?*const Duration, overflow: ArithmeticOverflow_option) temporal_ZonedDateTime_add_result;
const union_unnamed_276 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_add_with_provider_result = extern struct {
    unnamed_0: union_unnamed_276 = __helpers.zeroes(union_unnamed_276),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_add_with_provider_result = struct_temporal_ZonedDateTime_add_with_provider_result;
pub extern fn temporal_ZonedDateTime_add_with_provider(self: ?*const ZonedDateTime, duration: ?*const Duration, overflow: ArithmeticOverflow_option, p: ?*const Provider) temporal_ZonedDateTime_add_with_provider_result;
const union_unnamed_277 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_subtract_result = extern struct {
    unnamed_0: union_unnamed_277 = __helpers.zeroes(union_unnamed_277),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_subtract_result = struct_temporal_ZonedDateTime_subtract_result;
pub extern fn temporal_ZonedDateTime_subtract(self: ?*const ZonedDateTime, duration: ?*const Duration, overflow: ArithmeticOverflow_option) temporal_ZonedDateTime_subtract_result;
const union_unnamed_278 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_subtract_with_provider_result = extern struct {
    unnamed_0: union_unnamed_278 = __helpers.zeroes(union_unnamed_278),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_subtract_with_provider_result = struct_temporal_ZonedDateTime_subtract_with_provider_result;
pub extern fn temporal_ZonedDateTime_subtract_with_provider(self: ?*const ZonedDateTime, duration: ?*const Duration, overflow: ArithmeticOverflow_option, p: ?*const Provider) temporal_ZonedDateTime_subtract_with_provider_result;
const union_unnamed_279 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_until_result = extern struct {
    unnamed_0: union_unnamed_279 = __helpers.zeroes(union_unnamed_279),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_until_result = struct_temporal_ZonedDateTime_until_result;
pub extern fn temporal_ZonedDateTime_until(self: ?*const ZonedDateTime, other: ?*const ZonedDateTime, settings: DifferenceSettings) temporal_ZonedDateTime_until_result;
const union_unnamed_280 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_until_with_provider_result = extern struct {
    unnamed_0: union_unnamed_280 = __helpers.zeroes(union_unnamed_280),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_until_with_provider_result = struct_temporal_ZonedDateTime_until_with_provider_result;
pub extern fn temporal_ZonedDateTime_until_with_provider(self: ?*const ZonedDateTime, other: ?*const ZonedDateTime, settings: DifferenceSettings, p: ?*const Provider) temporal_ZonedDateTime_until_with_provider_result;
const union_unnamed_281 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_since_result = extern struct {
    unnamed_0: union_unnamed_281 = __helpers.zeroes(union_unnamed_281),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_since_result = struct_temporal_ZonedDateTime_since_result;
pub extern fn temporal_ZonedDateTime_since(self: ?*const ZonedDateTime, other: ?*const ZonedDateTime, settings: DifferenceSettings) temporal_ZonedDateTime_since_result;
const union_unnamed_282 = extern union {
    ok: ?*Duration,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_since_with_provider_result = extern struct {
    unnamed_0: union_unnamed_282 = __helpers.zeroes(union_unnamed_282),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_since_with_provider_result = struct_temporal_ZonedDateTime_since_with_provider_result;
pub extern fn temporal_ZonedDateTime_since_with_provider(self: ?*const ZonedDateTime, other: ?*const ZonedDateTime, settings: DifferenceSettings, p: ?*const Provider) temporal_ZonedDateTime_since_with_provider_result;
const union_unnamed_283 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_round_result = extern struct {
    unnamed_0: union_unnamed_283 = __helpers.zeroes(union_unnamed_283),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_round_result = struct_temporal_ZonedDateTime_round_result;
pub extern fn temporal_ZonedDateTime_round(self: ?*const ZonedDateTime, options: RoundingOptions) temporal_ZonedDateTime_round_result;
const union_unnamed_284 = extern union {
    ok: ?*ZonedDateTime,
    err: TemporalError,
};
pub const struct_temporal_ZonedDateTime_round_with_provider_result = extern struct {
    unnamed_0: union_unnamed_284 = __helpers.zeroes(union_unnamed_284),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_round_with_provider_result = struct_temporal_ZonedDateTime_round_with_provider_result;
pub extern fn temporal_ZonedDateTime_round_with_provider(self: ?*const ZonedDateTime, options: RoundingOptions, p: ?*const Provider) temporal_ZonedDateTime_round_with_provider_result;
pub extern fn temporal_ZonedDateTime_hour(self: ?*const ZonedDateTime) u8;
pub extern fn temporal_ZonedDateTime_minute(self: ?*const ZonedDateTime) u8;
pub extern fn temporal_ZonedDateTime_second(self: ?*const ZonedDateTime) u8;
pub extern fn temporal_ZonedDateTime_millisecond(self: ?*const ZonedDateTime) u16;
pub extern fn temporal_ZonedDateTime_microsecond(self: ?*const ZonedDateTime) u16;
pub extern fn temporal_ZonedDateTime_nanosecond(self: ?*const ZonedDateTime) u16;
pub extern fn temporal_ZonedDateTime_calendar(self: ?*const ZonedDateTime) ?*const Calendar;
pub extern fn temporal_ZonedDateTime_year(self: ?*const ZonedDateTime) i32;
pub extern fn temporal_ZonedDateTime_month(self: ?*const ZonedDateTime) u8;
pub extern fn temporal_ZonedDateTime_month_code(self: ?*const ZonedDateTime, write: [*c]DiplomatWrite) void;
pub extern fn temporal_ZonedDateTime_day(self: ?*const ZonedDateTime) u8;
pub extern fn temporal_ZonedDateTime_day_of_week(self: ?*const ZonedDateTime) u16;
pub extern fn temporal_ZonedDateTime_day_of_year(self: ?*const ZonedDateTime) u16;
const union_unnamed_285 = extern union {
    ok: u8,
};
pub const struct_temporal_ZonedDateTime_week_of_year_result = extern struct {
    unnamed_0: union_unnamed_285 = __helpers.zeroes(union_unnamed_285),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_week_of_year_result = struct_temporal_ZonedDateTime_week_of_year_result;
pub extern fn temporal_ZonedDateTime_week_of_year(self: ?*const ZonedDateTime) temporal_ZonedDateTime_week_of_year_result;
const union_unnamed_286 = extern union {
    ok: i32,
};
pub const struct_temporal_ZonedDateTime_year_of_week_result = extern struct {
    unnamed_0: union_unnamed_286 = __helpers.zeroes(union_unnamed_286),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_year_of_week_result = struct_temporal_ZonedDateTime_year_of_week_result;
pub extern fn temporal_ZonedDateTime_year_of_week(self: ?*const ZonedDateTime) temporal_ZonedDateTime_year_of_week_result;
pub extern fn temporal_ZonedDateTime_days_in_week(self: ?*const ZonedDateTime) u16;
pub extern fn temporal_ZonedDateTime_days_in_month(self: ?*const ZonedDateTime) u16;
pub extern fn temporal_ZonedDateTime_days_in_year(self: ?*const ZonedDateTime) u16;
pub extern fn temporal_ZonedDateTime_months_in_year(self: ?*const ZonedDateTime) u16;
pub extern fn temporal_ZonedDateTime_in_leap_year(self: ?*const ZonedDateTime) @"bool";
pub extern fn temporal_ZonedDateTime_era(self: ?*const ZonedDateTime, write: [*c]DiplomatWrite) void;
const union_unnamed_287 = extern union {
    ok: i32,
};
pub const struct_temporal_ZonedDateTime_era_year_result = extern struct {
    unnamed_0: union_unnamed_287 = __helpers.zeroes(union_unnamed_287),
    is_ok: @"bool" = false,
};
pub const temporal_ZonedDateTime_era_year_result = struct_temporal_ZonedDateTime_era_year_result;
pub extern fn temporal_ZonedDateTime_era_year(self: ?*const ZonedDateTime) temporal_ZonedDateTime_era_year_result;
pub extern fn temporal_ZonedDateTime_clone(self: ?*const ZonedDateTime) ?*ZonedDateTime;
pub extern fn temporal_ZonedDateTime_destroy(self: ?*ZonedDateTime) void;

pub const __VERSION__ = "Aro 0.2.0-dev-zsf.3";
pub const __Aro__ = "";
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 1);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 7);
pub const __GNUC_MINOR__ = @as(c_int, 1);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 0);
pub const __ARO_EMULATE_NO__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_GCC__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const linux = @as(c_int, 1);
pub const __linux = @as(c_int, 1);
pub const __linux__ = @as(c_int, 1);
pub const unix = @as(c_int, 1);
pub const __unix = @as(c_int, 1);
pub const __unix__ = @as(c_int, 1);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:33:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:34:9
pub const __FXSR__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __SIZEOF_FLOAT128__ = @as(c_int, 16);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __FLOAT128__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __ELF__ = @as(c_int, 1);
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __ATOMIC_BOOL_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WINT_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_SHORT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_INT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_POINTER_LOCK_FREE = @as(c_int, 1);
pub const __CHAR_UNSIGNED__ = @as(c_int, 1);
pub const __WINT_UNSIGNED__ = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WCHAR_MIN__ = -__WCHAR_MAX__ - @as(c_int, 1);
pub const __WINT_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __WINT_MIN__ = @as(c_uint, 0);
pub const __INTMAX_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 16);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_WINT_T__ = @as(c_int, 4);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_long;
pub const __UINTPTR_TYPE__ = c_ulong;
pub const __INTMAX_TYPE__ = c_long;
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:119:9
pub const __INTMAX_C = __helpers.L_SUFFIX;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:122:9
pub const __UINTMAX_C = __helpers.UL_SUFFIX;
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __WINT_TYPE__ = c_uint;
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub inline fn __INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn __INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn __INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:148:9
pub const __INT64_C = __helpers.L_SUFFIX;
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn __UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub inline fn __UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// <builtin>:173:9
pub const __UINT32_C = __helpers.U_SUFFIX;
pub const __UINT32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:182:9
pub const __UINT64_C = __helpers.UL_SUFFIX;
pub const __UINT64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const INT_LEAST8_FMTd__ = "hhd";
pub const INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const UINT_LEAST8_FMTo__ = "hho";
pub const UINT_LEAST8_FMTu__ = "hhu";
pub const UINT_LEAST8_FMTx__ = "hhx";
pub const UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const INT_FAST8_FMTd__ = "hhd";
pub const INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const UINT_FAST8_FMTo__ = "hho";
pub const UINT_FAST8_FMTu__ = "hhu";
pub const UINT_FAST8_FMTx__ = "hhx";
pub const UINT_FAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const INT_LEAST16_FMTd__ = "hd";
pub const INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_LEAST16_FMTo__ = "ho";
pub const UINT_LEAST16_FMTu__ = "hu";
pub const UINT_LEAST16_FMTx__ = "hx";
pub const UINT_LEAST16_FMTX__ = "hX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const INT_FAST16_FMTd__ = "hd";
pub const INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_FMTo__ = "lo";
pub const UINT_FAST64_FMTu__ = "lu";
pub const UINT_FAST64_FMTx__ = "lx";
pub const UINT_FAST64_FMTX__ = "lX";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_HAS_DENORM__ = "";
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = "";
pub const __FLT16_HAS_QUIET_NAN__ = "";
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_HAS_DENORM__ = "";
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = "";
pub const __FLT_HAS_QUIET_NAN__ = "";
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_HAS_DENORM__ = "";
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = "";
pub const __DBL_HAS_QUIET_NAN__ = "";
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 3.64519953188247460253e-4951);
pub const __LDBL_HAS_DENORM__ = "";
pub const __LDBL_DIG__ = @as(c_int, 18);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 21);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 1.08420217248550443401e-19);
pub const __LDBL_HAS_INFINITY__ = "";
pub const __LDBL_HAS_QUIET_NAN__ = "";
pub const __LDBL_MANT_DIG__ = @as(c_int, 64);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 4932);
pub const __LDBL_MAX_EXP__ = @as(c_int, 16384);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.18973149535723176502e+4932);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 4931);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 16381);
pub const __LDBL_MIN__ = @as(c_longdouble, 3.36210314311209350626e-4932);
pub const __FLT_EVAL_METHOD__ = @as(c_int, 0);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const AnyCalendarKind_H = "";
pub const TEMPORALZ_STDIO_H = "";
pub const EOF = -@as(c_int, 1);
pub const TEMPORALZ_STDINT_H = "";
pub const TEMPORALZ_STDDEF_H = "";
pub const NULL = __helpers.cast(?*anyopaque, @as(c_int, 0));
pub const TEMPORALZ_STDBOOL_H = "";
pub const @"true" = @as(c_int, 1);
pub const @"false" = @as(c_int, 0);
pub const DIPLOMAT_RUNTIME_C_H = "";
pub const TEMPORALZ_ASSERT_H = "";
pub const static_assert = @compileError("unable to translate C expr: unexpected token '_Static_assert'");
// src/libc/assert.h:5:9
pub inline fn assert(expr: anytype) anyopaque {
    _ = &expr;
    return __helpers.cast(anyopaque, @as(c_int, 0));
}
pub const AnyCalendarKind_D_H = "";
pub const Calendar_H = "";
pub const TemporalError_D_H = "";
pub const ErrorKind_D_H = "";
pub const Calendar_D_H = "";
pub const Duration_H = "";
pub const PartialDuration_D_H = "";
pub const Provider_D_H = "";
pub const RelativeTo_D_H = "";
pub const PlainDate_D_H = "";
pub const ZonedDateTime_D_H = "";
pub const RoundingOptions_D_H = "";
pub const RoundingMode_D_H = "";
pub const Unit_D_H = "";
pub const Sign_D_H = "";
pub const ToStringRoundingOptions_D_H = "";
pub const Precision_D_H = "";
pub const Duration_D_H = "";
pub const ErrorKind_H = "";
pub const I128Nanoseconds_H = "";
pub const I128Nanoseconds_D_H = "";
pub const Instant_H = "";
pub const DifferenceSettings_D_H = "";
pub const TimeZone_D_H = "";
pub const Instant_D_H = "";
pub const OwnedRelativeTo_H = "";
pub const OwnedRelativeTo_D_H = "";
pub const ParsedDate_H = "";
pub const ParsedDate_D_H = "";
pub const ParsedDateTime_H = "";
pub const ParsedDateTime_D_H = "";
pub const ParsedZonedDateTime_H = "";
pub const ParsedZonedDateTime_D_H = "";
pub const PlainDate_H = "";
pub const ArithmeticOverflow_D_H = "";
pub const DisplayCalendar_D_H = "";
pub const PartialDate_D_H = "";
pub const PlainDateTime_D_H = "";
pub const PlainMonthDay_D_H = "";
pub const PlainTime_D_H = "";
pub const PlainYearMonth_D_H = "";
pub const PlainDateTime_H = "";
pub const Disambiguation_D_H = "";
pub const PartialDateTime_D_H = "";
pub const PartialTime_D_H = "";
pub const PlainMonthDay_H = "";
pub const PlainTime_H = "";
pub const PlainYearMonth_H = "";
pub const RelativeTo_H = "";
pub const TimeZone_H = "";
pub const ZonedDateTime_H = "";
pub const DisplayOffset_D_H = "";
pub const DisplayTimeZone_D_H = "";
pub const OffsetDisambiguation_D_H = "";
pub const PartialZonedDateTime_D_H = "";
pub const TransitionDirection_D_H = "";
