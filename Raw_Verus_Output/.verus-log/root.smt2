(set-option :auto_config false)
(set-option :smt.mbqi false)
(set-option :smt.case_split 3)
(set-option :smt.qi.eager_threshold 100.0)
(set-option :smt.delay_units true)
(set-option :smt.arith.solver 2)
(set-option :smt.arith.nl false)
(set-option :pi.enabled false)
(set-option :rewriter.sort_disjunctions false)

;; Prelude

;; AIR prelude
(declare-sort %%Function%% 0)

(declare-sort FuelId 0)
(declare-sort Fuel 0)
(declare-const zero Fuel)
(declare-fun succ (Fuel) Fuel)
(declare-fun fuel_bool (FuelId) Bool)
(declare-fun fuel_bool_default (FuelId) Bool)
(declare-const fuel_defaults Bool)
(assert
 (=>
  fuel_defaults
  (forall ((id FuelId)) (!
    (= (fuel_bool id) (fuel_bool_default id))
    :pattern ((fuel_bool id))
    :qid prelude_fuel_defaults
    :skolemid skolem_prelude_fuel_defaults
))))
(declare-datatypes ((fndef 0)) (((fndef_singleton))))
(declare-sort Poly 0)
(declare-sort Height 0)
(declare-fun I (Int) Poly)
(declare-fun B (Bool) Poly)
(declare-fun R (Real) Poly)
(declare-fun F (fndef) Poly)
(declare-fun %I (Poly) Int)
(declare-fun %B (Poly) Bool)
(declare-fun %R (Poly) Real)
(declare-fun %F (Poly) fndef)
(declare-sort Type 0)
(declare-const BOOL Type)
(declare-const INT Type)
(declare-const NAT Type)
(declare-const REAL Type)
(declare-const CHAR Type)
(declare-const USIZE Type)
(declare-const ISIZE Type)
(declare-const TYPE%t%tuple%0. Type)
(declare-fun UINT (Int) Type)
(declare-fun SINT (Int) Type)
(declare-fun FLOAT (Int) Type)
(declare-fun CONST_INT (Int) Type)
(declare-fun CONST_BOOL (Bool) Type)
(declare-sort Dcr 0)
(declare-const $ Dcr)
(declare-const $slice Dcr)
(declare-const $dyn Dcr)
(declare-fun DST (Dcr) Dcr)
(declare-fun REF (Dcr) Dcr)
(declare-fun BOX (Dcr Type Dcr) Dcr)
(declare-fun RC (Dcr Type Dcr) Dcr)
(declare-fun ARC (Dcr Type Dcr) Dcr)
(declare-fun GHOST (Dcr) Dcr)
(declare-fun TRACKED (Dcr) Dcr)
(declare-fun NEVER (Dcr) Dcr)
(declare-fun CONST_PTR (Dcr) Dcr)
(declare-fun AUTO_SEND (Dcr) Dcr)
(declare-fun AUTO_SYNC (Dcr) Dcr)
(declare-fun AUTO_UNPIN (Dcr) Dcr)
(declare-fun AUTO_UNWIND_SAFE (Dcr) Dcr)
(declare-fun AUTO_REF_UNWIND_SAFE (Dcr) Dcr)
(declare-fun ARRAY (Dcr Type Dcr Type) Type)
(declare-fun MUTREF (Dcr Type) Type)
(declare-fun SLICE (Dcr Type) Type)
(declare-const STRSLICE Type)
(declare-const ALLOCATOR_GLOBAL Type)
(declare-fun PTR (Dcr Type) Type)
(declare-fun has_type (Poly Type) Bool)
(declare-fun sized (Dcr) Bool)
(declare-fun as_type (Poly Type) Poly)
(declare-fun mk_fun (Type %%Function%%) %%Function%%)
(declare-fun const_int (Type) Int)
(declare-fun const_bool (Type) Bool)
(declare-fun mut_ref_current% (Poly) Poly)
(declare-fun mut_ref_future% (Poly) Poly)
(declare-fun mut_ref_update_current% (Poly Poly) Poly)
(assert
 (forall ((m Poly) (arg Poly)) (!
   (= (mut_ref_current% (mut_ref_update_current% m arg)) arg)
   :pattern ((mut_ref_update_current% m arg))
   :qid prelude_mut_ref_update_current_current
   :skolemid skolem_prelude_mut_ref_update_current_current
)))
(assert
 (forall ((m Poly) (arg Poly)) (!
   (= (mut_ref_future% (mut_ref_update_current% m arg)) (mut_ref_future% m))
   :pattern ((mut_ref_update_current% m arg))
   :qid prelude_mut_ref_update_current_future
   :skolemid skolem_prelude_mut_ref_update_current_future
)))
(assert
 (forall ((m Poly) (d Dcr) (t Type)) (!
   (=>
    (has_type m (MUTREF d t))
    (has_type (mut_ref_current% m) t)
   )
   :pattern ((has_type m (MUTREF d t)) (mut_ref_current% m))
   :qid prelude_mut_ref_current_has_type
   :skolemid skolem_prelude_mut_ref_current_has_type
)))
(assert
 (forall ((m Poly) (d Dcr) (t Type)) (!
   (=>
    (has_type m (MUTREF d t))
    (has_type (mut_ref_future% m) t)
   )
   :pattern ((has_type m (MUTREF d t)) (mut_ref_future% m))
   :qid prelude_mut_ref_future_has_type
   :skolemid skolem_prelude_mut_ref_future_has_type
)))
(assert
 (forall ((m Poly) (d Dcr) (t Type) (arg Poly)) (!
   (=>
    (and
     (has_type m (MUTREF d t))
     (has_type arg t)
    )
    (has_type (mut_ref_update_current% m arg) (MUTREF d t))
   )
   :pattern ((has_type m (MUTREF d t)) (mut_ref_update_current% m arg))
   :qid prelude_mut_ref_update_has_type
   :skolemid skolem_prelude_mut_ref_update_has_type
)))
(assert
 (forall ((d Dcr)) (!
   (=>
    (sized d)
    (sized (DST d))
   )
   :pattern ((sized (DST d)))
   :qid prelude_sized_decorate_struct_inherit
   :skolemid skolem_prelude_sized_decorate_struct_inherit
)))
(assert
 (forall ((d Dcr)) (!
   (sized (REF d))
   :pattern ((sized (REF d)))
   :qid prelude_sized_decorate_ref
   :skolemid skolem_prelude_sized_decorate_ref
)))
(assert
 (forall ((d Dcr) (t Type) (d2 Dcr)) (!
   (sized (BOX d t d2))
   :pattern ((sized (BOX d t d2)))
   :qid prelude_sized_decorate_box
   :skolemid skolem_prelude_sized_decorate_box
)))
(assert
 (forall ((d Dcr) (t Type) (d2 Dcr)) (!
   (sized (RC d t d2))
   :pattern ((sized (RC d t d2)))
   :qid prelude_sized_decorate_rc
   :skolemid skolem_prelude_sized_decorate_rc
)))
(assert
 (forall ((d Dcr) (t Type) (d2 Dcr)) (!
   (sized (ARC d t d2))
   :pattern ((sized (ARC d t d2)))
   :qid prelude_sized_decorate_arc
   :skolemid skolem_prelude_sized_decorate_arc
)))
(assert
 (forall ((d Dcr)) (!
   (sized (GHOST d))
   :pattern ((sized (GHOST d)))
   :qid prelude_sized_decorate_ghost
   :skolemid skolem_prelude_sized_decorate_ghost
)))
(assert
 (forall ((d Dcr)) (!
   (sized (TRACKED d))
   :pattern ((sized (TRACKED d)))
   :qid prelude_sized_decorate_tracked
   :skolemid skolem_prelude_sized_decorate_tracked
)))
(assert
 (forall ((d Dcr)) (!
   (sized (NEVER d))
   :pattern ((sized (NEVER d)))
   :qid prelude_sized_decorate_never
   :skolemid skolem_prelude_sized_decorate_never
)))
(assert
 (forall ((d Dcr)) (!
   (sized (CONST_PTR d))
   :pattern ((sized (CONST_PTR d)))
   :qid prelude_sized_decorate_const_ptr
   :skolemid skolem_prelude_sized_decorate_const_ptr
)))
(assert
 (sized $)
)
(assert
 (forall ((i Int)) (!
   (= i (const_int (CONST_INT i)))
   :pattern ((CONST_INT i))
   :qid prelude_type_id_const_int
   :skolemid skolem_prelude_type_id_const_int
)))
(assert
 (forall ((b Bool)) (!
   (= b (const_bool (CONST_BOOL b)))
   :pattern ((CONST_BOOL b))
   :qid prelude_type_id_const_bool
   :skolemid skolem_prelude_type_id_const_bool
)))
(assert
 (forall ((b Bool)) (!
   (has_type (B b) BOOL)
   :pattern ((has_type (B b) BOOL))
   :qid prelude_has_type_bool
   :skolemid skolem_prelude_has_type_bool
)))
(assert
 (forall ((r Real)) (!
   (has_type (R r) REAL)
   :pattern ((has_type (R r) REAL))
   :qid prelude_has_type_real
   :skolemid skolem_prelude_has_type_real
)))
(assert
 (forall ((x Poly) (t Type)) (!
   (and
    (has_type (as_type x t) t)
    (=>
     (has_type x t)
     (= x (as_type x t))
   ))
   :pattern ((as_type x t))
   :qid prelude_as_type
   :skolemid skolem_prelude_as_type
)))
(assert
 (forall ((x Bool)) (!
   (= x (%B (B x)))
   :pattern ((B x))
   :qid prelude_unbox_box_bool
   :skolemid skolem_prelude_unbox_box_bool
)))
(assert
 (forall ((x Int)) (!
   (= x (%I (I x)))
   :pattern ((I x))
   :qid prelude_unbox_box_int
   :skolemid skolem_prelude_unbox_box_int
)))
(assert
 (forall ((x Real)) (!
   (= x (%R (R x)))
   :pattern ((R x))
   :qid prelude_unbox_box_real
   :skolemid skolem_prelude_unbox_box_real
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x BOOL)
    (= x (B (%B x)))
   )
   :pattern ((has_type x BOOL))
   :qid prelude_box_unbox_bool
   :skolemid skolem_prelude_box_unbox_bool
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x INT)
    (= x (I (%I x)))
   )
   :pattern ((has_type x INT))
   :qid prelude_box_unbox_int
   :skolemid skolem_prelude_box_unbox_int
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x NAT)
    (= x (I (%I x)))
   )
   :pattern ((has_type x NAT))
   :qid prelude_box_unbox_nat
   :skolemid skolem_prelude_box_unbox_nat
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x USIZE)
    (= x (I (%I x)))
   )
   :pattern ((has_type x USIZE))
   :qid prelude_box_unbox_usize
   :skolemid skolem_prelude_box_unbox_usize
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x ISIZE)
    (= x (I (%I x)))
   )
   :pattern ((has_type x ISIZE))
   :qid prelude_box_unbox_isize
   :skolemid skolem_prelude_box_unbox_isize
)))
(assert
 (forall ((bits Int) (x Poly)) (!
   (=>
    (has_type x (UINT bits))
    (= x (I (%I x)))
   )
   :pattern ((has_type x (UINT bits)))
   :qid prelude_box_unbox_uint
   :skolemid skolem_prelude_box_unbox_uint
)))
(assert
 (forall ((bits Int) (x Poly)) (!
   (=>
    (has_type x (SINT bits))
    (= x (I (%I x)))
   )
   :pattern ((has_type x (SINT bits)))
   :qid prelude_box_unbox_sint
   :skolemid skolem_prelude_box_unbox_sint
)))
(assert
 (forall ((bits Int) (x Poly)) (!
   (=>
    (has_type x (FLOAT bits))
    (= x (I (%I x)))
   )
   :pattern ((has_type x (FLOAT bits)))
   :qid prelude_box_unbox_float
   :skolemid skolem_prelude_box_unbox_float
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x CHAR)
    (= x (I (%I x)))
   )
   :pattern ((has_type x CHAR))
   :qid prelude_box_unbox_char
   :skolemid skolem_prelude_box_unbox_char
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x REAL)
    (= x (R (%R x)))
   )
   :pattern ((has_type x REAL))
   :qid prelude_box_unbox_real
   :skolemid skolem_prelude_box_unbox_real
)))
(declare-fun ext_eq (Bool Type Poly Poly) Bool)
(assert
 (forall ((deep Bool) (t Type) (x Poly) (y Poly)) (!
   (= (= x y) (ext_eq deep t x y))
   :pattern ((ext_eq deep t x y))
   :qid prelude_ext_eq
   :skolemid skolem_prelude_ext_eq
)))
(declare-const SZ Int)
(assert
 (or
  (= SZ 32)
  (= SZ 64)
))
(declare-fun uHi (Int) Int)
(declare-fun iLo (Int) Int)
(declare-fun iHi (Int) Int)
(assert
 (= (uHi 8) 256)
)
(assert
 (= (uHi 16) 65536)
)
(assert
 (= (uHi 32) 4294967296)
)
(assert
 (= (uHi 64) 18446744073709551616)
)
(assert
 (= (uHi 128) (+ 1 340282366920938463463374607431768211455))
)
(assert
 (= (iLo 8) (- 128))
)
(assert
 (= (iLo 16) (- 32768))
)
(assert
 (= (iLo 32) (- 2147483648))
)
(assert
 (= (iLo 64) (- 9223372036854775808))
)
(assert
 (= (iLo 128) (- 170141183460469231731687303715884105728))
)
(assert
 (= (iHi 8) 128)
)
(assert
 (= (iHi 16) 32768)
)
(assert
 (= (iHi 32) 2147483648)
)
(assert
 (= (iHi 64) 9223372036854775808)
)
(assert
 (= (iHi 128) 170141183460469231731687303715884105728)
)
(declare-fun nClip (Int) Int)
(declare-fun uClip (Int Int) Int)
(declare-fun iClip (Int Int) Int)
(declare-fun charClip (Int) Int)
(assert
 (forall ((i Int)) (!
   (and
    (<= 0 (nClip i))
    (=>
     (<= 0 i)
     (= i (nClip i))
   ))
   :pattern ((nClip i))
   :qid prelude_nat_clip
   :skolemid skolem_prelude_nat_clip
)))
(assert
 (forall ((bits Int) (i Int)) (!
   (and
    (<= 0 (uClip bits i))
    (< (uClip bits i) (uHi bits))
    (=>
     (and
      (<= 0 i)
      (< i (uHi bits))
     )
     (= i (uClip bits i))
   ))
   :pattern ((uClip bits i))
   :qid prelude_u_clip
   :skolemid skolem_prelude_u_clip
)))
(assert
 (forall ((bits Int) (i Int)) (!
   (and
    (<= (iLo bits) (iClip bits i))
    (< (iClip bits i) (iHi bits))
    (=>
     (and
      (<= (iLo bits) i)
      (< i (iHi bits))
     )
     (= i (iClip bits i))
   ))
   :pattern ((iClip bits i))
   :qid prelude_i_clip
   :skolemid skolem_prelude_i_clip
)))
(assert
 (forall ((i Int)) (!
   (and
    (or
     (and
      (<= 0 (charClip i))
      (<= (charClip i) 55295)
     )
     (and
      (<= 57344 (charClip i))
      (<= (charClip i) 1114111)
    ))
    (=>
     (or
      (and
       (<= 0 i)
       (<= i 55295)
      )
      (and
       (<= 57344 i)
       (<= i 1114111)
     ))
     (= i (charClip i))
   ))
   :pattern ((charClip i))
   :qid prelude_char_clip
   :skolemid skolem_prelude_char_clip
)))
(declare-fun uInv (Int Int) Bool)
(declare-fun iInv (Int Int) Bool)
(declare-fun charInv (Int) Bool)
(assert
 (forall ((bits Int) (i Int)) (!
   (= (uInv bits i) (and
     (<= 0 i)
     (< i (uHi bits))
   ))
   :pattern ((uInv bits i))
   :qid prelude_u_inv
   :skolemid skolem_prelude_u_inv
)))
(assert
 (forall ((bits Int) (i Int)) (!
   (= (iInv bits i) (and
     (<= (iLo bits) i)
     (< i (iHi bits))
   ))
   :pattern ((iInv bits i))
   :qid prelude_i_inv
   :skolemid skolem_prelude_i_inv
)))
(assert
 (forall ((i Int)) (!
   (= (charInv i) (or
     (and
      (<= 0 i)
      (<= i 55295)
     )
     (and
      (<= 57344 i)
      (<= i 1114111)
   )))
   :pattern ((charInv i))
   :qid prelude_char_inv
   :skolemid skolem_prelude_char_inv
)))
(assert
 (forall ((x Int)) (!
   (has_type (I x) INT)
   :pattern ((has_type (I x) INT))
   :qid prelude_has_type_int
   :skolemid skolem_prelude_has_type_int
)))
(assert
 (forall ((x Int)) (!
   (=>
    (<= 0 x)
    (has_type (I x) NAT)
   )
   :pattern ((has_type (I x) NAT))
   :qid prelude_has_type_nat
   :skolemid skolem_prelude_has_type_nat
)))
(assert
 (forall ((x Int)) (!
   (=>
    (uInv SZ x)
    (has_type (I x) USIZE)
   )
   :pattern ((has_type (I x) USIZE))
   :qid prelude_has_type_usize
   :skolemid skolem_prelude_has_type_usize
)))
(assert
 (forall ((x Int)) (!
   (=>
    (iInv SZ x)
    (has_type (I x) ISIZE)
   )
   :pattern ((has_type (I x) ISIZE))
   :qid prelude_has_type_isize
   :skolemid skolem_prelude_has_type_isize
)))
(assert
 (forall ((bits Int) (x Int)) (!
   (=>
    (uInv bits x)
    (has_type (I x) (UINT bits))
   )
   :pattern ((has_type (I x) (UINT bits)))
   :qid prelude_has_type_uint
   :skolemid skolem_prelude_has_type_uint
)))
(assert
 (forall ((bits Int) (x Int)) (!
   (=>
    (iInv bits x)
    (has_type (I x) (SINT bits))
   )
   :pattern ((has_type (I x) (SINT bits)))
   :qid prelude_has_type_sint
   :skolemid skolem_prelude_has_type_sint
)))
(assert
 (forall ((bits Int) (x Int)) (!
   (=>
    (uInv bits x)
    (has_type (I x) (FLOAT bits))
   )
   :pattern ((has_type (I x) (FLOAT bits)))
   :qid prelude_has_type_float
   :skolemid skolem_prelude_has_type_float
)))
(assert
 (forall ((x Int)) (!
   (=>
    (charInv x)
    (has_type (I x) CHAR)
   )
   :pattern ((has_type (I x) CHAR))
   :qid prelude_has_type_char
   :skolemid skolem_prelude_has_type_char
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x NAT)
    (<= 0 (%I x))
   )
   :pattern ((has_type x NAT))
   :qid prelude_unbox_int
   :skolemid skolem_prelude_unbox_int
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x USIZE)
    (uInv SZ (%I x))
   )
   :pattern ((has_type x USIZE))
   :qid prelude_unbox_usize
   :skolemid skolem_prelude_unbox_usize
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x CHAR)
    (charInv (%I x))
   )
   :pattern ((has_type x CHAR))
   :qid prelude_unbox_char
   :skolemid skolem_prelude_unbox_char
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x ISIZE)
    (iInv SZ (%I x))
   )
   :pattern ((has_type x ISIZE))
   :qid prelude_unbox_isize
   :skolemid skolem_prelude_unbox_isize
)))
(assert
 (forall ((bits Int) (x Poly)) (!
   (=>
    (has_type x (UINT bits))
    (uInv bits (%I x))
   )
   :pattern ((has_type x (UINT bits)))
   :qid prelude_unbox_uint
   :skolemid skolem_prelude_unbox_uint
)))
(assert
 (forall ((bits Int) (x Poly)) (!
   (=>
    (has_type x (SINT bits))
    (iInv bits (%I x))
   )
   :pattern ((has_type x (SINT bits)))
   :qid prelude_unbox_sint
   :skolemid skolem_prelude_unbox_sint
)))
(assert
 (forall ((bits Int) (x Poly)) (!
   (=>
    (has_type x (FLOAT bits))
    (uInv bits (%I x))
   )
   :pattern ((has_type x (FLOAT bits)))
   :qid prelude_unbox_float
   :skolemid skolem_prelude_unbox_float
)))
(declare-fun Add (Int Int) Int)
(declare-fun Sub (Int Int) Int)
(declare-fun Mul (Int Int) Int)
(declare-fun EucDiv (Int Int) Int)
(declare-fun EucMod (Int Int) Int)
(declare-fun RAdd (Real Real) Real)
(declare-fun RSub (Real Real) Real)
(declare-fun RMul (Real Real) Real)
(declare-fun RDiv (Real Real) Real)
(assert
 (forall ((x Int) (y Int)) (!
   (= (Add x y) (+ x y))
   :pattern ((Add x y))
   :qid prelude_add
   :skolemid skolem_prelude_add
)))
(assert
 (forall ((x Int) (y Int)) (!
   (= (Sub x y) (- x y))
   :pattern ((Sub x y))
   :qid prelude_sub
   :skolemid skolem_prelude_sub
)))
(assert
 (forall ((x Int) (y Int)) (!
   (= (Mul x y) (* x y))
   :pattern ((Mul x y))
   :qid prelude_mul
   :skolemid skolem_prelude_mul
)))
(assert
 (forall ((x Int) (y Int)) (!
   (= (EucDiv x y) (div x y))
   :pattern ((EucDiv x y))
   :qid prelude_eucdiv
   :skolemid skolem_prelude_eucdiv
)))
(assert
 (forall ((x Int) (y Int)) (!
   (= (EucMod x y) (mod x y))
   :pattern ((EucMod x y))
   :qid prelude_eucmod
   :skolemid skolem_prelude_eucmod
)))
(assert
 (forall ((x Real) (y Real)) (!
   (= (RAdd x y) (+ x y))
   :pattern ((RAdd x y))
   :qid prelude_radd
   :skolemid skolem_prelude_radd
)))
(assert
 (forall ((x Real) (y Real)) (!
   (= (RSub x y) (- x y))
   :pattern ((RSub x y))
   :qid prelude_rsub
   :skolemid skolem_prelude_rsub
)))
(assert
 (forall ((x Real) (y Real)) (!
   (= (RMul x y) (* x y))
   :pattern ((RMul x y))
   :qid prelude_rmul
   :skolemid skolem_prelude_rmul
)))
(assert
 (forall ((x Real) (y Real)) (!
   (= (RDiv x y) (/ x y))
   :pattern ((RDiv x y))
   :qid prelude_rdiv
   :skolemid skolem_prelude_rdiv
)))
(assert
 (forall ((x Int) (y Int)) (!
   (=>
    (and
     (<= 0 x)
     (<= 0 y)
    )
    (<= 0 (Mul x y))
   )
   :pattern ((Mul x y))
   :qid prelude_mul_nats
   :skolemid skolem_prelude_mul_nats
)))
(assert
 (forall ((x Int) (y Int)) (!
   (=>
    (and
     (<= 0 x)
     (< 0 y)
    )
    (and
     (<= 0 (EucDiv x y))
     (<= (EucDiv x y) x)
   ))
   :pattern ((EucDiv x y))
   :qid prelude_div_unsigned_in_bounds
   :skolemid skolem_prelude_div_unsigned_in_bounds
)))
(assert
 (forall ((x Int) (y Int)) (!
   (=>
    (and
     (<= 0 x)
     (< 0 y)
    )
    (and
     (<= 0 (EucMod x y))
     (< (EucMod x y) y)
   ))
   :pattern ((EucMod x y))
   :qid prelude_mod_unsigned_in_bounds
   :skolemid skolem_prelude_mod_unsigned_in_bounds
)))
(declare-fun bitxor (Poly Poly) Int)
(declare-fun bitand (Poly Poly) Int)
(declare-fun bitor (Poly Poly) Int)
(declare-fun bitshr (Poly Poly) Int)
(declare-fun bitshl (Poly Poly) Int)
(declare-fun bitnot (Poly) Int)
(assert
 (forall ((x Poly)) (!
   (= (bitnot x) (- (- 0 (%I x)) 1))
   :pattern ((bitnot x))
   :qid prelude_bit_not
   :skolemid skolem_prelude_bit_not
)))
(assert
 (forall ((x Poly) (y Poly) (bits Int)) (!
   (=>
    (and
     (uInv bits (%I x))
     (uInv bits (%I y))
    )
    (uInv bits (bitxor x y))
   )
   :pattern ((uClip bits (bitxor x y)))
   :qid prelude_bit_xor_u_inv
   :skolemid skolem_prelude_bit_xor_u_inv
)))
(assert
 (forall ((x Poly) (y Poly) (bits Int)) (!
   (=>
    (and
     (iInv bits (%I x))
     (iInv bits (%I y))
    )
    (iInv bits (bitxor x y))
   )
   :pattern ((iClip bits (bitxor x y)))
   :qid prelude_bit_xor_i_inv
   :skolemid skolem_prelude_bit_xor_i_inv
)))
(assert
 (forall ((x Poly) (y Poly) (bits Int)) (!
   (=>
    (and
     (uInv bits (%I x))
     (uInv bits (%I y))
    )
    (uInv bits (bitor x y))
   )
   :pattern ((uClip bits (bitor x y)))
   :qid prelude_bit_or_u_inv
   :skolemid skolem_prelude_bit_or_u_inv
)))
(assert
 (forall ((x Poly) (y Poly) (bits Int)) (!
   (=>
    (and
     (iInv bits (%I x))
     (iInv bits (%I y))
    )
    (iInv bits (bitor x y))
   )
   :pattern ((iClip bits (bitor x y)))
   :qid prelude_bit_or_i_inv
   :skolemid skolem_prelude_bit_or_i_inv
)))
(assert
 (forall ((x Poly) (y Poly) (bits Int)) (!
   (=>
    (and
     (uInv bits (%I x))
     (uInv bits (%I y))
    )
    (uInv bits (bitand x y))
   )
   :pattern ((uClip bits (bitand x y)))
   :qid prelude_bit_and_u_inv
   :skolemid skolem_prelude_bit_and_u_inv
)))
(assert
 (forall ((x Poly) (y Poly) (bits Int)) (!
   (=>
    (and
     (iInv bits (%I x))
     (iInv bits (%I y))
    )
    (iInv bits (bitand x y))
   )
   :pattern ((iClip bits (bitand x y)))
   :qid prelude_bit_and_i_inv
   :skolemid skolem_prelude_bit_and_i_inv
)))
(assert
 (forall ((x Poly) (y Poly) (bits Int)) (!
   (=>
    (and
     (uInv bits (%I x))
     (<= 0 (%I y))
    )
    (uInv bits (bitshr x y))
   )
   :pattern ((uClip bits (bitshr x y)))
   :qid prelude_bit_shr_u_inv
   :skolemid skolem_prelude_bit_shr_u_inv
)))
(assert
 (forall ((x Poly) (y Poly) (bits Int)) (!
   (=>
    (and
     (iInv bits (%I x))
     (<= 0 (%I y))
    )
    (iInv bits (bitshr x y))
   )
   :pattern ((iClip bits (bitshr x y)))
   :qid prelude_bit_shr_i_inv
   :skolemid skolem_prelude_bit_shr_i_inv
)))
(declare-fun singular_mod (Int Int) Int)
(assert
 (forall ((x Int) (y Int)) (!
   (=>
    (not (= y 0))
    (= (EucMod x y) (singular_mod x y))
   )
   :pattern ((singular_mod x y))
   :qid prelude_singularmod
   :skolemid skolem_prelude_singularmod
)))
(declare-fun has_resolved (Dcr Type Poly) Bool)
(declare-fun closure_req (Type Dcr Type Poly Poly) Bool)
(declare-fun closure_ens (Type Dcr Type Poly Poly Poly) Bool)
(declare-fun closure_opens_invariants (Type Dcr Type Dcr Type Poly Poly) Poly)
(declare-fun default_ens (Type Dcr Type Poly Poly Poly) Bool)
(declare-fun height (Poly) Height)
(declare-fun height_lt (Height Height) Bool)
(declare-fun fun_from_recursive_field (Poly) Poly)
(declare-fun check_decrease_height (Poly Poly Bool) Bool)
(assert
 (forall ((cur Poly) (prev Poly) (otherwise Bool)) (!
   (= (check_decrease_height cur prev otherwise) (or
     (height_lt (height cur) (height prev))
     (and
      (= (height cur) (height prev))
      otherwise
   )))
   :pattern ((check_decrease_height cur prev otherwise))
   :qid prelude_check_decrease_height
   :skolemid skolem_prelude_check_decrease_height
)))
(assert
 (forall ((cur Int) (prev Int)) (!
   (= (height_lt (height (I cur)) (height (I prev))) (and
     (<= 0 cur)
     (< cur prev)
   ))
   :pattern ((height_lt (height (I cur)) (height (I prev))))
   :qid prelude_check_decrease_int_height
   :skolemid skolem_prelude_check_decrease_int_height
)))
(assert
 (forall ((x Height) (y Height)) (!
   (= (height_lt x y) (and
     ((_ partial-order 0) x y)
     (not (= x y))
   ))
   :pattern ((height_lt x y))
   :qid prelude_height_lt
   :skolemid skolem_prelude_height_lt
)))

