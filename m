Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990474;
	b=LYr0hviUitByPZtb/O09vgvhKNTvliCM+CcDrsFdiqhM4RpM40940t3il9Els/iV/tNB
	 PiiEPqxgY79P3KXv1T7Q2jXMXe71JBhwfjcQbomzDiL7XqBh4ntawI7fUdJ/OIJIED1md
	 /u577BPfNn4i8/uL5a11qaj5fYJ3DNnyjAVcU/ekt5LDWNc+qvs1neSch2spQ3tnkfwCu
	 RCPn4uxSEnC1L0KTR02XQccPOkl0TmyMrE8MV3BAT18+qjsx+X5C0u+71BDeM39jIwULG
	 fBgA2gC/XKs7rPVheMfAc/MP2Mii4N803sQack8FX2y/zM5c0nBfftxghM/0Pfl3qXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990474;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jj/Xy4+Ax5d0lHuYBiw9759P3nekaP26sz9bRBlix7E=;
	b=MySeOGlQ9SLj+zW77VHYZDLgZeKXelWFI8ynH2DzW0BDpoYtfogJCDiZGpwqlyjIfdGW
	 G/SdTJK07fmYm5HcoH5MEtFGf/JY1pQlud9onDMLKok/z+MLpnsq2zgVnlqqGBMXBvh+P
	 Ck3+2eZeFzeDvVvN6tRFnueiQxjnCx4+UGc35LGQkwOri5F9IiFKw3VhHdIyBrRsdLpQs
	 fyL+402mOCTnIi8/6Z5g/jC/sxflOPRN4d1wOf2kvkeRtdBpWkssphW64MCCWwWeR499r
	 8APwHRd9I08cKrMcxncIdT1ZoMzIuOomsTyFSOiKAzTF72BATHonXDkP7dPecYeh+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=1GGAPiHz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="g8+E/vXz";
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFC6606A31A
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 12:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=1GGAPiHz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=g8+E/vXz
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 7E4FC1D0033A
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 07:01:13 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 07:01:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796990469; x=1797076869; bh=jj/Xy4+Ax5d0lHuYBiw97
	59P3nekaP26sz9bRBlix7E=; b=1GGAPiHzKwwkGZBcReURSJaOtz2kpaLYvy5rD
	g4pRDZsYmkCtYoRhV+Qsyo2uAlgsqRy2CRihSjVnH7Cqpeu8eYOs4TWQT2MYQ25a
	s+tyq+Q4UJJXesE6FnY3JhLr9lmXewIHynbeutgXgkMu4N0hgf+/LKBskn5IK7Hh
	+e/w42YasQNHQeHerBbHbp26G9ZMB3oqVI6GtQxBtAcRharTN59qKjAy0KOmwoOm
	bUMDH+MVuOZjQL8yF0/xhWsqIhRAKZZz9scnCxV4lICAH8bCoOODlHT2Dk3M7WUu
	9ojieb7Q7utEowd2p+ZoCgPc5p5pa1zIZKrl4VI1aslBVFPXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796990469; x=1797076869; bh=jj/Xy4+Ax5d0lHuYBiw9759P3nekaP26sz9
	bRBlix7E=; b=g8+E/vXz4Esn8Y2H2MBEBjSgELqFjmuuzw3QkaQcp9rmVw6Zhhq
	y+RKzCCH/0Ji49S5UyMxc861B7mWQwKsr0pIaSdECcVqyr78N58d6YLg4iwMje0y
	hhOmX8tvWX8PnNuM+tAfeRfhgObdRYKkenUjmRtwdetSTqVqopTeMCFNTa5bEZut
	lU/v68bGokn9+6YOzS7SOE1nTeZ+bl5sY3gzc6FicFj83Idi8i6cp6z8C66fPsNh
	tNyIvBgCriSpSN97nePikIbX8c2xTJK/yNr3HRwbfXaf58EW3q85QqIyw+jORymh
	RHw0KM+z966twOot9US8Njgbh7MSJmCOVMA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796990469; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWtidWlsZEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Bba6Dm6o+fXQbXWuYYicAPvQkjTXHbiIQXgVTS/QnjzNkCs
	4PXFoX74ZZ8fR0gjTvtFtu3GQAnbRTpHZJzlDsFBzOGA7CunYfdJEhs0K4Ny2Yoo
	Aak1eHyQFpNwhhnmp1M04XgEoTQLrtg4SKEH4YXy1iEMCvenXkiPG/Jrw5Mr5Xj0
	Ivp/Q36n+s0V8n9+hLjaMktn7kdGvfzrTfml3UOvQYdHFWqguGZXAkuNGK+WBkdV
	s4MA1tzqYnGUmhTatkOXjDDPUuUWTYXHwckzMxai0FI72/aU2GRzDIyYVqn5UZRX
	1V8TBHCsq8CTDICCj55AxkSvzZQo6jr5koRLvkw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:mVDEinSHaRJWKFi/pJYEOleNjd8x9fTLzb8GezMwr80=:X9Ml7aSImpkf8q/vPhT33oVwXN5cRXIlIgL2PGs67xo=;
