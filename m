Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127763;
	b=AMFsT8zrnRey3gwlhjYVph4Lx5vtVQMe+vBDFlb0br+N1phMpQa9aeDqW2bnLTJJjH1B
	 74UZDitUSYHH5BHwbWU43HdXZ7qkwcw9dYhPw6SN2NdV/BNfPMiMhfGN1c6b08jOMdXfw
	 yYeRsY1GD7Z1wH+ZvfwmDsoVHj6YWLGgtlgokDjTo/rMcIm+H0CBjLwpxRVtBvNMeFsVf
	 uiQ8+iVeQju9gDJ37/H7b3iAv+qLulHziqwqaVx8Hm0bzhP1POe3ABrr9PJU26DP7gIaZ
	 amjFVefpKAIN98iRzzAkUJE6x4H9OF7eEDy4108Z+bDw2znGYPFnw/ydoC+gKgSmqHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127763;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DQ+pz0sS1es0x+UeLTJQazAroOJuQoccD60DFC1kgD8=;
	b=rMzCp4RL5vuUNjKKQE4FE+xRh5/HS0fhUibejqqUWB7RY3Mimwq23UwMJFBL255uImvQ
	 CcU1dVmSTEVvXad3lDBEng8d/s0e6gHpsFhoVRsA+gajlY4xjji0mLoPU3FctCTJjStIU
	 xZZCjP/r+oEWEQKMdV9PdGsxFVsYFk9ETO0EF7D9HEy+sPnE/NrCWeLbfC2NbjVN2Gp5d
	 2SAI2lRr/PPDP8M8jBCSd/BxFcS5jaCHUeiEE0LZx6foIF9T9DW1cNpP1uRW949sOVQP3
	 f4bRgBbSjYqbQ8pl1yByLjKI0rO8iFPmrlWXPsgeyqYki80/GkO3sK8txCZWDzOAB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=PpOSEFkY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ffz4uzOE;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454B8606A31A
	for <linux-kbuild@vger.kernel.org>; Sun, 13 Dec 2026 02:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=PpOSEFkY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ffz4uzOE
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 053571400195
	for <linux-kbuild@vger.kernel.org>; Sat, 12 Dec 2026 21:09:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Sat, 12 Dec 2026 21:09:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1797127760; x=1797214160; bh=DQ+pz0sS1es0x+UeLTJQa
	zAroOJuQoccD60DFC1kgD8=; b=PpOSEFkYRkY1j000VK3DK+shy6P4atrHKkZgI
	5XUWy+CsPC4xYnEIRqq1tUEgJ4prlRxKGrmN4wZpklBiBPVZQ7UrZzFLvEOZ5wdT
	dBHJ1OUcahFkUvES3SaxTtvkho3cWS7Z4gTFR++KXQzNkMQ36bd5oZ9iAlcOLukl
	Qcf8/NAjkX04bVYDXaSd9KHdRKZ9AhRnd5G1M7rlidU++3Rn/6+eWrk3cZHZ+UQ+
	FCfzHEHouPp8SwCkiQkTBnEWhKUU3NT2ilsSsSXleY5Y4c5h7ooZtm28+XaakNCd
	Cg2eQqinnZUKRZXxkdJq3QflpLUJFSKUkfvrvp4hz1Uwd+I6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797127760; x=1797214160; bh=DQ+pz0sS1es0x+UeLTJQazAroOJuQoccD60
	DFC1kgD8=; b=ffz4uzOEfap9yP17JTx5PHexA6jCdmO9Mxzf3LD5KUfEsTehM5j
	0ga86jklME6MDGdxHq8xF6GWlyfjyvOIMaGaZ79iOGFY1SA2YMdkgx8NRcQt/C2C
	o7w3fngEw/GJk1knt5Y49aforKFfCJ7dl6RwtEgwW7SiQ8L4OXNe8TZs3x8SNL/9
	cVpABdNRsl1nwKELZK2PVGPO5Hu5CocrwLdR7fVZCyuevFkbdZFwk3S9cyhpDTqi
	gFYgC4hU6il3X43m1al3q7RykzXCCsvt0mlVeAJuIFE+igk5/uArwPx+75/Cs9CL
	PPFqoOEXj/AC8qK61YueUvhYk5UEBrHyRZg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797127760; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWtidWlsZEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sDOOylf0de/8rAhASJQgD8bbSMH+/gHZQVyN0Cqk3TQnix9
	yHB6wv7VYIp5Q68n4BUO0BKYpsTlMME/Ibn3uQScbJZCxX3xu1U0du8Es9iP25be
	aKsr82Vly+M1/gl+XeDMWY5eG6vDP7TvGAUsj8u74WRgg812iGRLfy53dARi+phe
	5vEffPPGnqKHrZUJEBqr4hXJas8sGOu/mtbLIVh1K9BxqSksBYLnLNV0FEgUDNS0
	vGldcPO70ccIHWHPcNZIRqjC6CraJ0+5tV2HLE5yTpOfhe9RR/EpFSJ9nEys76r3
	AVZm+F28zDXAcN0Bp+Is1OM6V4ku5LdKEykP3Ug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:2VArxcuvLAmcpU9kPMYIgqeE5DKR395wVcc6n7/v6eE=:gFZLqcV3Cdo2qFCwOwXuYel5tQ0AOFBw8d5orzEni50=;