;; MODULE 'root module'

;; Fuel
(declare-const fuel%vstd!t%std_specs.t%vec.axiom_spec_len. FuelId)
(declare-const fuel%vstd!t%std_specs.t%vec.axiom_vec_has_resolved. FuelId)
(declare-const fuel%vstd!t%std_specs.t%vec.axiom_vec_decreases_to_view. FuelId)
(declare-const fuel%vstd!t%function.axiom_fn_mut_call_requires. FuelId)
(declare-const fuel%vstd!t%function.axiom_fn_mut_call_ensures. FuelId)
(declare-const fuel%vstd!t%function.axiom_fn_mut_call_opens_invariants. FuelId)
(declare-const fuel%vstd!t%seq.impl&%2.spec_index. FuelId)
(declare-const fuel%vstd!t%seq.lemma_seq_index_decreases. FuelId)
(declare-const fuel%vstd!t%seq.lemma_seq_ext_equal. FuelId)
(declare-const fuel%vstd!t%seq.lemma_seq_ext_equal_deep. FuelId)
(declare-const fuel%vstd!t%view.impl&%0.view. FuelId)
(declare-const fuel%vstd!t%view.impl&%2.view. FuelId)
(declare-const fuel%vstd!t%view.impl&%4.view. FuelId)
(declare-const fuel%vstd!t%view.impl&%6.view. FuelId)
(declare-const fuel%vstd!t%view.impl&%18.view. FuelId)
(declare-const fuel%vstd!t%view.impl&%20.view. FuelId)
(declare-const fuel%vstd!t%view.impl&%32.view. FuelId)
(declare-const fuel%vstd!t%view.impl&%38.view. FuelId)
(declare-const fuel%vstd!t%array.group_array_axioms. FuelId)
(declare-const fuel%vstd!t%function.group_function_axioms. FuelId)
(declare-const fuel%vstd!t%imap.group_imap_lemmas. FuelId)
(declare-const fuel%vstd!t%iset.group_iset_lemmas. FuelId)
(declare-const fuel%vstd!t%laws_cmp.group_laws_cmp. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%bool_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%u8_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%i8_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%u16_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%i16_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%u32_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%i32_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%u64_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%i64_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%u128_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%i128_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%usize_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%isize_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_1_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_2_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_3_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_4_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_5_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_6_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_7_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_8_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_9_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_10_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_11_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%tuple_12_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%box_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%rc_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.t%arc_laws.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%laws_eq.group_laws_eq. FuelId)
(declare-const fuel%vstd!t%layout.group_align_properties. FuelId)
(declare-const fuel%vstd!t%layout.group_layout_axioms. FuelId)
(declare-const fuel%vstd!t%map.group_map_lemmas. FuelId)
(declare-const fuel%vstd!t%multiset.group_multiset_axioms. FuelId)
(declare-const fuel%vstd!t%mut_ref.group_mut_ref_axioms. FuelId)
(declare-const fuel%vstd!t%raw_ptr.group_raw_ptr_axioms. FuelId)
(declare-const fuel%vstd!t%seq.group_seq_lemmas. FuelId)
(declare-const fuel%vstd!t%seq_lib.group_filter_ensures. FuelId)
(declare-const fuel%vstd!t%seq_lib.group_seq_lib_default. FuelId)
(declare-const fuel%vstd!t%set.group_set_lemmas. FuelId)
(declare-const fuel%vstd!t%set_lib.group_set_lib_default. FuelId)
(declare-const fuel%vstd!t%slice.group_slice_axioms. FuelId)
(declare-const fuel%vstd!t%string.group_string_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%bits.group_bits_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%borrow.group_borrow_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%control_flow.group_control_flow_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%iter.group_iter_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%manually_drop.group_manually_drop_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%btree.group_btree_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%hash.group_hash_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%range.group_range_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%vec.group_vec_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%vecdeque.group_vec_dequeue_axioms. FuelId)
(declare-const fuel%vstd!t%std_specs.t%nonzero.group_nonzero_axioms. FuelId)
(declare-const fuel%vstd!group_vstd_default. FuelId)
(assert
 (distinct fuel%vstd!t%std_specs.t%vec.axiom_spec_len. fuel%vstd!t%std_specs.t%vec.axiom_vec_has_resolved.
  fuel%vstd!t%std_specs.t%vec.axiom_vec_decreases_to_view. fuel%vstd!t%function.axiom_fn_mut_call_requires.
  fuel%vstd!t%function.axiom_fn_mut_call_ensures. fuel%vstd!t%function.axiom_fn_mut_call_opens_invariants.
  fuel%vstd!t%seq.impl&%2.spec_index. fuel%vstd!t%seq.lemma_seq_index_decreases. fuel%vstd!t%seq.lemma_seq_ext_equal.
  fuel%vstd!t%seq.lemma_seq_ext_equal_deep. fuel%vstd!t%view.impl&%0.view. fuel%vstd!t%view.impl&%2.view.
  fuel%vstd!t%view.impl&%4.view. fuel%vstd!t%view.impl&%6.view. fuel%vstd!t%view.impl&%18.view.
  fuel%vstd!t%view.impl&%20.view. fuel%vstd!t%view.impl&%32.view. fuel%vstd!t%view.impl&%38.view.
  fuel%vstd!t%array.group_array_axioms. fuel%vstd!t%function.group_function_axioms.
  fuel%vstd!t%imap.group_imap_lemmas. fuel%vstd!t%iset.group_iset_lemmas. fuel%vstd!t%laws_cmp.group_laws_cmp.
  fuel%vstd!t%laws_eq.t%bool_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%u8_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%i8_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%u16_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%i16_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%u32_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%i32_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%u64_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%i64_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%u128_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%i128_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%usize_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%isize_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%tuple_1_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%tuple_2_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%tuple_3_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%tuple_4_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%tuple_5_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%tuple_6_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%tuple_7_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%tuple_8_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%tuple_9_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%tuple_10_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%tuple_11_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%tuple_12_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%box_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.t%rc_laws.group_laws_eq. fuel%vstd!t%laws_eq.t%arc_laws.group_laws_eq.
  fuel%vstd!t%laws_eq.group_laws_eq. fuel%vstd!t%layout.group_align_properties. fuel%vstd!t%layout.group_layout_axioms.
  fuel%vstd!t%map.group_map_lemmas. fuel%vstd!t%multiset.group_multiset_axioms. fuel%vstd!t%mut_ref.group_mut_ref_axioms.
  fuel%vstd!t%raw_ptr.group_raw_ptr_axioms. fuel%vstd!t%seq.group_seq_lemmas. fuel%vstd!t%seq_lib.group_filter_ensures.
  fuel%vstd!t%seq_lib.group_seq_lib_default. fuel%vstd!t%set.group_set_lemmas. fuel%vstd!t%set_lib.group_set_lib_default.
  fuel%vstd!t%slice.group_slice_axioms. fuel%vstd!t%string.group_string_axioms. fuel%vstd!t%std_specs.t%bits.group_bits_axioms.
  fuel%vstd!t%std_specs.t%borrow.group_borrow_axioms. fuel%vstd!t%std_specs.t%control_flow.group_control_flow_axioms.
  fuel%vstd!t%std_specs.t%iter.group_iter_axioms. fuel%vstd!t%std_specs.t%manually_drop.group_manually_drop_axioms.
  fuel%vstd!t%std_specs.t%btree.group_btree_axioms. fuel%vstd!t%std_specs.t%hash.group_hash_axioms.
  fuel%vstd!t%std_specs.t%range.group_range_axioms. fuel%vstd!t%std_specs.t%vec.group_vec_axioms.
  fuel%vstd!t%std_specs.t%vecdeque.group_vec_dequeue_axioms. fuel%vstd!t%std_specs.t%nonzero.group_nonzero_axioms.
  fuel%vstd!group_vstd_default.
))
(assert
 (=>
  (fuel_bool_default fuel%vstd!t%function.group_function_axioms.)
  (and
   (fuel_bool_default fuel%vstd!t%function.axiom_fn_mut_call_requires.)
   (fuel_bool_default fuel%vstd!t%function.axiom_fn_mut_call_ensures.)
   (fuel_bool_default fuel%vstd!t%function.axiom_fn_mut_call_opens_invariants.)
)))
(assert
 (=>
  (fuel_bool_default fuel%vstd!t%laws_eq.group_laws_eq.)
  (and
   (fuel_bool_default fuel%vstd!t%laws_eq.t%bool_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%u8_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%i8_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%u16_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%i16_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%u32_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%i32_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%u64_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%i64_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%u128_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%i128_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%usize_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%isize_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_1_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_2_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_3_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_4_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_5_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_6_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_7_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_8_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_9_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_10_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_11_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%tuple_12_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%box_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%rc_laws.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_eq.t%arc_laws.group_laws_eq.)
)))
(assert
 (=>
  (fuel_bool_default fuel%vstd!t%layout.group_layout_axioms.)
  (fuel_bool_default fuel%vstd!t%layout.group_align_properties.)
))
(assert
 (=>
  (fuel_bool_default fuel%vstd!t%seq.group_seq_lemmas.)
  (and
   (fuel_bool_default fuel%vstd!t%seq.lemma_seq_index_decreases.)
   (fuel_bool_default fuel%vstd!t%seq.lemma_seq_ext_equal.)
   (fuel_bool_default fuel%vstd!t%seq.lemma_seq_ext_equal_deep.)
)))
(assert
 (=>
  (fuel_bool_default fuel%vstd!t%seq_lib.group_seq_lib_default.)
  (fuel_bool_default fuel%vstd!t%seq_lib.group_filter_ensures.)
))
(assert
 (=>
  (fuel_bool_default fuel%vstd!t%std_specs.t%vec.group_vec_axioms.)
  (and
   (fuel_bool_default fuel%vstd!t%std_specs.t%vec.axiom_spec_len.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%vec.axiom_vec_has_resolved.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%vec.axiom_vec_decreases_to_view.)
)))
(assert
 (fuel_bool_default fuel%vstd!group_vstd_default.)
)
(assert
 (=>
  (fuel_bool_default fuel%vstd!group_vstd_default.)
  (and
   (fuel_bool_default fuel%vstd!t%seq.group_seq_lemmas.)
   (fuel_bool_default fuel%vstd!t%seq_lib.group_seq_lib_default.)
   (fuel_bool_default fuel%vstd!t%map.group_map_lemmas.)
   (fuel_bool_default fuel%vstd!t%set.group_set_lemmas.)
   (fuel_bool_default fuel%vstd!t%imap.group_imap_lemmas.)
   (fuel_bool_default fuel%vstd!t%iset.group_iset_lemmas.)
   (fuel_bool_default fuel%vstd!t%set_lib.group_set_lib_default.)
   (fuel_bool_default fuel%vstd!t%multiset.group_multiset_axioms.)
   (fuel_bool_default fuel%vstd!t%function.group_function_axioms.)
   (fuel_bool_default fuel%vstd!t%laws_eq.group_laws_eq.)
   (fuel_bool_default fuel%vstd!t%laws_cmp.group_laws_cmp.)
   (fuel_bool_default fuel%vstd!t%slice.group_slice_axioms.)
   (fuel_bool_default fuel%vstd!t%array.group_array_axioms.)
   (fuel_bool_default fuel%vstd!t%string.group_string_axioms.)
   (fuel_bool_default fuel%vstd!t%raw_ptr.group_raw_ptr_axioms.)
   (fuel_bool_default fuel%vstd!t%layout.group_layout_axioms.)
   (fuel_bool_default fuel%vstd!t%mut_ref.group_mut_ref_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%range.group_range_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%bits.group_bits_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%control_flow.group_control_flow_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%manually_drop.group_manually_drop_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%iter.group_iter_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%nonzero.group_nonzero_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%borrow.group_borrow_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%vec.group_vec_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%vecdeque.group_vec_dequeue_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%hash.group_hash_axioms.)
   (fuel_bool_default fuel%vstd!t%std_specs.t%btree.group_btree_axioms.)
)))

