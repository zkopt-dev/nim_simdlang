const
  isX86 = defined(amd64) or defined(i386)
  isArm = defined(aarch64) or defined(arm)
  isLA  = defined(loongarch64)
  isPPC = defined(powerpc) or defined(powerpc64) or defined(powerpc64el) or
          defined(ppc) or defined(ppc64) or defined(ppc64el)

const
  all       = defined(useAll)
  sseAll    = all or defined(useSSEAll) or defined(useAVX1All) or
              defined(useAVX2All) or defined(useAVX512All)
  avx1All   = all or defined(useAVX1All) or defined(useAVX2All) or
              defined(useAVX512All)
  avx2All   = all or defined(useAVX2All) or defined(useAVX512All)
  avx512All = all or defined(useAVX512All)
  armAll    = all or defined(useARMAll)
  laAll     = all or defined(useLAAll)
  ppcAll    = all or defined(usePPCAll)
  bf16All   = all or defined(useBF16) or avx512All or armAll
  fp16All   = all or defined(useFP16) or avx512All or armAll

template useMMX: bool       = isX86 and (sseAll or defined(useMMX))
template useSSE: bool       = isX86 and (sseAll or defined(useSSE))
template useSSE2: bool      = isX86 and (sseAll or defined(useSSE2))
template useSSE3: bool      = isX86 and (sseAll or defined(useSSE3))
template useSSSE3: bool     = isX86 and (sseAll or defined(useSSSE3))
template useSSE41: bool     = isX86 and (sseAll or defined(useSSE41))
template useSSE42: bool     = isX86 and (sseAll or defined(useSSE42))
template usePOPCNT: bool    = isX86 and (sseAll or avx2All or defined(usePOPCNT))
template useMOVBE: bool     = isX86 and (sseAll or defined(useMOVBE))
template usePCLMULQDQ: bool = isX86 and (sseAll or defined(usePCLMULQDQ))
template useBMI1: bool      = isX86 and (sseAll or avx2All or defined(useBMI1))
template useBMI2: bool      = isX86 and (sseAll or avx2All or defined(useBMI2))
template useF16C: bool      = isX86 and (sseAll or avx1All or defined(useF16C))
template useFMA: bool       = isX86 and (sseAll or avx1All or defined(useFMA))

template useAVX: bool             = isX86 and (avx1All or defined(useAVX))
template useAVX2: bool            = isX86 and (avx2All or defined(useAVX2))
template useAVX10: bool           = isX86 and (all or defined(useAVX10))
template useAVX_VNNI: bool        = isX86 and (avx2All or defined(useAVX_VNNI))
template useAVX_VNNI_INT8: bool   = isX86 and (all or defined(useAVX_VNNI_INT8))
template useAVX_VNNI_INT16: bool  = isX86 and (all or defined(useAVX_VNNI_INT16))
template useAVX_NE_CONVERT: bool  = isX86 and (avx2All or defined(useAVX_NE_CONVERT))
template useAVX_IFMA: bool        = isX86 and (avx2All or defined(useAVX_IFMA))

template useAVX512F: bool  = isX86 and (avx512All or defined(useAVX512F))
template useAVX512VL: bool = isX86 and (avx512All or defined(useAVX512VL))
template useAVX512BW: bool = isX86 and (avx512All or defined(useAVX512BW))
template useAVX512CD: bool = isX86 and (avx512All or defined(useAVX512CD))
template useAVX512DQ: bool = isX86 and (avx512All or defined(useAVX512DQ))
template useAVX512VNNI: bool = isX86 and (avx512All or defined(useAVX512VNNI))
template useAVX512VBMI: bool = isX86 and (avx512All or defined(useAVX512VBMI))
template useAVX512VBMI2: bool = isX86 and (avx512All or defined(useAVX512VBMI2))
template useAVX512BITALG: bool = isX86 and (avx512All or defined(useAVX512BITALG))
template useAVX512VPOPCNTDQ: bool = isX86 and (avx512All or defined(useAVX512VPOPCNTDQ))
template useAVX512VP2INTERSECT: bool = isX86 and (avx512All or defined(useAVX512VP2INTERSECT))
template useAVX512IFMA: bool = isX86 and (avx512All or defined(useAVX512IFMA))
template useAVX512BMM: bool  = isX86 and (avx512All or defined(useAVX512BMM))