X-ME-Sender: <xms:T_4da1UfpHBCJhYTFeTGvccBMomQnVxjBb9vkpj5a_An-X7JhWHsqg>
    <xme:T_4daxvkBVsACzeAsLTpX9EZjiB90_W8g52qjebtFczJaipzk4dFErvnOuZgA-4Ap
    X1rY5ULeTMm3YFLPFb0rTTgtF9IV-4qJ8HoRuco_id6bxcR1AMxzraZwA>
X-ME-Received: <xmr:T_4da9OtoOeYk1kgTh5XkLtgNJGkgdPDT6kGgJeP3YlL9C_36QrA2fK5Mw5Tmj_JDGWCmE5yqQbnEnwsKPQ>
X-ME-Proxy-Cause: dmFkZTGyQqHjAV2+FHyQDpbiyZzGu/WTDnu3lobUI2zOMy6lsl56Sot4WVcK3G01VPIf6t
    /iXKDQ8p2L2QAL6HQ7+eBkfpgqja9O176ksK/5J+0h4FIlNrnBAcmgnjPFLymHACKK3Vcp
    oP9d9zOywisBrpT5l7L2jD3J0/4iNSe8MEjVG+fI+OnG5iNCYuuHOfuOQ21GtQnGYrb3Br
    O33Cjtammz17yZGqto3UEGSk9BUKzYEaSC/tW8zMfoQXvKr/e88GcKKHAbM0zLCYQ1eMc9
    wzRdkWir1CadXVbHkBhkA/FLIcGbsSJf9zuxo8/3nuK2Qah13OH8JWobae1TW0pBqXwQPs
    s5OjCY9pnk5ltIdlZjwi+NGpJK4E7GxMlRAS0l009JqjraJlbgHJV2jCyrPD/xnsqga2kp
    cAfaiEJfoogaguIwtyqFhOL9aptsGaVrl3a2gestBZFKlrKmPVOsoEx5qy2YntRpDmMMi2
    7T2KA6LWmKy3oaDvBuVHtguesExpXfxPZU6/qzdZu4iT9Z/q34Mv1h1bFxhwe4fLXBZcWq
    KDaU3TX7l6rQGdnP23Z+Io4F75B7egyWO2Rr9aQ2pxz14GvzqKJi4UmGHvpTRdRq2sl79o
    ONXd1bYimSP507dD7yoHbQUFfbuoAffBnMLxdgjd6UdMpKcdBexda8t5e/ow
X-ME-Proxy: <xmx:T_4daxowdsdfTdXVj2S7mlCXOoLprF5rEDoYZwybhLNHObr4SAFPhw>
    <xmx:T_4da_uHgP3ZIukBgBT_RipsQQuBP1l_0acLD0z6W4ErfstR4T7ccQ>
    <xmx:T_4da5hduMitL56MlwqWW3uXF4lPbfsmX6pB1d7fpmyxHlcr1HI4iQ>
    <xmx:T_4da73GIjctVqSdN9-zm8b0D6NKfZ86TDZT6pBTDw3CJJLEpdH0Nw>
    <xmx:UP4da3ywjOlgXkqnaUKG6gOw7q1BB83SJW4BBkuf23rfoFnrupBXI71M>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 21:09:14 -0500 (EST)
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
Subject: [PATCH v3] rust: core_builtins: Implement __aeabi_uldivmod() for arm
Date: Sun, 13 Dec 2026 11:08:49 +0900
Message-ID: <20261213020849.311013-1-tomo@flapping.org>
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

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Acked-by: Arnd Bergmann <arnd@arndb.de>
Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
v3:
- Do not build test_aeabi_uldivmod() for rusttest. With an ARM config,
  it failed to compile on a non-ARM host (sashiko)
v2: https://lore.kernel.org/rust-for-linux/20261211120006.199386-1-tomo@flapping.org/
- Use a naked function instead of global_asm!, and use sym for
  div64_u64_rem() (Gary)
- Add a test that calls __rust__aeabi_uldivmod() directly (Miguel)
- Say in the commit message that any 32-bit architecture has the
  problem (Arnd)
v1: https://lore.kernel.org/rust-for-linux/20261210115726.68522-1-tomo@flapping.org/

 rust/core_builtins.rs     | 64 ++++++++++++++++++++++++++++++--
 rust/kernel/fmt.rs        | 77 +++++++++++++++++++++++++++++++++++++++
 scripts/Kconfig.toolchain |  3 ++
 3 files changed, 141 insertions(+), 3 deletions(-)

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
index 29582b053ab1..2208228f281a 100644
--- a/rust/kernel/fmt.rs
+++ b/rust/kernel/fmt.rs
@@ -295,4 +295,81 @@ fn test_ptr_formatting() -> core::result::Result<(), crate::error::Error> {
 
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
+    //
+    // `rusttest` builds this crate for the host, so the test is skipped there.
+    #[cfg(all(CONFIG_ARM, not(testlib)))]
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
 

base-commit: 21227ca9c49b3755414b4cfc8e492538d1dee0a4
-- 
2.43.0