;; Trait-Decls
(declare-fun tr_bound%vstd!t%view.t%View. (Dcr Type) Bool)
(declare-fun tr_bound%core!t%marker.t%Tuple. (Dcr Type) Bool)
(declare-fun tr_bound%core!t%ops.t%function.t%FnOnce. (Dcr Type Dcr Type) Bool)
(declare-fun tr_bound%core!t%ops.t%function.t%FnMut. (Dcr Type Dcr Type) Bool)
(declare-fun tr_bound%core!t%ops.t%function.t%Fn. (Dcr Type Dcr Type) Bool)
(declare-fun tr_bound%core!t%alloc.t%Allocator. (Dcr Type) Bool)

;; Associated-Type-Decls
(declare-fun proj%%vstd!t%view.t%View./V (Dcr Type) Dcr)
(declare-fun proj%vstd!t%view.t%View./V (Dcr Type) Type)
(declare-fun proj%%core!t%ops.t%function.t%FnOnce./Output (Dcr Type Dcr Type) Dcr)
(declare-fun proj%core!t%ops.t%function.t%FnOnce./Output (Dcr Type Dcr Type) Type)

;; Datatypes
(declare-sort alloc!t%alloc.t%Global. 0)
(declare-sort alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. 0)
(declare-sort vstd!t%seq.t%Seq<t%i32.>. 0)
(declare-datatypes ((t%tuple%0. 0)) (((t%tuple%0./tuple%0))))
(declare-const TYPE%alloc!t%alloc.t%Global. Type)
(declare-fun TYPE%alloc!t%vec.t%Vec. (Dcr Type Dcr Type) Type)
(declare-fun TYPE%vstd!t%seq.t%Seq. (Dcr Type) Type)
(declare-fun Poly%alloc!t%alloc.t%Global. (alloc!t%alloc.t%Global.) Poly)
(declare-fun %Poly%alloc!t%alloc.t%Global. (Poly) alloc!t%alloc.t%Global.)
(declare-fun Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. (alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)
 Poly
)
(declare-fun %Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. (Poly) alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)
(declare-fun Poly%vstd!t%seq.t%Seq<t%i32.>. (vstd!t%seq.t%Seq<t%i32.>.) Poly)
(declare-fun %Poly%vstd!t%seq.t%Seq<t%i32.>. (Poly) vstd!t%seq.t%Seq<t%i32.>.)
(declare-fun Poly%t%tuple%0. (t%tuple%0.) Poly)
(declare-fun %Poly%t%tuple%0. (Poly) t%tuple%0.)
(assert
 (forall ((x alloc!t%alloc.t%Global.)) (!
   (= x (%Poly%alloc!t%alloc.t%Global. (Poly%alloc!t%alloc.t%Global. x)))
   :pattern ((Poly%alloc!t%alloc.t%Global. x))
   :qid internal_alloc__alloc__Global_box_axiom_definition
   :skolemid skolem_internal_alloc__alloc__Global_box_axiom_definition
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x TYPE%alloc!t%alloc.t%Global.)
    (= x (Poly%alloc!t%alloc.t%Global. (%Poly%alloc!t%alloc.t%Global. x)))
   )
   :pattern ((has_type x TYPE%alloc!t%alloc.t%Global.))
   :qid internal_alloc__alloc__Global_unbox_axiom_definition
   :skolemid skolem_internal_alloc__alloc__Global_unbox_axiom_definition
)))
(assert
 (forall ((x alloc!t%alloc.t%Global.)) (!
   (has_type (Poly%alloc!t%alloc.t%Global. x) TYPE%alloc!t%alloc.t%Global.)
   :pattern ((has_type (Poly%alloc!t%alloc.t%Global. x) TYPE%alloc!t%alloc.t%Global.))
   :qid internal_alloc__alloc__Global_has_type_always_definition
   :skolemid skolem_internal_alloc__alloc__Global_has_type_always_definition
)))
(assert
 (forall ((x alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)) (!
   (= x (%Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.
      x
   )))
   :pattern ((Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. x))
   :qid internal_alloc__vec__Vec<t__i32./alloc!t__alloc.t__Global.>_box_axiom_definition
   :skolemid skolem_internal_alloc__vec__Vec<t__i32./alloc!t__alloc.t__Global.>_box_axiom_definition
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.))
    (= x (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. (%Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.
       x
   ))))
   :pattern ((has_type x (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)))
   :qid internal_alloc__vec__Vec<t__i32./alloc!t__alloc.t__Global.>_unbox_axiom_definition
   :skolemid skolem_internal_alloc__vec__Vec<t__i32./alloc!t__alloc.t__Global.>_unbox_axiom_definition
)))
(assert
 (forall ((x alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)) (!
   (has_type (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. x) (TYPE%alloc!t%vec.t%Vec.
     $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
   ))
   :pattern ((has_type (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. x) (TYPE%alloc!t%vec.t%Vec.
      $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
   )))
   :qid internal_alloc__vec__Vec<t__i32./alloc!t__alloc.t__Global.>_has_type_always_definition
   :skolemid skolem_internal_alloc__vec__Vec<t__i32./alloc!t__alloc.t__Global.>_has_type_always_definition
)))
(assert
 (forall ((x vstd!t%seq.t%Seq<t%i32.>.)) (!
   (= x (%Poly%vstd!t%seq.t%Seq<t%i32.>. (Poly%vstd!t%seq.t%Seq<t%i32.>. x)))
   :pattern ((Poly%vstd!t%seq.t%Seq<t%i32.>. x))
   :qid internal_vstd__seq__Seq<t__i32.>_box_axiom_definition
   :skolemid skolem_internal_vstd__seq__Seq<t__i32.>_box_axiom_definition
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x (TYPE%vstd!t%seq.t%Seq. $ (SINT 32)))
    (= x (Poly%vstd!t%seq.t%Seq<t%i32.>. (%Poly%vstd!t%seq.t%Seq<t%i32.>. x)))
   )
   :pattern ((has_type x (TYPE%vstd!t%seq.t%Seq. $ (SINT 32))))
   :qid internal_vstd__seq__Seq<t__i32.>_unbox_axiom_definition
   :skolemid skolem_internal_vstd__seq__Seq<t__i32.>_unbox_axiom_definition
)))
(assert
 (forall ((x vstd!t%seq.t%Seq<t%i32.>.)) (!
   (has_type (Poly%vstd!t%seq.t%Seq<t%i32.>. x) (TYPE%vstd!t%seq.t%Seq. $ (SINT 32)))
   :pattern ((has_type (Poly%vstd!t%seq.t%Seq<t%i32.>. x) (TYPE%vstd!t%seq.t%Seq. $ (SINT
       32
   ))))
   :qid internal_vstd__seq__Seq<t__i32.>_has_type_always_definition
   :skolemid skolem_internal_vstd__seq__Seq<t__i32.>_has_type_always_definition
)))
(assert
 (forall ((x t%tuple%0.)) (!
   (= x (%Poly%t%tuple%0. (Poly%t%tuple%0. x)))
   :pattern ((Poly%t%tuple%0. x))
   :qid internal_crate__tuple__0_box_axiom_definition
   :skolemid skolem_internal_crate__tuple__0_box_axiom_definition
)))
(assert
 (forall ((x Poly)) (!
   (=>
    (has_type x TYPE%t%tuple%0.)
    (= x (Poly%t%tuple%0. (%Poly%t%tuple%0. x)))
   )
   :pattern ((has_type x TYPE%t%tuple%0.))
   :qid internal_crate__tuple__0_unbox_axiom_definition
   :skolemid skolem_internal_crate__tuple__0_unbox_axiom_definition
)))
(assert
 (forall ((x t%tuple%0.)) (!
   (has_type (Poly%t%tuple%0. x) TYPE%t%tuple%0.)
   :pattern ((has_type (Poly%t%tuple%0. x) TYPE%t%tuple%0.))
   :qid internal_crate__tuple__0_has_type_always_definition
   :skolemid skolem_internal_crate__tuple__0_has_type_always_definition
)))