template useAVX512VNNI_VL: bool = isX86 and (avx512All or defined(useAVX512VNNI_VL))
template useAVX512VBMI_VL: bool = isX86 and (avx512All or defined(useAVX512VBMI_VL))
template useAVX512VBMI2_VL: bool = isX86 and (avx512All or defined(useAVX512VBMI2_VL))
template useAVX512BITALG_VL: bool = isX86 and (avx512All or defined(useAVX512BITALG_VL))
template useAVX512VPOPCNTDQ_VL: bool = isX86 and (avx512All or defined(useAVX512VPOPCNTDQ_VL))
template useAVX512VP2INTERSECT_VL: bool = isX86 and (avx512All or defined(useAVX512VP2INTERSECT_VL))
template useAVX512IFMA_VL: bool = isX86 and (avx512All or defined(useAVX512IFMA_VL))
template useAVX512BMM_VL: bool  = isX86 and (avx512All or defined(useAVX512BMM_VL))

template useAVX512BF16: bool    = isX86 and (bf16All or defined(useAVX512BF16))
template useAVX512BF16_VL: bool = isX86 and (bf16All or defined(useAVX512BF16_VL))
template useAVX512FP16: bool    = isX86 and (fp16All or defined(useAVX512FP16))
template useAVX512FP16_VL: bool = isX86 and (fp16All or defined(useAVX512FP16_VL))

template useAES: bool    = isX86 and (avx512All or defined(useAES))
template useSHA: bool    = isX86 and (avx512All or defined(useSHA))
template useSHA512: bool = isX86 and (avx512All or defined(useSHA512))
template useSM3: bool    = isX86 and (avx512All or defined(useSM3))
template useSM4: bool    = isX86 and (avx512All or defined(useSM4))
template useAMX: bool    = isX86 and (avx512All or defined(useAMX))

template useNEON: bool     = isArm and (armAll or defined(useNEON))
template useARM_BF16: bool = isArm and (bf16All or defined(useARM_BF16))
template useARM_FP16: bool = isArm and (fp16All or defined(useARM_FP16))

template useLSX: bool  = isLA and (laAll or defined(useLSX) or defined(useLASX))
template useLASX: bool = isLA and (laAll or defined(useLASX))

template useAltivec: bool = isPPC and (ppcAll or defined(useAltivec))

template useAVX512Tier*: bool = useAVX512F
template useAVXTier*: bool    = useAVX
template useSSETier*: bool    = useSSE2 or useSSE

export useMMX, useSSE, useSSE2, useSSE3, useSSSE3, useSSE41, useSSE42,
       usePOPCNT, useMOVBE, usePCLMULQDQ, useBMI1, useBMI2, useF16C, useFMA,
       useAVX, useAVX2, useAVX10, useAVX_VNNI, useAVX_VNNI_INT8,
       useAVX_VNNI_INT16, useAVX_NE_CONVERT, useAVX_IFMA,
       useAVX512F, useAVX512VL, useAVX512BW, useAVX512CD, useAVX512DQ,
       useAVX512VNNI, useAVX512VBMI, useAVX512VBMI2, useAVX512BITALG,
       useAVX512VPOPCNTDQ, useAVX512VP2INTERSECT, useAVX512IFMA, useAVX512BMM,
       useAVX512VNNI_VL, useAVX512VBMI_VL, useAVX512VBMI2_VL,
       useAVX512BITALG_VL, useAVX512VPOPCNTDQ_VL, useAVX512VP2INTERSECT_VL,
       useAVX512IFMA_VL, useAVX512BMM_VL,
       useAVX512BF16, useAVX512BF16_VL, useAVX512FP16, useAVX512FP16_VL,
       useAES, useSHA, useSHA512, useSM3, useSM4, useAMX,
       useNEON, useARM_BF16, useARM_FP16, useLSX, useLASX, useAltivec