X-ME-Sender: <xms:BOYbayAH4D8chlEvGsXwzLJGSHzoZaG9qm3ZfSNY2WUqtqDU8UM8-w>
    <xme:BOYba4r36yKcS0DG5FTG8yQJjA96RLRVd1dNXbkqVpSaUaH02Cl7a1jf6Mbn0jpm0
    u7JtqMzKfQwsIfYU2ZXpf3-LSvm8Uz0qRUYpOA0oPmGOjhf9KkDGgki>
X-ME-Received: <xmr:BOYbaxauYOaz46YaD0lBQ13Fao9giMeYUCpKZ04FddgdwdrMWDISexpWTxq0GH_qbw-5KUmDQYhhcL3SMoo>
X-ME-Proxy-Cause: dmFkZTGtIwIFczSB5X7ZRpZxcyfoOXNlfawl7D31PuN7yO7Fcu+Dnjj3bbXdM5+h8uIpHx
    +ddjCPPCvrFpG+JiYiCHTCQh1XXzeAbUOyGboZUzyTvubWrSJvBvIfeP1TvntNgPlpABw2
    dQfu7UfVTeVsjfAScf2sjTplOmghiNQZ20r02Zl1iqYvixx5mWCJY3F8eviBhcVclCkhHK
    bD5FF2CT/NuxPjAugn4xAsQ0V0GZ20GLqEI8UUsI1kB1+nMjRHaNiraMVfhWmMyKwBa8pl
    LiGUmnKO4kgyuwNCVx2rAZ6MywQpE8pbsja+zkL4pmosZ5gXeiLhwRMwCjAgHQ0zgSIPUi
    Y3xMr4ChOcgs683RUTloaqLTkvyW5DhOi+//yKcEVCHScX2oJQ8cSwwP85X9IFMueha4St
    fQBjjKIg9hGE3yEJukqq+i3H020xi+WaRVFGgst6qPG5gFeUdvv7sgSIyARr1qqzyq1KRc
    TjkJbQg66yXTDaFE7xU661zf5ftRZb+W701Ff3P3HIATe1jHdpU6TfLE58dhD7DTu/vC4e
    rtcYg8oELNsgNQK8MUzeqWRoYH/7YEyy7rpo2E89woCfUdxNIUk9SAa6moIl6fvADWDPAL
    xHdm6tgJIfm6VhsMzyiObCDoQxdhMUpn/JG4ffX4PLTN1PZnIa58M64i9SBA