;; Trait-Bounds
(assert
 (forall ((Self%&. Dcr) (Self%& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. Self%&. Self%&)
    (sized (proj%%vstd!t%view.t%View./V Self%&. Self%&))
   )
   :pattern ((tr_bound%vstd!t%view.t%View. Self%&. Self%&))
   :qid internal_vstd__view__View_trait_type_bounds_definition
   :skolemid skolem_internal_vstd__view__View_trait_type_bounds_definition
)))
(assert
 (forall ((Self%&. Dcr) (Self%& Type)) (!
   true
   :pattern ((tr_bound%core!t%marker.t%Tuple. Self%&. Self%&))
   :qid internal_core__marker__Tuple_trait_type_bounds_definition
   :skolemid skolem_internal_core__marker__Tuple_trait_type_bounds_definition
)))
(assert
 (forall ((Self%&. Dcr) (Self%& Type) (Args&. Dcr) (Args& Type)) (!
   (=>
    (tr_bound%core!t%ops.t%function.t%FnOnce. Self%&. Self%& Args&. Args&)
    (and
     (sized Args&.)
     (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
     (sized (proj%%core!t%ops.t%function.t%FnOnce./Output Self%&. Self%& Args&. Args&))
   ))
   :pattern ((tr_bound%core!t%ops.t%function.t%FnOnce. Self%&. Self%& Args&. Args&))
   :qid internal_core__ops__function__FnOnce_trait_type_bounds_definition
   :skolemid skolem_internal_core__ops__function__FnOnce_trait_type_bounds_definition
)))
(assert
 (forall ((Self%&. Dcr) (Self%& Type) (Args&. Dcr) (Args& Type)) (!
   (=>
    (tr_bound%core!t%ops.t%function.t%FnMut. Self%&. Self%& Args&. Args&)
    (and
     (tr_bound%core!t%ops.t%function.t%FnOnce. Self%&. Self%& Args&. Args&)
     (sized Args&.)
     (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
   ))
   :pattern ((tr_bound%core!t%ops.t%function.t%FnMut. Self%&. Self%& Args&. Args&))
   :qid internal_core__ops__function__FnMut_trait_type_bounds_definition
   :skolemid skolem_internal_core__ops__function__FnMut_trait_type_bounds_definition
)))
(assert
 (forall ((Self%&. Dcr) (Self%& Type) (Args&. Dcr) (Args& Type)) (!
   (=>
    (tr_bound%core!t%ops.t%function.t%Fn. Self%&. Self%& Args&. Args&)
    (and
     (tr_bound%core!t%ops.t%function.t%FnMut. Self%&. Self%& Args&. Args&)
     (sized Args&.)
     (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
   ))
   :pattern ((tr_bound%core!t%ops.t%function.t%Fn. Self%&. Self%& Args&. Args&))
   :qid internal_core__ops__function__Fn_trait_type_bounds_definition
   :skolemid skolem_internal_core__ops__function__Fn_trait_type_bounds_definition
)))
(assert
 (forall ((Self%&. Dcr) (Self%& Type)) (!
   true
   :pattern ((tr_bound%core!t%alloc.t%Allocator. Self%&. Self%&))
   :qid internal_core__alloc__Allocator_trait_type_bounds_definition
   :skolemid skolem_internal_core__alloc__Allocator_trait_type_bounds_definition
)))

;; Associated-Type-Impls
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (= (proj%%vstd!t%view.t%View./V (REF A&.) A&) (proj%%vstd!t%view.t%View./V A&. A&))
   )
   :pattern ((proj%%vstd!t%view.t%View./V (REF A&.) A&))
   :qid internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__0_assoc_type_impl_true_definition
   :skolemid skolem_internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__0_assoc_type_impl_true_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (= (proj%vstd!t%view.t%View./V (REF A&.) A&) (proj%vstd!t%view.t%View./V A&. A&))
   )
   :pattern ((proj%vstd!t%view.t%View./V (REF A&.) A&))
   :qid internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__0_assoc_type_impl_false_definition
   :skolemid skolem_internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__0_assoc_type_impl_false_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (= (proj%%vstd!t%view.t%View./V (BOX $ TYPE%alloc!t%alloc.t%Global. A&.) A&) (proj%%vstd!t%view.t%View./V
      A&. A&
   )))
   :pattern ((proj%%vstd!t%view.t%View./V (BOX $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__2_assoc_type_impl_true_definition
   :skolemid skolem_internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__2_assoc_type_impl_true_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (= (proj%vstd!t%view.t%View./V (BOX $ TYPE%alloc!t%alloc.t%Global. A&.) A&) (proj%vstd!t%view.t%View./V
      A&. A&
   )))
   :pattern ((proj%vstd!t%view.t%View./V (BOX $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__2_assoc_type_impl_false_definition
   :skolemid skolem_internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__2_assoc_type_impl_false_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (= (proj%%vstd!t%view.t%View./V (RC $ TYPE%alloc!t%alloc.t%Global. A&.) A&) (proj%%vstd!t%view.t%View./V
      A&. A&
   )))
   :pattern ((proj%%vstd!t%view.t%View./V (RC $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__4_assoc_type_impl_true_definition
   :skolemid skolem_internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__4_assoc_type_impl_true_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (= (proj%vstd!t%view.t%View./V (RC $ TYPE%alloc!t%alloc.t%Global. A&.) A&) (proj%vstd!t%view.t%View./V
      A&. A&
   )))
   :pattern ((proj%vstd!t%view.t%View./V (RC $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__4_assoc_type_impl_false_definition
   :skolemid skolem_internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__4_assoc_type_impl_false_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (= (proj%%vstd!t%view.t%View./V (ARC $ TYPE%alloc!t%alloc.t%Global. A&.) A&) (proj%%vstd!t%view.t%View./V
      A&. A&
   )))
   :pattern ((proj%%vstd!t%view.t%View./V (ARC $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__6_assoc_type_impl_true_definition
   :skolemid skolem_internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__6_assoc_type_impl_true_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (= (proj%vstd!t%view.t%View./V (ARC $ TYPE%alloc!t%alloc.t%Global. A&.) A&) (proj%vstd!t%view.t%View./V
      A&. A&
   )))
   :pattern ((proj%vstd!t%view.t%View./V (ARC $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__6_assoc_type_impl_false_definition
   :skolemid skolem_internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__6_assoc_type_impl_false_definition
)))
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized T&.)
     (sized A&.)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (= (proj%%vstd!t%view.t%View./V $ (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&)) $)
   )
   :pattern ((proj%%vstd!t%view.t%View./V $ (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&)))
   :qid internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__8_assoc_type_impl_true_definition
   :skolemid skolem_internal_proj____vstd!t__view.t__View./V_vstd__view__impl&__8_assoc_type_impl_true_definition
)))
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized T&.)
     (sized A&.)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (= (proj%vstd!t%view.t%View./V $ (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&)) (TYPE%vstd!t%seq.t%Seq.
      T&. T&
   )))
   :pattern ((proj%vstd!t%view.t%View./V $ (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&)))
   :qid internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__8_assoc_type_impl_false_definition
   :skolemid skolem_internal_proj__vstd!t__view.t__View./V_vstd__view__impl&__8_assoc_type_impl_false_definition
)))
(assert
 (= (proj%%vstd!t%view.t%View./V $ TYPE%t%tuple%0.) $)
)
(assert
 (= (proj%vstd!t%view.t%View./V $ TYPE%t%tuple%0.) TYPE%t%tuple%0.)
)
(assert
 (= (proj%%vstd!t%view.t%View./V $ BOOL) $)
)
(assert
 (= (proj%vstd!t%view.t%View./V $ BOOL) BOOL)
)
(assert
 (= (proj%%vstd!t%view.t%View./V $ USIZE) $)
)
(assert
 (= (proj%vstd!t%view.t%View./V $ USIZE) USIZE)
)
(assert
 (= (proj%%vstd!t%view.t%View./V $ (SINT 32)) $)
)
(assert
 (= (proj%vstd!t%view.t%View./V $ (SINT 32)) (SINT 32))
)
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%Fn. F&. F& A&. A&)
    )
    (= (proj%%core!t%ops.t%function.t%FnOnce./Output (REF F&.) F& A&. A&) (proj%%core!t%ops.t%function.t%FnOnce./Output
      F&. F& A&. A&
   )))
   :pattern ((proj%%core!t%ops.t%function.t%FnOnce./Output (REF F&.) F& A&. A&))
   :qid internal_proj____core!t__ops.t__function.t__FnOnce./Output_core__ops__function__impls__impl&__2_assoc_type_impl_true_definition
   :skolemid skolem_internal_proj____core!t__ops.t__function.t__FnOnce./Output_core__ops__function__impls__impl&__2_assoc_type_impl_true_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%Fn. F&. F& A&. A&)
    )
    (= (proj%core!t%ops.t%function.t%FnOnce./Output (REF F&.) F& A&. A&) (proj%core!t%ops.t%function.t%FnOnce./Output
      F&. F& A&. A&
   )))
   :pattern ((proj%core!t%ops.t%function.t%FnOnce./Output (REF F&.) F& A&. A&))
   :qid internal_proj__core!t__ops.t__function.t__FnOnce./Output_core__ops__function__impls__impl&__2_assoc_type_impl_false_definition
   :skolemid skolem_internal_proj__core!t__ops.t__function.t__FnOnce./Output_core__ops__function__impls__impl&__2_assoc_type_impl_false_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%FnMut. F&. F& A&. A&)
    )
    (= (proj%%core!t%ops.t%function.t%FnOnce./Output $ (MUTREF F&. F&) A&. A&) (proj%%core!t%ops.t%function.t%FnOnce./Output
      F&. F& A&. A&
   )))
   :pattern ((proj%%core!t%ops.t%function.t%FnOnce./Output $ (MUTREF F&. F&) A&. A&))
   :qid internal_proj____core!t__ops.t__function.t__FnOnce./Output_core__ops__function__impls__impl&__4_assoc_type_impl_true_definition
   :skolemid skolem_internal_proj____core!t__ops.t__function.t__FnOnce./Output_core__ops__function__impls__impl&__4_assoc_type_impl_true_definition
)))
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%FnMut. F&. F& A&. A&)
    )
    (= (proj%core!t%ops.t%function.t%FnOnce./Output $ (MUTREF F&. F&) A&. A&) (proj%core!t%ops.t%function.t%FnOnce./Output
      F&. F& A&. A&
   )))
   :pattern ((proj%core!t%ops.t%function.t%FnOnce./Output $ (MUTREF F&. F&) A&. A&))
   :qid internal_proj__core!t__ops.t__function.t__FnOnce./Output_core__ops__function__impls__impl&__4_assoc_type_impl_false_definition
   :skolemid skolem_internal_proj__core!t__ops.t__function.t__FnOnce./Output_core__ops__function__impls__impl&__4_assoc_type_impl_false_definition
)))
(assert
 (forall ((Args&. Dcr) (Args& Type) (F&. Dcr) (F& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized Args&.)
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
     (tr_bound%core!t%ops.t%function.t%FnOnce. F&. F& Args&. Args&)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (= (proj%%core!t%ops.t%function.t%FnOnce./Output (BOX A&. A& F&.) F& Args&. Args&)
     (proj%%core!t%ops.t%function.t%FnOnce./Output F&. F& Args&. Args&)
   ))
   :pattern ((proj%%core!t%ops.t%function.t%FnOnce./Output (BOX A&. A& F&.) F& Args&.
     Args&
   ))
   :qid internal_proj____core!t__ops.t__function.t__FnOnce./Output_alloc__boxed__impl&__31_assoc_type_impl_true_definition
   :skolemid skolem_internal_proj____core!t__ops.t__function.t__FnOnce./Output_alloc__boxed__impl&__31_assoc_type_impl_true_definition
)))
(assert
 (forall ((Args&. Dcr) (Args& Type) (F&. Dcr) (F& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized Args&.)
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
     (tr_bound%core!t%ops.t%function.t%FnOnce. F&. F& Args&. Args&)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (= (proj%core!t%ops.t%function.t%FnOnce./Output (BOX A&. A& F&.) F& Args&. Args&)
     (proj%core!t%ops.t%function.t%FnOnce./Output F&. F& Args&. Args&)
   ))
   :pattern ((proj%core!t%ops.t%function.t%FnOnce./Output (BOX A&. A& F&.) F& Args&. Args&))
   :qid internal_proj__core!t__ops.t__function.t__FnOnce./Output_alloc__boxed__impl&__31_assoc_type_impl_false_definition
   :skolemid skolem_internal_proj__core!t__ops.t__function.t__FnOnce./Output_alloc__boxed__impl&__31_assoc_type_impl_false_definition
)))

;; Function-Decl vstd::seq::Seq::len
(declare-fun vstd!t%seq.t%Seq.len.? (Dcr Type Poly) Int)

;; Function-Decl vstd::seq::Seq::index
(declare-fun vstd!t%seq.t%Seq.index.? (Dcr Type Poly Poly) Poly)

;; Function-Decl vstd::seq::impl&%2::spec_index
(declare-fun vstd!t%seq.impl&%2.spec_index.? (Dcr Type Poly Poly) Poly)

;; Function-Decl vstd::std_specs::vec::spec_vec_len
(declare-fun vstd!t%std_specs.t%vec.spec_vec_len.? (Dcr Type Dcr Type Poly) Int)

;; Function-Decl vstd::view::View::view
(declare-fun vstd!t%view.t%View.view.? (Dcr Type Poly) Poly)
(declare-fun vstd!t%view.t%View.default%view.? (Dcr Type Poly) Poly)

;; Function-Axioms vstd::seq::Seq::len
(assert
 (forall ((A&. Dcr) (A& Type) (self! Poly)) (!
   (=>
    (has_type self! (TYPE%vstd!t%seq.t%Seq. A&. A&))
    (<= 0 (vstd!t%seq.t%Seq.len.? A&. A& self!))
   )
   :pattern ((vstd!t%seq.t%Seq.len.? A&. A& self!))
   :qid internal_vstd!t__seq.t__Seq.len.?_pre_post_definition
   :skolemid skolem_internal_vstd!t__seq.t__Seq.len.?_pre_post_definition
)))

;; Function-Specs vstd::seq::Seq::index
(declare-fun req%vstd!t%seq.t%Seq.index. (Dcr Type Poly Poly) Bool)
(declare-const %%global_location_label%%0 Bool)
(assert
 (forall ((A&. Dcr) (A& Type) (self! Poly) (i! Poly)) (!
   (= (req%vstd!t%seq.t%Seq.index. A&. A& self! i!) (=>
     %%global_location_label%%0
     (let
      ((tmp%%$ 0))
      (let
       ((tmp%%$1 (%I i!)))
       (let
        ((tmp%%$2 (vstd!t%seq.t%Seq.len.? A&. A& self!)))
        (and
         (<= tmp%%$ tmp%%$1)
         (< tmp%%$1 tmp%%$2)
   ))))))
   :pattern ((req%vstd!t%seq.t%Seq.index. A&. A& self! i!))
   :qid internal_req__vstd!t__seq.t__Seq.index._definition
   :skolemid skolem_internal_req__vstd!t__seq.t__Seq.index._definition
)))