# =============================================================================
# x86 / x86_64
# =============================================================================
when isX86:
  when useMMX:
    {.passC: "-mmmx".}
    import x86/mmx
    export mmx

  when useSSE:
    {.passC: "-msse".}
    import x86/sse
    export sse

  when useSSE2:
    {.passC: "-msse2".}
    import x86/sse2
    export sse2

  when useSSE3:
    {.passC: "-msse3".}
    import x86/sse3
    export sse3

  when useSSSE3:
    {.passC: "-mssse3".}
    import x86/ssse3
    export ssse3

  when useSSE41:
    {.passC: "-msse4.1".}
    import x86/sse41
    export sse41

  when useSSE42:
    {.passC: "-msse4.2".}
    import x86/sse42
    export sse42

  when usePOPCNT:
    {.passC: "-mpopcnt".}
    import x86/popcnt
    export popcnt

  when useMOVBE:
    {.passC: "-mmovbe".}
    import x86/movbe
    export movbe

  when usePCLMULQDQ:
    {.passC: "-mpclmul".}
    import x86/pclmulqdq
    export pclmulqdq

  when useF16C:
    {.passC: "-mf16c".}
    import x86/f16c
    export f16c

  when useBMI1:
    {.passC: "-mbmi".}
    import x86/bmi1
    export bmi1

  when useBMI2:
    {.passC: "-mbmi2".}
    import x86/bmi2
    export bmi2

  when useFMA:
    {.passC: "-mfma".}
    import x86/fma
    export fma

  when useAVX:
    {.passC: "-mavx".}
    import x86/avx
    export avx

  when useAVX2:
    {.passC: "-mavx2".}
    import x86/avx2
    export avx2

  when useAVX10:
    {.passC: "-mavx10.1".}
    import x86/avx10
    export avx10

  when useAVX_VNNI:
    {.passC: "-mavxvnni".}
    import x86/avx_vnni
    export avx_vnni

  when useAVX_VNNI_INT8:
    {.passC: "-mavxvnniint8".}
    import x86/avx_vnni_int8
    export avx_vnni_int8

  when useAVX_VNNI_INT16:
    {.passC: "-mavxvnniint16".}
    import x86/avx_vnni_int16
    export avx_vnni_int16

  when useAVX_NE_CONVERT:
    {.passC: "-mavxneconvert".}
    import x86/avx_ne_convert
    export avx_ne_convert

  when useAVX_IFMA:
    {.passC: "-mavxifma".}
    import x86/avx_ifma
    export avx_ifma

  when useAVX512F:
    {.passC: "-mavx512f".}
    import x86/avx512f
    export avx512f

  when useAVX512VL:
    {.passC: "-mavx512vl".}
    import x86/avx512vl
    export avx512vl

  when useAVX512BW:
    {.passC: "-mavx512bw".}
    import x86/avx512bw
    export avx512bw

  when useAVX512CD:
    {.passC: "-mavx512cd".}
    import x86/avx512cd
    export avx512cd

  when useAVX512DQ:
    {.passC: "-mavx512dq".}
    import x86/avx512dq
    export avx512dq

  when useAVX512VBMI:
    {.passC: "-mavx512vbmi".}
    import x86/avx512vbmi
    export avx512vbmi

  when useAVX512VBMI_VL:
    {.passC: "-mavx512vbmi -mavx512vl".}
    import x86/avx512vbmivl
    export avx512vbmivl

  when useAVX512VBMI2:
    {.passC: "-mavx512vbmi2".}
    import x86/avx512vbmi2
    export avx512vbmi2

  when useAVX512VBMI2_VL:
    {.passC: "-mavx512vbmi2 -mavx512vl".}
    import x86/avx512vbmi2vl
    export avx512vbmi2vl

  when useAVX512BITALG:
    {.passC: "-mavx512bitalg".}
    import x86/avx512bitalg
    export avx512bitalg

  when useAVX512BITALG_VL:
    {.passC: "-mavx512bitalg -mavx512vl".}
    import x86/avx512bitalgvl
    export avx512bitalgvl

  when useAVX512VPOPCNTDQ:
    {.passC: "-mavx512vpopcntdq".}
    import x86/avx512vpopcntdq
    export avx512vpopcntdq

  when useAVX512VPOPCNTDQ_VL:
    {.passC: "-mavx512vpopcntdq -mavx512vl".}
    import x86/avx512vpopcntdqvl
    export avx512vpopcntdqvl

  when useAVX512VP2INTERSECT:
    {.passC: "-mavx512vp2intersect".}
    import x86/avx512vp2intersect
    export avx512vp2intersect

  when useAVX512VP2INTERSECT_VL:
    {.passC: "-mavx512vp2intersect -mavx512vl".}
    import x86/avx512vp2intersectvl
    export avx512vp2intersectvl

  when useAVX512IFMA:
    {.passC: "-mavx512ifma".}
    import x86/avx512ifma
    export avx512ifma

  when useAVX512IFMA_VL:
    {.passC: "-mavx512ifma -mavx512vl".}
    import x86/avx512ifmavl
    export avx512ifmavl

  when useAVX512BF16:
    {.passC: "-mavx512bf16".}
    import x86/avx512bf16
    export avx512bf16

  when useAVX512BF16_VL:
    {.passC: "-mavx512bf16 -mavx512vl".}
    import x86/avx512bf16vl
    export avx512bf16vl

  when useAVX512FP16:
    {.passC: "-mavx512fp16".}
    import x86/avx512fp16
    export avx512fp16

  when useAVX512FP16_VL:
    {.passC: "-mavx512fp16 -mavx512vl".}
    import x86/avx512fp16vl
    export avx512fp16vl

  when useAVX512BMM:
    {.passC: "-mavx512bmm".}
    import x86/avx512bmm
    export avx512bmm

  when useAVX512BMM_VL:
    {.passC: "-mavx512bmm -mavx512vl".}
    import x86/avx512bmmvl
    export avx512bmmvl

  when useAVX512VNNI:
    {.passC: "-mavx512vnni".}
    import x86/avx512vnni
    export avx512vnni

  when useAVX512VNNI_VL:
    {.passC: "-mavx512vnni -mavx512vl".}
    import x86/avx512vnnivl
    export avx512vnnivl

  when useAES:
    {.passC: "-maes -mpclmul".}
    import x86/aes_x86
    export aes_x86

  when useSHA:
    {.passC: "-msha".}
    import x86/sha_x86
    export sha_x86

  when useSHA512:
    {.passC: "-msha512".}
    import x86/sha512_x86
    export sha512_x86

  when useSM3:
    {.passC: "-msm3".}
    import x86/sm3_x86
    export sm3_x86

  when useSM4:
    {.passC: "-msm4".}
    import x86/sm4_x86
    export sm4_x86

  when useAMX:
    {.passC: "-mamx-tile -mamx-int8 -mamx-bf16".}
    import x86/amx
    export amx