X-ME-Proxy: <xmx:BOYba6F-NhdD8KA-cQITWw-0T5IFCpMDQVFoL6WN7WRT2NTTh2oOIg>
    <xmx:BOYba3ZBYy9qbebeLofngw6p2s_SiFkTyHR9NjS0sjZWUZa9pLhNng>
    <xmx:BOYba_fYSWAlmeSSaiCy2Ocx-GfK5yNqBlbcbr10O97KVs_jIMgfaA>
    <xmx:BOYbazCof5KyhpiGla2UbcJ4xwWv-ZxCCUTxejRMfBS5PDdRr2PmGg>
    <xmx:BeYba_O0Brkjosa9RVw_mXu-UBZu5YOtxaFhX-OYW8J6xcNcN6BOe3fA>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 07:01:01 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: ojeda@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	ardb@kernel.org,
	arnd@arndb.de,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	chrisi.schrefl@gmail.com,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	guptarud@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux@armlinux.org.uk,
	lossin@kernel.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	nathan@kernel.org,
	nsc@kernel.org,
	julianbraha@gmail.com,
	linux-kbuild@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH v2] rust: core_builtins: Implement __aeabi_uldivmod() for arm
Date: Fri, 11 Dec 2026 21:00:06 +0900
Message-ID: <20261211120006.199386-1-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
example to format integers. The kernel does not provide it, so the
calls from core are redirected to __rust__aeabi_uldivmod(), a stub
that panics. As a result, printing a u64 value of 1000 or more, such
as pr_info!("{}", 1000u64), crashes the kernel:

  rust_kernel: panicked at rust/core_builtins.rs:92:1:
  __aeabi_uldivmod called: `u64` division/modulo should not be used
  ------------[ cut here ]------------
  kernel BUG at rust/helpers/bug.c:7!
  Internal error: Oops - BUG: 0 [#1] SMP ARM

Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
from core are redirected, so u64 division in kernel code still fails
to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
and the remainder in {r2, r3}. A normal Rust function cannot return
values this way, so the function is a naked function written in
assembly.

Naked functions were stabilized in Rust 1.88, and the attribute changed
from #[naked] to #[unsafe(naked)] at that time. The minimum Rust
version is 1.85, so add CONFIG_RUSTC_HAS_UNSAFE_NAKED to select the
attribute.

Add two KUnit tests on ARM. One formats a u64 value. The other calls
__rust__aeabi_uldivmod() directly and checks the quotient, the
remainder and that r4 is restored. The assembly has no branches, so two
cases are enough. In the two cases, the high and the low halves of each
register pair are all non-zero at least once.

Any 32-bit architecture has the same problem. Besides ARM, the only
32-bit architecture that supports Rust is PPC32, where core calls
__udivdi3(). It is not fixed here.

Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
v2:
- Use a naked function instead of global_asm!, and use sym for
  div64_u64_rem() (Gary)
- Add a test that calls __rust__aeabi_uldivmod() directly (Miguel)
- Say in the commit message that any 32-bit architecture has the
  problem (Arnd)
v1: https://lore.kernel.org/rust-for-linux/20261210115726.68522-1-tomo@flapping.org/

 rust/core_builtins.rs     | 64 +++++++++++++++++++++++++++++++--
 rust/kernel/fmt.rs        | 75 +++++++++++++++++++++++++++++++++++++++
 scripts/Kconfig.toolchain |  3 ++
 3 files changed, 139 insertions(+), 3 deletions(-)

diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
index 5eaabff87601..2867228e6436 100644
--- a/rust/core_builtins.rs
+++ b/rust/core_builtins.rs
@@ -9,6 +9,10 @@
 //! runtime for simplicity to catch mistakes, instead of performing surgery
 //! on `core.o`.
 //!
+//! Some builtins need to be implemented instead of panicking. For instance,
+//! on ARM, `core` uses `u64` division to format integers, so
+//! `__aeabi_uldivmod` is implemented here.
+//!
 //! The stubs are here and not in `compiler_builtins`, because the compiler
 //! would otherwise decide to convert calls to [`panic!`] into
 //! `core::intrinsics::abort`, i.e. a trap that would print no message -- please
@@ -21,6 +25,9 @@
 //! not do this check for weak functions.
 
 #![no_std]
+//
+// Stable since Rust 1.88.0.
+#![feature(naked_functions)]
 
 macro_rules! define_panicking_intrinsics(
     ($reason: tt, { $($ident: ident, )* }) => {
@@ -88,10 +95,61 @@ extern "C" fn $ident() {
     __aeabi_dcmpun,
 });
 
+// `core` uses `u64` division, for example to format integers, and the kernel
+// does not provide `__aeabi_uldivmod`. Only calls from `core` are redirected
+// here (see `redirect-intrinsics` in `rust/Makefile`), so other code that uses
+// `u64` division still fails to link.
+//
+// `__aeabi_uldivmod` returns the quotient in r0:r1 and the remainder in r2:r3.
+// A normal `extern "C"` function cannot return a value this way, so it is a
+// naked function written in assembly. It calls `div64_u64_rem()`.
+//
+// The `extern "C"` signature does not describe the real arguments and return
+// values. It is there because a naked function cannot use the Rust ABI. This
+// function is not meant to be called from Rust.
+//
+// TODO: Use `extern "custom"` once the minimum Rust version supports it.
 #[cfg(target_arch = "arm")]
-define_panicking_intrinsics!("`u64` division/modulo should not be used", {
-    __aeabi_uldivmod,
-});
+#[cfg_attr(CONFIG_RUSTC_HAS_UNSAFE_NAKED, unsafe(naked))]
+#[cfg_attr(not(CONFIG_RUSTC_HAS_UNSAFE_NAKED), naked)]
+#[export_name = "__rust__aeabi_uldivmod"]
+// `naked_asm!` needs an `unsafe` block before Rust 1.88.
+#[allow(unused_unsafe)]
+extern "C" fn __aeabi_uldivmod() {
+    extern "C" {
+        fn div64_u64_rem(dividend: u64, divisor: u64, remainder: *mut u64) -> u64;
+    }
+
+    // SAFETY:
+    // - The assembly follows the calling convention of `__aeabi_uldivmod`:
+    //   the arguments are in r0-r3, and the quotient and the remainder are
+    //   returned in r0:r1 and r2:r3.
+    // - It only clobbers caller-saved registers. It saves and restores r4 and
+    //   lr, and keeps sp 8-byte aligned.
+    // - `div64_u64_rem()` gets a pointer to a valid stack slot for the
+    //   remainder.
+    unsafe {
+        core::arch::naked_asm!(
+            ".fnstart",
+            ".save {{r4, lr}}",
+            "push {{r4, lr}}",
+            ".pad #16",
+            // div64_u64_rem() takes the pointer to the remainder as the third
+            // argument. r0-r3 hold the two u64 arguments, so it is passed on the
+            // stack at [sp]. The remainder is stored at [sp, #8].
+            "sub sp, sp, #16",
+            "add r4, sp, #8",
+            "str r4, [sp]",
+            "bl {div64_u64_rem}",
+            "ldr r2, [sp, #8]",
+            "ldr r3, [sp, #12]",
+            "add sp, sp, #16",
+            "pop {{r4, pc}}",
+            ".fnend",
+            div64_u64_rem = sym div64_u64_rem,
+        )
+    }
+}
 
 #[cfg(target_arch = "powerpc")]
 define_panicking_intrinsics!("`u64` division/modulo should not be used", {
diff --git a/rust/kernel/fmt.rs b/rust/kernel/fmt.rs
index 29582b053ab1..abbbc74d729d 100644
--- a/rust/kernel/fmt.rs
+++ b/rust/kernel/fmt.rs
@@ -295,4 +295,79 @@ fn test_ptr_formatting() -> core::result::Result<(), crate::error::Error> {
 
         Ok(())
     }
+
+    // On 32-bit ARM, `core` formats `u64` with `__aeabi_uldivmod()`, which is
+    // implemented in `rust/core_builtins.rs`.
+    //
+    // TODO: Use `not(CONFIG_64BIT)` once PPC32 is fixed.
+    #[cfg(CONFIG_ARM)]
+    #[test]
+    fn test_u64_formatting() -> core::result::Result<(), crate::error::Error> {
+        let cstr = CString::try_from_fmt(fmt!("{}", u64::MAX))?;
+        assert_eq!(cstr.to_str()?, "18446744073709551615");
+
+        Ok(())
+    }
+
+    // Calls `__rust__aeabi_uldivmod()` directly to check that the assembly uses
+    // the right registers. The assembly has no branches. In the two cases, the
+    // high and the low halves of the dividend, the divisor, the quotient and
+    // the remainder are all non-zero at least once. The test also checks that
+    // r4, which the assembly uses, is restored.
+    #[cfg(CONFIG_ARM)]
+    #[test]
+    fn test_aeabi_uldivmod() {
+        extern "C" {
+            // Not the real signature. It is only called from the assembly
+            // below.
+            fn __rust__aeabi_uldivmod();
+        }
+
+        const R4: u32 = 0x1357_9bdf;
+
+        // (dividend, divisor, quotient, remainder)
+        const CASES: [(u64, u64, u64, u64); 2] = [
+            // The divisor is less than 2^32, so the high half of the quotient
+            // is non-zero.
+            (
+                0xfedc_ba98_7654_3210,
+                0x0000_0000_1234_5678,
+                0x0000_000e_0000_0077,
+                0x0000_0000_0000_0048,
+            ),
+            // The divisor is 2^32 or more, so the high half of the remainder
+            // is non-zero.
+            (
+                0xfedc_ba98_7654_3210,
+                0x0000_00ab_cdef_0123,
+                0x0000_0000_017b_c2f9,
+                0x0000_0097_5b2e_9105,
+            ),
+        ];
+
+        for (dividend, divisor, quotient, remainder) in CASES {
+            let (q_lo, q_hi, r_lo, r_hi, r4): (u32, u32, u32, u32, u32);
+
+            // SAFETY: `__rust__aeabi_uldivmod()` takes the dividend in r0:r1
+            // and the divisor in r2:r3, and returns the quotient in r0:r1 and
+            // the remainder in r2:r3. `clobber_abi("C")` covers the other
+            // registers that the call can change.
+            unsafe {
+                core::arch::asm!(
+                    "bl {f}",
+                    f = sym __rust__aeabi_uldivmod,
+                    inout("r0") dividend as u32 => q_lo,
+                    inout("r1") (dividend >> 32) as u32 => q_hi,
+                    inout("r2") divisor as u32 => r_lo,
+                    inout("r3") (divisor >> 32) as u32 => r_hi,
+                    inout("r4") R4 => r4,
+                    clobber_abi("C"),
+                );
+            }
+
+            assert_eq!((u64::from(q_hi) << 32) | u64::from(q_lo), quotient);
+            assert_eq!((u64::from(r_hi) << 32) | u64::from(r_lo), remainder);
+            assert_eq!(r4, R4);
+        }
+    }
 }
diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
index c25767b34e06..311344609413 100644
--- a/scripts/Kconfig.toolchain
+++ b/scripts/Kconfig.toolchain
@@ -281,6 +281,9 @@ config RUSTC_HAS_SPAN_FILE
 config RUSTC_HAS_UNNECESSARY_TRANSMUTES
 	def_bool RUSTC_VERSION >= 108800
 
+config RUSTC_HAS_UNSAFE_NAKED
+	def_bool RUSTC_VERSION >= 108800
+
 config RUSTC_HAS_FILE_WITH_NUL
 	def_bool RUSTC_VERSION >= 108900
 

base-commit: 47af928073f8a29c20925e6a78beabc5b654724e
-- 
2.43.0