;; Function-Axioms vstd::seq::Seq::index
(assert
 (forall ((A&. Dcr) (A& Type) (self! Poly) (i! Poly)) (!
   (=>
    (and
     (has_type self! (TYPE%vstd!t%seq.t%Seq. A&. A&))
     (has_type i! INT)
    )
    (has_type (vstd!t%seq.t%Seq.index.? A&. A& self! i!) A&)
   )
   :pattern ((vstd!t%seq.t%Seq.index.? A&. A& self! i!))
   :qid internal_vstd!t__seq.t__Seq.index.?_pre_post_definition
   :skolemid skolem_internal_vstd!t__seq.t__Seq.index.?_pre_post_definition
)))

;; Function-Specs vstd::seq::impl&%2::spec_index
(declare-fun req%vstd!t%seq.impl&%2.spec_index. (Dcr Type Poly Poly) Bool)
(declare-const %%global_location_label%%1 Bool)
(assert
 (forall ((A&. Dcr) (A& Type) (self! Poly) (i! Poly)) (!
   (= (req%vstd!t%seq.impl&%2.spec_index. A&. A& self! i!) (=>
     %%global_location_label%%1
     (let
      ((tmp%%$ 0))
      (let
       ((tmp%%$1 (%I i!)))
       (let
        ((tmp%%$2 (vstd!t%seq.t%Seq.len.? A&. A& self!)))
        (and
         (<= tmp%%$ tmp%%$1)
         (< tmp%%$1 tmp%%$2)
   ))))))
   :pattern ((req%vstd!t%seq.impl&%2.spec_index. A&. A& self! i!))
   :qid internal_req__vstd!t__seq.impl&__2.spec_index._definition
   :skolemid skolem_internal_req__vstd!t__seq.impl&__2.spec_index._definition
)))

;; Function-Axioms vstd::seq::impl&%2::spec_index
(assert
 (fuel_bool_default fuel%vstd!t%seq.impl&%2.spec_index.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%seq.impl&%2.spec_index.)
  (forall ((A&. Dcr) (A& Type) (self! Poly) (i! Poly)) (!
    (= (vstd!t%seq.impl&%2.spec_index.? A&. A& self! i!) (vstd!t%seq.t%Seq.index.? A&.
      A& self! i!
    ))
    :pattern ((vstd!t%seq.impl&%2.spec_index.? A&. A& self! i!))
    :qid internal_vstd!t__seq.impl&__2.spec_index.?_definition
    :skolemid skolem_internal_vstd!t__seq.impl&__2.spec_index.?_definition
))))
(assert
 (forall ((A&. Dcr) (A& Type) (self! Poly) (i! Poly)) (!
   (=>
    (and
     (has_type self! (TYPE%vstd!t%seq.t%Seq. A&. A&))
     (has_type i! INT)
    )
    (has_type (vstd!t%seq.impl&%2.spec_index.? A&. A& self! i!) A&)
   )
   :pattern ((vstd!t%seq.impl&%2.spec_index.? A&. A& self! i!))
   :qid internal_vstd!t__seq.impl&__2.spec_index.?_pre_post_definition
   :skolemid skolem_internal_vstd!t__seq.impl&__2.spec_index.?_pre_post_definition
)))

;; Broadcast vstd::seq::lemma_seq_index_decreases
(assert
 (=>
  (fuel_bool fuel%vstd!t%seq.lemma_seq_index_decreases.)
  (forall ((A&. Dcr) (A& Type) (s! Poly) (i! Poly)) (!
    (=>
     (and
      (has_type s! (TYPE%vstd!t%seq.t%Seq. A&. A&))
      (has_type i! INT)
     )
     (=>
      (and
       (sized A&.)
       (let
        ((tmp%%$ 0))
        (let
         ((tmp%%$1 (%I i!)))
         (let
          ((tmp%%$2 (vstd!t%seq.t%Seq.len.? A&. A& s!)))
          (and
           (<= tmp%%$ tmp%%$1)
           (< tmp%%$1 tmp%%$2)
      )))))
      (height_lt (height (vstd!t%seq.t%Seq.index.? A&. A& s! i!)) (height s!))
    ))
    :pattern ((height (vstd!t%seq.t%Seq.index.? A&. A& s! i!)))
    :qid user_vstd__seq__lemma_seq_index_decreases_0
    :skolemid skolem_user_vstd__seq__lemma_seq_index_decreases_0
))))

;; Broadcast vstd::seq::lemma_seq_ext_equal
(assert
 (=>
  (fuel_bool fuel%vstd!t%seq.lemma_seq_ext_equal.)
  (forall ((A&. Dcr) (A& Type) (s1! Poly) (s2! Poly)) (!
    (=>
     (and
      (has_type s1! (TYPE%vstd!t%seq.t%Seq. A&. A&))
      (has_type s2! (TYPE%vstd!t%seq.t%Seq. A&. A&))
     )
     (=>
      (sized A&.)
      (= (ext_eq false (TYPE%vstd!t%seq.t%Seq. A&. A&) s1! s2!) (and
        (= (vstd!t%seq.t%Seq.len.? A&. A& s1!) (vstd!t%seq.t%Seq.len.? A&. A& s2!))
        (forall ((i$ Poly)) (!
          (=>
           (has_type i$ INT)
           (=>
            (let
             ((tmp%%$ 0))
             (let
              ((tmp%%$1 (%I i$)))
              (let
               ((tmp%%$2 (vstd!t%seq.t%Seq.len.? A&. A& s1!)))
               (and
                (<= tmp%%$ tmp%%$1)
                (< tmp%%$1 tmp%%$2)
            ))))
            (= (vstd!t%seq.t%Seq.index.? A&. A& s1! i$) (vstd!t%seq.t%Seq.index.? A&. A& s2! i$))
          ))
          :pattern ((vstd!t%seq.t%Seq.index.? A&. A& s1! i$))
          :pattern ((vstd!t%seq.t%Seq.index.? A&. A& s2! i$))
          :qid user_vstd__seq__lemma_seq_ext_equal_0
          :skolemid skolem_user_vstd__seq__lemma_seq_ext_equal_0
    ))))))
    :pattern ((ext_eq false (TYPE%vstd!t%seq.t%Seq. A&. A&) s1! s2!))
    :qid user_vstd__seq__lemma_seq_ext_equal_1
    :skolemid skolem_user_vstd__seq__lemma_seq_ext_equal_1
))))

;; Broadcast vstd::seq::lemma_seq_ext_equal_deep
(assert
 (=>
  (fuel_bool fuel%vstd!t%seq.lemma_seq_ext_equal_deep.)
  (forall ((A&. Dcr) (A& Type) (s1! Poly) (s2! Poly)) (!
    (=>
     (and
      (has_type s1! (TYPE%vstd!t%seq.t%Seq. A&. A&))
      (has_type s2! (TYPE%vstd!t%seq.t%Seq. A&. A&))
     )
     (=>
      (sized A&.)
      (= (ext_eq true (TYPE%vstd!t%seq.t%Seq. A&. A&) s1! s2!) (and
        (= (vstd!t%seq.t%Seq.len.? A&. A& s1!) (vstd!t%seq.t%Seq.len.? A&. A& s2!))
        (forall ((i$ Poly)) (!
          (=>
           (has_type i$ INT)
           (=>
            (let
             ((tmp%%$ 0))
             (let
              ((tmp%%$1 (%I i$)))
              (let
               ((tmp%%$2 (vstd!t%seq.t%Seq.len.? A&. A& s1!)))
               (and
                (<= tmp%%$ tmp%%$1)
                (< tmp%%$1 tmp%%$2)
            ))))
            (ext_eq true A& (vstd!t%seq.t%Seq.index.? A&. A& s1! i$) (vstd!t%seq.t%Seq.index.?
              A&. A& s2! i$
          ))))
          :pattern ((vstd!t%seq.t%Seq.index.? A&. A& s1! i$))
          :pattern ((vstd!t%seq.t%Seq.index.? A&. A& s2! i$))
          :qid user_vstd__seq__lemma_seq_ext_equal_deep_0
          :skolemid skolem_user_vstd__seq__lemma_seq_ext_equal_deep_0
    ))))))
    :pattern ((ext_eq true (TYPE%vstd!t%seq.t%Seq. A&. A&) s1! s2!))
    :qid user_vstd__seq__lemma_seq_ext_equal_deep_1
    :skolemid skolem_user_vstd__seq__lemma_seq_ext_equal_deep_1
))))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%FnMut. F&. F& A&. A&)
    )
    (tr_bound%core!t%ops.t%function.t%FnOnce. $ (MUTREF F&. F&) A&. A&)
   )
   :pattern ((tr_bound%core!t%ops.t%function.t%FnOnce. $ (MUTREF F&. F&) A&. A&))
   :qid internal_core__ops__function__impls__impl&__4_trait_impl_definition
   :skolemid skolem_internal_core__ops__function__impls__impl&__4_trait_impl_definition
)))

;; Broadcast vstd::function::axiom_fn_mut_call_requires
(assert
 (=>
  (fuel_bool fuel%vstd!t%function.axiom_fn_mut_call_requires.)
  (forall ((Args&. Dcr) (Args& Type) (F&. Dcr) (F& Type) (f! Poly) (args! Poly)) (!
    (=>
     (and
      (has_type f! (MUTREF F&. F&))
      (has_type args! Args&)
     )
     (=>
      (and
       (and
        (and
         (and
          (sized Args&.)
          (sized F&.)
         )
         (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
        )
        (tr_bound%core!t%ops.t%function.t%FnMut. F&. F& Args&. Args&)
       )
       (closure_req F& Args&. Args& (mut_ref_current% f!) args!)
      )
      (closure_req (MUTREF F&. F&) Args&. Args& f! args!)
    ))
    :pattern ((closure_req (MUTREF F&. F&) Args&. Args& f! args!))
    :qid user_vstd__function__axiom_fn_mut_call_requires_0
    :skolemid skolem_user_vstd__function__axiom_fn_mut_call_requires_0
))))

;; Broadcast vstd::function::axiom_fn_mut_call_ensures
(assert
 (=>
  (fuel_bool fuel%vstd!t%function.axiom_fn_mut_call_ensures.)
  (forall ((Args&. Dcr) (Args& Type) (F&. Dcr) (F& Type) (f! Poly) (args! Poly) (output!
     Poly
    )
   ) (!
    (=>
     (and
      (has_type f! (MUTREF F&. F&))
      (has_type args! Args&)
      (has_type output! (proj%core!t%ops.t%function.t%FnOnce./Output F&. F& Args&. Args&))
     )
     (=>
      (and
       (and
        (and
         (and
          (sized Args&.)
          (sized F&.)
         )
         (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
        )
        (tr_bound%core!t%ops.t%function.t%FnMut. F&. F& Args&. Args&)
       )
       (closure_ens (MUTREF F&. F&) Args&. Args& f! args! output!)
      )
      (closure_ens F& Args&. Args& (mut_ref_current% f!) args! output!)
    ))
    :pattern ((closure_ens (MUTREF F&. F&) Args&. Args& f! args! output!))
    :qid user_vstd__function__axiom_fn_mut_call_ensures_0
    :skolemid skolem_user_vstd__function__axiom_fn_mut_call_ensures_0
))))

;; Broadcast vstd::function::axiom_fn_mut_call_opens_invariants
(assert
 (=>
  (fuel_bool fuel%vstd!t%function.axiom_fn_mut_call_opens_invariants.)
  (forall ((Args&. Dcr) (Args& Type) (F&. Dcr) (F& Type) (I&. Dcr) (I& Type) (f! Poly)
    (args! Poly)
   ) (!
    (=>
     (and
      (has_type f! (MUTREF F&. F&))
      (has_type args! Args&)
     )
     (=>
      (and
       (and
        (and
         (and
          (sized Args&.)
          (sized F&.)
         )
         (sized I&.)
        )
        (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
       )
       (tr_bound%core!t%ops.t%function.t%FnMut. F&. F& Args&. Args&)
      )
      (= (closure_opens_invariants (MUTREF F&. F&) Args&. Args& I&. I& f! args!) (closure_opens_invariants
        F& Args&. Args& I&. I& (mut_ref_current% f!) args!
    ))))
    :pattern ((closure_opens_invariants (MUTREF F&. F&) Args&. Args& I&. I& f! args!))
    :qid user_vstd__function__axiom_fn_mut_call_opens_invariants_0
    :skolemid skolem_user_vstd__function__axiom_fn_mut_call_opens_invariants_0
))))

;; Function-Axioms vstd::std_specs::vec::spec_vec_len
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type) (v! Poly)) (!
   (=>
    (has_type v! (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&))
    (uInv SZ (vstd!t%std_specs.t%vec.spec_vec_len.? T&. T& A&. A& v!))
   )
   :pattern ((vstd!t%std_specs.t%vec.spec_vec_len.? T&. T& A&. A& v!))
   :qid internal_vstd!t__std_specs.t__vec.spec_vec_len.?_pre_post_definition
   :skolemid skolem_internal_vstd!t__std_specs.t__vec.spec_vec_len.?_pre_post_definition
)))

;; Function-Axioms vstd::view::View::view
(assert
 (forall ((Self%&. Dcr) (Self%& Type) (self! Poly)) (!
   (=>
    (has_type self! Self%&)
    (has_type (vstd!t%view.t%View.view.? Self%&. Self%& self!) (proj%vstd!t%view.t%View./V
      Self%&. Self%&
   )))
   :pattern ((vstd!t%view.t%View.view.? Self%&. Self%& self!))
   :qid internal_vstd!t__view.t__View.view.?_pre_post_definition
   :skolemid skolem_internal_vstd!t__view.t__View.view.?_pre_post_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized T&.)
     (sized A&.)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (tr_bound%vstd!t%view.t%View. $ (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&))
   )
   :pattern ((tr_bound%vstd!t%view.t%View. $ (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&)))
   :qid internal_vstd__view__impl&__8_trait_impl_definition
   :skolemid skolem_internal_vstd__view__impl&__8_trait_impl_definition
)))

;; Broadcast vstd::std_specs::vec::axiom_spec_len
(assert
 (=>
  (fuel_bool fuel%vstd!t%std_specs.t%vec.axiom_spec_len.)
  (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type) (v! Poly)) (!
    (=>
     (has_type v! (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&))
     (=>
      (and
       (and
        (sized T&.)
        (sized A&.)
       )
       (tr_bound%core!t%alloc.t%Allocator. A&. A&)
      )
      (= (vstd!t%std_specs.t%vec.spec_vec_len.? T&. T& A&. A& v!) (vstd!t%seq.t%Seq.len.?
        T&. T& (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec. T&. T& A&. A&) v!)
    ))))
    :pattern ((vstd!t%std_specs.t%vec.spec_vec_len.? T&. T& A&. A& v!))
    :qid user_vstd__std_specs__vec__axiom_spec_len_0
    :skolemid skolem_user_vstd__std_specs__vec__axiom_spec_len_0
))))

;; Trait-Impl-Axiom
(assert
 (tr_bound%core!t%alloc.t%Allocator. $ TYPE%alloc!t%alloc.t%Global.)
)