# =============================================================================
# ARM / AArch64
# =============================================================================
elif isArm:
  when useNEON:
    when not defined(aarch64):
      {.passC: "-mfpu=neon".}
    import arm/neon
    export neon

  when useARM_BF16:
    when defined(aarch64):
      {.passC: "-march=armv8.2-a+bf16".}
    else:
      {.passC: "-march=armv8.2-a+bf16 -mfpu=neon-fp-armv8".}
    import arm/arm_bf16
    export arm_bf16

  when useARM_FP16:
    when defined(aarch64):
      {.passC: "-march=armv8.2-a+fp16".}
    else:
      {.passC: "-march=armv8.2-a+fp16 -mfpu=neon-fp-armv8".}
    import arm/arm_fp16
    export arm_fp16

# =============================================================================
# LoongArch64
# =============================================================================
elif isLA:
  when useLSX:
    {.passC: "-mlsx".}
    import loongarch/lsx
    export lsx

  when useLASX:
    {.passC: "-mlasx".}
    import loongarch/lasx
    export lasx

# =============================================================================
# PowerPC
# =============================================================================
elif isPPC:
  when useAltivec:
    {.passC: "-maltivec".}
    import ppc/altivec
    export altivec

func compileTimeParseInt(s: string): int =
  if s.len == 0: return 0
  for c in s:
    if c in {'0'..'9'}:
      result = result * 10 + (ord(c) - ord('0'))
    else:
      return 0

const
  Limit*: int = (when defined(amd64): 512
                 elif defined(arm) or defined(aarch64) or
                      defined(riscv32) or defined(riscv64) or
                      defined(mips) or defined(mipsel) or
                      defined(mips64) or defined(mips64el) or
                      defined(ppc) or defined(ppc64) or
                      defined(ppc64el): 128
                 elif defined(loongarch): 256) div 8
  SIMD_LEN_STR {.strdefine: "simdlen".} = "0"

  Expect*: int = block:
    let parsed = compileTimeParseInt(SIMD_LEN_STR)
    if parsed <= 0:
      Limit
    else:
      parsed