;; Broadcast vstd::std_specs::vec::axiom_vec_has_resolved
(assert
 (=>
  (fuel_bool fuel%vstd!t%std_specs.t%vec.axiom_vec_has_resolved.)
  (forall ((T&. Dcr) (T& Type) (vec! Poly) (i! Poly)) (!
    (=>
     (and
      (has_type vec! (TYPE%alloc!t%vec.t%Vec. T&. T& $ TYPE%alloc!t%alloc.t%Global.))
      (has_type i! INT)
     )
     (=>
      (sized T&.)
      (=>
       (let
        ((tmp%%$ 0))
        (let
         ((tmp%%$1 (%I i!)))
         (let
          ((tmp%%$2 (vstd!t%std_specs.t%vec.spec_vec_len.? T&. T& $ TYPE%alloc!t%alloc.t%Global.
             vec!
          )))
          (and
           (<= tmp%%$ tmp%%$1)
           (< tmp%%$1 tmp%%$2)
       ))))
       (=>
        (has_resolved $ (TYPE%alloc!t%vec.t%Vec. T&. T& $ TYPE%alloc!t%alloc.t%Global.) vec!)
        (has_resolved T&. T& (vstd!t%seq.t%Seq.index.? T&. T& (vstd!t%view.t%View.view.? $ (
            TYPE%alloc!t%vec.t%Vec. T&. T& $ TYPE%alloc!t%alloc.t%Global.
           ) vec!
          ) i!
    ))))))
    :pattern ((has_resolved $ (TYPE%alloc!t%vec.t%Vec. T&. T& $ TYPE%alloc!t%alloc.t%Global.)
      vec!
     ) (vstd!t%seq.t%Seq.index.? T&. T& (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
        T&. T& $ TYPE%alloc!t%alloc.t%Global.
       ) vec!
      ) i!
    ))
    :qid user_vstd__std_specs__vec__axiom_vec_has_resolved_0
    :skolemid skolem_user_vstd__std_specs__vec__axiom_vec_has_resolved_0
))))

;; Broadcast vstd::std_specs::vec::axiom_vec_decreases_to_view
(assert
 (=>
  (fuel_bool fuel%vstd!t%std_specs.t%vec.axiom_vec_decreases_to_view.)
  (forall ((T&. Dcr) (T& Type) (v! Poly)) (!
    (=>
     (has_type v! (TYPE%alloc!t%vec.t%Vec. T&. T& $ TYPE%alloc!t%alloc.t%Global.))
     (=>
      (sized T&.)
      (height_lt (height (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec. T&. T& $ TYPE%alloc!t%alloc.t%Global.)
         v!
        )
       ) (height v!)
    )))
    :pattern ((height (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec. T&. T& $ TYPE%alloc!t%alloc.t%Global.)
       v!
    )))
    :qid user_vstd__std_specs__vec__axiom_vec_decreases_to_view_0
    :skolemid skolem_user_vstd__std_specs__vec__axiom_vec_decreases_to_view_0
))))

;; Trait-Impl-Axiom
(assert
 (tr_bound%core!t%marker.t%Tuple. $ TYPE%t%tuple%0.)
)

;; Function-Specs vstd::std_specs::vec::vec_index
(declare-fun req%vstd!t%std_specs.t%vec.vec_index. (Dcr Type Dcr Type Poly Int) Bool)
(declare-const %%global_location_label%%2 Bool)
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type) (vec! Poly) (i! Int)) (!
   (= (req%vstd!t%std_specs.t%vec.vec_index. T&. T& A&. A& vec! i!) (=>
     %%global_location_label%%2
     (< i! (vstd!t%seq.t%Seq.len.? T&. T& (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
         T&. T& A&. A&
        ) vec!
   )))))
   :pattern ((req%vstd!t%std_specs.t%vec.vec_index. T&. T& A&. A& vec! i!))
   :qid internal_req__vstd!t__std_specs.t__vec.vec_index._definition
   :skolemid skolem_internal_req__vstd!t__std_specs.t__vec.vec_index._definition
)))
(declare-fun ens%vstd!t%std_specs.t%vec.vec_index. (Dcr Type Dcr Type Poly Int Poly)
 Bool
)
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type) (vec! Poly) (i! Int) (element! Poly))
  (!
   (= (ens%vstd!t%std_specs.t%vec.vec_index. T&. T& A&. A& vec! i! element!) (and
     (has_type element! T&)
     (= element! (vstd!t%seq.t%Seq.index.? T&. T& (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
         T&. T& A&. A&
        ) vec!
       ) (I i!)
   ))))
   :pattern ((ens%vstd!t%std_specs.t%vec.vec_index. T&. T& A&. A& vec! i! element!))
   :qid internal_ens__vstd!t__std_specs.t__vec.vec_index._definition
   :skolemid skolem_internal_ens__vstd!t__std_specs.t__vec.vec_index._definition
)))

;; Function-Specs alloc::vec::impl&%1::len
(declare-fun ens%alloc!t%vec.impl&%1.len. (Dcr Type Dcr Type Poly Int) Bool)
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type) (vec! Poly) (len! Int)) (!
   (= (ens%alloc!t%vec.impl&%1.len. T&. T& A&. A& vec! len!) (and
     (uInv SZ len!)
     (= len! (vstd!t%std_specs.t%vec.spec_vec_len.? T&. T& A&. A& vec!))
   ))
   :pattern ((ens%alloc!t%vec.impl&%1.len. T&. T& A&. A& vec! len!))
   :qid internal_ens__alloc!t__vec.impl&__1.len._definition
   :skolemid skolem_internal_ens__alloc!t__vec.impl&__1.len._definition
)))

;; Function-Axioms vstd::view::impl&%0::view
(assert
 (fuel_bool_default fuel%vstd!t%view.impl&%0.view.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%view.impl&%0.view.)
  (forall ((A&. Dcr) (A& Type) (self! Poly)) (!
    (=>
     (tr_bound%vstd!t%view.t%View. A&. A&)
     (= (vstd!t%view.t%View.view.? (REF A&.) A& self!) (vstd!t%view.t%View.view.? A&. A&
       self!
    )))
    :pattern ((vstd!t%view.t%View.view.? (REF A&.) A& self!))
    :qid internal_vstd!t__view.impl&__0.view.?_definition
    :skolemid skolem_internal_vstd!t__view.impl&__0.view.?_definition
))))

;; Function-Axioms vstd::view::impl&%2::view
(assert
 (fuel_bool_default fuel%vstd!t%view.impl&%2.view.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%view.impl&%2.view.)
  (forall ((A&. Dcr) (A& Type) (self! Poly)) (!
    (=>
     (tr_bound%vstd!t%view.t%View. A&. A&)
     (= (vstd!t%view.t%View.view.? (BOX $ TYPE%alloc!t%alloc.t%Global. A&.) A& self!) (
       vstd!t%view.t%View.view.? A&. A& self!
    )))
    :pattern ((vstd!t%view.t%View.view.? (BOX $ TYPE%alloc!t%alloc.t%Global. A&.) A& self!))
    :qid internal_vstd!t__view.impl&__2.view.?_definition
    :skolemid skolem_internal_vstd!t__view.impl&__2.view.?_definition
))))

;; Function-Axioms vstd::view::impl&%4::view
(assert
 (fuel_bool_default fuel%vstd!t%view.impl&%4.view.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%view.impl&%4.view.)
  (forall ((A&. Dcr) (A& Type) (self! Poly)) (!
    (=>
     (tr_bound%vstd!t%view.t%View. A&. A&)
     (= (vstd!t%view.t%View.view.? (RC $ TYPE%alloc!t%alloc.t%Global. A&.) A& self!) (vstd!t%view.t%View.view.?
       A&. A& self!
    )))
    :pattern ((vstd!t%view.t%View.view.? (RC $ TYPE%alloc!t%alloc.t%Global. A&.) A& self!))
    :qid internal_vstd!t__view.impl&__4.view.?_definition
    :skolemid skolem_internal_vstd!t__view.impl&__4.view.?_definition
))))

;; Function-Axioms vstd::view::impl&%6::view
(assert
 (fuel_bool_default fuel%vstd!t%view.impl&%6.view.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%view.impl&%6.view.)
  (forall ((A&. Dcr) (A& Type) (self! Poly)) (!
    (=>
     (tr_bound%vstd!t%view.t%View. A&. A&)
     (= (vstd!t%view.t%View.view.? (ARC $ TYPE%alloc!t%alloc.t%Global. A&.) A& self!) (
       vstd!t%view.t%View.view.? A&. A& self!
    )))
    :pattern ((vstd!t%view.t%View.view.? (ARC $ TYPE%alloc!t%alloc.t%Global. A&.) A& self!))
    :qid internal_vstd!t__view.impl&__6.view.?_definition
    :skolemid skolem_internal_vstd!t__view.impl&__6.view.?_definition
))))

;; Function-Axioms vstd::view::impl&%18::view
(assert
 (fuel_bool_default fuel%vstd!t%view.impl&%18.view.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%view.impl&%18.view.)
  (forall ((self! Poly)) (!
    (= (vstd!t%view.t%View.view.? $ TYPE%t%tuple%0. self!) self!)
    :pattern ((vstd!t%view.t%View.view.? $ TYPE%t%tuple%0. self!))
    :qid internal_vstd!t__view.impl&__18.view.?_definition
    :skolemid skolem_internal_vstd!t__view.impl&__18.view.?_definition
))))

;; Function-Axioms vstd::view::impl&%20::view
(assert
 (fuel_bool_default fuel%vstd!t%view.impl&%20.view.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%view.impl&%20.view.)
  (forall ((self! Poly)) (!
    (= (vstd!t%view.t%View.view.? $ BOOL self!) self!)
    :pattern ((vstd!t%view.t%View.view.? $ BOOL self!))
    :qid internal_vstd!t__view.impl&__20.view.?_definition
    :skolemid skolem_internal_vstd!t__view.impl&__20.view.?_definition
))))

;; Function-Axioms vstd::view::impl&%32::view
(assert
 (fuel_bool_default fuel%vstd!t%view.impl&%32.view.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%view.impl&%32.view.)
  (forall ((self! Poly)) (!
    (= (vstd!t%view.t%View.view.? $ USIZE self!) self!)
    :pattern ((vstd!t%view.t%View.view.? $ USIZE self!))
    :qid internal_vstd!t__view.impl&__32.view.?_definition
    :skolemid skolem_internal_vstd!t__view.impl&__32.view.?_definition
))))

;; Function-Axioms vstd::view::impl&%38::view
(assert
 (fuel_bool_default fuel%vstd!t%view.impl&%38.view.)
)
(assert
 (=>
  (fuel_bool fuel%vstd!t%view.impl&%38.view.)
  (forall ((self! Poly)) (!
    (= (vstd!t%view.t%View.view.? $ (SINT 32) self!) self!)
    :pattern ((vstd!t%view.t%View.view.? $ (SINT 32) self!))
    :qid internal_vstd!t__view.impl&__38.view.?_definition
    :skolemid skolem_internal_vstd!t__view.impl&__38.view.?_definition
))))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (tr_bound%vstd!t%view.t%View. (REF A&.) A&)
   )
   :pattern ((tr_bound%vstd!t%view.t%View. (REF A&.) A&))
   :qid internal_vstd__view__impl&__0_trait_impl_definition
   :skolemid skolem_internal_vstd__view__impl&__0_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (tr_bound%vstd!t%view.t%View. (BOX $ TYPE%alloc!t%alloc.t%Global. A&.) A&)
   )
   :pattern ((tr_bound%vstd!t%view.t%View. (BOX $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_vstd__view__impl&__2_trait_impl_definition
   :skolemid skolem_internal_vstd__view__impl&__2_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (tr_bound%vstd!t%view.t%View. (RC $ TYPE%alloc!t%alloc.t%Global. A&.) A&)
   )
   :pattern ((tr_bound%vstd!t%view.t%View. (RC $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_vstd__view__impl&__4_trait_impl_definition
   :skolemid skolem_internal_vstd__view__impl&__4_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%vstd!t%view.t%View. A&. A&)
    (tr_bound%vstd!t%view.t%View. (ARC $ TYPE%alloc!t%alloc.t%Global. A&.) A&)
   )
   :pattern ((tr_bound%vstd!t%view.t%View. (ARC $ TYPE%alloc!t%alloc.t%Global. A&.) A&))
   :qid internal_vstd__view__impl&__6_trait_impl_definition
   :skolemid skolem_internal_vstd__view__impl&__6_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (tr_bound%vstd!t%view.t%View. $ TYPE%t%tuple%0.)
)

;; Trait-Impl-Axiom
(assert
 (tr_bound%vstd!t%view.t%View. $ BOOL)
)

;; Trait-Impl-Axiom
(assert
 (tr_bound%vstd!t%view.t%View. $ USIZE)
)

;; Trait-Impl-Axiom
(assert
 (tr_bound%vstd!t%view.t%View. $ (SINT 32))
)

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%Fn. F&. F& A&. A&)
    )
    (tr_bound%core!t%ops.t%function.t%FnOnce. (REF F&.) F& A&. A&)
   )
   :pattern ((tr_bound%core!t%ops.t%function.t%FnOnce. (REF F&.) F& A&. A&))
   :qid internal_core__ops__function__impls__impl&__2_trait_impl_definition
   :skolemid skolem_internal_core__ops__function__impls__impl&__2_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%Fn. F&. F& A&. A&)
    )
    (tr_bound%core!t%ops.t%function.t%FnMut. (REF F&.) F& A&. A&)
   )
   :pattern ((tr_bound%core!t%ops.t%function.t%FnMut. (REF F&.) F& A&. A&))
   :qid internal_core__ops__function__impls__impl&__1_trait_impl_definition
   :skolemid skolem_internal_core__ops__function__impls__impl&__1_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%Fn. F&. F& A&. A&)
    )
    (tr_bound%core!t%ops.t%function.t%Fn. (REF F&.) F& A&. A&)
   )
   :pattern ((tr_bound%core!t%ops.t%function.t%Fn. (REF F&.) F& A&. A&))
   :qid internal_core__ops__function__impls__impl&__0_trait_impl_definition
   :skolemid skolem_internal_core__ops__function__impls__impl&__0_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((Args&. Dcr) (Args& Type) (F&. Dcr) (F& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized Args&.)
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
     (tr_bound%core!t%ops.t%function.t%FnOnce. F&. F& Args&. Args&)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (tr_bound%core!t%ops.t%function.t%FnOnce. (BOX A&. A& F&.) F& Args&. Args&)
   )
   :pattern ((tr_bound%core!t%ops.t%function.t%FnOnce. (BOX A&. A& F&.) F& Args&. Args&))
   :qid internal_alloc__boxed__impl&__31_trait_impl_definition
   :skolemid skolem_internal_alloc__boxed__impl&__31_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((Args&. Dcr) (Args& Type) (F&. Dcr) (F& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized Args&.)
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
     (tr_bound%core!t%ops.t%function.t%FnMut. F&. F& Args&. Args&)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (tr_bound%core!t%ops.t%function.t%FnMut. (BOX A&. A& F&.) F& Args&. Args&)
   )
   :pattern ((tr_bound%core!t%ops.t%function.t%FnMut. (BOX A&. A& F&.) F& Args&. Args&))
   :qid internal_alloc__boxed__impl&__32_trait_impl_definition
   :skolemid skolem_internal_alloc__boxed__impl&__32_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((Args&. Dcr) (Args& Type) (F&. Dcr) (F& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized Args&.)
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. Args&. Args&)
     (tr_bound%core!t%ops.t%function.t%Fn. F&. F& Args&. Args&)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (tr_bound%core!t%ops.t%function.t%Fn. (BOX A&. A& F&.) F& Args&. Args&)
   )
   :pattern ((tr_bound%core!t%ops.t%function.t%Fn. (BOX A&. A& F&.) F& Args&. Args&))
   :qid internal_alloc__boxed__impl&__33_trait_impl_definition
   :skolemid skolem_internal_alloc__boxed__impl&__33_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type) (F&. Dcr) (F& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%marker.t%Tuple. A&. A&)
     (tr_bound%core!t%ops.t%function.t%FnMut. F&. F& A&. A&)
    )
    (tr_bound%core!t%ops.t%function.t%FnMut. $ (MUTREF F&. F&) A&. A&)
   )
   :pattern ((tr_bound%core!t%ops.t%function.t%FnMut. $ (MUTREF F&. F&) A&. A&))
   :qid internal_core__ops__function__impls__impl&__3_trait_impl_definition
   :skolemid skolem_internal_core__ops__function__impls__impl&__3_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    (tr_bound%core!t%alloc.t%Allocator. (REF A&.) A&)
   )
   :pattern ((tr_bound%core!t%alloc.t%Allocator. (REF A&.) A&))
   :qid internal_core__alloc__impl&__2_trait_impl_definition
   :skolemid skolem_internal_core__alloc__impl&__2_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((A&. Dcr) (A& Type)) (!
   (=>
    (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    (tr_bound%core!t%alloc.t%Allocator. $ (MUTREF A&. A&))
   )
   :pattern ((tr_bound%core!t%alloc.t%Allocator. $ (MUTREF A&. A&)))
   :qid internal_core__alloc__impl&__3_trait_impl_definition
   :skolemid skolem_internal_core__alloc__impl&__3_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%alloc.t%Allocator. T&. T&)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (tr_bound%core!t%alloc.t%Allocator. (BOX A&. A& T&.) T&)
   )
   :pattern ((tr_bound%core!t%alloc.t%Allocator. (BOX A&. A& T&.) T&))
   :qid internal_alloc__boxed__impl&__49_trait_impl_definition
   :skolemid skolem_internal_alloc__boxed__impl&__49_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%alloc.t%Allocator. T&. T&)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (tr_bound%core!t%alloc.t%Allocator. (RC A&. A& T&.) T&)
   )
   :pattern ((tr_bound%core!t%alloc.t%Allocator. (RC A&. A& T&.) T&))
   :qid internal_alloc__rc__impl&__115_trait_impl_definition
   :skolemid skolem_internal_alloc__rc__impl&__115_trait_impl_definition
)))

;; Trait-Impl-Axiom
(assert
 (forall ((T&. Dcr) (T& Type) (A&. Dcr) (A& Type)) (!
   (=>
    (and
     (sized A&.)
     (tr_bound%core!t%alloc.t%Allocator. T&. T&)
     (tr_bound%core!t%alloc.t%Allocator. A&. A&)
    )
    (tr_bound%core!t%alloc.t%Allocator. (ARC A&. A& T&.) T&)
   )
   :pattern ((tr_bound%core!t%alloc.t%Allocator. (ARC A&. A& T&.) T&))
   :qid internal_alloc__sync__impl&__117_trait_impl_definition
   :skolemid skolem_internal_alloc__sync__impl&__117_trait_impl_definition
)))

;; Function-Specs buggy::find_max
(declare-fun req%buggy!find_max. (alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)
 Bool
)
(declare-const %%global_location_label%%3 Bool)
(assert
 (forall ((nums! alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)) (!
   (= (req%buggy!find_max. nums!) (=>
     %%global_location_label%%3
     (> (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
       (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
      ) 0
   )))
   :pattern ((req%buggy!find_max. nums!))
   :qid internal_req__buggy!find_max._definition
   :skolemid skolem_internal_req__buggy!find_max._definition
)))
(declare-fun ens%buggy!find_max. (alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.
  Int
 ) Bool
)
(assert
 (forall ((nums! alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.) (ret! Int)) (!
   (= (ens%buggy!find_max. nums! ret!) (and
     (iInv 32 ret!)
     (forall ((i$ Poly)) (!
       (=>
        (has_type i$ INT)
        (=>
         (let
          ((tmp%%$ 0))
          (let
           ((tmp%%$1 (%I i$)))
           (let
            ((tmp%%$2 (vstd!t%seq.t%Seq.len.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                 $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
            ))))
            (and
             (<= tmp%%$ tmp%%$1)
             (< tmp%%$1 tmp%%$2)
         ))))
         (<= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
              $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
             ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
            ) i$
           )
          ) ret!
       )))
       :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
           $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
          ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
         ) i$
       ))
       :qid user_buggy__find_max_0
       :skolemid skolem_user_buggy__find_max_0
     ))
     (exists ((i$ Poly)) (!
       (and
        (has_type i$ INT)
        (=>
         (let
          ((tmp%%$ 0))
          (let
           ((tmp%%$1 (%I i$)))
           (let
            ((tmp%%$2 (vstd!t%seq.t%Seq.len.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                 $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
            ))))
            (and
             (<= tmp%%$ tmp%%$1)
             (< tmp%%$1 tmp%%$2)
         ))))
         (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
              $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
             ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
            ) i$
           )
          ) ret!
       )))
       :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
           $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
          ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
         ) i$
       ))
       :qid user_buggy__find_max_1
       :skolemid skolem_user_buggy__find_max_1
   ))))
   :pattern ((ens%buggy!find_max. nums! ret!))
   :qid internal_ens__buggy!find_max._definition
   :skolemid skolem_internal_ens__buggy!find_max._definition
)))

;; Function-Def buggy::find_max
;; buggy.rs:14:5: 14:25 (#10)
(push)
 (get-info :all-statistics)
 (declare-const ret! Int)
 (declare-const nums! alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)
 (declare-const tmp%1 Poly)
 (declare-const tmp%2 Int)
 (declare-const tmp%3 Int)
 (declare-const tmp%4 Poly)
 (declare-const tmp%5 Poly)
 (declare-const decrease%init0%0 Int)
 (declare-const max@0 Int)
 (declare-const i@0 Int)
 (assert
  fuel_defaults
 )
 (assert
  (has_type tmp%1 (SINT 32))
 )
 (assert
  (iInv 32 max@0)
 )
 (assert
  (uInv SZ i@0)
 )
 (assert
  (uInv SZ tmp%2)
 )
 (assert
  (uInv SZ tmp%3)
 )
 (declare-const max@1 Int)
 (declare-const i@1 Int)
 (declare-const %%switch_label%%0 Bool)
 ;; precondition not satisfied
 (declare-const %%location_label%%0 Bool)
 ;; precondition not satisfied
 (declare-const %%location_label%%1 Bool)
 ;; possible arithmetic underflow/overflow
 (declare-const %%location_label%%2 Bool)
 ;; invariant not satisfied at end of loop body
 (declare-const %%location_label%%3 Bool)
 ;; invariant not satisfied at end of loop body
 (declare-const %%location_label%%4 Bool)
 ;; invariant not satisfied at end of loop body
 (declare-const %%location_label%%5 Bool)
 ;; invariant not satisfied at end of loop body
 (declare-const %%location_label%%6 Bool)
 ;; decreases not satisfied at end of loop
 (declare-const %%location_label%%7 Bool)
 (assert
  (not (=>
    (>= i@0 1)
    (=>
     (<= i@0 (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
       (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
     ))
     (=>
      (forall ((j$ Poly)) (!
        (=>
         (has_type j$ INT)
         (=>
          (let
           ((tmp%%$ 0))
           (let
            ((tmp%%$1 (%I j$)))
            (let
             ((tmp%%$2 i@0))
             (and
              (<= tmp%%$ tmp%%$1)
              (< tmp%%$1 tmp%%$2)
          ))))
          (<= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
               $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
              ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
             ) j$
            )
           ) max@0
        )))
        :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
            $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
           ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
          ) j$
        ))
        :qid user_buggy__find_max_4
        :skolemid skolem_user_buggy__find_max_4
      ))
      (=>
       (exists ((j$ Poly)) (!
         (and
          (has_type j$ INT)
          (=>
           (let
            ((tmp%%$ 0))
            (let
             ((tmp%%$4 (%I j$)))
             (let
              ((tmp%%$5 i@0))
              (and
               (<= tmp%%$ tmp%%$4)
               (< tmp%%$4 tmp%%$5)
           ))))
           (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
               ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
              ) j$
             )
            ) max@0
         )))
         :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
             $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
            ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
           ) j$
         ))
         :qid user_buggy__find_max_5
         :skolemid skolem_user_buggy__find_max_5
       ))
       (=>
        (= decrease%init0%0 (Sub (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
           (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
          ) i@0
        ))
        (=>
         (has_resolved $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
          (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
         )
         (=>
          (= tmp%3 i@0)
          (=>
           (ens%alloc!t%vec.impl&%1.len. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global. (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.
             nums!
            ) tmp%2
           )
           (=>
            (< tmp%3 tmp%2)
            (and
             (=>
              %%location_label%%0
              (req%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
               (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) i@0
             ))
             (=>
              (ens%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
               (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) i@0 tmp%4
              )
              (or
               (and
                (=>
                 (> (%I tmp%4) max@0)
                 (and
                  (=>
                   %%location_label%%1
                   (req%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                    (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) i@0
                  ))
                  (=>
                   (ens%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                    (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) i@0 tmp%5
                   )
                   (=>
                    (= max@1 (%I tmp%5))
                    %%switch_label%%0
                ))))
                (=>
                 (not (> (%I tmp%4) max@0))
                 (=>
                  (= max@1 max@0)
                  %%switch_label%%0
               )))
               (and
                (not %%switch_label%%0)
                (and
                 (=>
                  %%location_label%%2
                  (uInv SZ (Add i@0 1))
                 )
                 (=>
                  (uInv SZ (Add i@0 1))
                  (=>
                   (= i@1 (uClip SZ (Add i@0 1)))
                   (and
                    (=>
                     %%location_label%%3
                     (>= i@1 1)
                    )
                    (and
                     (=>
                      %%location_label%%4
                      (<= i@1 (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                        (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                     )))
                     (and
                      (=>
                       %%location_label%%5
                       (forall ((j$ Poly)) (!
                         (=>
                          (has_type j$ INT)
                          (=>
                           (let
                            ((tmp%%$ 0))
                            (let
                             ((tmp%%$1 (%I j$)))
                             (let
                              ((tmp%%$2 i@1))
                              (and
                               (<= tmp%%$ tmp%%$1)
                               (< tmp%%$1 tmp%%$2)
                           ))))
                           (<= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                               ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                              ) j$
                             )
                            ) max@1
                         )))
                         :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                             $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                            ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                           ) j$
                         ))
                         :qid user_buggy__find_max_4
                         :skolemid skolem_user_buggy__find_max_4
                      )))
                      (and
                       (=>
                        %%location_label%%6
                        (exists ((j$ Poly)) (!
                          (and
                           (has_type j$ INT)
                           (=>
                            (let
                             ((tmp%%$ 0))
                             (let
                              ((tmp%%$4 (%I j$)))
                              (let
                               ((tmp%%$5 i@1))
                               (and
                                (<= tmp%%$ tmp%%$4)
                                (< tmp%%$4 tmp%%$5)
                            ))))
                            (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                 $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                               ) j$
                              )
                             ) max@1
                          )))
                          :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                              $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                             ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                            ) j$
                          ))
                          :qid user_buggy__find_max_5
                          :skolemid skolem_user_buggy__find_max_5
                       )))
                       (=>
                        %%location_label%%7
                        (check_decrease_height (I (Sub (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                            (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                           ) i@1
                          )
                         ) (I decrease%init0%0) false
 ))))))))))))))))))))))))
 (get-info :all-statistics)
 (get-info :version)
 (set-option :rlimit 30000000)
 (check-sat)
 (set-option :rlimit 0)
 (get-info :reason-unknown)
 (get-model)
 (assert
  (not %%location_label%%6)
 )
 (get-info :all-statistics)
 (get-info :version)
 (set-option :rlimit 30000000)
 (check-sat)
 (set-option :rlimit 0)
(pop)

;; Function-Def buggy::find_max
;; buggy.rs:5:1: 5:40 (#0)
(push)
 (get-info :all-statistics)
 (declare-const ret! Int)
 (declare-const nums! alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)
 (declare-const tmp%1 Poly)
 (declare-const tmp%2 Int)
 (declare-const tmp%3 Int)
 (declare-const tmp%4 Poly)
 (declare-const tmp%5 Poly)
 (declare-const decrease%init0%0 Int)
 (declare-const max@0 Int)
 (declare-const i@0 Int)
 (assert
  fuel_defaults
 )
 (assert
  (> (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
    (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
   ) 0
 ))
 (declare-const max@1 Int)
 (declare-const i@1 Int)
 ;; precondition not satisfied
 (declare-const %%location_label%%0 Bool)
 ;; invariant not satisfied before loop
 (declare-const %%location_label%%1 Bool)
 ;; invariant not satisfied before loop
 (declare-const %%location_label%%2 Bool)
 ;; invariant not satisfied before loop
 (declare-const %%location_label%%3 Bool)
 ;; invariant not satisfied before loop
 (declare-const %%location_label%%4 Bool)
 ;; postcondition not satisfied
 (declare-const %%location_label%%5 Bool)
 ;; postcondition not satisfied
 (declare-const %%location_label%%6 Bool)
 (assert
  (not (=>
    (has_resolved $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
     (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
    )
    (and
     (=>
      %%location_label%%0
      (req%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
       (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) 0
     ))
     (=>
      (ens%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
       (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) 0 tmp%1
      )
      (=>
       (= max@0 (%I tmp%1))
       (=>
        (= i@0 1)
        (and
         (=>
          %%location_label%%1
          (>= i@0 1)
         )
         (and
          (=>
           %%location_label%%2
           (<= i@0 (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
             (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
          )))
          (and
           (=>
            %%location_label%%3
            (forall ((j$ Poly)) (!
              (=>
               (has_type j$ INT)
               (=>
                (let
                 ((tmp%%$ 0))
                 (let
                  ((tmp%%$1 (%I j$)))
                  (let
                   ((tmp%%$2 i@0))
                   (and
                    (<= tmp%%$ tmp%%$1)
                    (< tmp%%$1 tmp%%$2)
                ))))
                (<= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                     $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                    ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                   ) j$
                  )
                 ) max@0
              )))
              :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                  $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                 ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                ) j$
              ))
              :qid user_buggy__find_max_4
              :skolemid skolem_user_buggy__find_max_4
           )))
           (and
            (=>
             %%location_label%%4
             (exists ((j$ Poly)) (!
               (and
                (has_type j$ INT)
                (=>
                 (let
                  ((tmp%%$ 0))
                  (let
                   ((tmp%%$4 (%I j$)))
                   (let
                    ((tmp%%$5 i@0))
                    (and
                     (<= tmp%%$ tmp%%$4)
                     (< tmp%%$4 tmp%%$5)
                 ))))
                 (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                      $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                     ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                    ) j$
                   )
                  ) max@0
               )))
               :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                   $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                  ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                 ) j$
               ))
               :qid user_buggy__find_max_5
               :skolemid skolem_user_buggy__find_max_5
            )))
            (=>
             (iInv 32 max@1)
             (=>
              (uInv SZ i@1)
              (=>
               (>= i@1 1)
               (=>
                (<= i@1 (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                  (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                ))
                (=>
                 (forall ((j$ Poly)) (!
                   (=>
                    (has_type j$ INT)
                    (=>
                     (let
                      ((tmp%%$ 0))
                      (let
                       ((tmp%%$1 (%I j$)))
                       (let
                        ((tmp%%$2 i@1))
                        (and
                         (<= tmp%%$ tmp%%$1)
                         (< tmp%%$1 tmp%%$2)
                     ))))
                     (<= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                          $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                         ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                        ) j$
                       )
                      ) max@1
                   )))
                   :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                       $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                      ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                     ) j$
                   ))
                   :qid user_buggy__find_max_4
                   :skolemid skolem_user_buggy__find_max_4
                 ))
                 (=>
                  (exists ((j$ Poly)) (!
                    (and
                     (has_type j$ INT)
                     (=>
                      (let
                       ((tmp%%$ 0))
                       (let
                        ((tmp%%$4 (%I j$)))
                        (let
                         ((tmp%%$5 i@1))
                         (and
                          (<= tmp%%$ tmp%%$4)
                          (< tmp%%$4 tmp%%$5)
                      ))))
                      (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                           $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                          ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                         ) j$
                        )
                       ) max@1
                    )))
                    :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                        $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                       ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                      ) j$
                    ))
                    :qid user_buggy__find_max_5
                    :skolemid skolem_user_buggy__find_max_5
                  ))
                  (=>
                   (has_resolved $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
                    (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                   )
                   (=>
                    (= tmp%3 i@1)
                    (=>
                     (ens%alloc!t%vec.impl&%1.len. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global. (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.
                       nums!
                      ) tmp%2
                     )
                     (=>
                      (not (< tmp%3 tmp%2))
                      (=>
                       (has_resolved $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
                        (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                       )
                       (=>
                        (= ret! max@1)
                        (and
                         (=>
                          %%location_label%%5
                          (forall ((i$ Poly)) (!
                            (=>
                             (has_type i$ INT)
                             (=>
                              (let
                               ((tmp%%$ 0))
                               (let
                                ((tmp%%$1 (%I i$)))
                                (let
                                 ((tmp%%$2 (vstd!t%seq.t%Seq.len.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                      $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                     ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                                 ))))
                                 (and
                                  (<= tmp%%$ tmp%%$1)
                                  (< tmp%%$1 tmp%%$2)
                              ))))
                              (<= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                   $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                  ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                                 ) i$
                                )
                               ) ret!
                            )))
                            :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                               ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                              ) i$
                            ))
                            :qid user_buggy__find_max_2
                            :skolemid skolem_user_buggy__find_max_2
                         )))
                         (=>
                          %%location_label%%6
                          (exists ((i$ Poly)) (!
                            (and
                             (has_type i$ INT)
                             (=>
                              (let
                               ((tmp%%$ 0))
                               (let
                                ((tmp%%$1 (%I i$)))
                                (let
                                 ((tmp%%$2 (vstd!t%seq.t%Seq.len.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                      $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                     ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                                 ))))
                                 (and
                                  (<= tmp%%$ tmp%%$1)
                                  (< tmp%%$1 tmp%%$2)
                              ))))
                              (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                   $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                  ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                                 ) i$
                                )
                               ) ret!
                            )))
                            :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                               ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                              ) i$
                            ))
                            :qid user_buggy__find_max_3
                            :skolemid skolem_user_buggy__find_max_3
 )))))))))))))))))))))))))))
 (get-info :all-statistics)
 (get-info :version)
 (set-option :rlimit 30000000)
 (check-sat)
 (set-option :rlimit 0)
 (get-info :reason-unknown)
 (get-model)
 (assert
  (not %%location_label%%6)
 )
 (get-info :all-statistics)
 (get-info :version)
 (set-option :rlimit 30000000)
 (check-sat)
 (set-option :rlimit 0)
(pop)

;; Function-Recommends buggy::find_max
;; buggy.rs:14:5: 14:25 (#10)
(push)
 (get-info :all-statistics)
 (declare-const ret! Int)
 (declare-const nums! alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)
 (declare-const i@ Poly)
 (declare-const tmp%1 Poly)
 (declare-const tmp%2 Poly)
 (declare-const tmp%3 Bool)
 (declare-const i$1@ Poly)
 (declare-const tmp%4 Poly)
 (declare-const tmp%5 Poly)
 (declare-const tmp%6 Bool)
 (declare-const tmp%7 Poly)
 (declare-const tmp%8 Int)
 (declare-const tmp%9 Int)
 (declare-const tmp%10 Poly)
 (declare-const tmp%11 Poly)
 (declare-const j@ Poly)
 (declare-const tmp%12 Poly)
 (declare-const tmp%13 Poly)
 (declare-const tmp%14 Bool)
 (declare-const j$1@ Poly)
 (declare-const tmp%15 Poly)
 (declare-const tmp%16 Poly)
 (declare-const tmp%17 Bool)
 (declare-const decrease%init0%0 Int)
 (declare-const max@0 Int)
 (declare-const i$2@0 Int)
 (assert
  fuel_defaults
 )
 (assert
  (has_type tmp%7 (SINT 32))
 )
 (assert
  (iInv 32 max@0)
 )
 (assert
  (uInv SZ i$2@0)
 )
 (assert
  (uInv SZ tmp%8)
 )
 (assert
  (uInv SZ tmp%9)
 )
 (declare-const max@1 Int)
 (declare-const i$2@1 Int)
 (declare-const %%switch_label%%0 Bool)
 (declare-const %%switch_label%%1 Bool)
 (declare-const %%switch_label%%2 Bool)
 ;; recommendation not met
 (declare-const %%location_label%%0 Bool)
 ;; recommendation not met
 (declare-const %%location_label%%1 Bool)
 (assert
  (not (=>
    (>= i$2@0 1)
    (=>
     (<= i$2@0 (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
       (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
     ))
     (=>
      (forall ((j$ Poly)) (!
        (=>
         (has_type j$ INT)
         (=>
          (let
           ((tmp%%$ 0))
           (let
            ((tmp%%$25 (%I j$)))
            (let
             ((tmp%%$26 i$2@0))
             (and
              (<= tmp%%$ tmp%%$25)
              (< tmp%%$25 tmp%%$26)
          ))))
          (<= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
               $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
              ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
             ) j$
            )
           ) max@0
        )))
        :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
            $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
           ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
          ) j$
        ))
        :qid user_buggy__find_max_6
        :skolemid skolem_user_buggy__find_max_6
      ))
      (=>
       (exists ((j$ Poly)) (!
         (and
          (has_type j$ INT)
          (=>
           (let
            ((tmp%%$ 0))
            (let
             ((tmp%%$34 (%I j$)))
             (let
              ((tmp%%$35 i$2@0))
              (and
               (<= tmp%%$ tmp%%$34)
               (< tmp%%$34 tmp%%$35)
           ))))
           (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
               ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
              ) j$
             )
            ) max@0
         )))
         :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
             $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
            ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
           ) j$
         ))
         :qid user_buggy__find_max_7
         :skolemid skolem_user_buggy__find_max_7
       ))
       (=>
        (= decrease%init0%0 (Sub (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
           (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
          ) i$2@0
        ))
        (=>
         (has_resolved $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
          (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
         )
         (=>
          (= tmp%9 i$2@0)
          (=>
           (ens%alloc!t%vec.impl&%1.len. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global. (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.
             nums!
            ) tmp%8
           )
           (=>
            (< tmp%9 tmp%8)
            (=>
             (has_type j@ INT)
             (or
              (and
               (=>
                (let
                 ((tmp%%$ 0))
                 (let
                  ((tmp%%$19 (%I j@)))
                  (let
                   ((tmp%%$20 i$2@0))
                   (and
                    (<= tmp%%$ tmp%%$19)
                    (< tmp%%$19 tmp%%$20)
                ))))
                (=>
                 (= tmp%13 (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
                   (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                 ))
                 (and
                  (=>
                   %%location_label%%0
                   (req%vstd!t%seq.impl&%2.spec_index. $ (SINT 32) tmp%13 j@)
                  )
                  (=>
                   (= tmp%12 (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                       $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                      ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                     ) j@
                   ))
                   (=>
                    (= tmp%14 (<= (%I tmp%12) max@0))
                    %%switch_label%%2
               )))))
               (=>
                (not (let
                  ((tmp%%$ 0))
                  (let
                   ((tmp%%$19 (%I j@)))
                   (let
                    ((tmp%%$20 i$2@0))
                    (and
                     (<= tmp%%$ tmp%%$19)
                     (< tmp%%$19 tmp%%$20)
                )))))
                (=>
                 (= tmp%14 true)
                 %%switch_label%%2
              )))
              (and
               (not %%switch_label%%2)
               (=>
                (has_type j$1@ INT)
                (or
                 (and
                  (=>
                   (let
                    ((tmp%%$ 0))
                    (let
                     ((tmp%%$28 (%I j$1@)))
                     (let
                      ((tmp%%$29 i$2@0))
                      (and
                       (<= tmp%%$ tmp%%$28)
                       (< tmp%%$28 tmp%%$29)
                   ))))
                   (=>
                    (= tmp%16 (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
                      (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                    ))
                    (and
                     (=>
                      %%location_label%%1
                      (req%vstd!t%seq.impl&%2.spec_index. $ (SINT 32) tmp%16 j$1@)
                     )
                     (=>
                      (= tmp%15 (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                          $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                         ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                        ) j$1@
                      ))
                      (=>
                       (= tmp%17 (= (%I tmp%15) max@0))
                       %%switch_label%%1
                  )))))
                  (=>
                   (not (let
                     ((tmp%%$ 0))
                     (let
                      ((tmp%%$28 (%I j$1@)))
                      (let
                       ((tmp%%$29 i$2@0))
                       (and
                        (<= tmp%%$ tmp%%$28)
                        (< tmp%%$28 tmp%%$29)
                   )))))
                   (=>
                    (= tmp%17 true)
                    %%switch_label%%1
                 )))
                 (and
                  (not %%switch_label%%1)
                  (=>
                   (ens%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                    (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) i$2@0 tmp%10
                   )
                   (or
                    (and
                     (=>
                      (> (%I tmp%10) max@0)
                      (=>
                       (ens%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                        (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) i$2@0 tmp%11
                       )
                       (=>
                        (= max@1 (%I tmp%11))
                        %%switch_label%%0
                     )))
                     (=>
                      (not (> (%I tmp%10) max@0))
                      (=>
                       (= max@1 max@0)
                       %%switch_label%%0
                    )))
                    (not %%switch_label%%0)
 )))))))))))))))))))
 (get-info :all-statistics)
 (get-info :version)
 (set-option :rlimit 30000000)
 (check-sat)
 (set-option :rlimit 0)
 (get-info :all-statistics)
(pop)

;; Function-Recommends buggy::find_max
;; buggy.rs:5:1: 5:40 (#0)
(push)
 (get-info :all-statistics)
 (declare-const ret! Int)
 (declare-const nums! alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.)
 (declare-const i@ Poly)
 (declare-const tmp%1 Poly)
 (declare-const tmp%2 Poly)
 (declare-const tmp%3 Bool)
 (declare-const i$1@ Poly)
 (declare-const tmp%4 Poly)
 (declare-const tmp%5 Poly)
 (declare-const tmp%6 Bool)
 (declare-const tmp%7 Poly)
 (declare-const tmp%8 Int)
 (declare-const tmp%9 Int)
 (declare-const tmp%10 Poly)
 (declare-const tmp%11 Poly)
 (declare-const j@ Poly)
 (declare-const tmp%12 Poly)
 (declare-const tmp%13 Poly)
 (declare-const tmp%14 Bool)
 (declare-const j$1@ Poly)
 (declare-const tmp%15 Poly)
 (declare-const tmp%16 Poly)
 (declare-const tmp%17 Bool)
 (declare-const decrease%init0%0 Int)
 (declare-const max@0 Int)
 (declare-const i$2@0 Int)
 (assert
  fuel_defaults
 )
 (declare-const max@1 Int)
 (declare-const i$2@1 Int)
 (declare-const %%switch_label%%0 Bool)
 (declare-const %%switch_label%%1 Bool)
 ;; recommendation not met
 (declare-const %%location_label%%0 Bool)
 ;; recommendation not met
 (declare-const %%location_label%%1 Bool)
 (assert
  (not (=>
    (> (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
      (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
     ) 0
    )
    (=>
     (has_resolved $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
      (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
     )
     (=>
      (ens%vstd!t%std_specs.t%vec.vec_index. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
       (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!) 0 tmp%7
      )
      (=>
       (= max@0 (%I tmp%7))
       (=>
        (= i$2@0 1)
        (=>
         (iInv 32 max@1)
         (=>
          (uInv SZ i$2@1)
          (=>
           (>= i$2@1 1)
           (=>
            (<= i$2@1 (vstd!t%std_specs.t%vec.spec_vec_len.? $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
              (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
            ))
            (=>
             (forall ((j$ Poly)) (!
               (=>
                (has_type j$ INT)
                (=>
                 (let
                  ((tmp%%$ 0))
                  (let
                   ((tmp%%$25 (%I j$)))
                   (let
                    ((tmp%%$26 i$2@1))
                    (and
                     (<= tmp%%$ tmp%%$25)
                     (< tmp%%$25 tmp%%$26)
                 ))))
                 (<= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                      $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                     ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                    ) j$
                   )
                  ) max@1
               )))
               :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                   $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                  ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                 ) j$
               ))
               :qid user_buggy__find_max_6
               :skolemid skolem_user_buggy__find_max_6
             ))
             (=>
              (exists ((j$ Poly)) (!
                (and
                 (has_type j$ INT)
                 (=>
                  (let
                   ((tmp%%$ 0))
                   (let
                    ((tmp%%$34 (%I j$)))
                    (let
                     ((tmp%%$35 i$2@1))
                     (and
                      (<= tmp%%$ tmp%%$34)
                      (< tmp%%$34 tmp%%$35)
                  ))))
                  (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                       $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                      ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                     ) j$
                    )
                   ) max@1
                )))
                :pattern ((vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                    $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                   ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                  ) j$
                ))
                :qid user_buggy__find_max_7
                :skolemid skolem_user_buggy__find_max_7
              ))
              (=>
               (has_resolved $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
                (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
               )
               (=>
                (= tmp%9 i$2@1)
                (=>
                 (ens%alloc!t%vec.impl&%1.len. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global. (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>.
                   nums!
                  ) tmp%8
                 )
                 (=>
                  (not (< tmp%9 tmp%8))
                  (=>
                   (has_resolved $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
                    (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                   )
                   (=>
                    (= ret! max@1)
                    (=>
                     (has_type i@ INT)
                     (or
                      (and
                       (=>
                        (let
                         ((tmp%%$ 0))
                         (let
                          ((tmp%%$1 (%I i@)))
                          (let
                           ((tmp%%$2 (vstd!t%seq.t%Seq.len.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                               ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                           ))))
                           (and
                            (<= tmp%%$ tmp%%$1)
                            (< tmp%%$1 tmp%%$2)
                        ))))
                        (=>
                         (= tmp%2 (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
                           (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                         ))
                         (and
                          (=>
                           %%location_label%%0
                           (req%vstd!t%seq.impl&%2.spec_index. $ (SINT 32) tmp%2 i@)
                          )
                          (=>
                           (= tmp%1 (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                               $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                              ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                             ) i@
                           ))
                           (=>
                            (= tmp%3 (<= (%I tmp%1) ret!))
                            %%switch_label%%1
                       )))))
                       (=>
                        (not (let
                          ((tmp%%$ 0))
                          (let
                           ((tmp%%$1 (%I i@)))
                           (let
                            ((tmp%%$2 (vstd!t%seq.t%Seq.len.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                 $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                            ))))
                            (and
                             (<= tmp%%$ tmp%%$1)
                             (< tmp%%$1 tmp%%$2)
                        )))))
                        (=>
                         (= tmp%3 true)
                         %%switch_label%%1
                      )))
                      (and
                       (not %%switch_label%%1)
                       (=>
                        (has_type i$1@ INT)
                        (or
                         (and
                          (=>
                           (let
                            ((tmp%%$ 0))
                            (let
                             ((tmp%%$10 (%I i$1@)))
                             (let
                              ((tmp%%$11 (vstd!t%seq.t%Seq.len.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                   $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                  ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                              ))))
                              (and
                               (<= tmp%%$ tmp%%$10)
                               (< tmp%%$10 tmp%%$11)
                           ))))
                           (=>
                            (= tmp%5 (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec. $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.)
                              (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                            ))
                            (and
                             (=>
                              %%location_label%%1
                              (req%vstd!t%seq.impl&%2.spec_index. $ (SINT 32) tmp%5 i$1@)
                             )
                             (=>
                              (= tmp%4 (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                  $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                 ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                                ) i$1@
                              ))
                              (=>
                               (= tmp%6 (= (%I tmp%4) ret!))
                               %%switch_label%%0
                          )))))
                          (=>
                           (not (let
                             ((tmp%%$ 0))
                             (let
                              ((tmp%%$10 (%I i$1@)))
                              (let
                               ((tmp%%$11 (vstd!t%seq.t%Seq.len.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                    $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                   ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                               ))))
                               (and
                                (<= tmp%%$ tmp%%$10)
                                (< tmp%%$10 tmp%%$11)
                           )))))
                           (=>
                            (= tmp%6 true)
                            %%switch_label%%0
                         )))
                         (not %%switch_label%%0)
 ))))))))))))))))))))))))
 (get-info :all-statistics)
 (get-info :version)
 (set-option :rlimit 30000000)
 (check-sat)
 (set-option :rlimit 0)
 (get-info :all-statistics)
(pop)

;; Function-Def buggy::main
;; buggy.rs:29:1: 29:10 (#0)
(push)
 (get-info :all-statistics)
 (declare-const no%param Int)
 (assert
  fuel_defaults
 )
 (assert
  (not true)
 )
 (get-info :all-statistics)
 (get-info :version)
 (set-option :rlimit 30000000)
 (check-sat)
 (set-option :rlimit 0)
 (get-info :all-statistics)
(pop)
